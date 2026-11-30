; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.widgets.title

class TitleView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_title := JNull
    static f_NAME := "None"

    initFields_TitleView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_TitleView_0() {
        this.jinit_JObject_0()
        this.initFields_TitleView()
        this.f_title := TitleView.f_NAME
        return this
    }
    jinit_TitleView_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_TitleView()
        l_titleTextNode := DomSearchHelper.getNode_2(TitleData.getInstance_0().f_TEXT, l_node.getChildNodes_0())
        l_valueNode := DomSearchHelper.getNode_2(DomData.f_VALUE, l_titleTextNode.getChildNodes_0())
        this.f_title := DomNodeHelper.getTextNodeValue_1(l_valueNode)
        if (StringValidationUtil.getInstance_0().isEmpty_1(this.f_title)) {
            this.f_title := TitleView.f_NAME
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Title: " . JR.str(this.getTitle_0())), this, "Consructor()")
        }
        return this
    }
    jinit_TitleView_1_HashMap(l_hashMap) {
        this.jinit_JObject_0()
        this.initFields_TitleView()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("HashMap: " . l_hashMap.toString_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.getFormData_1(l_hashMap)
        return this
    }
    getTitle_0() {
        return this.f_title
    }
    getFormData_1(l_hashMap) {
        this.f_title := l_hashMap.get_1(TitleData.getInstance_0().f_TEXT)
        if (StringValidationUtil.getInstance_0().isEmpty_1(this.f_title)) {
            this.f_title := TitleView.f_NAME
        }
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(TitleData.getInstance_0().f_TEXT, this.getTitle_0())
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_hashMap := this.toHashMap_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("TitleView HashMap: " . l_hashMap.toString_0()), this, "toXmlNode()")
        }
        return ModDomHelper.createNameValueNodes_3(l_document, TitleData.getInstance_0().f_NAME, l_hashMap)
    }
    jinit_TitleView_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_TitleView_1_Node(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_TitleView_1_HashMap(a1)
        return this.jinit_TitleView_1_Node(a1)
    }
}


