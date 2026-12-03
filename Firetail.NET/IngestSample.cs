/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

using System;
using System.Collections.Generic;
using System.IO;
using Firetail.NET;
using Firetail.NET.Models;
using Syndex.Firetail.Shared.Enums;
using Syndex.Firetail.Shared.Models.IngestData;

namespace Firetail.Samples {
    public static class IngestSample {
        public static bool ThroughDesktop(string filePath, string folderPath, string libraryName, string contentTypeName, int storageLocation) {
            SampleConnection.Connect();

            Folder folder = requiredFolder(folderPath);
            Library library = requiredLibrary(libraryName);
            ContentType contentType = requiredContentType(contentTypeName);

            DesktopIngestRequest request = new DesktopIngestRequest(filePath, contentType, EAssetStatus.OnlineActive, library, storageLocation, folder) {
                Name = Path.GetFileNameWithoutExtension(filePath),
                CanDownload = true,
                Tags = new List<string> { 
                    "sample", 
                    "sdk" 
                }
            };

            return DesktopCommunicator.Ingest(request, new Progress<double>(value => Console.Write("\rIngest: {0,5:F1}%", value)), new Progress<string>(Console.WriteLine));
        }

        public static bool Direct(string filePath, string folderPath, string libraryName, string contentTypeName, int storageLocation, string mimeType) {
            SampleConnection.Connect();

            Folder folder = requiredFolder(folderPath);
            Library library = requiredLibrary(libraryName);
            ContentType contentType = requiredContentType(contentTypeName);

            Root asset = new Root {
                name = Path.GetFileNameWithoutExtension(filePath),
                tags = new List<string> { 
                    "sample", "sdk" 
                }
            };

            asset.file.file_name = Path.GetFileName(filePath);
            asset.config.asset_type = EAssetStatus.OnlineActive;
            asset.config.format = EFormatType.Unknown;
            asset.config.content_type = contentType.Id;
            asset.config.library = library.Id;
            asset.config.folder = folder.Id;
            asset.config.storage_location = storageLocation;
            asset.data.mime_type = mimeType;
            asset.access.download = true;

            return AssetManager.Ingest(asset, filePath, progress: new Progress<double>(value => Console.Write("\rIngest: {0,5:F1}%", value)));
        }

        private static Folder requiredFolder(string path) {
            Folder folder = DataService.GetFolderByPath(path);
            if (folder == null) {
                throw new InvalidOperationException("Folder not found: " + path);
            }

            return folder;
        }

        private static Library requiredLibrary(string name) {
            Library library = DataService.GetContentLibraryByName(name);
            if (library == null) {
                throw new InvalidOperationException("Library not found: " + name);
            }

            return library;
        }

        private static ContentType requiredContentType(string name) {
            ContentType contentType = DataService.GetContentTypeByName(name);
            if (contentType == null) {
                throw new InvalidOperationException("Content type not found: " + name);
            }

            return contentType;
        }
    }
}
