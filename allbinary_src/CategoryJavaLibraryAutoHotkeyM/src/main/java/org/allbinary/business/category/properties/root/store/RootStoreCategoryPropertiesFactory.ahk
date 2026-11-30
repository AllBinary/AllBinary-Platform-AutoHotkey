; Generated Code Do Not Modify
; package org.allbinary.business.category.properties.root.store

class RootStoreCategoryPropertiesFactory extends JObject {
    static jinterfaces := " CategoryPropertiesFactoryInterface "
    f_logUtil := JNull
    f_categoryPropertiesInterface := JNull

    initFields_RootStoreCategoryPropertiesFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_RootStoreCategoryPropertiesFactory_1(l_transformInfoInterface) {
        this.jinit_JObject_0()
        this.initFields_RootStoreCategoryPropertiesFactory()
        this.f_categoryPropertiesInterface := RootStoreCategoryProperties().jinit_RootStoreCategoryProperties_1(l_transformInfoInterface)
        return this
    }
    jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_AbPath(l_transformInfoInterface, l_abPath) {
        this.jinit_JObject_0()
        this.initFields_RootStoreCategoryPropertiesFactory()
        this.f_categoryPropertiesInterface := RootStoreCategoryProperties().jinit_RootStoreCategoryProperties_2(l_transformInfoInterface, l_abPath)
        return this
    }
    jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_Node(l_transformInfoInterface, l_node) {
        this.jinit_JObject_0()
        this.initFields_RootStoreCategoryPropertiesFactory()
        this.f_categoryPropertiesInterface := RootStoreCategoryProperties().jinit_RootStoreCategoryProperties_2(l_transformInfoInterface, l_node)
        return this
    }
    jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_HashMap(l_transformInfoInterface, l_categoryPropertiesHashMap) {
        this.jinit_JObject_0()
        this.initFields_RootStoreCategoryPropertiesFactory()
        this.f_categoryPropertiesInterface := RootStoreCategoryProperties().jinit_RootStoreCategoryProperties_2(l_transformInfoInterface, l_categoryPropertiesHashMap)
        return this
    }
    getInstance_0() {
        try {
            return this.f_categoryPropertiesInterface
        } catch Any as jcaughtN70472e {
            jcaughtN70472 := JR.caught(jcaughtN70472e)
            if (JR.instanceOf(jcaughtN70472, "Exception")) {
                l_e := jcaughtN70472
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN70472
            }
        }
    }
    jinit_RootStoreCategoryPropertiesFactory_2(a1, a2) {
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "AbPath"))
            return this.jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_AbPath(a1, a2)
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "Node"))
            return this.jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_Node(a1, a2)
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "HashMap"))
            return this.jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_HashMap(a1, a2)
        return this.jinit_RootStoreCategoryPropertiesFactory_2_TransformInfoInterface_AbPath(a1, a2)
    }
}


