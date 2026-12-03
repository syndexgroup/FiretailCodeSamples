/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

using System;
using System.Collections.Generic;
using Firetail.NET;
using Firetail.NET.Models;
using Syndex.Firetail.Shared.Models.API.Cart;

namespace Firetail.Samples {
    public static class CatalogueSample {
        public static void Run(string folderPath, string materialId = null) {
            SampleConnection.Connect();

            foreach (Library library in DataService.GetContentLibraries()) {
                Console.WriteLine("Library {0}: {1}", library.Id, library.Name);
            }

            Folder folder = DataService.GetFolderByPath(folderPath);
            if (folder == null) {
                throw new InvalidOperationException("Folder not found: " + folderPath);
            }

            foreach (Asset asset in folder.GetAssets()) {
                Console.WriteLine("{0}  {1}", asset.MaterialId, asset.Name);
            }

            if (!String.IsNullOrWhiteSpace(materialId)) {
                Asset asset = Asset.Get(materialId);
                Collection collection = CollectionManager.CreatePersonal("SDK sample collection", "Created by the Firetail.NET samplepack.");
                asset.UpdateCollectionMemberships(new List<int> { collection.Id });

                CartTicketResponse ticket = Cart.Add(asset.MaterialId);
                Console.WriteLine("Created collection {0} and cart ticket {1}", collection.Id, ticket.Data.Id);
            }
        }
    }
}
