/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

#include "FiretailSamples/Samples.h"

#include <fstream>
#include <iostream>

namespace FiretailSamples {
    void RunAssets(const std::string& query, const std::filesystem::path& downloadPath, const std::filesystem::path& thumbnailPath, const std::filesystem::path& attachmentPath, bool createShare) {
        using namespace Syndex::Firetail::SDK;

        Connect();
        auto assets = AssetManager::Search(query);
        for (const auto& asset : assets) {
            std::cout << asset.MaterialId << "  " << asset.Name << '\n';
        }

        if (assets.empty()) {
            return;
        }

        Asset& asset = assets.front();
        const auto progress = [](double value) {
            std::cout << "\rProgress: " << value << '%' << std::flush;
        };

        if (!downloadPath.empty()) {
            AssetManager::Download(asset, downloadPath.string(), progress);
            std::cout << '\n';
        }
        
        if (!thumbnailPath.empty()) {
            const ByteArray thumbnail = AssetManager::GetThumbnail(asset);
            std::ofstream output(thumbnailPath, std::ios::binary);
            output.write(reinterpret_cast<const char*>(thumbnail.data()), static_cast<std::streamsize>(thumbnail.size()));
        }
        
        if (!attachmentPath.empty()) {
            const Attachment attachment = AssetManager::UploadAttachment(asset, attachmentPath.string());
            std::cout << "Uploaded attachment: " << attachment.Name << '\n';
        }

        for (const auto& attachment : AssetManager::GetAttachments(asset)) {
            std::cout << "Attachment: " << attachment.Name << " (" << attachment.Size << " bytes)\n";
        }

        if (createShare) {
            std::cout << "Share URL: " << AssetManager::CreateShare(asset) << '\n';
        }
    }
}
