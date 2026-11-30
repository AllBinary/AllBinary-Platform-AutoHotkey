; Generated Code Do Not Modify
; package org.allbinary.logic.control.workflow

class WorkFlowData extends JObject {
    f_WORKFLOWS := JNull
    f_WORKFLOW := JNull
    f_NAME := JNull
    f_DATA := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "WorkFlowData")
            return
        WorkFlowData.f_instance := WorkFlowData().jinit_WorkFlowData_0()
    }

    initFields_WorkFlowData() {
        this.f_WORKFLOWS := "WORKFLOWS"
        this.f_WORKFLOW := "WORKFLOW"
        this.f_NAME := "WORKFLOW_NAME"
        this.f_DATA := "WORKFLOW_DATA"
    }
    static getInstance_0() {
        return WorkFlowData.f_instance
    }
    jinit_WorkFlowData_0() {
        this.jinit_JObject_0()
        this.initFields_WorkFlowData()
        return this
    }
}


