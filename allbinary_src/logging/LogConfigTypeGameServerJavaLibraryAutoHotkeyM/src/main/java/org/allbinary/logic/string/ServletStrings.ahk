; Generated Code Do Not Modify
; package org.allbinary.logic.string

class ServletStrings extends JObject {
    f_DOPOST := JNull
    f_DOGET := JNull
    f_REQUEST_EXCEPTION := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ServletStrings")
            return
        ServletStrings.f_instance := ServletStrings().jinit_ServletStrings_0()
    }

    initFields_ServletStrings() {
        this.f_DOPOST := "doPost"
        this.f_DOGET := "doGet"
        this.f_REQUEST_EXCEPTION := "Request Failed"
    }

    jinit_ServletStrings_0() {
        this.jinit_JObject_0()
        this.initFields_ServletStrings()
        return this
    }
    static getInstance_0() {
        return ServletStrings.f_instance
    }
}


