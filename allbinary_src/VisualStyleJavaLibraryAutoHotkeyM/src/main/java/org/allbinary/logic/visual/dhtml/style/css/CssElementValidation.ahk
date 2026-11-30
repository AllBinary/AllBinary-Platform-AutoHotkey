; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.style.css

class CssElementValidation extends CssElementView {
    static jinterfaces := " ValidationInterface "
    f_logUtil := JNull

    initFields_CssElementValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CssElementValidation_0() {
        this.jinit_CssElementView_0()
        this.initFields_CssElementValidation()
        return this
    }
    jinit_CssElementValidation_1(l_node) {
        this.jinit_CssElementView_1(l_node)
        this.initFields_CssElementValidation()
        return this
    }
    isValid_0() {
        try {
            l_valid := true
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("CssElementValidation", this, this.f_commonStrings.f_IS_VALID)
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("CssElementValidation: " . JR.str(l_valid)), this, this.f_commonStrings.f_IS_VALID)
            }
            return l_valid
        } catch Any as jcaughtN69209e {
            jcaughtN69209 := JR.caught(jcaughtN69209e)
            if (JR.instanceOf(jcaughtN69209, "Exception")) {
                l_e := jcaughtN69209
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate data", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN69209
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.getValue_0())
            l_stringBuffer.append_1(" Css Style is not valid.")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN69728e {
            jcaughtN69728 := JR.caught(jcaughtN69728e)
            if (JR.instanceOf(jcaughtN69728, "Exception")) {
                l_e := jcaughtN69728
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation info error", this, "validationInfo()", l_e)
            }
            return "Error Validating Data"
            } else {
                throw jcaughtN69728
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


