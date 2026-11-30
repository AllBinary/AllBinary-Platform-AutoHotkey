; Generated Code Do Not Modify
; package views.admin.inventory

class InventoryUploadMediaUtil extends JObject {
    f_logUtil := JNull
    f_mediaUtil := JNull
    f_LARGEWIDTH := 0
    f_LARGEHEIGHT := 0
    f_MEDIUMWIDTH := 0
    f_MEDIUMHEIGHT := 0
    f_SMALLWIDTH := 0
    f_SMALLHEIGHT := 0
    f_SMALL := JNull
    f_MEDIUM := JNull
    f_LARGE := JNull
    f_storeFrontInterface := JNull
    f_itemInterface := JNull

    initFields_InventoryUploadMediaUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_mediaUtil := MediaUtil.getInstance_0()
        this.f_LARGEWIDTH := 1024
        this.f_LARGEHEIGHT := 1024
        this.f_MEDIUMWIDTH := 256
        this.f_MEDIUMHEIGHT := 256
        this.f_SMALLWIDTH := 128
        this.f_SMALLHEIGHT := 128
        this.f_SMALL := "Small"
        this.f_MEDIUM := "Medium"
        this.f_LARGE := "Large"
    }
    jinit_InventoryUploadMediaUtil_2(l_storeFrontInterface, l_itemInterface) {
        this.jinit_JObject_0()
        this.initFields_InventoryUploadMediaUtil()
        this.f_storeFrontInterface := l_storeFrontInterface
        this.f_itemInterface := l_itemInterface
        return this
    }
    saveFiles_3(l_byteArray, l_fileName, l_mediaData) {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            this.f_logUtil.putF_3(("Start FileName: " . l_fileName), this, "saveFiles()")
        }
        if (StringValidationUtil.getInstance_0().isEmpty_1(l_fileName)) {
            throw JR.throwable(Exception().jinit_Exception_1("Image File Name Was Null"))
        }
        l_fileUtil := FileUtil.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(URLGLOBALS.getWebappPath_0())
        l_stringBuffer.append_1(this.f_storeFrontInterface.getCurrentHostNamePath_0())
        l_stringBuffer.append_1(this.f_itemInterface.getCategory_0())
        l_fullPath := l_stringBuffer.toString_0()
        l_imageDirectoryFile := AbFile.createAbFile_1(l_fullPath)
        if ((!l_imageDirectoryFile.isDirectory_0())) {
            throw JR.throwable(Exception().jinit_Exception_1("Unable to save file to non existant directory"))
        }
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(l_fullPath)
        l_stringBuffer.append_1(l_fileName)
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_EXTENSION_SEP)
        l_stringBuffer.append_1(l_mediaData.getName_0())
        l_originalImageFile := AbFile.createAbFile_1(l_stringBuffer.toString_0())
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            this.f_logUtil.putF_3(("Saving Original Image: " . JR.str(l_originalImageFile)), this, "saveFiles()")
        }
        l_originalImageFile.createNewFile_0()
        l_fileUtil.write_2(ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_byteArray), l_originalImageFile)
        l_uploadMedia := UploadMediaSingleton.getInstance_0()
        l_isMediaSupported := (l_uploadMedia.isWriterSupported_1(l_mediaData.getName_0()) || l_uploadMedia.isReaderSupported_1(l_mediaData.getName_0()))
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1("Is Image Type: ")
            l_stringBuffer.append_1(l_mediaData.getName_0())
            l_stringBuffer.append_1(" supported: ")
            l_stringBuffer.appendboolean_1(l_isMediaSupported)
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "saveFiles()")
        }
        l_defaultMediaData := MediaData.getDefault_0()
        this.setFileNames_1(l_fileName)
        if (l_isMediaSupported) {
            l_isMediaResizable := l_uploadMedia.isWriterMedia_2(l_mediaData.getName_0(), MediaTypeData.getInstance_0().f_RESIZABLE_MEDIA)
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
                l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                l_stringBuffer.append_1("Is ")
                l_stringBuffer.append_1(l_mediaData.toString_0())
                l_stringBuffer.append_1(" Image Resize Supported:")
                l_stringBuffer.appendboolean_1(l_uploadMedia.isSupported_1(l_mediaData.getName_0()))
                l_stringBuffer.append_1(" WriterMedia: ")
                l_stringBuffer.appendboolean_1(l_isMediaResizable)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "saveFiles()")
            }
            if (l_isMediaResizable) {
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
                    this.f_logUtil.putF_3(("Saving Small Image: " . this.f_itemInterface.getSmallImage_0()), this, "saveFiles()")
                }
                this.f_mediaUtil.saveImageFile_6(l_originalImageFile, this.f_itemInterface.getSmallImage_0(), l_fullPath, l_mediaData, this.f_SMALLWIDTH, this.f_SMALLHEIGHT)
                this.f_mediaUtil.saveImageFile_6(l_originalImageFile, this.f_itemInterface.getMediumImage_0(), l_fullPath, l_mediaData, this.f_MEDIUMWIDTH, this.f_MEDIUMHEIGHT)
                this.f_mediaUtil.saveImageFile_6(l_originalImageFile, this.f_itemInterface.getLargeImage_0(), l_fullPath, l_mediaData, this.f_LARGEWIDTH, this.f_LARGEHEIGHT)
            } else {
                l_isConvertable := l_mediaData.isConvertableTo_1(l_defaultMediaData)
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
                    l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
                    l_stringBuffer.append_1("Converting: ")
                    l_stringBuffer.append_1(l_defaultMediaData.getName_0())
                    l_stringBuffer.append_1(" into ")
                    l_stringBuffer.append_1(l_mediaData.getName_0())
                    l_stringBuffer.append_1(" if Convertable is it: ")
                    l_stringBuffer.appendboolean_1(l_isConvertable)
                    this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "saveFiles()")
                }
                if (l_isConvertable) {
                    if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
                        this.f_logUtil.putF_3(("Saving Small Image: " . this.f_itemInterface.getSmallImage_0()), this, "saveFiles()")
                    }
                    this.f_mediaUtil.saveImageFile_6(l_originalImageFile, this.f_itemInterface.getSmallImage_0(), l_fullPath, l_defaultMediaData, this.f_SMALLWIDTH, this.f_SMALLHEIGHT)
                    this.f_mediaUtil.saveImageFile_6(l_originalImageFile, this.f_itemInterface.getMediumImage_0(), l_fullPath, l_defaultMediaData, this.f_MEDIUMWIDTH, this.f_MEDIUMHEIGHT)
                    this.f_mediaUtil.saveImageFile_6(l_originalImageFile, this.f_itemInterface.getLargeImage_0(), l_fullPath, l_defaultMediaData, this.f_LARGEWIDTH, this.f_LARGEHEIGHT)
                } else {
                    l_smallImageFile := AbFile.createAbFile_1(this.f_itemInterface.getSmallImage_0())
                    l_smallImageFile.createNewFile_0()
                    l_fileUtil.write_2(ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_byteArray), l_smallImageFile)
                    l_mediumImageFile := AbFile.createAbFile_1(this.f_itemInterface.getMediumImage_0())
                    l_smallImageFile.createNewFile_0()
                    l_fileUtil.write_2(ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_byteArray), l_mediumImageFile)
                    l_largeImageFile := AbFile.createAbFile_1(this.f_itemInterface.getSmallImage_0())
                    l_largeImageFile.createNewFile_0()
                    l_fileUtil.write_2(ByteArrayInputStream().jinit_ByteArrayInputStream_1(l_byteArray), l_largeImageFile)
                }
            }
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.putF_3(l_commonStrings.f_END, this, "saveFiles()")
        }
        return this.f_itemInterface
    }
    setFileNames_1(l_fileName) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_itemInterface.getId_0())
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_EXTENSION_SEP)
        l_stringBuffer.append_1(MediaData.getDefault_0().getName_0())
        l_END := l_stringBuffer.toString_0()
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(l_fileName)
        l_stringBuffer.append_1(this.f_SMALL)
        l_stringBuffer.append_1(l_END)
        l_newImageFileName := l_stringBuffer.toString_0()
        this.f_itemInterface.setSmallImage_1(l_newImageFileName)
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(l_fileName)
        l_stringBuffer.append_1(this.f_MEDIUM)
        l_stringBuffer.append_1(l_END)
        l_newImageFileName := l_stringBuffer.toString_0()
        this.f_itemInterface.setMediumImage_1(l_newImageFileName)
        l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
        l_stringBuffer.append_1(l_fileName)
        l_stringBuffer.append_1(this.f_LARGE)
        l_stringBuffer.append_1(l_END)
        l_newImageFileName := l_stringBuffer.toString_0()
        this.f_itemInterface.setLargeImage_1(l_newImageFileName)
    }
}


