; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.css.property.font

class FontFamilyValidation extends FontFamilyView {
    static jinterfaces := " ValidationInterface "
    f_logUtil := JNull

    initFields_FontFamilyValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_FontFamilyValidation_0() {
        this.jinit_FontFamilyView_0()
        this.initFields_FontFamilyValidation()
        return this
    }
    jinit_FontFamilyValidation_1(l_node) {
        this.jinit_FontFamilyView_1(l_node)
        this.initFields_FontFamilyValidation()
        return this
    }
    isValid_0() {
        try {
            l_valid := true
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("FontFamilyValidation", this, this.f_commonStrings.f_IS_VALID)
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("CssValidation: " . JR.str(l_valid)), this, this.f_commonStrings.f_IS_VALID)
            }
            return l_valid
        } catch Any as jcaughtN69242e {
            jcaughtN69242 := JR.caught(jcaughtN69242e)
            if (JR.instanceOf(jcaughtN69242, "Exception")) {
                l_e := jcaughtN69242
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate data", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN69242
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Css Font Family Property Validation Error")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN69772e {
            jcaughtN69772 := JR.caught(jcaughtN69772e)
            if (JR.instanceOf(jcaughtN69772, "Exception")) {
                l_e := jcaughtN69772
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation info error", this, "validationInfo()", l_e)
            }
            return "Error Validating Data"
            } else {
                throw jcaughtN69772
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
}


