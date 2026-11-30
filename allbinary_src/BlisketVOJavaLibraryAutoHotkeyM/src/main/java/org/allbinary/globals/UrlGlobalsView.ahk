; Generated Code Do Not Modify
; package org.allbinary.globals

class UrlGlobalsView extends JObject {
    static jinterfaces := " DomNodeInterface "

    initFields_UrlGlobalsView() {
    }
    jinit_UrlGlobalsView_0() {
        this.jinit_JObject_0()
        this.initFields_UrlGlobalsView()
        return this
    }
    toXmlNode_1(l_document) {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(UrlGlobalsData.f_WEBAPPPATH, JR.getStatic(UrlGlobalsView, "f_URLGLOBALS").getWebappPath_0())
        l_node := ModDomHelper.createNameValueNodes_3(l_document, UrlGlobalsData.f_NAME, l_hashMap)
        return l_node
    }
}


