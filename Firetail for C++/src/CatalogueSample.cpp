/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

#include "FiretailSamples/Samples.h"

#include <iostream>
#include <stdexcept>
#include <vector>

using namespace Syndex::Firetail::SDK;

namespace FiretailSamples {
    void RunCatalogue(const std::string& folderPath, const std::string& materialId) {
        Connect();
        for (const auto& library : DataService::GetContentLibraries()) {
            std::cout << "Library " << library.Id << ": " << library.Name << std::endl;
        }

        const auto folder = DataService::GetFolderByPath(folderPath);
        if (!folder) {
            throw std::runtime_error("Folder not found: " + folderPath);
        }

        for (const auto& asset : DataService::GetFolderListing(*folder)) {
            std::cout << asset.MaterialId << "  " << asset.Name << std::endl;
        }

        if (!materialId.empty()) {
            const Asset asset = AssetManager::Get(materialId);
            const Collection collection = CollectionManager::CreatePersonal("SDK sample collection", "Created by the Firetail C++ catalogue sample.");
            
            CollectionManager::UpdateMemberships(asset, std::vector<int>{collection.Id}, std::nullopt, std::nullopt);
            
            const auto ticket = Cart::Add(asset.MaterialId);
            std::cout << "Created collection " << collection.Id << " and cart ticket " << ticket.Data.Id << std::endl;
        }
    }
}
