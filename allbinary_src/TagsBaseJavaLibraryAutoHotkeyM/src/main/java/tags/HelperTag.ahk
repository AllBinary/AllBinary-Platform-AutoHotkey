; Generated Code Do Not Modify
; package tags

class HelperTag extends PropertiesTag {
    f_logUtil := JNull
    f_tagHelperFactoryInterface := JNull
    f_anyType := JNull

    initFields_HelperTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_HelperTag_1(l_tagHelperFactoryInterface) {
        this.jinit_PropertiesTag_0()
        this.initFields_HelperTag()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        this.f_tagHelperFactoryInterface := l_tagHelperFactoryInterface
        return this
    }
    setHelper_0() {
        if ((this.f_anyType == JNull)) {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                this.f_logUtil.putF_3(("Creating TagHelper with: `n" . this.getPropertiesHashMap_0().toString_0()), this, "doStartTag")
            }
            this.f_anyType := this.f_tagHelperFactoryInterface.getInstance_2(this.getPropertiesHashMap_0(), this.f_pageContext)
        }
    }
    getHelper_0() {
        return this.f_anyType
    }
    doEndTag_0() {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            this.f_logUtil.putF_3("Tag Ended", this, "doEndTag")
        }
        this.f_anyType := JNull
        return super.doEndTag_0()
    }
}


