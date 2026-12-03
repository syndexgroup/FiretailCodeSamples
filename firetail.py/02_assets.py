# Copyright (c) 2026 SYNDEX. All rights reserved.
#
# SPDX-License-Identifier: MIT

import argparse
from pathlib import Path

from sample_connection import connect

def print_progress(percent):
    print("\rProgress: {:5.1f}%".format(percent), end="", flush=True)

def main():
    parser = argparse.ArgumentParser(description="Search and work with Firetail assets.")
    parser.add_argument("query")
    parser.add_argument("--download", type=Path, help="Download the first result to this path.")
    parser.add_argument("--proxy", type=Path, help="Download the first result's proxy to this path.")
    parser.add_argument("--thumbnail", type=Path, help="Save the first result's thumbnail to this path.")
    parser.add_argument("--attachment", type=Path, help="Upload this file as an attachment.")
    parser.add_argument("--share", action="store_true", help="Create a share link.")
    args = parser.parse_args()

    with connect() as client:
        assets = client.assets.search(query=args.query)
        for asset in assets:
            print("{}  {}".format(asset.material_id, asset.name))

        if not assets:
            return

        asset = assets[0]
        if args.download:
            client.assets.download(asset, str(args.download), print_progress)
            print()
        
        if args.proxy:
            client.assets.download_proxy(asset, str(args.proxy), print_progress)
            print()
        
        if args.thumbnail:
            args.thumbnail.write_bytes(client.assets.get_thumbnail(asset))
        
        if args.attachment:
            attachment = client.assets.upload_attachment(asset, str(args.attachment))
            print("Uploaded attachment: {}".format(attachment.name))
        
        if args.share:
            print("Share URL: {}".format(client.assets.create_share(asset)))

        for attachment in client.assets.get_attachments(asset):
            print("Attachment: {} ({} bytes)".format(attachment.name, attachment.size))

if __name__ == "__main__":
    main()
