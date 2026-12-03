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
        // put your creds here
        const std::string Server = "https://your-firetail-server.example";
        const std::string Username = "your-username";
        const std::string Password = "your-password";
        const std::string Token;
    }

    Syndex::Firetail::SDK::ServerConnector& Connect() {
        ServerConnector::Initialize();
        ServerConnector& connector = ServerConnector::Instance();

        if (!Token.empty()) {
            if (!connector.LogInWithToken(Server, Token)) {
                throw std::runtime_error("The token was rejected by the server!");
            }

            return connector;
        }

        try {
            connector.LogIn(Server, Username, Password);
        }
        catch (const SdkException& exception) {
            if (exception.GetErrorCode() != ErrorCode::NeedsTotp) {
                throw;
            }

            std::string code;
            std::cout << "TOTP code: ";
            std::getline(std::cin, code);

            connector.CompleteTotpChallenge(code);
        }

        return connector;
    }
}
