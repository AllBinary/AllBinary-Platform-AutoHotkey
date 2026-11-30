; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.file.upload.media

class UploadMediaSingleton extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_readerFileTypesHashMap := JNull
    f_writerFileTypesHashMap := JNull
    static f_uploadMedia := JNull

    initFields_UploadMediaSingleton() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_UploadMediaSingleton_0() {
        this.jinit_JObject_0()
        this.initFields_UploadMediaSingleton()
        this.f_readerFileTypesHashMap := StdUtil.getInstance_0().createHashMap_0()
        this.f_writerFileTypesHashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap := MediaData.toHashMap_0()
        l_set := l_hashMap.keySet_0()
        l_mediaDataNameArray := l_set.toArray_0()
        l_size := l_mediaDataNameArray.Length
        l_index := 0
        jforN70021 := true
        while ((jforN70021 ? (jforN70021 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_mediaDataName := l_mediaDataNameArray[l_index + 1]
            l_mediaData := l_hashMap.get_1(l_mediaDataName)
            this.f_readerFileTypesHashMap.put_2(l_mediaData.getName_0(), l_mediaData.getType_0())
        }
        l_mediaIOUtil := MediaIOUtil.getInstance_0()
        l_RESIZABLE_MEDIA := MediaTypeData.getInstance_0().f_RESIZABLE_MEDIA
        l_readerFileTypes := l_mediaIOUtil.getReaderFormatNames_0()
        l_index := 0
        jforN70427 := true
        while ((jforN70427 ? (jforN70427 := false, true) : (l_index++, true)) && ((l_index < l_readerFileTypes.Length))) {
            this.f_readerFileTypesHashMap.put_2(l_readerFileTypes[l_index + 1], l_RESIZABLE_MEDIA)
        }
        l_writerFileTypes := l_mediaIOUtil.getWriterFormatNames_0()
        l_index := 0
        jforN70615 := true
        while ((jforN70615 ? (jforN70615 := false, true) : (l_index++, true)) && ((l_index < l_writerFileTypes.Length))) {
            this.f_writerFileTypesHashMap.put_2(l_writerFileTypes[l_index + 1], l_RESIZABLE_MEDIA)
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_HTTPREQUEST)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Supported Media Readers: ")
            l_stringBuffer.append_1(this.f_readerFileTypesHashMap.toString_0())
            l_stringBuffer.append_1(" Writers: ")
            l_stringBuffer.append_1(this.f_writerFileTypesHashMap.toString_0())
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    static getInstance_0() {
        if ((UploadMediaSingleton.f_uploadMedia == JNull)) {
            UploadMediaSingleton.f_uploadMedia := UploadMediaSingleton().jinit_UploadMediaSingleton_0()
        }
        return UploadMediaSingleton.f_uploadMedia
    }
    isReaderSupported_1(l_mediaFileType) {
        return this.f_readerFileTypesHashMap.containsKey_1(l_mediaFileType)
    }
    isWriterSupported_1(l_mediaFileType) {
        return this.f_readerFileTypesHashMap.containsKey_1(l_mediaFileType)
    }
    isSupported_1(l_mediaFileType) {
        return (this.isReaderSupported_1(l_mediaFileType) && this.isWriterSupported_1(l_mediaFileType))
    }
    isMedia_2(l_mediaFileType, l_aMediaType) {
        return (this.isReaderMedia_2(l_mediaFileType, l_aMediaType) && this.isWriterMedia_2(l_mediaFileType, l_aMediaType))
    }
    isReaderMedia_2(l_mediaFileType, l_aMediaType) {
        return this.isMedia_3(l_mediaFileType, l_aMediaType, this.f_readerFileTypesHashMap)
    }
    isWriterMedia_2(l_mediaFileType, l_aMediaType) {
        return this.isMedia_3(l_mediaFileType, l_aMediaType, this.f_writerFileTypesHashMap)
    }
    isMedia_3(l_mediaFileType, l_aMediaType, l_hashMap) {
        if (l_hashMap.containsKey_1(l_mediaFileType)) {
            l_mediaType := l_hashMap.get_1(l_mediaFileType)
            if ((l_mediaType.compareTo_1(l_aMediaType) == 0)) {
                return true
            } else {
                return false
            }
        } else {
            return false
        }
    }
}


