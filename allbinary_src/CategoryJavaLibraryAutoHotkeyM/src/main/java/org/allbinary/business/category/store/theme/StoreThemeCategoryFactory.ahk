; Generated Code Do Not Modify
; package org.allbinary.business.category.store.theme

class StoreThemeCategoryFactory extends JObject {
    static jinterfaces := " CategoryFactoryInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_transformInfoInterface := JNull

    initFields_StoreThemeCategoryFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_StoreThemeCategoryFactory_1(l_transformInfoInterface) {
        this.jinit_JObject_0()
        this.initFields_StoreThemeCategoryFactory()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")
        }
        this.f_transformInfoInterface := l_transformInfoInterface
        return this
    }
    getRootInstance_0() {
        try {
            l_categoryPropertiesFactoryInterface := RootStoreThemeCategoryPropertiesFactory().jinit_RootStoreThemeCategoryPropertiesFactory_1(this.f_transformInfoInterface)
            return StoreThemeCategory().jinit_StoreThemeCategory_3(this.f_transformInfoInterface, l_categoryPropertiesFactoryInterface, 0)
        } catch Any as jcaughtN71169e {
            jcaughtN71169 := JR.caught(jcaughtN71169e)
            if (JR.instanceOf(jcaughtN71169, "Exception")) {
                l_e := jcaughtN71169
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getRootInstance()", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71169
            }
        }
    }
    getRootInstance_1(l_categoryAbPath) {
        try {
            l_level := CategoryUtil.getPathLevel_1(l_categoryAbPath)
            l_categoryPropertiesFactoryInterface := RootStoreThemeCategoryPropertiesFactory().jinit_RootStoreThemeCategoryPropertiesFactory_2(this.f_transformInfoInterface, l_categoryAbPath)
            return StoreThemeCategory().jinit_StoreThemeCategory_3(this.f_transformInfoInterface, l_categoryPropertiesFactoryInterface, l_level)
        } catch Any as jcaughtN71494e {
            jcaughtN71494 := JR.caught(jcaughtN71494e)
            if (JR.instanceOf(jcaughtN71494, "Exception")) {
                l_e := jcaughtN71494
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getRootInstance(String)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71494
            }
        }
    }
    getRootInstanceFromNode_1(l_node) {
        try {
            l_categoryPropertiesFactoryInterface := RootStoreThemeCategoryPropertiesFactory().jinit_RootStoreThemeCategoryPropertiesFactory_2(this.f_transformInfoInterface, l_node)
            l_categoryPath := AbPath().jinit_AbPath_2(CategoryUtil.getNameFromNode_1(l_node), StringUtil.getInstance_0().f_EMPTY_STRING)
            l_level := CategoryUtil.getPathLevel_1(l_categoryPath)
            return StoreThemeCategory().jinit_StoreThemeCategory_4(this.f_transformInfoInterface, l_node, l_categoryPropertiesFactoryInterface, l_level)
        } catch Any as jcaughtN71901e {
            jcaughtN71901 := JR.caught(jcaughtN71901e)
            if (JR.instanceOf(jcaughtN71901, "Exception")) {
                l_e := jcaughtN71901
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getRootInstance(node)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71901
            }
        }
    }
    getInstance_2_String_int(l_categoryPath, l_level) {
        try {
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(l_categoryPath)
            return StoreThemeCategory().jinit_StoreThemeCategory_3(this.f_transformInfoInterface, l_categoryPropertiesFactoryInterface, l_level)
        } catch Any as jcaughtN72405e {
            jcaughtN72405 := JR.caught(jcaughtN72405e)
            if (JR.instanceOf(jcaughtN72405, "Exception")) {
                l_e := jcaughtN72405
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(String, int)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN72405
            }
        }
    }
    getInstance_3_CategoryInterface_CategoryInterface_String(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPath) {
        try {
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(l_categoryPath)
            return StoreThemeCategory().jinit_StoreThemeCategory_4(this.f_transformInfoInterface, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface)
        } catch Any as jcaughtN72764e {
            jcaughtN72764 := JR.caught(jcaughtN72764e)
            if (JR.instanceOf(jcaughtN72764, "Exception")) {
                l_e := jcaughtN72764
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface , String, int)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN72764
            }
        }
    }
    getInstance_2_Node_int(l_node, l_level) {
        try {
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(l_node)
            return StoreThemeCategory().jinit_StoreThemeCategory_3(this.f_transformInfoInterface, l_categoryPropertiesFactoryInterface, l_level)
        } catch Any as jcaughtN73149e {
            jcaughtN73149 := JR.caught(jcaughtN73149e)
            if (JR.instanceOf(jcaughtN73149, "Exception")) {
                l_e := jcaughtN73149
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(Node, int)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN73149
            }
        }
    }
    getInstance_3_CategoryInterface_CategoryInterface_Node(l_rootCategoryInterface, l_parentCategoryInterface, l_node) {
        try {
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(l_node)
            return StoreThemeCategory().jinit_StoreThemeCategory_4(this.f_transformInfoInterface, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface)
        } catch Any as jcaughtN73504e {
            jcaughtN73504 := JR.caught(jcaughtN73504e)
            if (JR.instanceOf(jcaughtN73504, "Exception")) {
                l_e := jcaughtN73504
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, Node, int)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN73504
            }
        }
    }
    getInstance_2_HashMap_int(l_categoryPropertiesHashMap, l_level) {
        try {
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(l_categoryPropertiesHashMap)
            return StoreThemeCategory().jinit_StoreThemeCategory_3(this.f_transformInfoInterface, l_categoryPropertiesFactoryInterface, l_level)
        } catch Any as jcaughtN73885e {
            jcaughtN73885 := JR.caught(jcaughtN73885e)
            if (JR.instanceOf(jcaughtN73885, "Exception")) {
                l_e := jcaughtN73885
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(HashMap)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN73885
            }
        }
    }
    getInstance_3_CategoryInterface_CategoryInterface_HashMap(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap) {
        try {
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(l_categoryPropertiesHashMap)
            return StoreThemeCategory().jinit_StoreThemeCategory_4(this.f_transformInfoInterface, l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface)
        } catch Any as jcaughtN74244e {
            jcaughtN74244 := JR.caught(jcaughtN74244e)
            if (JR.instanceOf(jcaughtN74244, "Exception")) {
                l_e := jcaughtN74244
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, HashMap)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN74244
            }
        }
    }
    getInstance_2(a1, a2) {
        if (JR.isStr(a1) && JR.isInt(a2))
            return this.getInstance_2_String_int(a1, a2)
        if (JR.isA(a1, "Node") && JR.isInt(a2))
            return this.getInstance_2_Node_int(a1, a2)
        if (JR.isA(a1, "HashMap") && JR.isInt(a2))
            return this.getInstance_2_HashMap_int(a1, a2)
        return this.getInstance_2_String_int(a1, a2)
    }
    getInstance_3(a1, a2, a3) {
        if (JR.isA(a1, "CategoryInterface") && JR.isA(a2, "CategoryInterface") && JR.isStr(a3))
            return this.getInstance_3_CategoryInterface_CategoryInterface_String(a1, a2, a3)
        if (JR.isA(a1, "CategoryInterface") && JR.isA(a2, "CategoryInterface") && JR.isA(a3, "Node"))
            return this.getInstance_3_CategoryInterface_CategoryInterface_Node(a1, a2, a3)
        if (JR.isA(a1, "CategoryInterface") && JR.isA(a2, "CategoryInterface") && JR.isA(a3, "HashMap"))
            return this.getInstance_3_CategoryInterface_CategoryInterface_HashMap(a1, a2, a3)
        return this.getInstance_3_CategoryInterface_CategoryInterface_String(a1, a2, a3)
    }
}


