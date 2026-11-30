; Generated Code Do Not Modify
; package org.apache.xmlrpc

class XmlRpcClient extends JObject {
    static jinterfaces := " XmlRpcHandler "
    f_url := JNull

    initFields_XmlRpcClient() {
    }
    jinit_XmlRpcClient_1(l_url) {
        this.jinit_JObject_0()
        this.initFields_XmlRpcClient()
        this.f_url := URL().jinit_URL_1(l_url)
        return this
    }
    getURL_0() {
        return this.f_url
    }
    setBasicAuthentication_2(l_user, l_password) {
    }
    execute_2(l_method, l_params) {
        return NullUtil.getInstance_0().f_NULL_OBJECT
    }
    executeWithCrypt_3(l_method, l_params, l_cryptInterface) {
        return NullUtil.getInstance_0().f_NULL_OBJECT
    }
}


