; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me

class StatusFactory extends JObject {
    f_logUtil := JNull
    f_SETSTATUS := JNull
    f_STATUS_LABEL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StatusFactory")
            return
        StatusFactory.f_instance := StatusFactory().jinit_StatusFactory_0()
    }

    initFields_StatusFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_SETSTATUS := "setStatus"
        this.f_STATUS_LABEL := "Status: "
    }

    jinit_StatusFactory_0() {
        this.jinit_JObject_0()
        this.initFields_StatusFactory()
        return this
    }
    static getInstance_0() {
        return StatusFactory.f_instance
    }
    setStatusNoLog_1(l_status) {
        MyFrame.f_statusJLabel.setText_1(l_status)
    }
    setStatus_1(l_status) {
        this.setStatusNoLog_1(l_status)
        this.f_logUtil.putF_3((this.f_STATUS_LABEL . l_status), this, this.f_SETSTATUS)
    }
}


