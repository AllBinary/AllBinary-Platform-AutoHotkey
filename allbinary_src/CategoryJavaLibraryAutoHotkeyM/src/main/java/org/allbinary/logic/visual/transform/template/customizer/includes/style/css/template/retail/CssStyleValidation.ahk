; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.includes.style.css.template.retail

class CssStyleValidation extends Validation {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_cssStyleElementVector := JNull

    initFields_CssStyleValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CssStyleValidation_0() {
        this.jinit_Validation_0()
        this.initFields_CssStyleValidation()
        this.f_cssStyleElementVector := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    jinit_CssStyleValidation_1_Document(l_document) {
        this.jinit_Validation_0()
        this.initFields_CssStyleValidation()
        this.f_cssStyleElementVector := StylesValidationFactory.getInstance_0().getInstance_1(l_document)
        return this
    }
    jinit_CssStyleValidation_1_HashMap(l_hashMap) {
        this.jinit_Validation_0()
        this.initFields_CssStyleValidation()
        this.f_cssStyleElementVector := StylesValidationFactory.getInstance_1(l_hashMap)
        return this
    }
    isValid_0() {
        try {
            l_isValid := true
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_IS_VALID)
            }
            l_size := this.f_cssStyleElementVector.size_0()
            l_i := 0
            jforN70906 := true
            while ((jforN70906 ? (jforN70906 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
                l_styleValidationInterface := this.f_cssStyleElementVector.get_1(l_i)
                if ((!l_styleValidationInterface.isValid_0().booleanValue_0())) {
                    l_isValid := false
                }
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("End: " . JR.str(l_isValid)), this, this.f_commonStrings.f_IS_VALID)
            }
            return l_isValid
        } catch Any as jcaughtN70684e {
            jcaughtN70684 := JR.caught(jcaughtN70684e)
            if (JR.instanceOf(jcaughtN70684, "Exception")) {
                l_e := jcaughtN70684
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70684
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN71468e {
            jcaughtN71468 := JR.caught(jcaughtN71468e)
            if (JR.instanceOf(jcaughtN71468, "Exception")) {
                l_e := jcaughtN71468
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN71468
            }
        }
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
        l_size := this.f_cssStyleElementVector.size_0()
        l_i := 0
        jforN72024 := true
        while ((jforN72024 ? (jforN72024 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_styleDomNodeInterface := this.f_cssStyleElementVector.get_1(l_i)
            l_styleNode.appendChild_1(l_styleDomNodeInterface.toXmlNode_1(l_document))
        }
        return l_node
    }
    jinit_CssStyleValidation_1(a1) {
        if (JR.isA(a1, "Document"))
            return this.jinit_CssStyleValidation_1_Document(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_CssStyleValidation_1_HashMap(a1)
        return this.jinit_CssStyleValidation_1_Document(a1)
    }
}


