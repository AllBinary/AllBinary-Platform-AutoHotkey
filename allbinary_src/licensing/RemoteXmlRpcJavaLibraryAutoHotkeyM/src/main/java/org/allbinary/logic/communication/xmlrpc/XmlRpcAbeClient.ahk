; Generated Code Do Not Modify
; package org.allbinary.logic.communication.xmlrpc

class XmlRpcAbeClient extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_remoteMethod := JNull
    f_clientInfo := JNull
    f_client := JNull
    f_server := 0
    f_start := 0
    f_maxServers := 0
    f_isDone := false
    f_START_SERVER := JNull
    f_TRYING := JNull
    f_SEP := JNull
    f_CLIENT_INFO := JNull
    f_RESULT := JNull
    f_INVALID := JNull
    f_EXCEPTION_IN_CLIENT := JNull
    f_SERVER_REPORTED_ERROR := JNull
    f_UNKNOWN_ERROR := JNull
    f_TRYING_OTHER_SERVERS := JNull
    f_HOST_NOT_RESOLVED_MSG := JNull
    f_HOST_NOT_RESOLVED := JNull
    f_myRandomFactory := JNull
    static f_isOnline := true

    initFields_XmlRpcAbeClient() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_client := NullXmlRpcHandler.f_NULL_XML_RPC_HANDLER
        this.f_START_SERVER := "Start With Server #"
        this.f_TRYING := "Trying Server #"
        this.f_SEP := CommonLabels.getInstance_0().f_COLON_SEP
        this.f_CLIENT_INFO := "Client Info: `n"
        this.f_RESULT := (CommonLabels.getInstance_0().f_RESULT_ . CommonSeps.getInstance_0().f_NEW_LINE)
        this.f_INVALID := "License data is Invalid Trying Other Servers"
        this.f_EXCEPTION_IN_CLIENT := "Exception in client"
        this.f_SERVER_REPORTED_ERROR := "Server reported error"
        this.f_UNKNOWN_ERROR := "Unknown License Retrieval Failure"
        this.f_TRYING_OTHER_SERVERS := "IOException Trying Other Servers"
        this.f_HOST_NOT_RESOLVED_MSG := "Not Trying Again Since Host Unresolved"
        this.f_HOST_NOT_RESOLVED := "Host is unresolved"
        this.f_myRandomFactory := MyRandomFactory.getInstance_0()
    }
    jinit_XmlRpcAbeClient_2(l_clientInfo, l_remoteMethod) {
        this.jinit_JObject_0()
        this.initFields_XmlRpcAbeClient()
        this.f_remoteMethod := l_remoteMethod
        this.f_clientInfo := l_clientInfo
        if ((l_clientInfo.getNumberOfLicenseServers_0() > 1)) {
            this.f_maxServers := JR.i32(l_clientInfo.getNumberOfLicenseServers_0() - 2)
            this.f_start := JR.i32(this.f_myRandomFactory.getAbsoluteNextInt_1(this.f_maxServers) + 1)
        } else if ((l_clientInfo.getNumberOfLicenseServers_0() == 1)) {
            this.f_maxServers := 0
            this.f_start := 0
        }
        this.f_isDone := false
        this.f_server := this.f_start
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_START_SERVER)
        l_stringBuffer.appendint_1(this.getServer_0())
        l_stringBuffer.append_1(this.f_SEP)
        l_stringBuffer.append_1(l_clientInfo.getLicenseServer_1(this.getServer_0()))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_CONSTRUCTOR)
        return this
    }
    get_1(l_anyType) {
        ForcedLogUtil.log_2(this.f_commonStrings.f_NOT_IMPLEMENTED, this)
        return NullUtil.getInstance_0().f_NULL_OBJECT
    }
    tryAnother_1(l_anyType) {
        if ((this.getServer_0() < this.getMaxServers_0())) {
            this.setServer_1(JR.i32(this.getServer_0() + 1))
        } else {
            this.setServer_1(0)
        }
        if (((this.getServer_0() != this.getStart_0()) && (!this.isIsDone_0()))) {
            return this.get_1(l_anyType)
        } else {
            this.setIsDone_1(true)
        }
        throw JR.throwable(Exception().jinit_Exception_1("Tried All Servers But Still Failed"))
    }
    getClientInfo_0() {
        return this.f_clientInfo
    }
    getClient_0() {
        return this.f_client
    }
    setClient_1(l_client) {
        this.f_client := l_client
    }
    getServer_0() {
        return this.f_server
    }
    setServer_1(l_server) {
        this.f_server := l_server
    }
    getStart_0() {
        return this.f_start
    }
    setStart_1(l_start) {
        this.f_start := l_start
    }
    getMaxServers_0() {
        return this.f_maxServers
    }
    setMaxServers_1(l_maxServers) {
        this.f_maxServers := l_maxServers
    }
    isIsDone_0() {
        return this.f_isDone
    }
    setIsDone_1(l_isDone) {
        this.f_isDone := l_isDone
    }
    getRemoteMethod_0() {
        return this.f_remoteMethod
    }
}


