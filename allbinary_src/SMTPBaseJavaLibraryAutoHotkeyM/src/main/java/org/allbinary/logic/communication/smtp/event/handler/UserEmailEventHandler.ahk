; Generated Code Do Not Modify
; package org.allbinary.logic.communication.smtp.event.handler

class UserEmailEventHandler extends JObject {
    f_emailVector := JNull
    f_emailInfo := JNull
    f_userEmailEventNameData := JNull

    initFields_UserEmailEventHandler() {
    }
    jinit_UserEmailEventHandler_0() {
        this.jinit_JObject_0()
        this.initFields_UserEmailEventHandler()
        this.f_emailVector := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    receiveEmailInfo_2(l_userEmailEventNameData, l_emailInfo) {
        this.f_userEmailEventNameData := l_userEmailEventNameData
        this.f_emailInfo := l_emailInfo
        this.fireEmailEvent_0()
    }
    addListener_1_BasicArrayList(l_vector) {
        l_size := l_vector.size_0()
        l_index := 0
        jforN68331 := true
        while ((jforN68331 ? (jforN68331 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_userEmailEventListenerInterface := l_vector.get_1(l_index)
            this.addListener_1(l_userEmailEventListenerInterface)
        }
    }
    addListener_1_UserEmailEventListenerInterface(l_emailEventListenerInterface) {
        this.f_emailVector.add_1(l_emailEventListenerInterface)
    }
    removeListener_1(l_emailEventListenerInterface) {
        this.f_emailVector.remove_1(l_emailEventListenerInterface)
    }
    fireEmailEvent_0() {
        l_emailEvent := EmailEvent().jinit_EmailEvent_4(this, this.f_userEmailEventNameData, this.f_emailInfo, 0)
        l_size := this.f_emailVector.size_0()
        l_index := 0
        jforN68835 := true
        while ((jforN68835 ? (jforN68835 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_emailEventListenerInterface := this.f_emailVector.get_1(l_index)
            l_emailEventListenerInterface.onEmailSendRequest_1(l_emailEvent)
        }
    }
    addListener_1(a1) {
        if (JR.isA(a1, "BasicArrayList"))
            return this.addListener_1_BasicArrayList(a1)
        if (JR.isA(a1, "UserEmailEventListenerInterface"))
            return this.addListener_1_UserEmailEventListenerInterface(a1)
        return this.addListener_1_BasicArrayList(a1)
    }
}


