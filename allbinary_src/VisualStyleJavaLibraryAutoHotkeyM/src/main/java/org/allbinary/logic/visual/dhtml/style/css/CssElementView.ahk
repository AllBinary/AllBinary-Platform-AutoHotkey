; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.css

class CssElementView extends JObject {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_TITLE_5 := JNull
    f_DESCRIPTION_11 := JNull
    f_value := JNull
    f_title_0 := JNull
    f_description_0 := JNull
    f_cssElementVector := JNull
    f_cssPropertyVector := JNull

    initFields_CssElementView() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_TITLE_5 := "title"
        this.f_DESCRIPTION_11 := "description"
    }
    jinit_CssElementView_0() {
        this.jinit_JObject_0()
        this.initFields_CssElementView()
        this.f_cssPropertyVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_stringUtil := StringUtil.getInstance_0()
        this.f_title_0 := l_stringUtil.f_EMPTY_STRING
        this.f_description_0 := l_stringUtil.f_EMPTY_STRING
        this.f_value := l_stringUtil.f_EMPTY_STRING
        return this
    }
    jinit_CssElementView_1(l_node) {
        this.jinit_JObject_0()
        this.initFields_CssElementView()
        try {
            l_valueNode := DomSearchHelper.getNode_2(DomData.f_VALUE, l_node.getChildNodes_0())
            this.f_value := DomNodeHelper.getTextNodeValue_1(l_valueNode)
            l_titleValueNode := DomSearchHelper.getNodeNoThrow_2(this.f_TITLE_5, l_node.getChildNodes_0())
            if ((l_titleValueNode != JNull)) {
                this.f_title_0 := DomNodeHelper.getTextNodeValue_1(l_titleValueNode)
            } else {
                l_stringUtil := StringUtil.getInstance_0()
                this.f_title_0 := l_stringUtil.f_EMPTY_STRING
            }
            l_descriptionValueNode := DomSearchHelper.getNodeNoThrow_2(this.f_DESCRIPTION_11, l_node.getChildNodes_0())
            if ((l_descriptionValueNode != JNull)) {
                this.f_description_0 := DomNodeHelper.getTextNodeValue_1(l_descriptionValueNode)
            } else {
                this.f_description_0 := StringUtil.getInstance_0().f_EMPTY_STRING
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Value: ").append_1(this.f_value).append_1("`nTitle: ").append_1(this.f_title_0).append_1("`nDescription: ").append_1(this.f_description_0).toString_0(), this, this.f_commonStrings.f_CONSTRUCTOR)
            }
            l_cssElementStyleNodeVector := DomSearchHelper.getAllNodes_2(CssElementData.getInstance_0().f_NAME, l_node.getChildNodes_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Child Css Elements: " . JR.str(l_cssElementStyleNodeVector.size_0())), this, "CssElementView()")
            }
            this.f_cssElementVector := CssElementsValidationFactory.getInstance_1(l_cssElementStyleNodeVector)
            l_nodeList := l_node.getChildNodes_0()
            this.f_cssPropertyVector := CssPropertiesValidationFactory.getInstance_1(l_nodeList)
        } catch Any as jcaughtN71080e {
            jcaughtN71080 := JR.caught(jcaughtN71080e)
            if (JR.instanceOf(jcaughtN71080, "Exception")) {
                l_e := jcaughtN71080
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4(StringMaker().jinit_StringMaker_0().append_1("Value: ").append_1(this.f_value).append_1("`nTitle: ").append_1(this.f_title_0).append_1("`nDescription: ").append_1(this.f_description_0).toString_0(), this, this.f_commonStrings.f_CONSTRUCTOR, l_e)
            }
            throw JR.throwable(Exception().jinit_Exception_1("CssElementView"))
            } else {
                throw jcaughtN71080
            }
        }
        return this
    }
    getValue_0() {
        return this.f_value
    }
    toHashMap_0() {
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2(DomData.f_VALUE, this.f_value)
        l_hashMap.put_2(this.f_TITLE_5, this.f_title_0)
        l_hashMap.put_2(this.f_DESCRIPTION_11, this.f_description_0)
        return l_hashMap
    }
    toXmlNode_1(l_document) {
        l_hashMap := this.toHashMap_0()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("CssView HashMap: " . l_hashMap.toString_0()), this, "toXmlNode")
        }
        l_node := ModDomHelper.createNodeWithValueNodes_3(l_document, CssElementData.getInstance_0().f_NAME, l_hashMap)
        l_size := this.f_cssPropertyVector.size_0()
        l_index := 0
        jforN73204 := true
        while ((jforN73204 ? (jforN73204 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_cssPropertyDomNodeInterface := this.f_cssPropertyVector.get_1(l_index)
            l_node.appendChild_1(l_cssPropertyDomNodeInterface.toXmlNode_1(l_document))
        }
        l_size2 := this.f_cssElementVector.size_0()
        l_index := 0
        jforN73446 := true
        while ((jforN73446 ? (jforN73446 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
            l_cssElementDomNodeInterface := this.f_cssElementVector.get_1(l_index)
            l_node.appendChild_1(l_cssElementDomNodeInterface.toXmlNode_1(l_document))
        }
        return l_node
    }
}


