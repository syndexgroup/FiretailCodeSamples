/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

package com.syndex.firetail.samples;

import com.syndex.mam.sdk.Administration;

public final class AdministrationSample {
    public static boolean issueNotification(String message) {
        if (message == null || message.trim().isEmpty()) {
            throw new IllegalArgumentException("A message is required.");
        }

        SampleConnection.connect();
        return Administration.issueGlobalNotification(message);
    }

    public static boolean createMetadataField(String name, String group, String type, boolean filterable) {
        SampleConnection.connect();
        return Administration.createMetadataField(name, group, type, filterable);
    }
}
