/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

using System;
using Firetail.NET;
using Syndex.Firetail.Shared.Models.Users;

namespace Firetail.Samples {
    public static class AuthenticationSample {
        public static void Run() {
            ServerConnector connector = SampleConnection.Connect();
            User user = connector.GetUser();

            Console.WriteLine("Connected to {0} as {1}", connector.GetServer(), user.Username);
            Console.WriteLine("Heartbeat: {0}", connector.Heartbeat());
            Console.WriteLine("Permissions: {0}", String.Join(", ", Permissions.GetMyPermissions()));

            connector.LogOut();
        }
    }
}
