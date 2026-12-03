# Copyright (c) 2026 SYNDEX. All rights reserved.
#
# SPDX-License-Identifier: MIT

from sample_connection import connect

def main():
    with connect() as client:
        user = client.get_user()
        
        print("Connected to {} as {}".format(client.server, user.username))
        print("Server version: {}".format(client.get_server_version()))
        print("Heartbeat: {}".format(client.heartbeat()))
        print("My permissions: {}".format(client.permissions.get_my_permissions()))

        client.log_out()
        print("Logged out")

if __name__ == "__main__":
    main()
