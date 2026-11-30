; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log.config.type

class LogConfigType extends JObject {
    f_logUtil := JNull
    f_name := JNull
    f_description := JNull
    static f_availableLogConfigTypes := JNull

    static __New() {
        if (this.Prototype.__Class != "LogConfigType")
            return
        LogConfigType.f_availableLogConfigTypes := BasicArrayListD().jinit_BasicArrayListD_0()
    }

    initFields_LogConfigType() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_LogConfigType_2(l_name, l_description) {
        this.jinit_JObject_0()
        this.initFields_LogConfigType()
        this.f_name := l_name
        this.f_description := l_description
        LogConfigType.f_availableLogConfigTypes.add_1(this)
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


