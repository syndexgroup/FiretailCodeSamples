/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

package samples {
    import com.syndex.mam.sdk.AssetManager;
    import com.syndex.mam.sdk.Cart;
    import com.syndex.mam.sdk.CollectionManager;
    import com.syndex.mam.sdk.DataService;
    import com.syndex.mam.sdk.models.Asset;
    import com.syndex.mam.sdk.models.Collection;
    import com.syndex.mam.sdk.models.Folder;
    import com.syndex.mam.sdk.models.Library;

    public class CatalogueSample {
        public static function browse(folderPath:String, onSuccess:Function, onError:Function):void {
            DataService.getContentLibraries(function(libraries:Array):void {
                for each (var library:Library in libraries) {
                    trace("Library " + library.id + ": " + library.name);
                }

                DataService.getFolderByPath(folderPath, function(folder:Folder):void {
                    if (folder == null) {
                        onError(new Error("Folder not found: " + folderPath));
                        return;
                    }

                    DataService.getFolderListing(folder, function(assets:Array):void {
                        for each (var asset:Asset in assets) {
                            trace(asset.materialId + "  " + asset.name);
                        }

                        onSuccess(assets);
                    }, onError);
                }, onError);
            }, onError);
        }

        public static function organize(materialId:String, onSuccess:Function, onError:Function):void {
            AssetManager.get(materialId, function(asset:Asset):void {
                CollectionManager.createPersonal("SDK sample collection", function(collection:Collection):void {
                    CollectionManager.updateMemberships(asset, function(updated:int):void {
                        Cart.add(asset.materialId, function(ticket:Object):void {
                            trace("Created collection " + collection.id + " and a cart ticket");
                            onSuccess(ticket);
                        }, onError);
                    }, onError, [collection.id]);
                }, onError, "Created by the FiretailFlex samplepack.");
            }, onError);
        }
    }
}
