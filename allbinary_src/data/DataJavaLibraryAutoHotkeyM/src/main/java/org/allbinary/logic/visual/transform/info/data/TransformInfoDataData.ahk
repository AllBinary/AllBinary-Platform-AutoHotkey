; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.data

class TransformInfoDataData extends JObject {
    f_UNCRYPTED_EXTENSION := JNull
    f_ENCRYPTED_EXTENSION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformInfoDataData")
            return
        TransformInfoDataData.f_instance := TransformInfoDataData().jinit_TransformInfoDataData_0()
    }

    initFields_TransformInfoDataData() {
        this.f_UNCRYPTED_EXTENSION := CommonDataFileStrings.getInstance_0().f_UNCRYPTED_EXTENSION
        this.f_ENCRYPTED_EXTENSION := CommonDataFileStrings.getInstance_0().f_ENCRYPTED_EXTENSION
    }
    static getInstance_0() {
        return TransformInfoDataData.f_instance
    }
    jinit_TransformInfoDataData_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfoDataData()
        return this
    }
}


