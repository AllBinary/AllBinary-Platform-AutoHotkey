; Generated Code Do Not Modify
; package org.allbinary.logic.visual.transform.template

class TransformTemplateFactory extends JObject {
    f_logUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TransformTemplateFactory")
            return
        TransformTemplateFactory.f_instance := TransformTemplateFactory().jinit_TransformTemplateFactory_0()
    }

    initFields_TransformTemplateFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    static getInstance_0() {
        return TransformTemplateFactory.f_instance
    }
    jinit_TransformTemplateFactory_0() {
        this.jinit_JObject_0()
        this.initFields_TransformTemplateFactory()
        return this
    }
    getInstance_4(l_abeClientInformation, l_templateName, l_propertiesHashMap, l_pageContext) {
        try {
            l_transformInfoEntity := TransformInfoEntityBuilder.getInstance_0()
            l_transformInfoInterface := l_transformInfoEntity.get_3(l_templateName, l_propertiesHashMap, l_pageContext)
            return TransformInfoObjectFactory.getInstance_0().getInstance_2(l_abeClientInformation, l_transformInfoInterface)
        } catch Any as jcaughtN72698e {
            jcaughtN72698 := JR.caught(jcaughtN72698e)
            if (JR.instanceOf(jcaughtN72698, "Exception")) {
                l_e := jcaughtN72698
            l_error := "Failed To Get Instance"
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_TAGHELPERFACTORYERROR)) {
                this.f_logUtil.put_4(((l_error . l_templateName) . "->TemplateFactory"), this, "getInstance(viewName, HashMap, PageContext)", l_e)
            }
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN72698
            }
        }
    }
}


