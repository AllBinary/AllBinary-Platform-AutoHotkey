; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.input

class HtmlInputData extends JObject {
    f_TEXT := JNull
    f_RADIO := JNull
    f_CHECKBOX := JNull
    f_HIDDEN := JNull
    f_IMAGE := JNull
    f_PASSWORD := JNull
    f_RESET := JNull
    f_SUBMIT := JNull
    f_TYPES := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "HtmlInputData")
            return
        HtmlInputData.f_instance := HtmlInputData().jinit_HtmlInputData_0()
    }

    initFields_HtmlInputData() {
        this.f_TEXT := "text"
        this.f_RADIO := "radio"
        this.f_CHECKBOX := "checkbox"
        this.f_HIDDEN := "hidden"
        this.f_IMAGE := "image"
        this.f_PASSWORD := "password"
        this.f_RESET := "reset"
        this.f_SUBMIT := "submit"
        this.f_TYPES := [this.f_TEXT, this.f_RADIO, this.f_CHECKBOX, this.f_HIDDEN, this.f_IMAGE, this.f_PASSWORD, this.f_RADIO, this.f_RESET, this.f_SUBMIT]
    }

    jinit_HtmlInputData_0() {
        this.jinit_JObject_0()
        this.initFields_HtmlInputData()
        return this
    }
    static getInstance_0() {
        return HtmlInputData.f_instance
    }
}


