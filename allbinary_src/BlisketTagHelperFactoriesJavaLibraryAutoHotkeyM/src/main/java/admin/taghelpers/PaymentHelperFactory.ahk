; Generated Code Do Not Modify
; package admin.taghelpers

class PaymentHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_PaymentHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_PaymentHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return PaymentHelper().jinit_PaymentHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN85544e {
            jcaughtN85544 := JR.caught(jcaughtN85544e)
            if (JR.instanceOf(jcaughtN85544, "Exception")) {
                l_e := jcaughtN85544
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN85544
            }
        }
    }
}


