; Generated Code Do Not Modify
; package org.allbinary.data.tree.dom

class BasicErrorNodeUtil extends JObject {

    initFields_BasicErrorNodeUtil() {
    }
    jinit_BasicErrorNodeUtil_0() {
        this.jinit_JObject_0()
        this.initFields_BasicErrorNodeUtil()
        return this
    }
    static get_2(l_document, l_errorText) {
        try {
            l_node := l_document.createElement_1(ErrorData.getInstance_0().f_NAME)
            l_node.appendChild_1(ModDomHelper.createNameValueNodes_3(l_document, ErrorData.getInstance_0().f_TEXT, l_errorText))
            return l_node
        } catch Any as jcaughtN66906e {
            jcaughtN66906 := JR.caught(jcaughtN66906e)
            if (JR.instanceOf(jcaughtN66906, "Exception")) {
                l_e := jcaughtN66906
            throw JR.throwable(Exception().jinit_Exception_1("Error Node Creation Failure"))
            } else {
                throw jcaughtN66906
            }
        }
    }
}


