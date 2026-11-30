; Generated Code Do Not Modify
; package org.allbinary.string

class CommonLabels extends JObject {
    f_WIDTH_LABEL := JNull
    f_HEIGHT_LABEL := JNull
    f_END_LABEL := JNull
    f_TOTAL_LABEL := JNull
    f_INDEX_LABEL := JNull
    f_START_LABEL := JNull
    f_COMMAND_LABEL := JNull
    f_NAME_LABEL := JNull
    f_START := JNull
    f_ELAPSED := JNull
    f_CURRENT := JNull
    f_NEXT := JNull
    f_ITEM_LABEL := JNull
    f_RESULT_ := JNull
    f_COLON_SEP := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CommonLabels")
            return
        CommonLabels.f_instance := CommonLabels().jinit_CommonLabels_0()
    }

    initFields_CommonLabels() {
        this.f_WIDTH_LABEL := " Width: "
        this.f_HEIGHT_LABEL := " Height: "
        this.f_END_LABEL := "End: "
        this.f_TOTAL_LABEL := "Total: "
        this.f_INDEX_LABEL := "index: "
        this.f_START_LABEL := "Start: "
        this.f_COMMAND_LABEL := "Command: "
        this.f_NAME_LABEL := "Name: "
        this.f_START := this.f_START_LABEL
        this.f_ELAPSED := " Elapsed: "
        this.f_CURRENT := " Current: "
        this.f_NEXT := "Next"
        this.f_ITEM_LABEL := "Item: "
        this.f_RESULT_ := "Result: "
        this.f_COLON_SEP := ": "
    }

    jinit_CommonLabels_0() {
        this.jinit_JObject_0()
        this.initFields_CommonLabels()
        return this
    }
    static getInstance_0() {
        return CommonLabels.f_instance
    }
}


