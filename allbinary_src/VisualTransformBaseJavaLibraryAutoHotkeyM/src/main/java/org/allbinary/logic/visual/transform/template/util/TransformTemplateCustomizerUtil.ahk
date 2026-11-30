; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template.util

class TransformTemplateCustomizerUtil extends JObject {
    f_logUtil := JNull
    f_CUSTOMIZER_NAME := JNull
    f_BODY_VIEWNAMEKEY := JNull
    f_TITLE_VIEWNAMEKEY := JNull
    f_GLOBALS_NEW := JNull
    f_GLOBALS_INSERT := JNull
    f_GLOBALS_DELETE := JNull
    f_GLOBALS_EDIT := JNull
    f_GLOBALS_UPDATE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformTemplateCustomizerUtil")
            return
        TransformTemplateCustomizerUtil.f_instance := TransformTemplateCustomizerUtil().jinit_TransformTemplateCustomizerUtil_0()
    }

    initFields_TransformTemplateCustomizerUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return TransformTemplateCustomizerUtil.f_instance
    }
    jinit_TransformTemplateCustomizerUtil_0() {
        this.jinit_JObject_0()
        this.initFields_TransformTemplateCustomizerUtil()
        l_commonStrings := CommonStrings.getInstance_0()
        l_SPACE := CommonSeps.getInstance_0().f_SPACE
        this.f_CUSTOMIZER_NAME := (l_SPACE . CustomizerTransformInfoData.f_NAME)
        this.f_BODY_VIEWNAMEKEY := (l_SPACE . BodyData.getInstance_0().f_VIEWNAMEKEY)
        this.f_TITLE_VIEWNAMEKEY := (l_SPACE . TitleData.getInstance_0().f_VIEWNAMEKEY)
        this.f_GLOBALS_NEW := (GLOBALS2.f_NEW . l_SPACE)
        this.f_GLOBALS_INSERT := (l_commonStrings.f_INSERT . l_SPACE)
        this.f_GLOBALS_DELETE := (l_commonStrings.f_DELETE_6 . l_SPACE)
        this.f_GLOBALS_EDIT := (GLOBALS2.f_EDIT . l_SPACE)
        this.f_GLOBALS_UPDATE := (l_commonStrings.f_UPDATE . l_SPACE)
        return this
    }
    getPageNameHack_2(l_viewName, l_storeName) {
        l_SPACE := CommonSeps.getInstance_0().f_SPACE
        l_ONE_EMPTY_STRING_ARRAY := StringUtil.getInstance_0().f_ONE_EMPTY_STRING_ARRAY
        l_hashMap := StdUtil.getInstance_0().createHashMap_0()
        l_hashMap.put_2([(l_viewName . l_SPACE)], l_ONE_EMPTY_STRING_ARRAY)
        l_hashMap.put_2([(l_storeName . l_SPACE)], l_ONE_EMPTY_STRING_ARRAY)
        l_hashMap.put_2([this.f_CUSTOMIZER_NAME], l_ONE_EMPTY_STRING_ARRAY)
        l_hashMap.put_2([this.f_BODY_VIEWNAMEKEY], l_ONE_EMPTY_STRING_ARRAY)
        l_hashMap.put_2([this.f_TITLE_VIEWNAMEKEY], l_ONE_EMPTY_STRING_ARRAY)
        l_hashMap.put_2([this.f_GLOBALS_NEW], l_ONE_EMPTY_STRING_ARRAY)
        l_hashMap.put_2([this.f_GLOBALS_INSERT], l_ONE_EMPTY_STRING_ARRAY)
        l_hashMap.put_2([this.f_GLOBALS_DELETE], l_ONE_EMPTY_STRING_ARRAY)
        l_hashMap.put_2([this.f_GLOBALS_EDIT], l_ONE_EMPTY_STRING_ARRAY)
        l_hashMap.put_2([this.f_GLOBALS_UPDATE], l_ONE_EMPTY_STRING_ARRAY)
        l_replace := JNull
        l_rootViewName := l_replace.all_1(l_viewName)
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("RootViewName for ObjectConfig: " . l_rootViewName), this, "getPageNameHack")
        }
        return l_rootViewName
    }
}


