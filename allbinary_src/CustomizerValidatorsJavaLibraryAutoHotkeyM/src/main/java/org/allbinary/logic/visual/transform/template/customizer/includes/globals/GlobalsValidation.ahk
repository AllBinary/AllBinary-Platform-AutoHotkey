; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.customizer.includes.globals

class GlobalsValidation extends Validation {
    static jinterfaces := " DomNodeInterface "
    f_logUtil := JNull
    f_storeFrontInterface := JNull

    initFields_GlobalsValidation() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_GlobalsValidation_1_String(l_storeName) {
        this.jinit_Validation_0()
        this.initFields_GlobalsValidation()
        this.f_storeFrontInterface := StoreFrontFactory.getInstance_1(l_storeName)
        return this
    }
    jinit_GlobalsValidation_1_Document(l_document) {
        this.jinit_Validation_0()
        this.initFields_GlobalsValidation()
        throw JR.throwable(Exception().jinit_Exception_1(CommonStrings.getInstance_0().f_NOT_IMPLEMENTED))
    }
    isValid_0() {
        try {
            l_valid := true
            return l_valid
        } catch Any as jcaughtN70676e {
            jcaughtN70676 := JR.caught(jcaughtN70676e)
            if (JR.instanceOf(jcaughtN70676, "Exception")) {
                l_e := jcaughtN70676
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70676
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70954e {
            jcaughtN70954 := JR.caught(jcaughtN70954e)
            if (JR.instanceOf(jcaughtN70954, "Exception")) {
                l_e := jcaughtN70954
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_SQLTAGSERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN70954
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
        l_node := l_document.createElement_1(GlobalsData.f_NAME)
        l_node.appendChild_1(StoreFrontView().jinit_StoreFrontView_1(this.f_storeFrontInterface).toXmlNode_1(l_document))
        return l_node
    }
    jinit_GlobalsValidation_1(a1) {
        if (JR.isStr(a1))
            return this.jinit_GlobalsValidation_1_String(a1)
        if (JR.isA(a1, "Document"))
            return this.jinit_GlobalsValidation_1_Document(a1)
        return this.jinit_GlobalsValidation_1_String(a1)
    }
}


