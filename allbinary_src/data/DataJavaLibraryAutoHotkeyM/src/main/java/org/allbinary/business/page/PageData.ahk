; Generated Code Do Not Modify
; package org.allbinary.business.page

class PageData extends JObject {
    f_NAME := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "PageData")
            return
        PageData.f_instance := PageData().jinit_PageData_0()
    }

    initFields_PageData() {
        this.f_NAME := "PAGE_NAME"
    }
    static getInstance_0() {
        return PageData.f_instance
    }
    jinit_PageData_0() {
        this.jinit_JObject_0()
        this.initFields_PageData()
        return this
    }
}


