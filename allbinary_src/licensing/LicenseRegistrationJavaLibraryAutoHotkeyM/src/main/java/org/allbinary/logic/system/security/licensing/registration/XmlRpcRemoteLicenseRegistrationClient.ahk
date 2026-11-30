; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing.registration

class XmlRpcRemoteLicenseRegistrationClient extends XmlRpcAbeClient {
    f_logUtil := JNull
    f_PAGE := JNull

    initFields_XmlRpcRemoteLicenseRegistrationClient() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_PAGE := "licenseregistrationserverssl.php"
    }
    jinit_XmlRpcRemoteLicenseRegistrationClient_1(l_clientInfo) {
        this.jinit_XmlRpcAbeClient_2(l_clientInfo, "LicenseRegistrationServer.process")
        this.initFields_XmlRpcRemoteLicenseRegistrationClient()
        this.setServer_1(0)
        return this
    }
    get_2(l_anyType, l_cryptInterface) {
        try {
            l_server := this.getClientInfo_0().getLicenseServer_1(this.getServer_0())
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_TRYING)
            l_stringBuffer.appendint_1(this.getServer_0())
            l_stringBuffer.append_1(this.f_SEP)
            l_stringBuffer.append_1(l_server)
            this.f_logUtil.putF_3((CommonLabels.getInstance_0().f_START_LABEL . l_stringBuffer.toString_0()), this, this.f_commonStrings.f_GET)
            l_param := BasicArrayListD().jinit_BasicArrayListD_0()
            l_serverUrl := this.getClientInfo_0().getLicenseServer_1(this.getServer_0())
            l_index := l_serverUrl.lastIndexOf_1("/")
            l_serverUrl := (l_serverUrl.substring_2(0, JR.i32(l_index + 1)) . this.f_PAGE)
            l_xmlRpcClient := XmlRpcClient().jinit_XmlRpcClient_1(l_serverUrl)
            this.setClient_1(l_xmlRpcClient)
            l_xmlRpcClient.setBasicAuthentication_2(StringUtil.getInstance_0().f_EMPTY_STRING, StringUtil.getInstance_0().f_EMPTY_STRING)
            l_hashtable := l_anyType
            this.f_logUtil.putF_3((JR.str(this.f_CLIENT_INFO) . l_hashtable.toString_0()), this, this.f_commonStrings.f_GET)
            l_param.add_1(l_hashtable)
            l_result := l_xmlRpcClient.executeWithCrypt_3(this.getRemoteMethod_0(), l_param, l_cryptInterface)
            this.f_logUtil.putF_3((JR.str(this.f_RESULT) . l_result.toString_0()), this, this.f_commonStrings.f_GET)
            XmlRpcAbeClient.f_isOnline := true
            return l_result
        } catch Any as jcaughtN70581e {
            jcaughtN70581 := JR.caught(jcaughtN70581e)
            if (JR.instanceOf(jcaughtN70581, "IOException")) {
                l_e := jcaughtN70581
            this.f_logUtil.putF_3((JR.str(this.f_TRYING_OTHER_SERVERS) . ExceptionUtil.getInstance_0().getStackTrace_1(l_e)), this, this.f_commonStrings.f_GET)
            if ((!l_e.getMessage_0().startsWith_1(this.f_HOST_NOT_RESOLVED))) {
                return this.tryAnother_1(l_anyType)
            } else {
                throw JR.throwable(Exception().jinit_Exception_1(this.f_HOST_NOT_RESOLVED_MSG))
            }
            } else if (JR.instanceOf(jcaughtN70581, "XmlRpcException")) {
                l_e := jcaughtN70581
            this.f_logUtil.put_4(this.f_SERVER_REPORTED_ERROR, this, this.f_commonStrings.f_GET, l_e)
            return this.tryAnother_1(l_anyType)
            } else if (JR.instanceOf(jcaughtN70581, "Exception")) {
                l_e := jcaughtN70581
            this.f_logUtil.put_4(this.f_UNKNOWN_ERROR, this, this.f_commonStrings.f_GET, l_e)
            return this.tryAnother_1(l_anyType)
            } else {
                throw jcaughtN70581
            }
        }
    }
}


