; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoData extends JObject {
    f_PARENT := JNull
    f_MAPPED := JNull
    f_NAME := JNull
    f_DESCRIPTION := JNull
    f_CATEGORY := JNull
    f_OBJECTFILENAME := JNull
    f_OBJECT := JNull
    f_OBJECTCONFIGFILENAME := JNull
    f_OBJECTCONFIG := JNull
    f_TEMPLATEFILENAME := JNull
    f_TEMPLATE := JNull
    f_DATAFILENAME := JNull
    f_DATA := JNull
    f_LABEL := JNull
    f_OWNER := JNull
    f_PARTIAL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformInfoData")
            return
        TransformInfoData.f_instance := TransformInfoData().jinit_TransformInfoData_0()
    }

    initFields_TransformInfoData() {
        this.f_PARENT := "TRANSFORM_INFO_PARENT"
        this.f_MAPPED := "TRANSFORM_INFO_MAPPED"
        this.f_NAME := "TRANSFORM_INFO_NAME"
        this.f_DESCRIPTION := "TRANSFORM_INFO_DESCRIPTION"
        this.f_CATEGORY := "TRANSFORM_INFO_CATEGORY"
        this.f_OBJECTFILENAME := "TRANSFORM_INFO_OBJECTFILENAME"
        this.f_OBJECT := "TRANSFORM_INFO_OBJECT"
        this.f_OBJECTCONFIGFILENAME := "TRANSFORM_INFO_OBJECTCONFIGFILENAME"
        this.f_OBJECTCONFIG := "TRANSFORM_INFO_OBJECTCONFIG"
        this.f_TEMPLATEFILENAME := "TRANSFORM_INFO_TEMPLATEFILENAME"
        this.f_TEMPLATE := "TRANSFORM_INFO_TEMPLATE"
        this.f_DATAFILENAME := "TRANSFORM_INFO_DATAFILENAME"
        this.f_DATA := "TRANSFORM_INFO_DATA"
        this.f_LABEL := "TRANSFORM_INFO_LABEL"
        this.f_OWNER := ("OWNER_" . this.f_NAME)
        this.f_PARTIAL := ("PARTIAL_" . this.f_NAME)
    }
    static getInstance_0() {
        return TransformInfoData.f_instance
    }
    jinit_TransformInfoData_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfoData()
        return this
    }
}


