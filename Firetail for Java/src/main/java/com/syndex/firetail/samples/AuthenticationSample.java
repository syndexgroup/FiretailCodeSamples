/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

package com.syndex.firetail.samples;

import com.syndex.mam.sdk.Permissions;
import com.syndex.mam.sdk.ServerConnector;
import com.syndex.mam.sdk.models.users.User;

public final class AuthenticationSample {
    public static void run() {
        ServerConnector connector = SampleConnection.connect();
        User user = connector.getUser();

        System.out.println("Connected to " + connector.getServer() + " as " + user.username);
        System.out.println("Heartbeat: " + connector.heartbeat());
        System.out.println("Permissions: " + Permissions.getMyPermissions());

        connector.logOut();
    }
}
