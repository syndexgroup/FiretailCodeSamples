/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

package samples {
    import com.syndex.mam.sdk.AssetManager;
    import com.syndex.mam.sdk.models.Asset;
    import com.syndex.mam.sdk.models.Attachment;

    import flash.filesystem.File;
    import flash.filesystem.FileMode;
    import flash.filesystem.FileStream;
    import flash.utils.ByteArray;

    public class AssetSample {
        public static function searchAndInspect(query:String, thumbnailPath:String, onSuccess:Function, onError:Function):void {
            AssetManager.searchQuery(query, function(assets:Array):void {
                for each (var asset:Asset in assets) {
                    trace(asset.materialId + "  " + asset.name);
                }

                if (assets.length == 0) {
                    onSuccess(null);
                    return;
                }

                var first:Asset = assets[0] as Asset;
                AssetManager.getAttachments(first, function(attachments:Array):void {
                    for each (var attachment:Attachment in attachments) {
                        trace("Attachment: " + attachment.name + " (" + attachment.size + " bytes)");
                    }

                    if (thumbnailPath == null) {
                        onSuccess(first);
                        return;
                    }

                    AssetManager.getThumbnail(first, function(bytes:ByteArray):void {
                        var stream:FileStream = new FileStream();
                        stream.open(new File(thumbnailPath), FileMode.WRITE);
                        stream.writeBytes(bytes);
                        stream.close();
                        
                        onSuccess(first);
                    }, onError);
                }, onError);
            }, onError);
        }

        public static function download(asset:Asset, outputPath:String, onSuccess:Function, onError:Function):void {
            AssetManager.download(asset, outputPath, onSuccess, onError, function(percent:Number):void {
                trace("Download: " + percent.toFixed(1) + "%");
            });
        }

        public static function uploadAttachment(asset:Asset, path:String, onSuccess:Function, onError:Function):void {
            AssetManager.uploadAttachment(asset, path, onSuccess, onError);
        }

        public static function createShare(asset:Asset, onSuccess:Function, onError:Function):void {
            AssetManager.createShare(asset, onSuccess, onError, false);
        }
    }
}
