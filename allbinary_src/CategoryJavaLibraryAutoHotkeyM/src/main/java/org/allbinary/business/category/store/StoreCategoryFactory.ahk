; Generated Code Do Not Modify
; package org.allbinary.business.category.store

class StoreCategoryFactory extends CategoryAbstractFactory {
    static jinterfaces := " CategoryFactoryInterface "
    f_logUtil := JNull
    f_transformInfoInterface := JNull

    initFields_StoreCategoryFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StoreCategoryFactory_1(l_transformInfoInterface) {
        this.jinit_CategoryAbstractFactory_0()
        this.initFields_StoreCategoryFactory()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_CATEGORY)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "StoreCategoryFactory(TransformInfoInterface transformInfoInterface)")
        }
        this.f_transformInfoInterface := l_transformInfoInterface
        return this
    }
    getRootInstance_0() {
        try {
            l_categoryPropertiesFactoryInterface := RootStoreCategoryPropertiesFactory().jinit_RootStoreCategoryPropertiesFactory_1(this.f_transformInfoInterface)
            return Category().jinit_Category_1(l_categoryPropertiesFactoryInterface)
        } catch Any as jcaughtN70956e {
            jcaughtN70956 := JR.caught(jcaughtN70956e)
            if (JR.instanceOf(jcaughtN70956, "Exception")) {
                l_e := jcaughtN70956
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(String, int)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN70956
            }
        }
    }
    getRootInstance_1(l_categoryPath) {
        try {
            l_level := CategoryUtil.getPathLevel_1(l_categoryPath)
            l_categoryPropertiesFactoryInterface := RootStoreCategoryPropertiesFactory().jinit_RootStoreCategoryPropertiesFactory_2(this.f_transformInfoInterface, l_categoryPath)
            return Category().jinit_Category_2(l_categoryPropertiesFactoryInterface, l_level)
        } catch Any as jcaughtN71266e {
            jcaughtN71266 := JR.caught(jcaughtN71266e)
            if (JR.instanceOf(jcaughtN71266, "Exception")) {
                l_e := jcaughtN71266
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(String, int)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71266
            }
        }
    }
    getRootInstanceFromNode_1(l_node) {
        try {
            l_categoryPropertiesFactoryInterface := RootStoreCategoryPropertiesFactory().jinit_RootStoreCategoryPropertiesFactory_2(this.f_transformInfoInterface, l_node)
            l_categoryPath := AbPath().jinit_AbPath_2(CategoryUtil.getNameFromNode_1(l_node), StringUtil.getInstance_0().f_EMPTY_STRING)
            l_level := CategoryUtil.getPathLevel_1(l_categoryPath)
            return Category().jinit_Category_2(l_categoryPropertiesFactoryInterface, l_level)
        } catch Any as jcaughtN71659e {
            jcaughtN71659 := JR.caught(jcaughtN71659e)
            if (JR.instanceOf(jcaughtN71659, "Exception")) {
                l_e := jcaughtN71659
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_ENTITYFACTORYERROR)) {
                this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "getInstance(String, int)", l_e)
            }
            return JNull
            } else {
                throw jcaughtN71659
            }
        }
    }
}


