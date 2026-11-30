; Generated Code Do Not Modify
; package org.allbinary.business.context

class AbContext extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_propertiesHashMap := JNull
    f_pageContext := JNull

    initFields_AbContext() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_AbContext_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_JObject_0()
        this.initFields_AbContext()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("Properties HashMap: " . l_propertiesHashMap.toString_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.f_propertiesHashMap := l_propertiesHashMap
        this.f_pageContext := l_pageContext
        return this
    }
    getWeblisketSession_0() {
        return WeblisketSession().jinit_WeblisketSession_2(this.f_propertiesHashMap, this.f_pageContext)
    }
    getPageContext_0() {
        return this.f_pageContext
    }
    getPropertiesHashMap_0() {
        return this.f_propertiesHashMap
    }
}


