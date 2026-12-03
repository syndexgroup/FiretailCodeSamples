/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

using System;
using Firetail.NET;

namespace Firetail.Samples {
    public static class AdministrationSample {
        public static void IssueNotification(string message) {
            if (String.IsNullOrWhiteSpace(message)) {
                throw new ArgumentException("A message is required.", nameof(message));
            }

            SampleConnection.Connect();
            Administration.IssueGlobalNotification(message);
        }

        public static void CreateMetadataField(string name, string group, string type, bool isFilterable) {
            SampleConnection.Connect();
            Administration.CreateMetadataField(name, group, type, isFilterable);
        }
    }
}
