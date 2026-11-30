; Generated Code Do Not Modify
; package org.allbinary.business.category.properties

class CategoryPropertiesValidationView extends CategoryPropertiesView {
    static jinterfaces := " ValidationInterface "
    f_logUtil := JNull

    initFields_CategoryPropertiesValidationView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CategoryPropertiesValidationView_1(l_categoryPropertiesInterface) {
        this.jinit_CategoryPropertiesView_1(l_categoryPropertiesInterface)
        this.initFields_CategoryPropertiesValidationView()
        return this
    }
    isValid_0() {
        return this.f_categoryPropertiesInterface.isValid_0()
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(this.f_categoryPropertiesInterface.validationInfo_0())
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN69092e {
            jcaughtN69092 := JR.caught(jcaughtN69092e)
            if (JR.instanceOf(jcaughtN69092, "Exception")) {
                l_e := jcaughtN69092
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation info error", this, "validationInfo()", l_e)
            }
            return "Error Validating Data"
            } else {
                throw jcaughtN69092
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


