; Generated Code Do Not Modify
; package workflows.template.data

class BasicWorkFlow extends JObject {
    static jinterfaces := " WorkFlowInterface "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_abeClientInformation := JNull
    f_validationDomNodeInterface := JNull
    f_propertiesHashMap := JNull
    f_pageContext := JNull

    initFields_BasicWorkFlow() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_abeClientInformation := ServiceClientInformationInterfaceFactory.getInstance_0()
    }
    jinit_BasicWorkFlow_2(l_propertiesHashMap, l_pageContext) {
        this.jinit_JObject_0()
        this.initFields_BasicWorkFlow()
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_WORKFLOW)) {
            this.f_logUtil.putF_3(("Properties: " . l_propertiesHashMap.toString_0()), this, "BasicWorkFlow()")
        }
        this.f_propertiesHashMap := l_propertiesHashMap
        this.f_pageContext := l_pageContext
        this.f_validationDomNodeInterface := TransformFactory.getInstance_0().getInstance_3(this.f_abeClientInformation, l_propertiesHashMap, l_pageContext)
        return this
    }
    getName_0() {
        return this.getPropertiesHashMap_0().get_1(WorkFlowData.getInstance_0().f_NAME)
    }
    getPropertiesHashMap_0() {
        return this.f_propertiesHashMap
    }
    getPageContext_0() {
        return this.f_pageContext
    }
    process_0() {
        if (LogConfigTypes.f_LOGGING.contains_1(LogConfigTypeFactory.getInstance_0().f_WORKFLOW)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_commonStrings.f_PROCESS)
        }
        if (this.f_validationDomNodeInterface.isValid_0().booleanValue_0()) {
            this.f_pageContext.getOut_0().print_1(this.f_validationDomNodeInterface.view_0())
            return JInteger.valueOf_1(TagSupport.f_EVAL_BODY_INCLUDE)
        } else {
            this.f_pageContext.getOut_0().print_1(this.f_validationDomNodeInterface.validationInfo_0())
            return JInteger.valueOf_1(TagSupport.f_SKIP_BODY)
        }
    }
}


