; Generated Code Do Not Modify
; package org.allbinary.image

class IndexedAnimationToImageArrayUtil extends JObject {

    initFields_IndexedAnimationToImageArrayUtil() {
    }

    jinit_IndexedAnimationToImageArrayUtil_0() {
        this.jinit_JObject_0()
        this.initFields_IndexedAnimationToImageArrayUtil()
        return this
    }
    static getInstance_3(l_width, l_height, l_sequentialAnimationInterface) {
        l_size := l_sequentialAnimationInterface.getAnimationSize_0()
        l_imageArray := JR.newArray(l_size, JNull)
        l_index := 0
        jforN71238 := true
        while ((jforN71238 ? (jforN71238 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_sequentialAnimationInterface.setFrame_1(l_index)
            l_imageArray[l_index + 1] := AnimationFrameToImageUtil.getInstance_0().getInstanceWH_3(l_width, l_height, l_sequentialAnimationInterface)
        }
        return l_imageArray
    }
}


