; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.request

class AbeHttpRequestInfoData extends JObject {
    f_HTTP_USER_AGENT := JNull
    f_REMOTE_ADDRESS := JNull
    f_REMOTE_HOST := JNull
    f_REMOTE_HOST_BY_ADDRESS := JNull
    f_REMOTE_PORT := JNull
    f_REQUEST_FILE_PATH := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "AbeHttpRequestInfoData")
            return
        AbeHttpRequestInfoData.f_instance := AbeHttpRequestInfoData().jinit_AbeHttpRequestInfoData_0()
    }

    initFields_AbeHttpRequestInfoData() {
        this.f_HTTP_USER_AGENT := "HTTP_USER_AGENT"
        this.f_REMOTE_ADDRESS := "REMOTE_ADDRESS"
        this.f_REMOTE_HOST := "REMOTE_HOST"
        this.f_REMOTE_HOST_BY_ADDRESS := "REMOTE_HOST_BY_ADDRESS"
        this.f_REMOTE_PORT := "REMOTE_PORT"
        this.f_REQUEST_FILE_PATH := "REQUEST_FILE_PATH"
    }
    static getInstance_0() {
        return AbeHttpRequestInfoData.f_instance
    }
    jinit_AbeHttpRequestInfoData_0() {
        this.jinit_JObject_0()
        this.initFields_AbeHttpRequestInfoData()
        return this
    }
}


