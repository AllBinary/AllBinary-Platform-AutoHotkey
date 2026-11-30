; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.widgets.title

class TitleNotRequiredValidation extends TitleView {
    static jinterfaces := " ValidationInterface "
    f_logUtil := JNull

    initFields_TitleNotRequiredValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TitleNotRequiredValidation_0() {
        this.jinit_TitleView_0()
        this.initFields_TitleNotRequiredValidation()
        return this
    }
    jinit_TitleNotRequiredValidation_1_Node(l_node) {
        this.jinit_TitleView_1(l_node)
        this.initFields_TitleNotRequiredValidation()
        return this
    }
    jinit_TitleNotRequiredValidation_1_HashMap(l_hashMap) {
        this.jinit_TitleView_1(l_hashMap)
        this.initFields_TitleNotRequiredValidation()
        return this
    }
    isValid_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_IS_VALID)
            }
            l_valid := true
            if ((!StringValidationUtil.getInstance_0().isValidNotRequired_3(this.getTitle_0(), 0, TitleData.getInstance_0().f_MAXLEN))) {
                l_valid := false
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                l_stringBuffer := StringMaker().jinit_StringMaker_0()
                l_stringBuffer.append_1("Title: ")
                l_stringBuffer.append_1(this.getTitle_0())
                l_stringBuffer.append_1("End: ")
                l_stringBuffer.appendboolean_1(l_valid)
                this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_IS_VALID)
            }
            return l_valid
        } catch Any as jcaughtN69628e {
            jcaughtN69628 := JR.caught(jcaughtN69628e)
            if (JR.instanceOf(jcaughtN69628, "Exception")) {
                l_e := jcaughtN69628
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN69628
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Title is not valid.")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70426e {
            jcaughtN70426 := JR.caught(jcaughtN70426e)
            if (JR.instanceOf(jcaughtN70426, "Exception")) {
                l_e := jcaughtN70426
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN70426
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    jinit_TitleNotRequiredValidation_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_TitleNotRequiredValidation_1_Node(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_TitleNotRequiredValidation_1_HashMap(a1)
        return this.jinit_TitleNotRequiredValidation_1_Node(a1)
    }
}


