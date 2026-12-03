/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

#include "FiretailSamples/Samples.h"

#include <iostream>

using namespace Syndex::Firetail::SDK;

namespace FiretailSamples {
    void RunAuthentication() {
        ServerConnector& connector = Connect();
        const auto user = connector.GetUser();
        
        std::cout << "Connected to " << connector.GetServer() << " as " << user.Username << '\n';
        std::cout << "Heartbeat: " << std::boolalpha << connector.Heartbeat() << '\n';

        for (const auto permission : Permissions::GetMyPermissions()) {
            std::cout << "Permission: " << static_cast<int>(permission) << '\n';
        }

        connector.LogOut();
    }
}
