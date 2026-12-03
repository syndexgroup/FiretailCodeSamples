/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

using System;
using Firetail.NET;
using Firetail.NET.Exceptions;

namespace Firetail.Samples {
    public static class SampleConnection {
        // set these
        private const string Server = "https://your-firetail-server.example";
        private const string Username = "your-username";
        private const string Password = "your-password";
        private const string Token = "";

        public static ServerConnector Connect() {
            ServerConnector.Initialize();
            ServerConnector connector = ServerConnector.Instance;

            if (!String.IsNullOrWhiteSpace(Token)) {
                if (!connector.LogInWithToken(Server, Token)) {
                    throw new InvalidOperationException("The token was rejected by the server!");
                }

                return connector;
            }

            try {
                connector.LogIn(Server, Username, Password);
            }
            catch (NeedsTotpException) {
                Console.Write("TOTP code: ");
                connector.CompleteTotpChallenge(Console.ReadLine());
            }

            return connector;
        }
    }
}
