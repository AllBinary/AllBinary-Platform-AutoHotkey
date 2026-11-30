; Generated Code Do Not Modify
; package org.allbinary.data.tables.category

class CategoryEntityFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CategoryEntityFactory")
            return
        CategoryEntityFactory.f_instance := CategoryEntityFactory().jinit_CategoryEntityFactory_0()
    }

    initFields_CategoryEntityFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return CategoryEntityFactory.f_instance
    }
    jinit_CategoryEntityFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CategoryEntityFactory()
        return this
    }
    getCategoryEntityInstance_0() {
        try {
            return CategoryEntity().jinit_CategoryEntity_0()
        } catch Any as jcaughtN71128e {
            jcaughtN71128 := JR.caught(jcaughtN71128e)
            if (JR.instanceOf(jcaughtN71128, "Exception")) {
                l_e := jcaughtN71128
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, "getCategoryEntityInstance()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71128
            }
        }
    }
}


