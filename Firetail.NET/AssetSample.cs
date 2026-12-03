/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

using System;
using System.Collections.Generic;
using Firetail.NET;
using Firetail.NET.Models;

namespace Firetail.Samples {
    public static class AssetSample {
        public static void Run(string query, string downloadPath = null, string attachmentPath = null, bool createShare = false) {
            SampleConnection.Connect();
            List<Asset> assets = AssetManager.Search(query);

            foreach (Asset asset in assets) {
                Console.WriteLine("{0}  {1}", asset.MaterialId, asset.Name);
            }

            if (assets.Count == 0) {
                return;
            }

            Asset first = assets[0];
            Progress<double> progress = new Progress<double>(value => Console.Write("\rProgress: {0,5:F1}%", value));

            if (!String.IsNullOrWhiteSpace(downloadPath)) {
                first.Download(downloadPath, progress);
                Console.WriteLine();
            }

            if (!String.IsNullOrWhiteSpace(attachmentPath)) {
                Attachment attachment = first.UploadAttachment(attachmentPath);
                Console.WriteLine("Uploaded attachment: {0}", attachment.Name);
            }

            foreach (Attachment attachment in first.GetAttachments()) {
                Console.WriteLine("Attachment: {0} ({1} bytes)", attachment.Name, attachment.Size);
            }

            if (createShare) {
                Console.WriteLine("Share URL: {0}", first.Share());
            }
        }
    }
}
