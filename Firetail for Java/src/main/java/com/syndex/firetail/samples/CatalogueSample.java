/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

package com.syndex.firetail.samples;

import com.syndex.mam.sdk.AssetManager;
import com.syndex.mam.sdk.Cart;
import com.syndex.mam.sdk.CollectionManager;
import com.syndex.mam.sdk.DataService;
import com.syndex.mam.sdk.models.Asset;
import com.syndex.mam.sdk.models.Collection;
import com.syndex.mam.sdk.models.Folder;
import com.syndex.mam.sdk.models.Library;
import com.syndex.mam.sdk.models.api.cart.CartTicketResponse;

import java.util.Collections;

public final class CatalogueSample {
    public static void run(String folderPath, String materialId) {
        SampleConnection.connect();

        for (Library library : DataService.getContentLibraries()) {
            System.out.println("Library " + library.id + ": " + library.name);
        }

        Folder folder = DataService.getFolderByPath(folderPath);
        if (folder == null) {
            throw new IllegalArgumentException("Folder not found: " + folderPath);
        }

        for (Asset asset : DataService.getFolderListing(folder)) {
            System.out.println(asset.materialId + "  " + asset.name);
        }

        if (materialId != null && !materialId.trim().isEmpty()) {
            Asset asset = AssetManager.get(materialId);
            Collection collection = CollectionManager.createPersonal("SDK sample collection", "Created by the Firetail Java samplepack.");
            CollectionManager.updateMemberships(asset, Collections.singletonList(collection.id), null, null);

            CartTicketResponse ticket = Cart.add(asset.materialId);
            System.out.println("Created collection " + collection.id + " and cart ticket " + ticket.data.id);
        }
    }
}
