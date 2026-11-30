; Generated Code Do Not Modify
; package tags.workflow.processing.basic

class BasicWorkFlowTag extends StoreWorkFlowTag {
    f_logUtil := JNull

    initFields_BasicWorkFlowTag() {
        this.f_logUtil := LogUtil.getInstance_0()
    }
    jinit_BasicWorkFlowTag_0() {
        this.jinit_StoreWorkFlowTag_0()
        this.initFields_BasicWorkFlowTag()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_CONSTRUCTOR)
        }
        return this
    }
    doStartTag_0() {
        try {
            if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_JSPTAG)) {
                this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_tagStrings.f_DO_START_TAG)
            }
            this.getPropertiesHashMap_0().put_2(DynamicObjectData.f_NAME, "workflows.template.data.BasicStoreWorkFlow")
            return super.doStartTag_0()
        } catch Any as jcaughtN68711e {
            jcaughtN68711 := JR.caught(jcaughtN68711e)
            if (JR.instanceOf(jcaughtN68711, "Exception")) {
                l_e := jcaughtN68711
            AbResponseHandler.sendJspTagRedirect_2(this.f_pageContext, l_e)
            return JR.getStatic(BasicWorkFlowTag, "f_SKIP_BODY")
            } else {
                throw jcaughtN68711
            }
        }
    }
}


