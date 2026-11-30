; Generated Code Do Not Modify
; package org.allbinary.globals

class UrlGlobalsViewFactory extends JObject {

    initFields_UrlGlobalsViewFactory() {
    }
    jinit_UrlGlobalsViewFactory_0() {
        this.jinit_JObject_0()
        this.initFields_UrlGlobalsViewFactory()
        return this
    }
    static getInstance_0() {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return UrlGlobalsView().jinit_UrlGlobalsView_0()
        } catch Any as jcaughtN68385e {
            jcaughtN68385 := JR.caught(jcaughtN68385e)
            if (JR.instanceOf(jcaughtN68385, "Exception")) {
                l_e := jcaughtN68385
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_FACTORYERROR)) {
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "GlobalsViewFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68385
            }
        }
    }
}


