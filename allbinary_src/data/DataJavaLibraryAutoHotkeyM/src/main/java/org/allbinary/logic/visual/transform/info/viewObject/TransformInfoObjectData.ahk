; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.viewObject

class TransformInfoObjectData extends JObject {
    f_UNCRYPTED_EXTENSION := JNull
    f_ENCRYPTED_EXTENSION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformInfoObjectData")
            return
        TransformInfoObjectData.f_instance := TransformInfoObjectData().jinit_TransformInfoObjectData_0()
    }

    initFields_TransformInfoObjectData() {
        this.f_UNCRYPTED_EXTENSION := "class"
        this.f_ENCRYPTED_EXTENSION := "abw"
    }
    static getInstance_0() {
        return TransformInfoObjectData.f_instance
    }
    jinit_TransformInfoObjectData_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfoObjectData()
        return this
    }
}


