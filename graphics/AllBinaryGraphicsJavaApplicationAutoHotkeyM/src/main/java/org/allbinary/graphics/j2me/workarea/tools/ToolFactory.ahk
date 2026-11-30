; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.tools

class ToolFactory extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_selectedTool := JNull
    f_tool := JNull
    f_SELECTED_LABEL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ToolFactory")
            return
        ToolFactory.f_instance := ToolFactory().jinit_ToolFactory_0()
    }

    initFields_ToolFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_selectedTool := JNull
        this.f_tool := JNull
        this.f_SELECTED_LABEL := "Selected: "
    }

    jinit_ToolFactory_0() {
        this.jinit_JObject_0()
        this.initFields_ToolFactory()
        return this
    }
    static getInstance_0() {
        return ToolFactory.f_instance
    }
    setSelectedTool_1(l_tool) {
        try {
            StatusFactory.getInstance_0().setStatus_1((this.f_SELECTED_LABEL . l_tool))
            this.f_tool := l_tool
        } catch Any as jcaughtN67926e {
            jcaughtN67926 := JR.caught(jcaughtN67926e)
            if (JR.instanceOf(jcaughtN67926, "Exception")) {
                l_e := jcaughtN67926
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, "setSelectionTool", l_e)
            } else {
                throw jcaughtN67926
            }
        }
    }
    getSelectedToolFactory_0() {
        StatusFactory.getInstance_0().setStatus_1(("Tool In Use: " . this.f_tool))
        if ((this.f_tool != JNull)) {
            this.f_selectedTool := GraphicItemFactory.getInstance_0().getInstance_1(this.f_tool)
            this.f_logUtil.putF_3(("New Tool: " . JR.str(this.f_selectedTool)), this, "getSelectedToolFactory")
            return this.f_selectedTool
        } else {
            return JNull
        }
    }
}


