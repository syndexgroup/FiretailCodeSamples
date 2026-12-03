/*
 * Copyright (c) 2026 SYNDEX. All rights reserved.
 *
 * SPDX-License-Identifier: MIT
*/

package samples {
    import com.syndex.mam.sdk.AssetManager;
    import com.syndex.mam.sdk.DataService;
    import com.syndex.mam.sdk.DesktopCommunicator;
    import com.syndex.mam.sdk.enums.EAssetStatus;
    import com.syndex.mam.sdk.enums.EFormatType;
    import com.syndex.mam.sdk.models.AssetData;
    import com.syndex.mam.sdk.models.ContentType;
    import com.syndex.mam.sdk.models.DesktopIngestRequest;
    import com.syndex.mam.sdk.models.Folder;
    import com.syndex.mam.sdk.models.Library;

    import flash.filesystem.File;

    public class IngestSample {
        public static function throughDesktop(filePath:String, folderPath:String, libraryName:String, contentTypeName:String, storageLocation:int, onSuccess:Function, onError:Function):void {
            resolveDestination(folderPath, libraryName, contentTypeName, function(folder:Folder, library:Library, contentType:ContentType):void {
                var request:DesktopIngestRequest = new DesktopIngestRequest(filePath, contentType, EAssetStatus.OnlineActive, library, storageLocation, folder);
                request.name = new File(filePath).name;
                request.canDownload = true;
                request.tags = [
                    "sample", 
                    "sdk"
                ];
                
                DesktopCommunicator.ingest(request, onSuccess, onError, function(percent:Number):void {
                    trace("Ingest: " + percent.toFixed(1) + "%");
                }, function(message:String):void { 
                    trace(message); 
                });
            }, onError);
        }

        public static function direct(filePath:String, folderPath:String, libraryName:String, contentTypeName:String, storageLocation:int, mimeType:String, onSuccess:Function, onError:Function):void {
            resolveDestination(folderPath, libraryName, contentTypeName, function(folder:Folder, library:Library, contentType:ContentType):void {
                var file:File = new File(filePath);
                
                var asset:AssetData = new AssetData();
                asset.name = file.name;
                asset.tags = [
                    "sample", 
                    "sdk"
                ];
                asset.file.file_name = file.name;
                asset.config.asset_type = EAssetStatus.OnlineActive;
                asset.config.format = EFormatType.Unknown;
                asset.config.content_type = contentType.id;
                asset.config.library = library.id;
                asset.config.folder = folder.id;
                asset.config.storage_location = storageLocation;
                asset.data.mime_type = mimeType;
                asset.access.download = true;

                AssetManager.ingest(asset, filePath, onSuccess, onError, null, null, function(percent:Number):void { 
                    trace("Ingest: " + percent.toFixed(1) + "%"); 
                });
            }, onError);
        }

        private static function resolveDestination(folderPath:String, libraryName:String, contentTypeName:String, onSuccess:Function, onError:Function):void {
            DataService.getFolderByPath(folderPath, function(folder:Folder):void {
                DataService.getContentLibraryByName(libraryName, function(library:Library):void {
                    DataService.getContentTypeByName(contentTypeName, function(contentType:ContentType):void {
                        if (folder == null || library == null || contentType == null) {
                            onError(new Error("The requested folder, library or content type doesnt exist."));
                            return;
                        }

                        onSuccess(folder, library, contentType);
                    }, onError);
                }, onError);
            }, onError);
        }
    }
}
