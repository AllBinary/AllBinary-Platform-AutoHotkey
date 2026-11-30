; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html

class HtmlForm extends JObject {
    f_FORMBEGIN := JNull
    f_END := JNull
    f_FORMEND := JNull
    f_ACTION_6 := JNull
    f_GET := JNull
    f_POST := JNull
    f_METHODS := JNull
    f_METHOD_6 := JNull
    f_method_0 := JNull
    f_action_0 := JNull
    f_inputs := JNull

    initFields_HtmlForm() {
        this.f_FORMBEGIN := "<form "
        this.f_END := ">"
        this.f_FORMEND := "</form>"
        this.f_ACTION_6 := "ACTION=`""
        this.f_GET := "GET`""
        this.f_POST := "POST`""
        this.f_METHODS := [this.f_GET, this.f_POST]
        this.f_METHOD_6 := "METHOD=`""
    }
    jinit_HtmlForm_1(l_action) {
        this.jinit_JObject_0()
        this.initFields_HtmlForm()
        this.f_action_0 := l_action
        this.f_inputs := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    setPost_0() {
        this.f_method_0 := this.f_POST
    }
    setGet_0() {
        this.f_method_0 := this.f_GET
    }
    addInput_1(l_htmlInput) {
        this.f_inputs.add_1(l_htmlInput)
    }
    addTable_1(l_htmlTable) {
        this.f_inputs.add_1(l_htmlTable)
    }
    toString_0() {
        l_stringUtil := StringUtil.getInstance_0()
        l_result := l_stringUtil.f_EMPTY_STRING
        l_inputArray := this.f_inputs.toArray_0()
        l_inputSize := l_inputArray.Length
        l_result := this.f_FORMBEGIN
        l_result := (JR.str(l_result) . this.f_METHOD_6)
        l_result := (JR.str(l_result) . this.f_method_0)
        l_result := (JR.str(l_result) . "`" ")
        l_result := (JR.str(l_result) . this.f_ACTION_6)
        l_result := (JR.str(l_result) . this.f_action_0)
        l_result := (JR.str(l_result) . "`" ")
        l_result := (JR.str(l_result) . this.f_END)
        l_i := 0
        jforN69043 := true
        while ((jforN69043 ? (jforN69043 := false, true) : (l_i++, true)) && ((l_i < l_inputSize))) {
            l_result := (JR.str(l_result) . l_inputArray[l_i + 1].toString_0())
            l_result := (JR.str(l_result) . " ")
        }
        l_result := (JR.str(l_result) . this.f_FORMEND)
        return l_result
    }
}


