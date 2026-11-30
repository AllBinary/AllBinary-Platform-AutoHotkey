; Generated Code Do Not Modify
; package views.admin.storefront.statistics

class ValidationStoreFrontStatisticsView extends StoreFrontStatisticsComponent {
    static jinterfaces := " ValidationComponentInterface "
    f_logUtil := JNull
    f_newStoreFrontInterface := JNull

    initFields_ValidationStoreFrontStatisticsView() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_ValidationStoreFrontStatisticsView_1(l_transformInfoInterface) {
        this.jinit_StoreFrontStatisticsComponent_1(l_transformInfoInterface)
        this.initFields_ValidationStoreFrontStatisticsView()
        return this
    }
    isValid_0() {
        try {
            l_valid := true
            return l_valid
        } catch Any as jcaughtN70631e {
            jcaughtN70631 := JR.caught(jcaughtN70631e)
            if (JR.instanceOf(jcaughtN70631, "Exception")) {
                l_e := jcaughtN70631
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to validate form", this, this.f_commonStrings.f_IS_VALID, l_e)
            }
            return false
            } else {
                throw jcaughtN70631
            }
        }
    }
    validationInfo_0() {
        try {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1("Never")
            return l_stringBuffer.toString_0()
        } catch Any as jcaughtN70901e {
            jcaughtN70901 := JR.caught(jcaughtN70901e)
            if (JR.instanceOf(jcaughtN70901, "Exception")) {
                l_e := jcaughtN70901
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEWERROR)) {
                this.f_logUtil.put_4("Failed to generate validation error info", this, "validationInfo()", l_e)
            }
            return "Error Validating Form"
            } else {
                throw jcaughtN70901
            }
        }
    }
    toValidationInfoDoc_0() {
        return JNull
    }
    toValidationInfoNode_1(l_document) {
        return JNull
    }
    getTransformInfoInterface_0() {
        return super.getTransformInfoInterface_0()
    }
}


