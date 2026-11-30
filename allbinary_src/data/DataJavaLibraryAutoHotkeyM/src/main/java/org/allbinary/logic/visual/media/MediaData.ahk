; Generated Code Do Not Modify
; package org.allbinary.logic.visual.media

class MediaData extends JObject {
    f_name := JNull
    f_type := JNull
    f_extension := JNull
    static f_hashMap := JNull

    static __New() {
        if (this.Prototype.__Class != "MediaData")
            return
        MediaData.f_hashMap := StdUtil.getInstance_0().createHashMap_0()
    }

    initFields_MediaData() {
    }
    jinit_MediaData_1(l_a_Name) {
        this.jinit_JObject_0()
        this.initFields_MediaData()
        this.f_name := l_a_Name
        this.f_extension := ("." . this.f_name)
        this.f_type := MediaTypeData.getInstance_0().f_NOT_RESIZABLE_MEDIA
        MediaData.f_hashMap.put_2(l_a_Name, this)
        return this
    }
    getName_0() {
        return this.f_name
    }
    getType_0() {
        return this.f_type
    }
    getExtension_0() {
        return this.f_extension
    }
    isConvertableTo_1(l_mediaData) {
        if (((JR.eq(this, MediaDataFactory.getInstance_0().f_GIF)) && (JR.eq(l_mediaData, MediaDataFactory.getInstance_0().f_JPG)))) {
            return true
        }
        return false
    }
    toString_0() {
        return this.getName_0()
    }
    static get_1(l_a_Name) {
        l_mediaData := MediaData.f_hashMap.get_1(l_a_Name)
        if ((l_mediaData != JNull)) {
            return l_mediaData
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("No Such MediaData"))
        }
    }
    static getDefault_0() {
        return MediaDataFactory.getInstance_0().f_JPG
    }
    static toHashMap_0() {
        return MediaData.f_hashMap
    }
}


