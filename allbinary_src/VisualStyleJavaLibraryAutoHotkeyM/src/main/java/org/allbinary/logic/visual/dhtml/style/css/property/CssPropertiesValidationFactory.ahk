; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.css.property

class CssPropertiesValidationFactory extends JObject {

    initFields_CssPropertiesValidationFactory() {
    }
    jinit_CssPropertiesValidationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CssPropertiesValidationFactory()
        return this
    }
    static getInstance_1_NodeList(l_nodeList) {
        l_propertiesVector := BasicArrayListD().jinit_BasicArrayListD_0()
        l_index := 0
        jforN68129 := true
        while ((jforN68129 ? (jforN68129 := false, true) : (l_index++, true)) && ((l_index < l_nodeList.getLength_0()))) {
            l_node := l_nodeList.item_1(l_index)
            if ((l_node.getNodeName_0().compareTo_1(CssPropertyData.getInstance_0().f_NAME) == 0)) {
                l_cssPropertyValidationInterface := CssPropertyValidationFactory.getInstance_1(l_node)
                l_propertiesVector.add_1(l_cssPropertyValidationInterface)
            }
        }
        return l_propertiesVector
    }
    static getInstance_1_HashMap(l_hashMap) {
        l_styles := BasicArrayListD().jinit_BasicArrayListD_0()
        return l_styles
    }
    static getInstance_1(a1) {
        if (JR.isA(a1, "NodeList"))
            return this.getInstance_1_NodeList(a1)
        if (JR.isA(a1, "HashMap"))
            return this.getInstance_1_HashMap(a1)
        return this.getInstance_1_NodeList(a1)
    }
}


