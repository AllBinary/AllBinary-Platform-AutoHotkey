; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.actions.script.condition.processors.output

class ImageActionScriptOutputProcessor extends JObject {
    f_logUtil := JNull

    initFields_ImageActionScriptOutputProcessor() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ImageActionScriptOutputProcessor_0() {
        this.jinit_JObject_0()
        this.initFields_ImageActionScriptOutputProcessor()
        return this
    }
    static process_2(l_imageActionScriptOutputInterface, l_frame) {
        l_logUtil := LogUtil.getInstance_0()
        l_commonStrings := CommonStrings.getInstance_0()
        l_logUtil.putF_3(("Start - Processing at: " . l_imageActionScriptOutputInterface.toString_0()), "ImageActionScriptOutputProcessor", l_commonStrings.f_PROCESS)
        l_imageTypes := l_imageActionScriptOutputInterface.getImageTypes_0()
        l_vector := l_imageTypes.getVector_0()
        l_size := l_vector.size_0()
        l_index := 0
        jforN68663 := true
        while ((jforN68663 ? (jforN68663 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_imageType := l_vector.get_1(l_index)
            l_imageIOInterface := InputImageIOInterfaceFactory.getInstance_1(l_imageType)
            l_imageIOInterface.save_1(l_frame)
        }
    }
}


