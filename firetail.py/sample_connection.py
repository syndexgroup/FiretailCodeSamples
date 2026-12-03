# Copyright (c) 2026 SYNDEX. All rights reserved.
#
# SPDX-License-Identifier: MIT

from firetail import FiretailClient
from firetail.exception import NeedsTotpError

# set these
SERVER = "https://your-firetail-server.example"
USERNAME = "your-username"
PASSWORD = "your-password"
TOKEN = ""

def connect():
    client = FiretailClient()

    if TOKEN:
        if not client.log_in_with_token(SERVER, TOKEN):
            raise RuntimeError("The token was rejected by the server!")
        return client

    try:
        client.log_in(SERVER, USERNAME, PASSWORD)
    except NeedsTotpError:
        client.complete_totp_challenge(input("TOTP code: ").strip())

    return client
