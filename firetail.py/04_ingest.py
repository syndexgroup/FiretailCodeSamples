# Copyright (c) 2026 SYNDEX. All rights reserved.
#
# SPDX-License-Identifier: MIT

import argparse
import mimetypes
from pathlib import Path

from firetail.enum import AssetStatus, FormatType
from firetail.model import DesktopIngestRequest, IngestData

from sample_connection import connect

def progress(percent):
    print("\rIngest: {:5.1f}%".format(percent), end="", flush=True)

def status(message):
    print("\n{}".format(message))

def main():
    parser = argparse.ArgumentParser(description="Ingest a file through Desktop or directly.")
    parser.add_argument("mode", choices=("desktop", "direct"))
    parser.add_argument("file", type=Path)
    parser.add_argument("folder")
    parser.add_argument("library")
    parser.add_argument("content_type")
    parser.add_argument("storage_location", type=int)
    args = parser.parse_args()

    with connect() as client:
        folder = client.data.get_folder_by_path(args.folder)
        library = client.data.get_content_library_by_name(args.library)
        content_type = client.data.get_content_type_by_name(args.content_type)
        
        if folder is None or library is None or content_type is None:
            raise RuntimeError("The requested folder, library, or content type does not exist.")

        if args.mode == "desktop":
            request = DesktopIngestRequest(
                file_path=str(args.file),
                content_type=content_type,
                format=FormatType.UNKNOWN,
                media_status=AssetStatus.ONLINE_ACTIVE,
                library=library,
                storage_location=args.storage_location,
                folder=folder,
                name=args.file.stem,
                tags=[
                    "sample",
                    "sdk"
                ],
            )

            client.desktop.ingest(request, progress=progress, status=status)
        else:
            asset = IngestData(name=args.file.stem, tags=["sdk-sample"])
            asset.file.file_name = args.file.name
            asset.config.asset_type = AssetStatus.ONLINE_ACTIVE
            asset.config.format = FormatType.UNKNOWN
            asset.config.content_type = content_type.id
            asset.config.library = library.id
            asset.config.folder = folder.id
            asset.config.storage_location = args.storage_location
            asset.data.mime_type = mimetypes.guess_type(args.file.name)[0] or "application/octet-stream"
            asset.access.download = True

            client.assets.ingest(asset, str(args.file), progress=progress)

        print("\nIngest complete")

if __name__ == "__main__":
    main()
