; Generated Code Do Not Modify
; package admin.taghelpers

class PaymentProcessHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_PaymentProcessHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentProcessHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_PaymentProcessHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return PaymentProcessHelper().jinit_PaymentProcessHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68697e {
            jcaughtN68697 := JR.caught(jcaughtN68697e)
            if (JR.instanceOf(jcaughtN68697, "Exception")) {
                l_e := jcaughtN68697
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68697
            }
        }
    }
}


