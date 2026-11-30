; Generated Code Do Not Modify
; package org.allbinary.logic.visual.dhtml.html.select

class HtmlSelect extends HtmlTag {
    f_END := JNull
    f_STARTSELECT := JNull
    f_ENDSELECT := JNull
    f_SIZE_4 := JNull
    f_NAME_4 := JNull
    f_STARTOPTION := JNull
    f_SELETED := JNull
    f_ENDOPTION := JNull
    f_before := JNull
    f_name_0 := JNull
    f_after := JNull
    f_size_0 := JNull
    f_selected := JNull
    f_options := JNull
    f_multiple := JNull
    f_isMultipleSelect := false

    initFields_HtmlSelect() {
        this.f_END := ">"
        this.f_STARTSELECT := "<SELECT "
        this.f_ENDSELECT := "</SELECT>"
        this.f_SIZE_4 := "SIZE=`""
        this.f_NAME_4 := "NAME=`""
        this.f_STARTOPTION := "<OPTION"
        this.f_SELETED := "SELECTED"
        this.f_ENDOPTION := "</OPTION>"
        this.f_multiple := "multiple"
        this.f_isMultipleSelect := false
    }
    jinit_HtmlSelect_4(l_before, l_size, l_name, l_after) {
        this.jinit_HtmlTag_0()
        this.initFields_HtmlSelect()
        this.f_before := l_before
        this.f_size_0 := l_size
        this.f_name_0 := l_name
        this.f_after := l_after
        this.f_options := BasicArrayListD().jinit_BasicArrayListD_0()
        return this
    }
    addOption_1(l_key) {
        this.f_options.add_1(l_key)
    }
    addOptions_1(l_fileName) {
        try {
            l_lineReader := LineReader().jinit_LineReader_1(l_fileName)
            while (l_lineReader.hasNext_0()) {
                l_option := l_lineReader.next_0()
                this.addOption_1(l_option)
            }
        } catch Any as jcaughtN69735e {
            jcaughtN69735 := JR.caught(jcaughtN69735e)
            if (JR.instanceOf(jcaughtN69735, "Exception")) {
                l_e := jcaughtN69735
            this.addOption_1("Error")
            } else {
                throw jcaughtN69735
            }
        }
    }
    setSelected_1(l_selected) {
        this.f_selected := l_selected
    }
    isMultiple_0() {
        return this.f_isMultipleSelect
    }
    setMultiple_1(l_value) {
        this.f_isMultipleSelect := l_value
    }
    getOptions_0() {
        l_stringUtil := StringUtil.getInstance_0()
        l_result := l_stringUtil.f_EMPTY_STRING
        l_optionsArray := this.f_options.toArray_0()
        l_optionsSize := l_optionsArray.Length
        l_i := 0
        jforN70360 := true
        while ((jforN70360 ? (jforN70360 := false, true) : (l_i++, true)) && ((l_i < l_optionsSize))) {
            l_value := l_optionsArray[l_i + 1]
            if (((l_value != JNull) && (l_value.compareTo_1(l_stringUtil.f_EMPTY_STRING) != 0))) {
                l_result := (JR.str(l_result) . this.f_STARTOPTION)
                l_result := (JR.str(l_result) . this.f_END)
                l_result := (JR.str(l_result) . l_value)
                l_result := (JR.str(l_result) . this.f_ENDOPTION)
            }
        }
        return l_result
    }
    toString_0() {
        l_stringUtil := StringUtil.getInstance_0()
        l_result := l_stringUtil.f_EMPTY_STRING
        l_attributeKeys := this.f_otherAttributes.keySet_0().toArray_0()
        l_attributeSize := l_attributeKeys.Length
        l_result := this.f_before
        l_result := (JR.str(l_result) . this.f_STARTSELECT)
        l_result := (JR.str(l_result) . this.f_NAME_4)
        l_result := (JR.str(l_result) . this.f_name_0)
        l_result := (JR.str(l_result) . "`" ")
        l_result := (JR.str(l_result) . this.f_SIZE_4)
        l_result := (JR.str(l_result) . this.f_size_0)
        l_result := (JR.str(l_result) . "`" ")
        l_i := 0
        jforN71122 := true
        while ((jforN71122 ? (jforN71122 := false, true) : (l_i++, true)) && ((l_i < l_attributeSize))) {
            l_key := l_attributeKeys[l_i + 1]
            l_value := this.f_otherAttributes.get_1(l_key)
            if (((l_value != JNull) && (l_value.compareTo_1(l_stringUtil.f_EMPTY_STRING) != 0))) {
                l_result := (JR.str(l_result) . l_key)
                l_result := (JR.str(l_result) . "=`"")
                l_result := (JR.str(l_result) . l_value)
                l_result := (JR.str(l_result) . "`" ")
            }
        }
        if (this.isMultiple_0()) {
            l_result := (JR.str(l_result) . ((" " . this.f_multiple) . " "))
        }
        l_result := (JR.str(l_result) . this.f_END)
        l_result := (JR.str(l_result) . JR.str(this.getOptions_0()))
        l_result := (JR.str(l_result) . this.f_ENDSELECT)
        l_result := (JR.str(l_result) . this.f_after)
        return l_result
    }
}


