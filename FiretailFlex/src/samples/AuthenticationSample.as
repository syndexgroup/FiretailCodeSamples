/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

package samples {
    import com.syndex.mam.sdk.Permissions;
    import com.syndex.mam.sdk.ServerConnector;
    import com.syndex.mam.sdk.exceptions.NeedsTotpException;
    import com.syndex.mam.sdk.models.users.User;

    public class AuthenticationSample {
        // set these
        private static const SERVER:String = "https://your-firetail-server.example";
        private static const USERNAME:String = "your-username";
        private static const PASSWORD:String = "your-password";
        private static const TOKEN:String = "";

        public static function logIn(onReady:Function, onTotpRequired:Function, onError:Function):void {
            ServerConnector.initialize();
            ServerConnector.instance.logIn(SERVER, USERNAME, PASSWORD, function(success:Boolean):void {
                describeSession(onReady, onError);
            }, function(error:Error):void {
                if (error is NeedsTotpException) {
                    onTotpRequired();
                    return;
                }

                onError(error);
            });
        }

        public static function logInWithToken(onReady:Function, onError:Function):void {
            ServerConnector.initialize();
            ServerConnector.instance.logInWithToken(SERVER, TOKEN, function(success:Boolean):void {
                if (!success) {
                    onError(new Error("The authentication token was rejected."));
                    return;
                }

                describeSession(onReady, onError);
            }, onError);
        }

        public static function completeTotp(code:String, onReady:Function, onError:Function):void {
            ServerConnector.instance.completeTotpChallenge(code, function(success:Boolean):void {
                describeSession(onReady, onError);
            }, onError);
        }

        private static function describeSession(onReady:Function, onError:Function):void {
            ServerConnector.instance.getUser(function(user:User):void {
                trace("Connected to " + ServerConnector.instance.getServer() + " as " + user.username);
                
                Permissions.getMyPermissions(function(permissions:Array):void {
                    trace("Permissions: " + permissions.join(", "));
                    onReady(user);
                }, onError);
            }, onError);
        }
    }
}
