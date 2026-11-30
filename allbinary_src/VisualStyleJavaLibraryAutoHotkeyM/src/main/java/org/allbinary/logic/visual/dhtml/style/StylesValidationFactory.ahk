; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style

class StylesValidationFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StylesValidationFactory")
            return
        StylesValidationFactory.f_instance := StylesValidationFactory().jinit_StylesValidationFactory_0()
    }

    initFields_StylesValidationFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return StylesValidationFactory.f_instance
    }
    jinit_StylesValidationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_StylesValidationFactory()
        return this
    }
    getInstance_1(l_document) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_nodeList := l_document.getElementsByTagName_1(StylesData.getInstance_0().f_NAME)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Style Present: " . XmlDocumentHelper.toString_1(l_document)), this, l_commonStrings.f_GET_INSTANCE)
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Styles Present: " . JR.str(l_nodeList.getLength_0())), this, l_commonStrings.f_GET_INSTANCE)
        }
        l_index := 0
        jforN70101 := true
        while ((jforN70101 ? (jforN70101 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
            l_stylesNode := l_nodeList.item_1(l_index)
            l_styleNodeList := DomSearchHelper.getAllNodes_2(StyleData.getInstance_0().f_NAME, l_stylesNode.getChildNodes_0())
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("Number Of Style Nodes Present: " . JR.str(l_styleNodeList.size_0())), this, l_commonStrings.f_GET_INSTANCE)
            }
            l_styleNodesIndex := 0
            jforN70385 := true
            while ((jforN70385 ? (jforN70385 := false, true) : (l_styleNodesIndex++, true)) && ((l_styleNodesIndex < l_styleNodeList.size_0()))) {
                l_styleNode := l_styleNodeList.get_1(l_styleNodesIndex)
                l_cssElementStyleNodeList := DomSearchHelper.getAllNodes_2(CssElementData.getInstance_0().f_NAME, l_styleNode.getChildNodes_0())
                if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                    this.f_logUtil.putF_3(("Number Of Element Nodes Present: " . JR.str(l_cssElementStyleNodeList.size_0())), this, l_commonStrings.f_GET_INSTANCE)
                }
                return CssElementsValidationFactory.getInstance_1(l_cssElementStyleNodeList)
            }
        }
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3("No Style Present", this, l_commonStrings.f_GET_INSTANCE)
        }
        return BasicArrayListD().jinit_BasicArrayListD_0()
    }
    static getInstance_1(l_hashMap) {
        l_stylesDocument := l_hashMap.get_1(NameSpaceRequestParamData.f_DOCUMENT)
        return StylesValidationFactory.getInstance_0().getInstance_1(l_stylesDocument)
    }
}


