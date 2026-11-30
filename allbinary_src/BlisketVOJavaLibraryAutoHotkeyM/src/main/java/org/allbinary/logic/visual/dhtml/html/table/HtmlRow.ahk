; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.table

class HtmlRow extends HtmlTag {
    f_END := JNull
    f_START := JNull
    f_ENDTAG := JNull
    f_numberOfColumns := 0
    f_before := JNull
    f_after := JNull
    f_htmlCellsVector := JNull

    initFields_HtmlRow() {
        this.f_END := ">"
        this.f_START := "<tr "
        this.f_ENDTAG := "</tr>"
        this.f_numberOfColumns := 0
    }
    jinit_HtmlRow_2(l_before, l_after) {
        this.jinit_HtmlTag_0()
        this.initFields_HtmlRow()
        this.f_before := JString.newString_1(l_before)
        this.f_after := JString.newString_1(l_after)
        this.f_htmlCellsVector := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    addCell_1(l_htmlCell) {
        this.f_htmlCellsVector.add_1(l_htmlCell)
        this.f_numberOfColumns++
    }
    getNumberOfColumns_0() {
        return this.f_numberOfColumns
    }
    toString_0() {
        l_stringUtil := StringUtil.getInstance_0()
        l_result := l_stringUtil.f_EMPTY_STRING
        l_attributeKeys := this.f_otherAttributes.keySet_0().toArray_0()
        l_attributeSize := l_attributeKeys.Length
        l_cellSize := this.f_htmlCellsVector.size_0()
        l_result := this.f_before
        l_result := (JR.str(l_result) . this.f_START)
        l_result := (JR.str(l_result) . " ")
        l_i := 0
        jforN68508 := true
        while ((jforN68508 ? (jforN68508 := false, true) : (l_i++, true)) && ((l_i < l_attributeSize))) {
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
        l_i := 0
        jforN68903 := true
        while ((jforN68903 ? (jforN68903 := false, true) : (l_i++, true)) && ((l_i < l_cellSize))) {
            l_result := (JR.str(l_result) . this.f_htmlCellsVector.get_1(l_i).toString_0())
            l_result := (JR.str(l_result) . " ")
        }
        l_result := (JR.str(l_result) . this.f_ENDTAG)
        l_result := (JR.str(l_result) . this.f_after)
        return l_result
    }
}


