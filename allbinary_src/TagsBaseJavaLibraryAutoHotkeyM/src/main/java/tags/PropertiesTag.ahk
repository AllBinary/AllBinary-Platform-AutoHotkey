; Generated Code Do Not Modify
; package tags

class PropertiesTag extends CommandTag {
    f_logUtil := JNull
    f_propertiesHashMap := JNull

    initFields_PropertiesTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_PropertiesTag_0() {
        this.jinit_CommandTag_0()
        this.initFields_PropertiesTag()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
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
        return JR.getStatic(PropertiesTag, "f_EVAL_PAGE")
    }
}


