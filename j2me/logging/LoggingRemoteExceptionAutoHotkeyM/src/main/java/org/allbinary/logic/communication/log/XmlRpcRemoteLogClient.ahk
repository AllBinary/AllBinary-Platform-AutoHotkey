; Generated Code Do Not Modify
; package org.allbinary.logic.communication.log

class XmlRpcRemoteLogClient extends XmlRpcAbeClient {
    f_noCrypt := JNull

    initFields_XmlRpcRemoteLogClient() {
        this.f_noCrypt := NoCrypt().jinit_NoCrypt_0()
    }
    jinit_XmlRpcRemoteLogClient_1(l_clientInfo) {
        this.jinit_XmlRpcAbeClient_2(l_clientInfo, "SSLLogServ.logUtil")
        this.initFields_XmlRpcRemoteLogClient()
        return this
    }
    get_1(l_anyType) {
        try {
            l_param := BasicArrayListD().jinit_BasicArrayListD_0()
            l_serverUrl := this.getClientInfo_0().getLicenseServer_1(this.getServer_0())
            l_index := l_serverUrl.lastIndexOf_1("/")
            l_serverUrl := (l_serverUrl.substring_2(0, JR.i32(l_index + 1)) . "logservssl.php")
            l_xmlRpcClient := XmlRpcClient().jinit_XmlRpcClient_1(l_serverUrl)
            this.setClient_1(l_xmlRpcClient)
            l_xmlRpcClient.setBasicAuthentication_2(StringUtil.getInstance_0().f_EMPTY_STRING, StringUtil.getInstance_0().f_EMPTY_STRING)
            l_hashtable := l_anyType
            l_param.add_1(l_hashtable)
            l_result := l_xmlRpcClient.executeWithCrypt_3(this.getRemoteMethod_0(), l_param, this.f_noCrypt)
            System.f_out.println_1(((CommonLabels.getInstance_0().f_RESULT_ . CommonSeps.getInstance_0().f_NEW_LINE) . l_result.toString_0()))
            return l_result
        } catch Any as jcaughtN70154e {
            jcaughtN70154 := JR.caught(jcaughtN70154e)
            if (JR.instanceOf(jcaughtN70154, "IOException")) {
                l_e := jcaughtN70154
            System.f_out.println_1("IOException Trying Other Servers")
            if ((!l_e.getMessage_0().startsWith_1(this.f_HOST_NOT_RESOLVED))) {
                return this.tryAnother_1(l_anyType)
            } else {
                throw JR.throwable(Exception().jinit_Exception_1(this.f_HOST_NOT_RESOLVED_MSG))
            }
            } else if (JR.instanceOf(jcaughtN70154, "XmlRpcException")) {
                l_e := jcaughtN70154
            return this.tryAnother_1(l_anyType)
            } else if (JR.instanceOf(jcaughtN70154, "Exception")) {
                l_e := jcaughtN70154
            return this.tryAnother_1(l_anyType)
            } else {
                throw jcaughtN70154
            }
        }
    }
}


