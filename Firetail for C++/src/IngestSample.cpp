/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

#include "FiretailSamples/Samples.h"

#include <iostream>
#include <stdexcept>

using namespace Syndex::Firetail::SDK;

namespace FiretailSamples {
    namespace {
        Syndex::Firetail::SDK::Folder RequiredFolder(const std::string& path) {
            const auto folder = Syndex::Firetail::SDK::DataService::GetFolderByPath(path);
            if (!folder) {
                throw std::runtime_error("Folder not found: " + path);
            }

            return *folder;
        }

        Syndex::Firetail::SDK::Library RequiredLibrary(const std::string& name) {
            const auto library = Syndex::Firetail::SDK::DataService::GetContentLibraryByName(name);
            if (!library) {
                throw std::runtime_error("Library not found: " + name);
            }

            return *library;
        }

        Syndex::Firetail::SDK::ContentType RequiredContentType(const std::string& name) {
            const auto contentType = Syndex::Firetail::SDK::DataService::GetContentTypeByName(name);
            if (!contentType) {
                throw std::runtime_error("Content type not found: " + name);
            }

            return *contentType;
        }
    }

    bool IngestThroughDesktop(const std::filesystem::path& file, const std::string& folderPath, const std::string& libraryName, const std::string& contentTypeName, int storageLocation) {
        Connect();

        DesktopIngestRequest request(file.string(), RequiredContentType(contentTypeName), EAssetStatus::OnlineActive, RequiredLibrary(libraryName), storageLocation, RequiredFolder(folderPath));
        request.Name = file.stem().string();
        request.CanDownload = true;
        request.Tags = {"sdk-sample"};

        return DesktopCommunicator::Ingest(request, [](double value) { 
            std::cout << "\rIngest: " << value << '%' << std::flush; 
        }, [](const std::string& message) { 
            std::cout << '\n' << message << '\n'; 
        });
    }

    bool IngestDirect(const std::filesystem::path& file, const std::string& folderPath, const std::string& libraryName, const std::string& contentTypeName, int storageLocation, const std::string& mimeType) {
        Connect();

        const Folder folder = RequiredFolder(folderPath);
        const Library library = RequiredLibrary(libraryName);
        const ContentType contentType = RequiredContentType(contentTypeName);
        
        AssetData asset;
        asset.name = file.stem().string();
        asset.tags = {"sdk-sample"};
        asset.file.file_name = file.filename().string();
        asset.config.asset_type = EAssetStatus::OnlineActive;
        asset.config.format = EFormatType::Unknown;
        asset.config.content_type = contentType.Id;
        asset.config.library = library.Id;
        asset.config.folder = folder.Id;
        asset.config.storage_location = storageLocation;
        asset.data.mime_type = mimeType;
        asset.access.download = true;

        return AssetManager::Ingest(asset, file.string(), {}, {}, [](double value) { 
            std::cout << "\rIngest: " << value << '%' << std::flush; 
        });
    }
}
