; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.info

class TransformInfoHttpComposite extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_transformInfoInterface := JNull

    initFields_TransformInfoHttpComposite() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_TransformInfoHttpComposite_1(l_transformInfoInterface) {
        this.jinit_JObject_0()
        this.initFields_TransformInfoHttpComposite()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_VIEW)) {
            this.f_logUtil.putF_3(("View Name: " . l_transformInfoInterface.getName_0()), this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.f_transformInfoInterface := l_transformInfoInterface
        return this
    }
    getTransformInfoInterface_0() {
        return this.f_transformInfoInterface
    }
    getWeblisketSession_0() {
        return WeblisketSession().jinit_WeblisketSession_2(this.getPropertiesHashMap_0(), this.getPageContext_0())
    }
    getPageContext_0() {
        return this.f_transformInfoInterface.getPageContext_0()
    }
    getPropertiesHashMap_0() {
        return this.f_transformInfoInterface.getPropertiesHashMap_0()
    }
}


