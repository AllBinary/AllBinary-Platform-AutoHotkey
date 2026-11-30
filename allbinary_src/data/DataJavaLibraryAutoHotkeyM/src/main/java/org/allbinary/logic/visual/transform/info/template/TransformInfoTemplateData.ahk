; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info.template

class TransformInfoTemplateData extends JObject {
    f_UNCRYPTED_EXTENSION := JNull
    f_ENCRYPTED_EXTENSION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformInfoTemplateData")
            return
        TransformInfoTemplateData.f_instance := TransformInfoTemplateData().jinit_TransformInfoTemplateData_0()
    }

    initFields_TransformInfoTemplateData() {
        this.f_UNCRYPTED_EXTENSION := "xsl"
        this.f_ENCRYPTED_EXTENSION := "abv"
    }
    static getInstance_0() {
        return TransformInfoTemplateData.f_instance
    }
    jinit_TransformInfoTemplateData_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfoTemplateData()
        return this
    }
}


