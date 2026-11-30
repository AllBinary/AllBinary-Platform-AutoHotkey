; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.widgets.logo

class LogoData extends JObject {
    f_NAME := JNull
    f_IMAGEPATH := JNull
    f_IMAGEFILENAME := JNull
    f_IMAGE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogoData")
            return
        LogoData.f_instance := LogoData().jinit_LogoData_0()
    }

    initFields_LogoData() {
        this.f_NAME := "LOGO_NAME"
        this.f_IMAGEPATH := "LOGO_IMAGE_PATH"
        this.f_IMAGEFILENAME := "LOGO_IMAGE_FILE_NAME"
        this.f_IMAGE := "LOGO_IMAGE"
    }
    static getInstance_0() {
        return LogoData.f_instance
    }
    jinit_LogoData_0() {
        this.jinit_JObject_0()
        this.initFields_LogoData()
        return this
    }
}


