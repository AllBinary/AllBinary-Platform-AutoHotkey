; Generated Code Do Not Modify
; package org.allbinary.data.tables.transform.info

class TransformInfoEntityFactory extends JObject {

    initFields_TransformInfoEntityFactory() {
    }
    jinit_TransformInfoEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfoEntityFactory()
        return this
    }
    static getInstance_3(l_transformInfoObjectConfigGeneratorFactoryInterface, l_transformInfoObjectConfigAndManipulatorFactoryInterface, l_transformInfoFactoryInterface) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return TransformInfoEntity().jinit_TransformInfoEntity_3(l_transformInfoObjectConfigGeneratorFactoryInterface, l_transformInfoObjectConfigAndManipulatorFactoryInterface, l_transformInfoFactoryInterface)
        } catch Any as jcaughtN71584e {
            jcaughtN71584 := JR.caught(jcaughtN71584e)
            if (JR.instanceOf(jcaughtN71584, "Exception")) {
                l_e := jcaughtN71584
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "TransformInfoEntityFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71584
            }
        }
    }
}


