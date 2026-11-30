; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.css

class CssElementsValidationFactory extends JObject {

    initFields_CssElementsValidationFactory() {
    }
    jinit_CssElementsValidationFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CssElementsValidationFactory()
        return this
    }
    static getInstance_1_BasicArrayList(l_cssElementStyleNodeList) {
        l_styles := BasicArrayListD().jinit_BasicArrayListD_0()
        l_size := l_cssElementStyleNodeList.size_0()
        l_cssElementStyleNode := JNull
        l_cssValidationInterface := JNull
        l_index := 0
        jforN68178 := true
        while ((jforN68178 ? (jforN68178 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_cssElementStyleNode := l_cssElementStyleNodeList.get_1(l_index)
            l_cssValidationInterface := CssElementValidationFactory.getInstance_1(l_cssElementStyleNode)
            l_styles.add_1(l_cssValidationInterface)
        }
        return l_styles
    }
    static getInstance_1_HashMap(l_hashMap) {
        l_styles := BasicArrayListD().jinit_BasicArrayListD_0()
        return l_styles
    }
    static getInstance_1(a1) {
        if (JR.isA(a1, "BasicArrayList"))
            return this.getInstance_1_BasicArrayList(a1)
        if (JR.isA(a1, "HashMap"))
            return this.getInstance_1_HashMap(a1)
        return this.getInstance_1_BasicArrayList(a1)
    }
}


