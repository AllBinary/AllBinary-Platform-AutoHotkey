; Generated Code Do Not Modify
; package org.allbinary

class MIDPUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MIDPUtil")
            return
        MIDPUtil.f_instance := MIDPUtil().jinit_MIDPUtil_0()
    }

    initFields_MIDPUtil() {
    }

    jinit_MIDPUtil_0() {
        this.jinit_JObject_0()
        this.initFields_MIDPUtil()
        return this
    }
    static getInstance_0() {
        return MIDPUtil.f_instance
    }
    createImageWH_2(l_width, l_height) {
        return Image.createImageWH_2(l_width, l_height)
    }
    createImageFromByteArray_3(l_imageData, l_imageOffset, l_imageLength) {
        return Image.createImageFromByteArray_3(l_imageData, l_imageOffset, l_imageLength)
    }
    createImageFromInputStream_1(l_inputStream) {
        return Image.createImageFromInputStream_1(l_inputStream)
    }
    createPlayerFromInputStream_2(l_inputStream, l_type) {
        return Manager.createPlayerFromInputStream_2(l_inputStream, l_type)
    }
    appendItem_2(l_form, l_item) {
        return l_form.appendItem_1(l_item)
    }
}


