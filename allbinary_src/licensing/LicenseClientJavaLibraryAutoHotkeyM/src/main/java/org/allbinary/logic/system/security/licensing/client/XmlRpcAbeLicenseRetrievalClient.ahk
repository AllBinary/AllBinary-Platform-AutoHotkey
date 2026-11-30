; Generated Code Do Not Modify
; package org.allbinary.logic.system.security.licensing.client

class XmlRpcAbeLicenseRetrievalClient extends XmlRpcAbeClient {
    f_logUtil := JNull

    initFields_XmlRpcAbeLicenseRetrievalClient() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_XmlRpcAbeLicenseRetrievalClient_1(l_clientInfo) {
        this.jinit_XmlRpcAbeClient_2(l_clientInfo, "LicServ.getLicense")
        this.initFields_XmlRpcAbeLicenseRetrievalClient()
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
            l_xmlRpcClient := XmlRpcClient().jinit_XmlRpcClient_1(l_server)
            this.setClient_1(l_xmlRpcClient)
            l_xmlRpcClient.setBasicAuthentication_2(StringUtil.getInstance_0().f_EMPTY_STRING, StringUtil.getInstance_0().f_EMPTY_STRING)
            l_hashtable := this.getClientInfo_0().toHashtable_0()
            this.f_logUtil.putF_3((JR.str(this.f_CLIENT_INFO) . l_hashtable.toString_0()), this, this.f_commonStrings.f_GET)
            l_param.add_1(l_hashtable)
            l_result := l_xmlRpcClient.executeWithCrypt_3(this.getRemoteMethod_0(), l_param, l_cryptInterface)
            this.f_logUtil.putF_3((JR.str(this.f_RESULT) . l_result.toString_0()), this, this.f_commonStrings.f_GET)
            l_resultHashtable := l_result
            if ((!AbeClientLicense.hasRequiredKeys_1(l_resultHashtable))) {
                this.f_logUtil.putF_3(this.f_INVALID, this, this.f_commonStrings.f_GET)
                return this.tryAnother_1(l_anyType)
            }
            l_abeLicenseInterface := AbeClientLicense().jinit_AbeClientLicense_1(l_resultHashtable)
            this.f_logUtil.putF_3((this.f_commonStrings.f_END . l_stringBuffer.toString_0()), this, this.f_commonStrings.f_GET)
            XmlRpcAbeClient.f_isOnline := true
            return l_abeLicenseInterface
        } catch Any as jcaughtN70772e {
            jcaughtN70772 := JR.caught(jcaughtN70772e)
            if (JR.instanceOf(jcaughtN70772, "IOException")) {
                l_e := jcaughtN70772
            this.f_logUtil.put_4(this.f_EXCEPTION_IN_CLIENT, this, this.f_commonStrings.f_GET, l_e)
            this.f_logUtil.putF_3((JR.str(this.f_TRYING_OTHER_SERVERS) . ExceptionUtil.getInstance_0().getStackTrace_1(l_e)), this, this.f_commonStrings.f_GET)
            if ((!l_e.getMessage_0().startsWith_1(this.f_HOST_NOT_RESOLVED))) {
                return this.tryAnother_1(l_anyType)
            } else {
                XmlRpcAbeClient.f_isOnline := false
                throw JR.throwable(Exception().jinit_Exception_1(this.f_HOST_NOT_RESOLVED_MSG))
            }
            } else if (JR.instanceOf(jcaughtN70772, "XmlRpcException")) {
                l_e := jcaughtN70772
            this.f_logUtil.put_4(this.f_SERVER_REPORTED_ERROR, this, this.f_commonStrings.f_GET, l_e)
            return this.tryAnother_1(l_anyType)
            } else if (JR.instanceOf(jcaughtN70772, "Exception")) {
                l_e := jcaughtN70772
            this.f_logUtil.put_4(this.f_UNKNOWN_ERROR, this, this.f_commonStrings.f_GET, l_e)
            return this.tryAnother_1(l_anyType)
            } else {
                throw jcaughtN70772
            }
        }
    }
}


