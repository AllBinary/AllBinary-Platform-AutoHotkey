; Generated Code Do Not Modify
; package org.allbinary.logic.visual.theme

class ThemesValidation extends Validation {
    static jinterfaces := " DomNodeInterface "
    f_themeVector := JNull

    initFields_ThemesValidation() {
    }
    jinit_ThemesValidation_0() {
        this.jinit_Validation_0()
        this.initFields_ThemesValidation()
        this.f_themeVector := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    jinit_ThemesValidation_1_Node(l_node) {
        this.jinit_Validation_0()
        this.initFields_ThemesValidation()
        return this
    }
    jinit_ThemesValidation_1_HashMap(l_hashMap) {
        this.jinit_Validation_0()
        this.initFields_ThemesValidation()
        return this
    }
    isValid_0() {
        return true
    }
    validationInfo_0() {
        return JNull
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(ThemesData.getInstance_0().f_NAME)
        l_size := this.f_themeVector.size_0()
        l_i := 0
        jforN68932 := true
        while ((jforN68932 ? (jforN68932 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_themeDomNodeInterface := this.f_themeVector.get_1(l_i)
            l_node.appendChild_1(l_themeDomNodeInterface.toXmlNode_1(l_document))
        }
        return l_node
    }
    jinit_ThemesValidation_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_ThemesValidation_1_Node(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_ThemesValidation_1_HashMap(a1)
        return this.jinit_ThemesValidation_1_Node(a1)
    }
}


