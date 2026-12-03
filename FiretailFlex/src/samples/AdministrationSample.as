/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

package samples {
    import com.syndex.mam.sdk.Administration;
    import com.syndex.mam.sdk.utils.SdkRequest;

    public class AdministrationSample {
        public static function issueNotification(message:String, onSuccess:Function, onError:Function):SdkRequest {
            if (message == null || message.replace(/^\s+|\s+$/g, "").length == 0) {
                throw new ArgumentError("A message is required.");
            }

            return Administration.issueGlobalNotification(message, onSuccess, onError);
        }

        public static function createMetadataField(name:String, group:String, type:String, filterable:Boolean, onSuccess:Function, onError:Function):SdkRequest {
            return Administration.createMetadataField(name, group, type, onSuccess, onError, filterable);
        }
    }
}
