# Copyright (c) 2026 SYNDEX. All rights reserved.
#
# SPDX-License-Identifier: MIT

import argparse

from sample_connection import connect

def main():
    parser = argparse.ArgumentParser(description="Explicit Firetail administration examples.")
    subparsers = parser.add_subparsers(dest="command", required=True)

    notify = subparsers.add_parser("notify")
    notify.add_argument("message")

    create_field = subparsers.add_parser("create-field")
    create_field.add_argument("name")
    create_field.add_argument("group")
    create_field.add_argument("type")
    create_field.add_argument("--filterable", action="store_true")

    args = parser.parse_args()
    with connect() as client:
        if args.command == "notify":
            client.administration.issue_global_notification(args.message)
        elif args.command == "create-field":
            client.administration.create_metadata_field(args.name, args.group, args.type, args.filterable)

        print("Administration operation completed")

if __name__ == "__main__":
    main()
