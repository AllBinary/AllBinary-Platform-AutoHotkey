; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.objectConfig

class TransformInfoObjectConfigData extends JObject {
    f_NAME := JNull
    f_VARKEY := JNull
    f_UNCRYPTED_EXTENSION := JNull
    f_ENCRYPTED_EXTENSION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformInfoObjectConfigData")
            return
        TransformInfoObjectConfigData.f_instance := TransformInfoObjectConfigData().jinit_TransformInfoObjectConfigData_0()
    }

    initFields_TransformInfoObjectConfigData() {
        this.f_NAME := "OBJECTCONFIG_NAME"
        this.f_VARKEY := "$"
        this.f_UNCRYPTED_EXTENSION := CommonDataFileStrings.getInstance_0().f_UNCRYPTED_EXTENSION
        this.f_ENCRYPTED_EXTENSION := CommonDataFileStrings.getInstance_0().f_ENCRYPTED_EXTENSION
    }
    static getInstance_0() {
        return TransformInfoObjectConfigData.f_instance
    }
    jinit_TransformInfoObjectConfigData_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfoObjectConfigData()
        return this
    }
}


