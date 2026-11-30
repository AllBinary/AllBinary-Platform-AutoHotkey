; Generated Code Do Not Modify
; package org.allbinary.business.category

class CategoryAbstractFactory extends JObject {
    static jinterfaces := " CategoryFactoryInterface "
    f_logUtil := JNull
    f_commonStrings := JNull

    initFields_CategoryAbstractFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_CategoryAbstractFactory_0() {
        this.jinit_JObject_0()
        this.initFields_CategoryAbstractFactory()
        return this
    }
    getRootInstance_0() {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getRootInstance_1(l_categoryAbPath) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getRootInstanceFromNode_1(l_node) {
        throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
    }
    getInstance_1_String(l_categoryName) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getInstance(String)")
            }
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(l_categoryName)
            return Category().jinit_Category_1(l_categoryPropertiesFactoryInterface)
        } catch Any as jcaughtN70417e {
            jcaughtN70417 := JR.caught(jcaughtN70417e)
            if (JR.instanceOf(jcaughtN70417, "Exception")) {
                l_e := jcaughtN70417
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(String, int)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN70417
            }
        }
    }
    getInstance_3_CategoryInterface_CategoryInterface_String(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryName) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getInstance(CategoryInterface, CategoryInterface, String)")
            }
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(l_categoryName)
            return Category().jinit_Category_3(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface)
        } catch Any as jcaughtN70858e {
            jcaughtN70858 := JR.caught(jcaughtN70858e)
            if (JR.instanceOf(jcaughtN70858, "Exception")) {
                l_e := jcaughtN70858
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface , String, int)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN70858
            }
        }
    }
    getInstance_1_Node(l_node) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getInstance(Node)")
            }
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(l_node)
            return Category().jinit_Category_1(l_categoryPropertiesFactoryInterface)
        } catch Any as jcaughtN71349e {
            jcaughtN71349 := JR.caught(jcaughtN71349e)
            if (JR.instanceOf(jcaughtN71349, "Exception")) {
                l_e := jcaughtN71349
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(Node, int)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71349
            }
        }
    }
    getInstance_3_CategoryInterface_CategoryInterface_Node(l_rootCategoryInterface, l_parentCategoryInterface, l_node) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getInstance(CategoryInterface, CategoryInterface, Node)")
            }
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(l_node)
            return Category().jinit_Category_3(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface)
        } catch Any as jcaughtN71786e {
            jcaughtN71786 := JR.caught(jcaughtN71786e)
            if (JR.instanceOf(jcaughtN71786, "Exception")) {
                l_e := jcaughtN71786
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, Node, int)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71786
            }
        }
    }
    getInstance_3_CategoryInterface_CategoryInterface_HashMap(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesHashMap) {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "getInstance(CategoryInterface, CategoryInterface, HashMap)")
            }
            l_categoryPropertiesFactoryInterface := CategoryPropertiesFactory().jinit_CategoryPropertiesFactory_1(l_categoryPropertiesHashMap)
            return Category().jinit_Category_3(l_rootCategoryInterface, l_parentCategoryInterface, l_categoryPropertiesFactoryInterface)
        } catch Any as jcaughtN72274e {
            jcaughtN72274 := JR.caught(jcaughtN72274e)
            if (JR.instanceOf(jcaughtN72274, "Exception")) {
                l_e := jcaughtN72274
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, HashMap)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN72274
            }
        }
    }
    getInstance_1(a1) {
        if (JR.isStr(a1))
            return this.getInstance_1_String(a1)
        if (JR.isA(a1, "Node"))
            return this.getInstance_1_Node(a1)
        return this.getInstance_1_String(a1)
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


