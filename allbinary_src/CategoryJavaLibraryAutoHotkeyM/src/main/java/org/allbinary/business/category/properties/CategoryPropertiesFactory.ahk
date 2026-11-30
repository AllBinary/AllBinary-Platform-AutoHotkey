; Generated Code Do Not Modify
; package org.allbinary.business.category.properties

class CategoryPropertiesFactory extends JObject {
    static jinterfaces := " CategoryPropertiesFactoryInterface "
    f_logUtil := JNull
    f_categoryPropertiesInterface := JNull

    initFields_CategoryPropertiesFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_CategoryPropertiesFactory_1_String(l_name) {
        this.jinit_JObject_0()
        this.initFields_CategoryPropertiesFactory()
        this.f_categoryPropertiesInterface := CategoryProperties().jinit_CategoryProperties_1(l_name)
        return this
    }
    jinit_CategoryPropertiesFactory_1_Node(l_node) {
        this.jinit_JObject_0()
        this.initFields_CategoryPropertiesFactory()
        this.f_categoryPropertiesInterface := CategoryProperties().jinit_CategoryProperties_1(l_node)
        return this
    }
    jinit_CategoryPropertiesFactory_1_HashMap(l_categoryPropertiesHashMap) {
        this.jinit_JObject_0()
        this.initFields_CategoryPropertiesFactory()
        this.f_categoryPropertiesInterface := CategoryProperties().jinit_CategoryProperties_1(l_categoryPropertiesHashMap)
        return this
    }
    getInstance_0() {
        try {
            return this.f_categoryPropertiesInterface
        } catch Any as jcaughtN69602e {
            jcaughtN69602 := JR.caught(jcaughtN69602e)
            if (JR.instanceOf(jcaughtN69602, "Exception")) {
                l_e := jcaughtN69602
            l_commonStrings := CommonStrings.getInstance_0()
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_GET_INSTANCE, l_e)
            }
            return JNull
            } else {
                throw jcaughtN69602
            }
        }
    }
    jinit_CategoryPropertiesFactory_1(a1) {
        if (JR.isStr(a1))
            return this.jinit_CategoryPropertiesFactory_1_String(a1)
        if (JR.isA(a1, "Node"))
            return this.jinit_CategoryPropertiesFactory_1_Node(a1)
        if (JR.isA(a1, "HashMap"))
            return this.jinit_CategoryPropertiesFactory_1_HashMap(a1)
        return this.jinit_CategoryPropertiesFactory_1_String(a1)
    }
}


