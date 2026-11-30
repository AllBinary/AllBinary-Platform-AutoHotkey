; Generated Code Do Not Modify
; package org.allbinary.input.media.image

class InputImageType extends JObject {
    f_name := JNull
    f_index := 0
    static f_hashMap := JNull
    static f_TYPE_VECTOR := JNull
    static f_CAPTURE := JNull
    static f_COMPARISON := JNull
    static f_MOTION := JNull

    static __New() {
        if (this.Prototype.__Class != "InputImageType")
            return
        InputImageType.f_hashMap := StdUtil.getInstance_0().createHashMap_0()
        InputImageType.f_TYPE_VECTOR := BasicArrayListD().jinit_BasicArrayListD_0()
        InputImageType.f_CAPTURE := InputImageType().jinit_InputImageType_2("Capture", 0)
        InputImageType.f_COMPARISON := InputImageType().jinit_InputImageType_2("Comparison", 1)
        InputImageType.f_MOTION := InputImageType().jinit_InputImageType_2("Motion", 2)
    }

    initFields_InputImageType() {
    }
    jinit_InputImageType_2(l_name, l_index) {
        this.jinit_JObject_0()
        this.initFields_InputImageType()
        this.f_name := l_name
        this.f_index := l_index
        InputImageType.f_TYPE_VECTOR.add_1(this)
        InputImageType.f_hashMap.put_2(this.getName_0(), this)
        return this
    }
    toString_0() {
        return ("ImageType: " . this.getName_0())
    }
    getName_0() {
        return this.f_name
    }
    static getInstance_1(l_imageTypeString) {
        return InputImageType.f_hashMap.get_1(l_imageTypeString)
    }
    static getAllAsVector_0() {
        return InputImageType.f_TYPE_VECTOR
    }
    getIndex_0() {
        return this.f_index
    }
}


