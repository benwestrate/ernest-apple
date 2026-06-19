#!/usr/bin/env python3
"""Local GreenMail harness for Ask Ernest IMAP integration testing."""

from __future__ import annotations

import argparse
import json
import os
import smtplib
import socket
import ssl
import subprocess
import sys
import time
from email.message import EmailMessage
from pathlib import Path
from typing import Any


REPO_ROOT = Path(__file__).resolve().parents[2]
HARNESS_DIR = REPO_ROOT / ".mail-harness"
SCENARIO_DIR = Path(__file__).resolve().parent / "scenarios"
CERT_DER_PATH = HARNESS_DIR / "greenmail-imaps.der"

CONTAINER_NAME = "ask-ernest-greenmail"
IMAGE = "greenmail/standalone:2.1.9"
HOST = "127.0.0.1"
SMTP_PORT = 3025
IMAPS_PORT = 3993
API_PORT = 8080
DEFAULT_USER = "test1"
DEFAULT_PASSWORD = "pwd1"
DEFAULT_EMAIL = "test1@localhost"


class HarnessError(RuntimeError):
    pass


def run(args: list[str], *, check: bool = True, capture: bool = False) -> subprocess.CompletedProcess[str]:
    return subprocess.run(
        args,
        cwd=REPO_ROOT,
        check=check,
        text=True,
        stdout=subprocess.PIPE if capture else None,
        stderr=subprocess.PIPE if capture else None,
    )


def docker_available() -> bool:
    try:
        run(["docker", "version"], capture=True)
        return True
    except (FileNotFoundError, subprocess.CalledProcessError):
        return False


def container_id() -> str | None:
    result = run(
        ["docker", "ps", "-a", "--filter", f"name=^{CONTAINER_NAME}$", "--format", "{{.ID}}"],
        check=False,
        capture=True,
    )
    value = result.stdout.strip()
    return value or None


def container_running() -> bool:
    result = run(
        ["docker", "ps", "--filter", f"name=^{CONTAINER_NAME}$", "--format", "{{.ID}}"],
        check=False,
        capture=True,
    )
    return bool(result.stdout.strip())


def check_port_available(port: int) -> bool:
    with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as sock:
        sock.settimeout(0.25)
        return sock.connect_ex((HOST, port)) != 0


def wait_for_port(port: int, timeout: float = 30) -> None:
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        with socket.socket(socket.AF_INET, socket.SOCK_STREAM) as sock:
            sock.settimeout(0.5)
            if sock.connect_ex((HOST, port)) == 0:
                return
        time.sleep(0.25)
    raise HarnessError(f"Timed out waiting for {HOST}:{port}")


def write_imaps_certificate() -> None:
    HARNESS_DIR.mkdir(parents=True, exist_ok=True)
    context = ssl._create_unverified_context()
    deadline = time.monotonic() + 15
    last_error: Exception | None = None
    certificate: bytes | None = None
    while time.monotonic() < deadline:
        try:
            with socket.create_connection((HOST, IMAPS_PORT), timeout=5) as sock:
                with context.wrap_socket(sock, server_hostname=HOST) as tls_sock:
                    certificate = tls_sock.getpeercert(binary_form=True)
                    break
        except (OSError, ssl.SSLError) as error:
            last_error = error
            time.sleep(0.5)
    if not certificate:
        detail = f": {last_error}" if last_error else ""
        raise HarnessError(f"GreenMail did not provide an IMAPS certificate{detail}")
    CERT_DER_PATH.write_bytes(certificate)


def start(_: argparse.Namespace) -> None:
    if not docker_available():
        raise HarnessError("Docker is required for the IMAP mail harness")

    existing = container_id()
    if existing and container_running():
        wait_for_port(IMAPS_PORT)
        write_imaps_certificate()
        print_connection("env")
        return
    if existing:
        run(["docker", "rm", "-f", CONTAINER_NAME], check=False, capture=True)

    blocked = [port for port in [SMTP_PORT, IMAPS_PORT, API_PORT] if not check_port_available(port)]
    if blocked:
        raise HarnessError(f"Port(s) already in use: {', '.join(map(str, blocked))}")

    run(
        [
            "docker",
            "run",
            "-d",
            "--name",
            CONTAINER_NAME,
            "-e",
            (
                "GREENMAIL_OPTS=-Dgreenmail.setup.test.smtp "
                "-Dgreenmail.setup.test.imaps "
                "-Dgreenmail.hostname=0.0.0.0 "
                "-Dgreenmail.tls.keystore.file=/home/greenmail/greenmail.p12 "
                "-Dgreenmail.tls.keystore.password=changeit "
                f"-Dgreenmail.users={DEFAULT_USER}:{DEFAULT_PASSWORD}@localhost"
            ),
            "-p",
            f"{SMTP_PORT}:{SMTP_PORT}",
            "-p",
            f"{IMAPS_PORT}:{IMAPS_PORT}",
            "-p",
            f"{API_PORT}:{API_PORT}",
            IMAGE,
        ],
        capture=True,
    )
    wait_for_port(SMTP_PORT)
    wait_for_port(IMAPS_PORT)
    write_imaps_certificate()
    print_connection("env")


def stop(_: argparse.Namespace) -> None:
    if container_id():
        run(["docker", "rm", "-f", CONTAINER_NAME], check=False, capture=True)
    if CERT_DER_PATH.exists():
        CERT_DER_PATH.unlink()


def reset(args: argparse.Namespace) -> None:
    stop(args)
    start(args)


