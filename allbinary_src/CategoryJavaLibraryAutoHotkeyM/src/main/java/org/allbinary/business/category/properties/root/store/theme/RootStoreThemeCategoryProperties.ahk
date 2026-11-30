; Generated Code Do Not Modify
; package org.allbinary.business.category.properties.root.store.theme

class RootStoreThemeCategoryProperties extends RootStoreCategoryProperties {

    initFields_RootStoreThemeCategoryProperties() {
    }
    jinit_RootStoreThemeCategoryProperties_1(l_transformInfoInterface) {
        this.jinit_RootStoreCategoryProperties_1(l_transformInfoInterface)
        this.initFields_RootStoreThemeCategoryProperties()
        return this
    }
    jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_AbPath(l_transformInfoInterface, l_abPath) {
        this.jinit_RootStoreCategoryProperties_2(l_transformInfoInterface, l_abPath)
        this.initFields_RootStoreThemeCategoryProperties()
        return this
    }
    jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_Node(l_transformInfoInterface, l_node) {
        this.jinit_RootStoreCategoryProperties_2(l_transformInfoInterface, l_node)
        this.initFields_RootStoreThemeCategoryProperties()
        return this
    }
    jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_HashMap(l_transformInfoInterface, l_categoryPropertiesHashMap) {
        this.jinit_RootStoreCategoryProperties_2(l_transformInfoInterface, l_categoryPropertiesHashMap)
        this.initFields_RootStoreThemeCategoryProperties()
        return this
    }
    initPath_0() {
        l_transformInfoHttpStoreInterface := this.f_transformInfoInterface
        l_storeFrontInterface := StoreFrontFactory.getInstance_1(l_transformInfoHttpStoreInterface.getStoreName_0())
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_XSLPATH)
        l_stringBuffer.append_1(l_storeFrontInterface.getName_0())
        l_stringBuffer.append_1(AbPathData.getInstance_0().f_SEPARATOR)
        l_stringBuffer.append_1(FREEBLISKET_PATH_GLOBALS.getInstance_0().f_THEMEPATH)
        l_abPath := AbPath().jinit_AbPath_2(l_stringBuffer.toString_0(), StringUtil.getInstance_0().f_EMPTY_STRING)
        l_httpServletRequest := l_transformInfoHttpStoreInterface.getPageContext_0().getRequest_0()
        this.f_webAppAbPath := AbPath().jinit_AbPath_2((JR.str(l_httpServletRequest.getContextPath_0()) . l_abPath.toString_0()), StringUtil.getInstance_0().f_EMPTY_STRING)
        this.setRootFilePath_1(AbPath().jinit_AbPath_2((URLGLOBALS.getMainPath_0() . l_abPath.toString_0()), StringUtil.getInstance_0().f_EMPTY_STRING))
    }
    jinit_RootStoreThemeCategoryProperties_2(a1, a2) {
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "AbPath"))
            return this.jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_AbPath(a1, a2)
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "Node"))
            return this.jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_Node(a1, a2)
        if (JR.isA(a1, "TransformInfoInterface") && JR.isA(a2, "HashMap"))
            return this.jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_HashMap(a1, a2)
        return this.jinit_RootStoreThemeCategoryProperties_2_TransformInfoInterface_AbPath(a1, a2)
    }
}


