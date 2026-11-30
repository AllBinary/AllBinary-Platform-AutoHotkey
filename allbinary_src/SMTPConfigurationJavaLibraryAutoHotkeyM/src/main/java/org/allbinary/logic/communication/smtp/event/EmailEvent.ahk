; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.event

class EmailEvent extends EventObject {
    f_emailInfo := JNull
    f_userEmailEventNameData := JNull
    f_attempts := 0

    initFields_EmailEvent() {
    }
    jinit_EmailEvent_4(l_emailEventHandler, l_userEmailEventNameData, l_emailInfo, l_attempts) {
        this.jinit_EventObject_1(l_emailEventHandler)
        this.initFields_EmailEvent()
        this.f_userEmailEventNameData := l_userEmailEventNameData
        this.f_emailInfo := l_emailInfo
        return this
    }
    getEmailInfo_0() {
        return this.f_emailInfo
    }
    getAttempts_0() {
        return this.f_attempts
    }
    setAttempts_1(l_attempts) {
        this.f_attempts := l_attempts
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("EmailEvent Log: `n")
        l_stringBuffer.append_1("Event Name: ")
        l_stringBuffer.append_1(this.f_userEmailEventNameData.toString_0())
        l_stringBuffer.append_1(this.getEmailInfo_0().toString_0())
        l_stringBuffer.append_1("`nNumber of Attempts: ")
        l_stringBuffer.appendint_1(this.getAttempts_0())
        return l_stringBuffer.toString_0()
    }
}


