; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.table

class HtmlCell extends HtmlTag {
    f_END := JNull
    f_START := JNull
    f_ENDTAG := JNull
    f_HEIGHT_6 := JNull
    f_WIDTH_5 := JNull
    f_height_0 := JNull
    f_width_0 := JNull
    f_before := JNull
    f_body := JNull
    f_after := JNull

    initFields_HtmlCell() {
        this.f_END := ">"
        this.f_START := "<td "
        this.f_ENDTAG := "</td>"
        this.f_HEIGHT_6 := "height"
        this.f_WIDTH_5 := "width"
    }
    jinit_HtmlCell_4(l_before, l_width, l_height, l_after) {
        this.jinit_HtmlTag_0()
        this.initFields_HtmlCell()
        this.f_before := JString.newString_1(l_before)
        this.f_after := JString.newString_1(l_after)
        this.f_height_0 := JString.newString_1(l_height)
        this.f_width_0 := JString.newString_1(l_width)
        this.addAttribute_2(this.f_HEIGHT_6, this.f_height_0)
        this.addAttribute_2(this.f_WIDTH_5, this.f_width_0)
        return this
    }
    addText_1(l_body) {
        this.f_body := l_body
    }
    toString_0() {
        l_stringUtil := StringUtil.getInstance_0()
        l_result := l_stringUtil.f_EMPTY_STRING
        l_attributeKeys := this.f_otherAttributes.keySet_0().toArray_0()
        l_attributeSize := l_attributeKeys.Length
        l_result := this.f_before
        l_result := (JR.str(l_result) . this.f_START)
        l_result := (JR.str(l_result) . " ")
        l_i := 0
        jforN67299 := true
        while ((jforN67299 ? (jforN67299 := false, true) : (l_i++, true)) && ((l_i < l_attributeSize))) {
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
        l_result := (JR.str(l_result) . this.f_body)
        l_result := (JR.str(l_result) . this.f_ENDTAG)
        l_result := (JR.str(l_result) . this.f_after)
        return l_result
    }
}


