; Generated Code Do Not Modify
; package org.allbinary.business.category.properties.root.store.theme

class RootStoreThemeCategoryPropertiesFactory extends JObject {
    static jinterfaces := " CategoryPropertiesFactoryInterface "
    f_logUtil := JNull
    f_categoryPropertiesInterface := JNull

    initFields_RootStoreThemeCategoryPropertiesFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_RootStoreThemeCategoryPropertiesFactory_1(l_transformInfoInterface) {
        this.jinit_JObject_0()
        this.initFields_RootStoreThemeCategoryPropertiesFactory()
        this.f_categoryPropertiesInterface := RootStoreThemeCategoryProperties().jinit_RootStoreThemeCategoryProperties_1(l_transformInfoInterface)
        return this
    }
    jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_AbPath(l_transformInfoInterface, l_abPath) {
        this.jinit_JObject_0()
        this.initFields_RootStoreThemeCategoryPropertiesFactory()
        this.f_categoryPropertiesInterface := RootStoreThemeCategoryProperties().jinit_RootStoreThemeCategoryProperties_2(l_transformInfoInterface, l_abPath)
        return this
    }
    jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_Node(l_transformInfoInterface, l_node) {
        this.jinit_JObject_0()
        this.initFields_RootStoreThemeCategoryPropertiesFactory()
        this.f_categoryPropertiesInterface := RootStoreThemeCategoryProperties().jinit_RootStoreThemeCategoryProperties_2(l_transformInfoInterface, l_node)
        return this
    }
    jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_HashMap(l_transformInfoInterface, l_categoryPropertiesHashMap) {
        this.jinit_JObject_0()
        this.initFields_RootStoreThemeCategoryPropertiesFactory()
        this.f_categoryPropertiesInterface := RootStoreThemeCategoryProperties().jinit_RootStoreThemeCategoryProperties_2(l_transformInfoInterface, l_categoryPropertiesHashMap)
        return this
    }
    getInstance_0() {
        try {
            return this.f_categoryPropertiesInterface
        } catch Any as jcaughtN70503e {
            jcaughtN70503 := JR.caught(jcaughtN70503e)
            if (JR.instanceOf(jcaughtN70503, "Exception")) {
                l_e := jcaughtN70503
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN70503
            }
        }
    }
    jinit_RootStoreThemeCategoryPropertiesFactory_2(a1, a2) {
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "AbPath"))
            return this.jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_AbPath(a1, a2)
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "Node"))
            return this.jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_Node(a1, a2)
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "HashMap"))
            return this.jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_HashMap(a1, a2)
        return this.jinit_RootStoreThemeCategoryPropertiesFactory_2_TransformInfoInterface_AbPath(a1, a2)
    }
}


