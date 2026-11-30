; Generated Code Do Not Modify
; package workflows.template.data

class Properties extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_propertiesHashMap := JNull

    initFields_Properties() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
    }
    jinit_Properties_0() {
        this.jinit_JObject_0()
        this.initFields_Properties()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            this.f_logUtil.putF_3("Start/Tag", this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.f_propertiesHashMap := StdUtil.getInstance_0().createHashMap_0()
        return this
    }
    getPropertiesHashMap_0() {
        return this.f_propertiesHashMap
    }
    doEndTag_0() {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            this.f_logUtil.putF_3("Tag Ended", this, "doEndTag")
        }
        this.f_propertiesHashMap := StdUtil.getInstance_0().createHashMap_0()
        return TagSupport.f_EVAL_PAGE
    }
}


