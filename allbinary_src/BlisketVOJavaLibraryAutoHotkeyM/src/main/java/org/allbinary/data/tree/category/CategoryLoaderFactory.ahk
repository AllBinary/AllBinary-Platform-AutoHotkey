; Generated Code Do Not Modify
; package org.allbinary.data.tree.category

class CategoryLoaderFactory extends JObject {

    initFields_CategoryLoaderFactory() {
    }
    jinit_CategoryLoaderFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CategoryLoaderFactory()
        return this
    }
    static getInstance_1(l_categoryFactoryInterface) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            return CategoryLoader().jinit_CategoryLoader_1(l_categoryFactoryInterface)
        } catch Any as jcaughtN68865e {
            jcaughtN68865 := JR.caught(jcaughtN68865e)
            if (JR.instanceOf(jcaughtN68865, "Exception")) {
                l_e := jcaughtN68865
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "CategoryNodeFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN68865
            }
        }
    }
}


