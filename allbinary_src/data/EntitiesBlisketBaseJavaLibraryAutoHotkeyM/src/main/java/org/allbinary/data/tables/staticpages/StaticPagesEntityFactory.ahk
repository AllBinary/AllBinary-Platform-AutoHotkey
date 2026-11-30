; Generated Code Do Not Modify
; package org.allbinary.data.tables.staticpages

class StaticPagesEntityFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "StaticPagesEntityFactory")
            return
        StaticPagesEntityFactory.f_instance := StaticPagesEntityFactory().jinit_StaticPagesEntityFactory_0()
    }

    initFields_StaticPagesEntityFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return StaticPagesEntityFactory.f_instance
    }
    jinit_StaticPagesEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_StaticPagesEntityFactory()
        return this
    }
    getStaticPagesEntityInstance_0() {
        try {
            return StaticPagesEntity().jinit_StaticPagesEntity_0()
        } catch Any as jcaughtN71300e {
            jcaughtN71300 := JR.caught(jcaughtN71300e)
            if (JR.instanceOf(jcaughtN71300, "Exception")) {
                l_e := jcaughtN71300
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71300
            }
        }
    }
}


