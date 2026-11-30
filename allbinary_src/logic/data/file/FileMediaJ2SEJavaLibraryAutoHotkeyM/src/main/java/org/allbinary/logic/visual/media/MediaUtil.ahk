; Generated Code Do Not Modify
; package org.allbinary.logic.visual.media

class MediaUtil extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MediaUtil")
            return
        MediaUtil.f_instance := MediaUtil().jinit_MediaUtil_0()
    }

    initFields_MediaUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return MediaUtil.f_instance
    }
    jinit_MediaUtil_0() {
        this.jinit_JObject_0()
        this.initFields_MediaUtil()
        return this
    }
    saveImageFile_6(l_originalImageFile, l_newImageFileName, l_category, l_mediaData, l_newWidth, l_newHeight) {
        if (((l_originalImageFile == JNull) || (!l_originalImageFile.isFile_0()))) {
            throw JR.throwable(Exception().jinit_Exception_1("Original Image File Does Not Exist."))
        }
        l_bufferedImage := ImageIOUtil.read_1(l_originalImageFile)
        if ((l_bufferedImage == JNull)) {
            throw JR.throwable(Exception().jinit_Exception_1("Unable to find ImageReader for this file."))
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_hashMap := this.getImageBufferPropertyHashMap_1(l_bufferedImage)
            this.f_logUtil.putF_3(("Image Properties: " . l_hashMap.toString_0()), this, "saveImageFile()")
        }
        l_imageFile := AbFile.createAbFile_1((l_category . l_newImageFileName))
        l_imageFile.createNewFile_0()
        l_imageUtil := ImageUtil.getInstance_0()
        l_newBufferedImage := l_imageUtil.createBufferedImageForSave_3(l_bufferedImage, l_newWidth, l_newHeight)
        l_isWritten := ImageIOUtil.write_3(l_newBufferedImage, l_mediaData.getName_0(), l_imageFile)
        if ((!l_isWritten)) {
            throw JR.throwable(Exception().jinit_Exception_1("Unable to write."))
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            l_commonLabels := CommonLabels.getInstance_0()
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Get Path: ")
            l_stringBuffer.append_1(l_originalImageFile.getPath_0())
            l_stringBuffer.append_1("`nNewImageFileName: ")
            l_stringBuffer.append_1(l_newImageFileName)
            l_stringBuffer.append_1("`nCategory: ")
            l_stringBuffer.append_1(l_category)
            l_stringBuffer.append_1("`nSave File Type: ")
            l_stringBuffer.append_1(l_mediaData.getName_0())
            l_stringBuffer.append_1("`nNew").append_1(l_commonLabels.f_WIDTH_LABEL)
            l_stringBuffer.appendint_1(l_newWidth)
            l_stringBuffer.append_1("`nNew").append_1(l_commonLabels.f_HEIGHT_LABEL)
            l_stringBuffer.appendint_1(l_newHeight)
            l_stringBuffer.append_1("`nFile Length: ")
            l_stringBuffer.appendlong_1(l_originalImageFile.length_0())
            l_stringBuffer.append_1("`nNew File Length: ")
            l_stringBuffer.appendlong_1(l_imageFile.length_0())
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "saveImageFile()")
        }
    }
    static getImageBufferPropertyHashMap_1(l_bufferedImage) {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_propertyStringArray := l_bufferedImage.getPropertyNames_0()
        if ((l_propertyStringArray != JNull)) {
            l_index := 0
            jforN73772 := true
            while ((jforN73772 ? (jforN73772 := false, true) : (l_index++, true)) && ((l_index < l_propertyStringArray.Length))) {
                l_propertyObject := l_bufferedImage.getProperty_1(l_propertyStringArray[l_index + 1])
                l_hashMap.put_2(l_propertyStringArray[l_index + 1], l_propertyObject.toString_0())
            }
        }
        return l_hashMap
    }
}


