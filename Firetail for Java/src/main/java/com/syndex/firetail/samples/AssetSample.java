/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

package com.syndex.firetail.samples;

import com.syndex.mam.sdk.AssetManager;
import com.syndex.mam.sdk.models.Asset;
import com.syndex.mam.sdk.models.Attachment;

import java.nio.file.Path;
import java.util.List;
import javax.imageio.ImageIO;

public final class AssetSample {
    public static void run(String query, Path downloadPath, Path thumbnailPath, Path attachmentPath, boolean createShare) throws Exception {
        SampleConnection.connect();
        List<Asset> assets = AssetManager.search(query);

        for (Asset asset : assets) {
            System.out.println(asset.materialId + "  " + asset.name);
        }

        if (assets.isEmpty()) {
            return;
        }

        Asset first = assets.get(0);
        if (downloadPath != null) {
            AssetManager.download(first, downloadPath.toString(), value -> System.out.printf("\rProgress: %5.1f%%", value));
            System.out.println();
        }

        if (thumbnailPath != null) {
            ImageIO.write(AssetManager.getThumbnail(first), "png", thumbnailPath.toFile());
        }
        
        if (attachmentPath != null) {
            Attachment attachment = AssetManager.uploadAttachment(first, attachmentPath.toString());
            System.out.println("Uploaded attachment: " + attachment.name);
        }

        for (Attachment attachment : AssetManager.getAttachments(first)) {
            System.out.println("Attachment: " + attachment.name + " (" + attachment.size + " bytes)");
        }

        if (createShare) {
            System.out.println("Share URL: " + AssetManager.createShare(first));
        }
    }
}
