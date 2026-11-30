; Generated Code Do Not Modify
; package org.allbinary.data.tables.workflow

class WorkFlowEntityFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "WorkFlowEntityFactory")
            return
        WorkFlowEntityFactory.f_instance := WorkFlowEntityFactory().jinit_WorkFlowEntityFactory_0()
    }

    initFields_WorkFlowEntityFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return WorkFlowEntityFactory.f_instance
    }
    jinit_WorkFlowEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_WorkFlowEntityFactory()
        return this
    }
    create2_0() {
        try {
            return WorkFlowEntity().jinit_WorkFlowEntity_0()
        } catch Any as jcaughtN71170e {
            jcaughtN71170 := JR.caught(jcaughtN71170e)
            if (JR.instanceOf(jcaughtN71170, "Exception")) {
                l_e := jcaughtN71170
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71170
            }
        }
    }
}


