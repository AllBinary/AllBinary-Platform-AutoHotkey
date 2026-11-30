; Generated Code Do Not Modify
; package org.allbinary.image

class ImageCacheBase extends JObject {
    f_logUtil := JNull
    f_imageFactory := JNull
    f_hashtable := JNull
    f_SIZE := 0
    f_widths := JNull
    f_heights := JNull
    f_listOfList := JNull
    f_availableListOfList := JNull
    f_volume := 0
    f_nextIndex := 0

    initFields_ImageCacheBase() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_imageFactory := ImageFactory.getInstance_0()
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
        this.f_SIZE := 128
        this.f_widths := JR.newArray(this.f_SIZE, 0)
        this.f_heights := JR.newArray(this.f_SIZE, 0)
        this.f_listOfList := JR.newArray(this.f_SIZE, JNull)
        this.f_availableListOfList := JR.newArray(this.f_SIZE, JNull)
        this.f_volume := 0
        this.f_nextIndex := 0
    }
    jinit_ImageCacheBase_0() {
        this.jinit_JObject_0()
        this.initFields_ImageCacheBase()
        l_index := JR.i32(this.f_listOfList.Length - 1)
        jforN74828 := true
        while ((jforN74828 ? (jforN74828 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            this.f_listOfList[l_index + 1] := BasicArrayListD().jinit_BasicArrayListD_0()
        }
        l_index := JR.i32(this.f_availableListOfList.Length - 1)
        jforN74970 := true
        while ((jforN74970 ? (jforN74970 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            this.f_availableListOfList[l_index + 1] := BasicArrayListD().jinit_BasicArrayListD_0()
        }
        return this
    }
    getImage_1(l_resourceId) {
        l_imageCanBeNull := this.f_hashtable.get_1(l_resourceId)
        if ((l_imageCanBeNull == JNull)) {
            return NullImage.f_NULL_IMAGE
        }
        return l_imageCanBeNull
    }
    releaseAll_0() {
        l_index := JR.i32(this.f_listOfList.Length - 1)
        jforN75328 := true
        while ((jforN75328 ? (jforN75328 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            this.f_availableListOfList[l_index + 1].clear_0()
            this.f_availableListOfList[l_index + 1].addAllList_1(this.f_listOfList[l_index + 1])
        }
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("ImageCache: ").append_1(this.toString_0()).toString_0(), this, "releaseAll")
    }
    getIndexWH_2(l_width, l_height) {
        l_foundIndex := JR.i32(-(1))
        l_size := this.f_widths.Length
        l_index := 0
        jforN75708 := true
        while ((jforN75708 ? (jforN75708 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if (((this.f_widths[l_index + 1] == l_width) && (this.f_heights[l_index + 1] == l_height))) {
                l_foundIndex := l_index
                return l_foundIndex
            }
        }
        return l_foundIndex
    }
    getFromAvailable_3(l_foundIndex, l_width, l_height) {
        if ((l_foundIndex != JR.i32(-(1)))) {
            if ((this.f_availableListOfList[l_foundIndex + 1].size_0() > 0)) {
                l_list := this.f_availableListOfList[l_foundIndex + 1]
                return l_list.removeAt_1(JR.i32(l_list.size_0() - 1))
            }
        }
        return NullImage.f_NULL_IMAGE
    }
    get_3(l_caller, l_width, l_height) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getWithKey_1(l_key) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    createImage_3(l_caller, l_width, l_height) {
        return this.f_imageFactory.createImage_3(l_caller, l_width, l_height)
    }
    createImageFromInputStream_2(l_key, l_inputStream) {
        return this.f_imageFactory.createImageFromInputStream_2(l_key, l_inputStream)
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_index := JR.i32(this.f_nextIndex - 1)
        jforN76855 := true
        while ((jforN76855 ? (jforN76855 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_width := this.f_widths[l_index + 1]
            l_height := this.f_heights[l_index + 1]
            l_total := this.f_listOfList[l_index + 1].size_0()
            l_totalAvailable := this.f_availableListOfList[l_index + 1].size_0()
            l_stringBuffer.append_1(" w: ")
            l_stringBuffer.appendint_1(l_width)
            l_stringBuffer.append_1(" h: ")
            l_stringBuffer.appendint_1(l_height)
            l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
            l_stringBuffer.append_1(CommonLabels.getInstance_0().f_TOTAL_LABEL)
            l_stringBuffer.appendint_1(l_total)
            l_stringBuffer.append_1(" available: ")
            l_stringBuffer.appendint_1(l_totalAvailable)
        }
        return l_stringBuffer.toString_0()
    }
    getHashtableP_0() {
        return this.f_hashtable
    }
    init_1(l_image) {
    }
    initProgress_0() {
    }
}


