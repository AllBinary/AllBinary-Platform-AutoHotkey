; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.widgets.title

class TitleValidation extends TitleView {
    static jinterfaces := " ValidationInterface "
    f_logUtil := JNull

    initFields_TitleValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_TitleValidation_0() {
        this.jinit_TitleView_0()
        this.initFields_TitleValidation()
        return this
    }
    jinit_TitleValidation_1_Node(l_node) {
        this.jinit_TitleView_1(l_node)
        this.initFields_TitleValidation()
        return this
    }
    jinit_TitleValidation_1_HashMap(l_hashMap) {
        this.jinit_TitleView_1(l_hashMap)
        this.initFields_TitleValidation()
        return this
    }
    isValid_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3("TitleValidation", this, this.f_commonStrings.f_IS_VALID)
            }
            l_valid := true
            if ((!StringValidationUtil.getInstance_0().isValidRequired_3(this.getTitle_0(), 1, TitleData.getInstance_0().f_MAXLEN))) {
                l_valid := false
            }
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
                this.f_logUtil.putF_3(("TitleValidation: " . JR.str(l_valid)), this, this.f_commonStrings.f_IS_VALID)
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
        } catch Any as jcaughtN70254e {
            jcaughtN70254 := JR.caught(jcaughtN70254e)
            if (JR.instanceOf(jcaughtN70254, "Exception")) {
                l_e := jcaughtN70254
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN70254
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    jinit_TitleValidation_1(a1) {
        if (JR.isA(a1, "Node"))
            return this.jinit_TitleValidation_1_Node(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_TitleValidation_1_HashMap(a1)
        return this.jinit_TitleValidation_1_Node(a1)
    }
}