def load_scenario(name: str) -> dict[str, Any]:
    path = SCENARIO_DIR / f"{name}.json"
    if not path.exists():
        available = ", ".join(sorted(path.stem for path in SCENARIO_DIR.glob("*.json")))
        raise HarnessError(f"Unknown scenario '{name}'. Available scenarios: {available}")
    return json.loads(path.read_text(encoding="utf-8"))


def build_message(item: dict[str, Any], default_to: str) -> EmailMessage:
    message = EmailMessage()
    message["To"] = item.get("to", default_to)
    message["From"] = item["from"]
    message["Subject"] = item["subject"]
    if item.get("date"):
        message["Date"] = item["date"]
    for key, value in item.get("headers", {}).items():
        message[key] = value
    message.set_content(item.get("body", ""))
    if html := item.get("html"):
        message.add_alternative(html, subtype="html")
    return message


def send_message(message: EmailMessage) -> None:
    with smtplib.SMTP(HOST, SMTP_PORT, timeout=10) as smtp:
        smtp.send_message(message)


def seed(args: argparse.Namespace) -> None:
    if not container_running():
        raise HarnessError("Harness is not running. Run 'start' or 'reset' first.")
    scenario = load_scenario(args.scenario)
    default_to = scenario.get("to", DEFAULT_EMAIL)
    for item in scenario.get("messages", []):
        send_message(build_message(item, default_to))
    print(f"Seeded {len(scenario.get('messages', []))} message(s) from scenario '{args.scenario}'.")


def email(args: argparse.Namespace) -> None:
    if not container_running():
        raise HarnessError("Harness is not running. Run 'start' or 'reset' first.")
    item = {
        "to": args.to,
        "from": args.sender,
        "subject": args.subject,
        "body": args.body,
    }
    send_message(build_message(item, args.to))
    print(f"Sent test email to {args.to}.")


def connection(args: argparse.Namespace) -> None:
    print_connection(args.format)


def print_connection(output_format: str) -> None:
    values = {
        "ASK_ERNEST_IMAP_HARNESS": "1",
        "ASK_ERNEST_IMAP_HOST": HOST,
        "ASK_ERNEST_IMAP_PORT": str(IMAPS_PORT),
        "ASK_ERNEST_IMAP_USERNAME": DEFAULT_USER,
        "ASK_ERNEST_IMAP_PASSWORD": DEFAULT_PASSWORD,
        "ASK_ERNEST_IMAP_EMAIL": DEFAULT_EMAIL,
        "ASK_ERNEST_IMAP_HARNESS_CERT_DER_PATH": str(CERT_DER_PATH),
    }
    if output_format == "json":
        print(json.dumps(values, indent=2, sort_keys=True))
        return
    for key, value in values.items():
        print(f"export {key}={shell_quote(value)}")


def shell_quote(value: str) -> str:
    return "'" + value.replace("'", "'\"'\"'") + "'"


def doctor(_: argparse.Namespace) -> None:
    checks = {
        "docker": docker_available(),
        f"{HOST}:{SMTP_PORT} available or harness-owned": check_port_available(SMTP_PORT) or container_running(),
        f"{HOST}:{IMAPS_PORT} available or harness-owned": check_port_available(IMAPS_PORT) or container_running(),
        f"{HOST}:{API_PORT} available or harness-owned": check_port_available(API_PORT) or container_running(),
    }
    for name, passed in checks.items():
        print(f"{'OK' if passed else 'FAIL'} {name}")
    if not all(checks.values()):
        raise HarnessError("Mail harness doctor found a failing check")


def parser() -> argparse.ArgumentParser:
    root = argparse.ArgumentParser(description="Ask Ernest local IMAP mail harness")
    subcommands = root.add_subparsers(dest="command", required=True)

    subcommands.add_parser("start", help="Start GreenMail and print test connection exports").set_defaults(func=start)
    subcommands.add_parser("stop", help="Stop GreenMail and remove generated local certificate data").set_defaults(func=stop)
    subcommands.add_parser("reset", help="Recreate GreenMail with empty mailboxes").set_defaults(func=reset)
    subcommands.add_parser("doctor", help="Check Docker and local port availability").set_defaults(func=doctor)

    seed_parser = subcommands.add_parser("seed", help="Send every message from a named scenario through local SMTP")
    seed_parser.add_argument("--scenario", required=True, help="Scenario name from Scripts/MailHarness/scenarios without .json")
    seed_parser.set_defaults(func=seed)

    email_parser = subcommands.add_parser("email", help="Create one ad hoc test email")
    email_parser.add_argument("--to", default=DEFAULT_EMAIL, help=f"Recipient mailbox, default {DEFAULT_EMAIL}")
    email_parser.add_argument("--from", dest="sender", required=True, help="Sender email address")
    email_parser.add_argument("--subject", required=True, help="Message subject")
    email_parser.add_argument("--body", required=True, help="Plain text message body")
    email_parser.set_defaults(func=email)

    connection_parser = subcommands.add_parser("connection", help="Print harness connection settings for tests or Codex")
    connection_parser.add_argument("--format", choices=["env", "json"], default="env", help="Output shell exports or JSON")
    connection_parser.set_defaults(func=connection)

    return root


def main() -> int:
    args = parser().parse_args()
    try:
        args.func(args)
        return 0
    except HarnessError as error:
        print(f"mail_harness: {error}", file=sys.stderr)
        return 1


if __name__ == "__main__":
    raise SystemExit(main())
