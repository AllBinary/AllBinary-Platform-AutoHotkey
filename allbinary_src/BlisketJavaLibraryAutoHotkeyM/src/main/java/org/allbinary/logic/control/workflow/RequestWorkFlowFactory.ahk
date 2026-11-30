; Generated Code Do Not Modify
; package org.allbinary.logic.control.workflow

class RequestWorkFlowFactory extends JObject {

    initFields_RequestWorkFlowFactory() {
    }
    jinit_RequestWorkFlowFactory_0() {
        this.jinit_JObject_0()
        this.initFields_RequestWorkFlowFactory()
        return this
    }
    static getInstance_4(l_request, l_response, l_servletConfig, l_servletContext) {
        l_httpRequest := l_request
        l_requestCommand := l_httpRequest.getPathInfo_0()
        l_index := l_requestCommand.indexOf_1(AbPathData.getInstance_0().f_SEPARATOR)
        l_storeName := l_requestCommand.substring_2(0, l_index)
        l_requestName := l_requestCommand.substring_2(l_index, l_requestCommand.length_0())
        return WorkFlowEntityFactory.getInstance_0().create2_0().get_2(l_requestName, l_storeName)
    }
    static getInstance_2(l_hashMap, l_pageContext) {
        l_workFlowName := l_pageContext.getRequest_0().getParameter_1(WorkFlowData.getInstance_0().f_NAME)
        l_weblisketSession := WeblisketSession().jinit_WeblisketSession_2(l_hashMap, l_pageContext)
        l_storeName := l_weblisketSession.getStoreName_0()
        return WorkFlowEntityFactory.getInstance_0().create2_0().get_2(l_workFlowName, l_storeName)
    }
}


