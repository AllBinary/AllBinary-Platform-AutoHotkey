; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log.config.type

class LogConfigType extends JObject {
    f_name := JNull
    f_description := JNull

    initFields_LogConfigType() {
    }
    jinit_LogConfigType_2(l_name, l_description) {
        this.jinit_JObject_0()
        this.initFields_LogConfigType()
        this.f_name := l_name
        this.f_description := l_description
        return this
    }
    getName_0() {
        return this.f_name
    }
    getDescription_0() {
        return this.f_description
    }
    setName_1(l_value) {
        this.f_name := l_value
    }
    setDescription_1(l_value) {
        this.f_description := l_value
    }
}


