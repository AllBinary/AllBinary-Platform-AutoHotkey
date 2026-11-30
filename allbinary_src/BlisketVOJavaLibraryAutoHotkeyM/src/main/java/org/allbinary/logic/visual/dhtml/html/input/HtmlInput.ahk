; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.input

class HtmlInput extends HtmlTag {
    f_END := JNull
    f_STARTINPUT := JNull
    f_ENDINPUT := JNull
    f_TYPE_4 := JNull
    f_NAME_4 := JNull
    f_before := JNull
    f_type_0 := JNull
    f_name_0 := JNull
    f_after := JNull

    initFields_HtmlInput() {
        this.f_END := ">"
        this.f_STARTINPUT := "<INPUT "
        this.f_ENDINPUT := "</INPUT>"
        this.f_TYPE_4 := "TYPE=`""
        this.f_NAME_4 := "NAME=`""
    }
    jinit_HtmlInput_4(l_before, l_type, l_name, l_after) {
        this.jinit_HtmlTag_0()
        this.initFields_HtmlInput()
        this.f_before := l_before
        this.f_type_0 := l_type
        this.f_name_0 := l_name
        this.f_after := l_after
        return this
    }
    toString_0() {
        l_stringUtil := StringUtil.getInstance_0()
        l_result := l_stringUtil.f_EMPTY_STRING
        l_attributeKeys := this.f_otherAttributes.keySet_0().toArray_0()
        l_attributeSize := l_attributeKeys.Length
        l_result := this.f_before
        l_result := (JR.str(l_result) . this.f_STARTINPUT)
        l_result := (JR.str(l_result) . this.f_TYPE_4)
        l_result := (JR.str(l_result) . this.f_type_0)
        l_result := (JR.str(l_result) . "`" ")
        l_result := (JR.str(l_result) . this.f_NAME_4)
        l_result := (JR.str(l_result) . this.f_name_0)
        l_result := (JR.str(l_result) . "`" ")
        l_i := 0
        jforN67183 := true
        while ((jforN67183 ? (jforN67183 := false, true) : (l_i++, true)) && ((l_i < l_attributeSize))) {
            l_key := l_attributeKeys[l_i + 1]
            l_value := this.f_otherAttributes.get_1(l_key)
            if (((l_value != JNull) && (l_value.compareTo_1(l_stringUtil.f_EMPTY_STRING) != 0))) {
                l_result := (JR.str(l_result) . l_key)
                l_result := (JR.str(l_result) . "=`"")
                l_result := (JR.str(l_result) . l_value)
                l_result := (JR.str(l_result) . "`" ")
            }
        }
        l_result := (JR.str(l_result) . this.f_END)
        l_result := (JR.str(l_result) . this.f_ENDINPUT)
        l_result := (JR.str(l_result) . this.f_after)
        return l_result
    }
}


