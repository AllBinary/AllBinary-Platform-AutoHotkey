; Generated Code Do Not Modify
; package org.allbinary.graphics.form

class FormTypeFactory extends JObject {
    f_UNK := JNull
    f_NULL_FORM_TYPE := JNull
    f_TEMP_HORIZONTAL_FORM := JNull
    f_HORIZONTAL_FORM := JNull
    f_VERTICAL_CENTER_FORM := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "FormTypeFactory")
            return
        FormTypeFactory.f_instance := FormTypeFactory().jinit_FormTypeFactory_0()
    }

    initFields_FormTypeFactory() {
        this.f_UNK := "Unknown FormType"
        this.f_NULL_FORM_TYPE := FormType().jinit_FormType_1(StringUtil.getInstance_0().f_NULL_STRING)
        this.f_TEMP_HORIZONTAL_FORM := FormType().jinit_FormType_1("TempHorizontal")
        this.f_HORIZONTAL_FORM := FormType().jinit_FormType_1("Horizontal")
        this.f_VERTICAL_CENTER_FORM := FormType().jinit_FormType_1("Vertical")
    }

    jinit_FormTypeFactory_0() {
        this.jinit_JObject_0()
        this.initFields_FormTypeFactory()
        return this
    }
    static getInstance_0() {
        return FormTypeFactory.f_instance
    }
    getFormType_0() {
        l_displayInfo := DisplayInfoSingleton.getInstance_0()
        l_formType := JNull
        if (l_displayInfo.isPortrait_0()) {
            l_formType := this.f_VERTICAL_CENTER_FORM
        } else {
            l_formType := this.f_HORIZONTAL_FORM
        }
        return l_formType
    }
}


