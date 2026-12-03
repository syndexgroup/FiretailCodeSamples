/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

package com.syndex.firetail.samples;

import com.syndex.mam.desktop.enums.EFormatType;
import com.syndex.mam.sdk.AssetManager;
import com.syndex.mam.sdk.DataService;
import com.syndex.mam.sdk.DesktopCommunicator;
import com.syndex.mam.sdk.enums.EAssetStatus;
import com.syndex.mam.sdk.models.AssetData;
import com.syndex.mam.sdk.models.ContentType;
import com.syndex.mam.sdk.models.DesktopIngestRequest;
import com.syndex.mam.sdk.models.Folder;
import com.syndex.mam.sdk.models.Library;

import java.nio.file.Path;
import java.util.Collections;

public final class IngestSample {
    public static boolean throughDesktop(Path file, String folderPath, String libraryName, String contentTypeName, int storageLocation) {
        SampleConnection.connect();

        Folder folder = requiredFolder(folderPath);
        Library library = requiredLibrary(libraryName);
        ContentType contentType = requiredContentType(contentTypeName);

        DesktopIngestRequest request = new DesktopIngestRequest(file.toString(), contentType, EAssetStatus.OnlineActive, library, storageLocation, folder);
        request.name = file.getFileName().toString();
        request.canDownload = true;
        request.tags = Collections.singletonList("sdk-sample");

        return DesktopCommunicator.ingest(request, value -> System.out.printf("\rIngest: %5.1f%%", value), System.out::println);
    }

    public static boolean direct(Path file, String folderPath, String libraryName, String contentTypeName, int storageLocation, String mimeType) {
        SampleConnection.connect();

        Folder folder = requiredFolder(folderPath);
        Library library = requiredLibrary(libraryName);
        ContentType contentType = requiredContentType(contentTypeName);

        AssetData asset = new AssetData();
        asset.name = file.getFileName().toString();
        asset.tags = Collections.singletonList("sdk-sample");
        asset.file.file_name = file.getFileName().toString();
        asset.config.asset_type = EAssetStatus.OnlineActive;
        asset.config.format = EFormatType.Unknown;
        asset.config.content_type = contentType.id;
        asset.config.library = library.id;
        asset.config.folder = folder.id;
        asset.config.storage_location = storageLocation;
        asset.data.mime_type = mimeType;
        asset.access.download = true;

        return AssetManager.ingest(asset, file.toString(), null, null, value -> System.out.printf("\rIngest: %5.1f%%", value));
    }

    private static Folder requiredFolder(String path) {
        Folder folder = DataService.getFolderByPath(path);
        if (folder == null) {
            throw new IllegalArgumentException("Folder not found: " + path);
        }

        return folder;
    }

    private static Library requiredLibrary(String name) {
        Library library = DataService.getContentLibraryByName(name);
        if (library == null) {
            throw new IllegalArgumentException("Library not found: " + name);
        }

        return library;
    }

    private static ContentType requiredContentType(String name) {
        ContentType contentType = DataService.getContentTypeByName(name);
        if (contentType == null) {
            throw new IllegalArgumentException("Content type not found: " + name);
        }
        
        return contentType;
    }
}
