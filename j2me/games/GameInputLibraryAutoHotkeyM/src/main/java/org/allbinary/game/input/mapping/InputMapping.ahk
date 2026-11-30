; Generated Code Do Not Modify
; package org.allbinary.game.input.mapping

class InputMapping extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_hashtable := JNull
    f_mappedList := JNull

    initFields_InputMapping() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
        this.f_mappedList := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_InputMapping_0() {
        this.jinit_JObject_0()
        this.initFields_InputMapping()
        return this
    }
    getTotalMapped_0() {
        return this.f_hashtable.size_0()
    }
    isDefaultNew_0() {
        return false
    }
    getDefault_0() {
        return InputToGameKeyMapping.getNullInstance_0()
    }
    removeAll_0() {
        this.f_hashtable.clear_0()
        this.f_mappedList.clear_0()
    }
    remove_2(l_input, l_mappedToInput) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringUtil := StringUtil.getInstance_0()
        l_stringBuffer.append_1(CommonLabels.getInstance_0().f_START_LABEL)
        l_stringBuffer.append_1(l_stringUtil.toString_1(l_input))
        l_stringBuffer.append_1(" == ")
        l_stringBuffer.append_1(l_stringUtil.toString_1(l_mappedToInput))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "InputMapping::remove")
        l_list := this.getMappedInput_1(l_input)
        if (l_list.contains_1(l_mappedToInput)) {
            l_list.remove_1(l_mappedToInput)
            this.f_mappedList.remove_1(l_mappedToInput)
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1("Removed: ")
            l_stringBuffer.append_1(l_stringUtil.toString_1(l_input))
            l_stringBuffer.append_1(" == ")
            l_stringBuffer.append_1(l_stringUtil.toString_1(l_mappedToInput))
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "InputMapping::remove")
        } else {
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1("Not Deleted: ")
            l_stringBuffer.append_1(l_stringUtil.toString_1(l_input))
            l_stringBuffer.append_1(" == ")
            l_stringBuffer.append_1(l_stringUtil.toString_1(l_mappedToInput))
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "InputMapping::remove")
        }
    }
    addMapping_1(l_inputToGameKeyMapping) {
        throw JR.throwable(Exception().jinit_Exception_1(this.f_commonStrings.f_NOT_IMPLEMENTED))
    }
    add_2(l_input, l_mappedToInput) {
        l_list := this.getMappedInput_1(l_input)
        if ((!l_list.contains_1(l_mappedToInput))) {
            l_list.add_1(l_mappedToInput)
            this.f_mappedList.add_1(l_mappedToInput)
        }
    }
    isMapped_1(l_input) {
        return this.f_mappedList.contains_1(l_input)
    }
    getMappedInput_1(l_id) {
        l_mappingInputCanBeNullList := this.f_hashtable.get_1(l_id)
        if ((l_mappingInputCanBeNullList == JNull)) {
            l_list := BasicArrayListD().jinit_BasicArrayListD_0()
            this.f_hashtable.put_2(l_id, l_list)
            return l_list
        }
        return l_mappingInputCanBeNullList
    }
    getHashtable_0() {
        return this.f_hashtable
    }
}


