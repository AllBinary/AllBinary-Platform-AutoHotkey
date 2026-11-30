; Generated Code Do Not Modify
; package org.allbinary.image

class ImageTypeUtil extends JObject {
    f_PNG := JNull
    f_JPG := JNull
    f_GIF := JNull
    f_list := JNull
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageTypeUtil")
            return
        ImageTypeUtil.f_SINGLETON := ImageTypeUtil().jinit_ImageTypeUtil_0()
    }

    initFields_ImageTypeUtil() {
        this.f_PNG := "png"
        this.f_JPG := "jpg"
        this.f_GIF := "gif"
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_ImageTypeUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageTypeUtil()
        this.f_list.add_1(this.f_JPG)
        this.f_list.add_1(this.f_GIF)
        this.f_list.add_1(this.f_PNG)
        return this
    }
    isSupported_1(l_mediaFileType) {
        l_mediaFileType := l_mediaFileType.toLowerCase_0()
        l_index := JR.i32(this.f_list.size_0() - 1)
        jforN66652 := true
        while ((jforN66652 ? (jforN66652 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_name := this.f_list.f_objectArray[l_index + 1]
            if ((l_mediaFileType.compareTo_1(l_name) == 0)) {
                return true
            }
        }
        return false
    }
    static getInstance_0() {
        return ImageTypeUtil.f_SINGLETON
    }
}


