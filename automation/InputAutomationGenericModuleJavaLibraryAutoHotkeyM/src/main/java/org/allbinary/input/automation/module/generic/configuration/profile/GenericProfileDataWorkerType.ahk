; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.configuration.profile

class GenericProfileDataWorkerType extends JObject {
    static jinterfaces := " GenericProfileDataWorkerTypeInterface "
    f_name := JNull
    static f_hashMap := JNull
    static f_SAVED_CAPTURE := JNull
    static f_SCREEN_CAPTURE := JNull
    static f_COMPARISON := JNull
    static f_MOTION := JNull

    static __New() {
        if (this.Prototype.__Class != "GenericProfileDataWorkerType")
            return
        GenericProfileDataWorkerType.f_hashMap := StdUtil.getInstance_0().createHashMap_0()
        GenericProfileDataWorkerType.f_SAVED_CAPTURE := SavedCaptureGenericProfileDataWorkerType.f_SAVED_CAPTURE
        GenericProfileDataWorkerType.f_SCREEN_CAPTURE := GenericProfileDataWorkerType().jinit_GenericProfileDataWorkerType_1(("Screen " . InputImageType.f_CAPTURE.getName_0()))
        GenericProfileDataWorkerType.f_COMPARISON := GenericProfileDataWorkerType().jinit_GenericProfileDataWorkerType_1(InputImageType.f_COMPARISON.getName_0())
        GenericProfileDataWorkerType.f_MOTION := GenericProfileDataWorkerType().jinit_GenericProfileDataWorkerType_1(InputImageType.f_MOTION.getName_0())
    }

    initFields_GenericProfileDataWorkerType() {
    }
    jinit_GenericProfileDataWorkerType_1(l_name) {
        this.jinit_JObject_0()
        this.initFields_GenericProfileDataWorkerType()
        this.setName_1(l_name)
        GenericProfileDataWorkerType.f_hashMap.put_2(this.getName_0(), this)
        return this
    }
    getName_0() {
        return this.f_name
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    toXmlNode_1(l_document) {
        l_node := ModDomHelper.createTextNode_3(l_document, GenericProfileDataWorkerData.f_NAME, this.f_name)
        return l_node
    }
    toString_0() {
        return ("GenericProfileDataWorkerType: " . this.getName_0())
    }
    static getInstance_1(l_node) {
        l_name := DomNodeHelper.getTextNodeValue_1(l_node)
        return GenericProfileDataWorkerType.f_hashMap.get_1(l_name)
    }
}


