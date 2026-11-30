; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfosData extends JObject {
    f_NAME := JNull
    f_GROUP := JNull
    f_ALL := JNull
    f_PREVIEW := JNull
    f_SMALL_PREVIEW := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformInfosData")
            return
        TransformInfosData.f_instance := TransformInfosData().jinit_TransformInfosData_0()
    }

    initFields_TransformInfosData() {
        this.f_NAME := "TRANSFORM_INFOS_NAME"
        this.f_GROUP := "TRANSFORM_INFOS_GROUP"
        this.f_ALL := "TRANSFORM_INFOS_ALL"
        this.f_PREVIEW := "TRANSFORM_INFOS_PREVIEW"
        this.f_SMALL_PREVIEW := "TRANSFORM_INFOS_SMALL_PREVIEW"
    }
    jinit_TransformInfosData_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfosData()
        return this
    }
    static getInstance_0() {
        return TransformInfosData.f_instance
    }
}


