; Generated Code Do Not Modify
; package org.apache.xmlrpc

class NullXmlRpcHandler extends JObject {
    static jinterfaces := " XmlRpcHandler "
    static f_NULL_XML_RPC_HANDLER := JNull

    static __New() {
        if (this.Prototype.__Class != "NullXmlRpcHandler")
            return
        NullXmlRpcHandler.f_NULL_XML_RPC_HANDLER := NullXmlRpcHandler().jinit_NullXmlRpcHandler_0()
    }

    initFields_NullXmlRpcHandler() {
    }

    jinit_NullXmlRpcHandler_0() {
        this.jinit_JObject_0()
        this.initFields_NullXmlRpcHandler()
        return this
    }
    execute_2(l_method, l_params) {
        return NullUtil.getInstance_0().f_NULL_OBJECT
    }
}


