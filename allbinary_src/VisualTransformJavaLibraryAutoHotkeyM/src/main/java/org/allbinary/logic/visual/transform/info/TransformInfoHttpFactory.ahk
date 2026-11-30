; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoHttpFactory extends JObject {

    initFields_TransformInfoHttpFactory() {
    }
    jinit_TransformInfoHttpFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TransformInfoHttpFactory()
        return this
    }
    static getInstance_2(l_propertiesHashMap, l_pageContext) {
        l_logUtil := LogUtil.getInstance_0()
        try {
            l_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_propertiesHashMap, l_pageContext)
            if ((!StringValidationUtil.getInstance_0().isEmpty_1(l_weblisketSession.getStoreName_0()))) {
                l_storeFrontInterface := StoreFrontFactory.getInstance_1(l_weblisketSession.getStoreName_0())
                if ((l_storeFrontInterface != JNull)) {
                    return TransformInfoHttpStore().jinit_TransformInfoHttpStore_3(l_storeFrontInterface, l_propertiesHashMap, l_pageContext)
                } else {
                    throw JR.throwable(Exception().jinit_Exception_1(("No StoreFront with: " . l_weblisketSession.getStoreName_0())))
                }
            } else {
                return TransformInfoHttpContext().jinit_TransformInfoHttpContext_2(l_propertiesHashMap, l_pageContext)
            }
        } catch Any as jcaughtN71638e {
            jcaughtN71638 := JR.caught(jcaughtN71638e)
            if (JR.instanceOf(jcaughtN71638, "Exception")) {
                l_e := jcaughtN71638
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                l_commonStrings := CommonStrings.getInstance_0()
                l_logUtil.put_4(l_commonStrings.f_EXCEPTION, "TransformInfoFactory", l_commonStrings.f_GET_INSTANCE, l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN71638
            }
        }
    }
}


