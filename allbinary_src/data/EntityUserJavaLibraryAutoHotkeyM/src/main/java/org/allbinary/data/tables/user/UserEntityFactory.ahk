; Generated Code Do Not Modify
; package org.allbinary.data.tables.user

class UserEntityFactory extends JObject {

    initFields_UserEntityFactory() {
    }
    jinit_UserEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_UserEntityFactory()
        return this
    }
    static getInstance_0() {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return UserEntity().jinit_UserEntity_0()
        } catch Any as jcaughtN71485e {
            jcaughtN71485 := JR.caught(jcaughtN71485e)
            if (JR.instanceOf(jcaughtN71485, "Exception")) {
                l_e := jcaughtN71485
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "UserEntityFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN71485
            }
        }
    }
}


