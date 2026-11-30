; Generated Code Do Not Modify
; package org.allbinary.image

class ImageCache extends ImageCacheBase {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_systemWrapper := JNull
    f_tsUtil := JNull
    static f_NULL_IMAGE_CACHE := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageCache")
            return
        ImageCache.f_NULL_IMAGE_CACHE := ImageCache().jinit_ImageCache_0()
    }

    initFields_ImageCache() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_systemWrapper := ABSystemWrapper.getInstance_0()
        this.f_tsUtil := TsUtil.getInstance_0()
    }
    jinit_ImageCache_0() {
        this.jinit_ImageCacheBase_0()
        this.initFields_ImageCache()
        return this
    }
    get_3(l_caller, l_width, l_height) {
        l_foundIndex := this.getIndexWH_2(l_width, l_height)
        l_image := this.getFromAvailable_3(l_foundIndex, l_width, l_height)
        if ((JR.eq(l_image, NullImage.f_NULL_IMAGE))) {
            this.f_volume := (this.f_volume + JR.i32(l_width * l_height))
            if ((this.f_volume > 32000)) {
                this.f_tsUtil.gc_0()
                this.f_volume := 0
            }
            l_image := this.createImage_3(l_caller, l_width, l_height)
            if ((l_foundIndex == JR.i32(-(1)))) {
                l_foundIndex := this.f_nextIndex
                this.f_widths[this.f_nextIndex + 1] := l_width
                this.f_heights[this.f_nextIndex + 1] := l_height
                this.f_nextIndex++
            }
            this.f_listOfList[l_foundIndex + 1].add_1(l_image)
        }
        return l_image
    }
    get_1(l_key) {
        l_resourceUtil := ResourceUtil.getInstance_0()
        l_resourceId := l_resourceUtil.getResourceId_1(l_key)
        l_image := this.getImage_1(l_resourceId)
        if ((JR.eq(l_image, NullImage.f_NULL_IMAGE))) {
            l_inputStream := JNull
            try {
                this.f_logUtil.putF_3(Memory.getInfo_0(), this, this.f_commonStrings.f_GET)
                l_image := this.createImage_2(l_key, l_inputStream)
            } catch Any as jcaughtN76740e {
                jcaughtN76740 := JR.caught(jcaughtN76740e)
                if (JR.instanceOf(jcaughtN76740, "Exception")) {
                    l_e := jcaughtN76740
                this.f_logUtil.put_4("Exception: Trying Again After GC", this, this.f_commonStrings.f_GET, l_e)
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("InputStream: ").append_1(l_inputStream.toString_0()).toString_0(), this, this.f_commonStrings.f_GET)
                this.f_tsUtil.gc_0()
                this.f_tsUtil.gc_0()
                this.f_logUtil.putF_3(Memory.getInfo_0(), this, this.f_commonStrings.f_GET)
                JThread.sleep_1(100)
                l_image := this.createImage_2(l_key, l_inputStream)
                } else {
                    throw jcaughtN76740
                }
            }
            this.f_hashtable.put_2(l_resourceId, l_image)
        }
        return l_image
    }
    getIndex_1(l_key) {
        l_gdResources := GDResources.getInstance_0()
        l_resourceStringArray := l_gdResources.f_resourceStringArray
        l_size := l_resourceStringArray.Length
        l_index := 0
        jforN77528 := true
        while ((jforN77528 ? (jforN77528 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if ((JR.eq(l_resourceStringArray[l_index + 1], l_key))) {
                return l_index
            }
        }
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("unable to find key: ").append_1(StringUtil.getInstance_0().toString_1(l_key)).toString_0(), this, this.f_commonStrings.f_RUN)
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    createImage_2(l_key, l_inputStream) {
        return Image.createImageLater_3(l_key, JR.i32(-(1)), JR.i32(-(1)))
    }
    isLazy_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
}


