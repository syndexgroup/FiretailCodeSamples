/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

package com.syndex.firetail.samples;

import com.syndex.mam.sdk.ServerConnector;
import com.syndex.mam.sdk.exceptions.NeedsTotpException;

import java.util.Scanner;

public final class SampleConnection {
    // set these
    private static final String SERVER = "https://your-firetail-server.example";
    private static final String USERNAME = "your-username";
    private static final String PASSWORD = "your-password";
    private static final String TOKEN = "";

    public static ServerConnector connect() {
        ServerConnector.initialize();
        ServerConnector connector = ServerConnector.getInstance();

        if (!TOKEN.trim().isEmpty()) {
            if (!connector.logInWithToken(SERVER, TOKEN)) {
                throw new IllegalStateException("The token was rejected by the server!");
            }

            return connector;
        }

        try {
            connector.logIn(SERVER, USERNAME, PASSWORD);
        }
        catch (NeedsTotpException exception) {
            System.out.print("TOTP code: ");
            connector.completeTotpChallenge(new Scanner(System.in).nextLine().trim());
        }

        return connector;
    }
}
