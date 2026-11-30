; Generated Code Do Not Modify
; package org.allbinary.data.tables.user.quoterequest

class QuoteRequestEntityFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "QuoteRequestEntityFactory")
            return
        QuoteRequestEntityFactory.f_instance := QuoteRequestEntityFactory().jinit_QuoteRequestEntityFactory_0()
    }

    initFields_QuoteRequestEntityFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return QuoteRequestEntityFactory.f_instance
    }
    jinit_QuoteRequestEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_QuoteRequestEntityFactory()
        return this
    }
    getQuoteRequestEntityInstance_0() {
        try {
            return QuoteRequestEntity().jinit_QuoteRequestEntity_0()
        } catch Any as jcaughtN71303e {
            jcaughtN71303 := JR.caught(jcaughtN71303e)
            if (JR.instanceOf(jcaughtN71303, "Exception")) {
                l_e := jcaughtN71303
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71303
            }
        }
    }
}


