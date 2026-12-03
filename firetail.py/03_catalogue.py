# Copyright (c) 2026 SYNDEX. All rights reserved.
#
# SPDX-License-Identifier: MIT

import argparse

from sample_connection import connect

def main():
    parser = argparse.ArgumentParser(description="Browse catalogue data and organize an asset.")
    parser.add_argument("folder", help="Firetail folder path to list.")
    parser.add_argument("--asset", help="Material ID to add to a new personal collection and the cart.")
    parser.add_argument("--collection", default="SDK sample collection")
    args = parser.parse_args()

    with connect() as client:
        print("Libraries:")
        for library in client.data.get_content_libraries():
            print("  {}: {}".format(library.id, library.name))

        folder = client.data.get_folder_by_path(args.folder)
        if folder is None:
            raise RuntimeError("Folder not found: {}".format(args.folder))

        print("Assets in {}:".format(folder.path))
        for asset in client.data.get_folder_listing(folder):
            print("  {}  {}".format(asset.material_id, asset.name))

        if args.asset:
            asset = client.assets.get(args.asset)
            collection = client.collections.create_personal(args.collection, "Created by the firetail.py samplepack.")
            
            client.collections.update_memberships(asset, personal_ids=[collection.id])
            ticket = client.cart.add(asset.material_id)

            print("Created collection {} and cart ticket {}".format(collection.id, ticket.data.id))

if __name__ == "__main__":
    main()
