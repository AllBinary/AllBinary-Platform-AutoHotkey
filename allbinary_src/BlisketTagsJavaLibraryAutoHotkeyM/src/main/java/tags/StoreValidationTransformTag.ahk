; Generated Code Do Not Modify
; package tags

class StoreValidationTransformTag extends ValidationTransformTag {
    f_logUtil := JNull
    f_storeName := JNull

    initFields_StoreValidationTransformTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_StoreValidationTransformTag_0() {
        this.jinit_ValidationTransformTag_0()
        this.initFields_StoreValidationTransformTag()
        return this
    }
    setStoreName_1(l_value) {
        this.f_storeName := l_value
        this.getPropertiesHashMap_0().put_2(StoreFrontData.getInstance_0().f_NAME, this.f_storeName)
    }
    doStartTag_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                this.f_logUtil.putF_3("Tag Start", this, this.f_tagStrings.f_DO_START_TAG)
            }
            return super.doStartTag_0()
        } catch Any as jcaughtN69163e {
            jcaughtN69163 := JR.caught(jcaughtN69163e)
            if (JR.instanceOf(jcaughtN69163, "Exception")) {
                l_e := jcaughtN69163
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(StoreValidationTransformTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN69163
            }
        }
    }
}


