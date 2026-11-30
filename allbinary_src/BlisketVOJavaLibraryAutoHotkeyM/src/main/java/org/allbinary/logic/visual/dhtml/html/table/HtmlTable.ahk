; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.table

class HtmlTable extends HtmlTag {
    f_END := JNull
    f_START := JNull
    f_ENDTAG := JNull
    f_CLASS := JNull
    f_DIRECTION := JNull
    f_ID := JNull
    f_LANG := JNull
    f_UNITS := JNull
    f_BORDER_6 := JNull
    f_CELLPADDING_11 := JNull
    f_CELLSPACING_11 := JNull
    f_COLS := JNull
    f_FLOAT := JNull
    f_FRAME := JNull
    f_RULES := JNull
    f_STYLE_5 := JNull
    f_BORDERCOLLAPSE := JNull
    f_numberOfColumns := 0
    f_before := JNull
    f_border_0 := JNull
    f_cellpadding_0 := JNull
    f_cellspacing_0 := JNull
    f_style_0 := JNull
    f_name := JNull
    f_after := JNull
    f_htmlRowsVector := JNull

    initFields_HtmlTable() {
        this.f_END := ">"
        this.f_START := "<table "
        this.f_ENDTAG := "</table>"
        this.f_CLASS := "class"
        this.f_DIRECTION := "dir"
        this.f_ID := "id"
        this.f_LANG := "lang"
        this.f_UNITS := "units"
        this.f_BORDER_6 := "border"
        this.f_CELLPADDING_11 := "cellpadding"
        this.f_CELLSPACING_11 := "cellspacing"
        this.f_COLS := "cols"
        this.f_FLOAT := "float"
        this.f_FRAME := "frame"
        this.f_RULES := "rules"
        this.f_STYLE_5 := "style"
        this.f_BORDERCOLLAPSE := "border-collapse: collapse"
        this.f_numberOfColumns := 0
    }
    jinit_HtmlTable_4(l_before, l_cellpadding, l_cellspacing, l_after) {
        this.jinit_HtmlTag_0()
        this.initFields_HtmlTable()
        this.f_before := l_before
        this.f_cellpadding_0 := l_cellpadding
        this.f_cellspacing_0 := l_cellspacing
        this.f_after := l_after
        this.f_htmlRowsVector := BasicArrayListD().jinit_BasicArrayListD_0()
        this.addAttribute_2(this.f_BORDER_6, CommonPhoneStrings.getInstance_0().f_ZERO)
        this.addAttribute_2(this.f_CELLPADDING_11, this.f_cellpadding_0)
        this.addAttribute_2(this.f_CELLSPACING_11, this.f_cellspacing_0)
        this.addAttribute_2(this.f_STYLE_5, this.f_BORDERCOLLAPSE)
        return this
    }
    addRow_1(l_htmlRow) {
        if ((this.f_numberOfColumns < l_htmlRow.getNumberOfColumns_0())) {
            this.f_numberOfColumns := l_htmlRow.getNumberOfColumns_0()
        }
        this.f_htmlRowsVector.add_1(l_htmlRow)
    }
    toString_0() {
        l_stringUtil := StringUtil.getInstance_0()
        l_result := l_stringUtil.f_EMPTY_STRING
        l_attributeKeys := this.f_otherAttributes.keySet_0().toArray_0()
        l_result := this.f_before
        l_result := (JR.str(l_result) . this.f_START)
        l_result := (JR.str(l_result) . " ")
        l_i := 0
        jforN69557 := true
        while ((jforN69557 ? (jforN69557 := false, true) : (l_i++, true)) && ((l_i < l_attributeKeys.Length))) {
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
        l_size := this.f_htmlRowsVector.size_0()
        l_i := 0
        jforN70009 := true
        while ((jforN70009 ? (jforN70009 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_result := (JR.str(l_result) . this.f_htmlRowsVector.get_1(l_i).toString_0())
            l_result := (JR.str(l_result) . " ")
        }
        l_result := (JR.str(l_result) . this.f_ENDTAG)
        l_result := (JR.str(l_result) . this.f_after)
        return l_result
    }
}


