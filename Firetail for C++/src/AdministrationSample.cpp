/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

#include "FiretailSamples/Samples.h"

#include <stdexcept>

namespace FiretailSamples {
    bool IssueNotification(const std::string& message) {
        if (message.empty()) {
            throw std::invalid_argument("A notification message is required.");
        }

        Connect();
        return Syndex::Firetail::SDK::Administration::IssueGlobalNotification(message);
    }

    bool CreateMetadataField(const std::string& name, const std::string& group, const std::string& type, bool filterable) {
        Connect();
        return Syndex::Firetail::SDK::Administration::CreateMetadataField(name, group, type, filterable);
    }
}
