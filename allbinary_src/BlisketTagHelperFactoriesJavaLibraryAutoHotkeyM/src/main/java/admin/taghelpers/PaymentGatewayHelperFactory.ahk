; Generated Code Do Not Modify
; package admin.taghelpers

class PaymentGatewayHelperFactory extends TagHelperFactory {
    f_logUtil := JNull

    initFields_PaymentGatewayHelperFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PaymentGatewayHelperFactory_0() {
        this.jinit_TagHelperFactory_0()
        this.initFields_PaymentGatewayHelperFactory()
        return this
    }
    getInstance_2(l_hashMap, l_pageContext) {
        try {
            return PaymentGatewayHelper().jinit_PaymentGatewayHelper_2(l_hashMap, l_pageContext)
        } catch Any as jcaughtN68895e {
            jcaughtN68895 := JR.caught(jcaughtN68895e)
            if (JR.instanceOf(jcaughtN68895, "Exception")) {
                l_e := jcaughtN68895
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68895
            }
        }
    }
}


