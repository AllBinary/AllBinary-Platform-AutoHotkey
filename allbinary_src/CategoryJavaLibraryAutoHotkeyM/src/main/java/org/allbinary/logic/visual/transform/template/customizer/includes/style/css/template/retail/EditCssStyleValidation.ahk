; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

class EditCssStyleValidation extends CssStyleValidation {
    static jinterfaces := " ValidationInterface DomNodeInterface "

    initFields_EditCssStyleValidation() {
    }
    jinit_EditCssStyleValidation_0() {
        this.jinit_CssStyleValidation_0()
        this.initFields_EditCssStyleValidation()
        return this
    }
    jinit_EditCssStyleValidation_1_Document(l_document) {
        this.jinit_CssStyleValidation_1(l_document)
        this.initFields_EditCssStyleValidation()
        return this
    }
    jinit_EditCssStyleValidation_1_HashMap(l_hashMap) {
        this.jinit_CssStyleValidation_1(l_hashMap)
        this.initFields_EditCssStyleValidation()
        return this
    }
    isValid_0() {
        return super.isValid_0()
    }
    validationInfo_0() {
        return super.validationInfo_0()
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    toXmlNode_1(l_document) {
        l_node := l_document.createElement_1(StylesData.getInstance_0().f_NAME)
        l_styleNode := l_document.createElement_1(StyleData.getInstance_0().f_NAME)
        l_node.appendChild_1(l_styleNode)
        l_styleNode.appendChild_1(ColorsView().jinit_ColorsView_0().toXmlNode_1(l_document))
        l_size := this.f_cssStyleElementVector.size_0()
        l_i := 0
        jforN68607 := true
        while ((jforN68607 ? (jforN68607 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_styleDomNodeInterface := this.f_cssStyleElementVector.get_1(l_i)
            l_styleNode.appendChild_1(l_styleDomNodeInterface.toXmlNode_1(l_document))
        }
        return l_node
    }
    jinit_EditCssStyleValidation_1(a1) {
        if (JR.isA(a1, "Document"))
            return this.jinit_EditCssStyleValidation_1_Document(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_EditCssStyleValidation_1_HashMap(a1)
        return this.jinit_EditCssStyleValidation_1_Document(a1)
    }
}


