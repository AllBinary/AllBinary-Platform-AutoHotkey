; Generated Code Do Not Modify
; package org.allbinary.image

class ImageCache extends ImageCacheBase {
    f_commonStrings := JNull
    f_tsUtil := JNull
    static f_NULL_IMAGE_CACHE := JNull

    static __New() {
        if (this.Prototype.__Class != "ImageCache")
            return
        ImageCache.f_NULL_IMAGE_CACHE := ImageCache().jinit_ImageCache_0()
    }

    initFields_ImageCache() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_tsUtil := TsUtil.getInstance_0()
    }
    jinit_ImageCache_0() {
        this.jinit_ImageCacheBase_0()
        this.initFields_ImageCache()
        return this
    }
    addListener_1(l_renderer) {
    }
    getIndex_1(l_key) {
        l_gdResources := GDResources.getInstance_0()
        l_resourceStringArray := l_gdResources.f_resourceStringArray
        l_size := l_resourceStringArray.Length
        l_index := 0
        jforN75337 := true
        while ((jforN75337 ? (jforN75337 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if ((JR.eq(l_resourceStringArray[l_index + 1], l_key))) {
                return l_index
            }
        }
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("unable to find key: ").append_1(StringUtil.getInstance_0().toString_1(l_key)).toString_0(), this, this.f_commonStrings.f_RUN)
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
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
            l_widths := this.f_widths
            if ((this.f_nextIndex > JR.i32(l_widths.Length - 1))) {
                if ((l_foundIndex == JR.i32(-(1)))) {
                    l_foundIndex := this.f_nextIndex
                    l_widths[this.f_nextIndex + 1] := l_width
                    this.f_heights[this.f_nextIndex + 1] := l_height
                    this.f_nextIndex++
                }
                this.f_listOfList[l_foundIndex + 1].add_1(l_image)
            }
        }
        return l_image
    }
    getWithKey_1(l_key) {
        l_image := this.getImage_1(l_key)
        if ((JR.eq(l_image, NullImage.f_NULL_IMAGE))) {
            l_resourceUtil := ResourceUtil.getInstance_0()
            l_resourceInputStream := l_resourceUtil.getResourceAsStream_1(l_key)
            if ((l_resourceInputStream == JNull)) {
                throw JR.throwable(RuntimeException().jinit_RuntimeException_1(StringMaker().jinit_StringMaker_0().append_1("Image resource is not available for key: ").append_1(StringUtil.getInstance_0().toString_1(l_key)).toString_0()))
            }
            try {
                l_image := this.createImageFromInputStream_2(l_key, l_resourceInputStream)
            } catch Any as jcaughtN76786e {
                jcaughtN76786 := JR.caught(jcaughtN76786e)
                if (JR.instanceOf(jcaughtN76786, "Exception")) {
                    l_e := jcaughtN76786
                this.f_logUtil.put_4("Exception: Trying Again After GC", this, this.f_commonStrings.f_GET, l_e)
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("InputStream: ").append_1(StringUtil.getInstance_0().toString_1(l_resourceInputStream)).toString_0(), this, this.f_commonStrings.f_GET)
                this.f_tsUtil.gc_0()
                this.f_tsUtil.gc_0()
                this.f_logUtil.putF_3(Memory.getInfo_0(), this, this.f_commonStrings.f_GET)
                JThread.sleep_1(100)
                l_image := this.createImageFromInputStream_2(l_key, l_resourceInputStream)
                } else {
                    throw jcaughtN76786
                }
            }
            if (J2MEUtil.isHTML_0()) {
            } else {
                l_resourceInputStream.close_0()
            }
            this.f_hashtable.put_2(l_key, l_image)
        }
        return l_image
    }
    loadImageForAnimation_0() {
    }
    progressEnded_0() {
    }
    runTask_0() {
    }
    isLazy_0() {
        return false
    }
}


