; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.generic.configuration.profile.actions

class GenericProfileAction extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_name := JNull
    f_genericProfileActionScript := JNull
    f_genericProfileActionJPanel := JNull

    initFields_GenericProfileAction() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GenericProfileAction_2(l_genericProfileActionJPanel, l_node) {
        this.jinit_JObject_0()
        this.initFields_GenericProfileAction()
        l_actionNameNode := DomSearchHelper.getNode_2(GenericProfileActionData.f_NAME, l_node.getChildNodes_0())
        if ((l_actionNameNode != JNull)) {
            this.f_name := DomNodeHelper.getTextNodeValue_1(l_actionNameNode)
        } else {
            throw JR.throwable(Exception().jinit_Exception_1("Profile Action Name Node Null"))
        }
        this.setGenericProfileActionScript_1(GenericProfileActionScript().jinit_GenericProfileActionScript_2(this.f_genericProfileActionJPanel, l_node))
        return this
    }
    jinit_GenericProfileAction_1(l_name) {
        this.jinit_JObject_0()
        this.initFields_GenericProfileAction()
        this.f_name := l_name
        this.setGenericProfileActionScript_1(GenericProfileActionScript().jinit_GenericProfileActionScript_1(this.f_genericProfileActionJPanel))
        return this
    }
    getName_0() {
        return this.f_name
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(GenericProfileActionData.f_NAME, this.f_name)
        this.f_logUtil.putF_3(("HashMap: " . l_hashMap.toString_0()), this, "toHashMap()")
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_node := ModDomHelper.createNodeWithValueNodes_3(l_document, GenericProfileActionData.f_NAME, this.toHashMap_0())
        l_node.appendChild_1(this.getGenericProfileActionScript_0().toXmlNode_1(l_document))
        return l_node
    }
    getGenericProfileActionScript_0() {
        return this.f_genericProfileActionScript
    }
    setGenericProfileActionScript_1(l_genericProfileActionScript) {
        this.f_genericProfileActionScript := l_genericProfileActionScript
    }
}


