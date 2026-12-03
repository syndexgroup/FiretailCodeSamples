/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

#pragma once

#include "FiretailSDK/Firetail.h"

#include <filesystem>
#include <string>

namespace FiretailSamples {
    Syndex::Firetail::SDK::ServerConnector& Connect();
    
    void RunAuthentication();

    void RunAssets(
        const std::string& query, 
        const std::filesystem::path& downloadPath = {}, 
        const std::filesystem::path& thumbnailPath = {}, 
        const std::filesystem::path& attachmentPath = {}, 
        bool createShare = false
    );

    void RunCatalogue(
        const std::string& folderPath, 
        const std::string& materialId = {}
    );

    bool IngestThroughDesktop(
        const std::filesystem::path& file, 
        const std::string& folderPath, 
        const std::string& libraryName, 
        const std::string& contentTypeName, 
        int storageLocation
    );

    bool IngestDirect(
        const std::filesystem::path& file, 
        const std::string& folderPath, 
        const std::string& libraryName, 
        const std::string& contentTypeName, 
        int storageLocation, 
        const std::string& mimeType
    );

    bool IssueNotification(const std::string& message);

    bool CreateMetadataField(
        const std::string& name, 
        const std::string& group, 
        const std::string& type, 
        bool filterable
    );
}
