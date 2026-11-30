; Generated Code Do Not Modify
; package org.allbinary.data.tables.log

class LogTableEntityFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "LogTableEntityFactory")
            return
        LogTableEntityFactory.f_instance := LogTableEntityFactory().jinit_LogTableEntityFactory_0()
    }

    initFields_LogTableEntityFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return LogTableEntityFactory.f_instance
    }
    jinit_LogTableEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_LogTableEntityFactory()
        return this
    }
    getLogTableEntityInstance_0() {
        try {
            return LogTableEntity().jinit_LogTableEntity_0()
        } catch Any as jcaughtN71102e {
            jcaughtN71102 := JR.caught(jcaughtN71102e)
            if (JR.instanceOf(jcaughtN71102, "Exception")) {
                l_e := jcaughtN71102
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71102
            }
        }
    }
}


