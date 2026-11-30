; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class GameFeatureUtil extends JObject {
    f_logUtil := JNull
    f_tsUtil := JNull
    f_enumerationUtil := JNull
    f_ON_GAME_FEATURE_CHANGE := JNull
    f_GAME_FEATURE_CHANGED := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameFeatureUtil")
            return
        GameFeatureUtil.f_instance := GameFeatureUtil().jinit_GameFeatureUtil_0()
    }

    initFields_GameFeatureUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_tsUtil := TsUtil.getInstance_0()
        this.f_enumerationUtil := EnumerationUtil.getInstance_0()
        this.f_ON_GAME_FEATURE_CHANGE := "onGameFeatureChange"
        this.f_GAME_FEATURE_CHANGED := "Game Feature Changed: "
    }

    jinit_GameFeatureUtil_0() {
        this.jinit_JObject_0()
        this.initFields_GameFeatureUtil()
        return this
    }
    static getInstance_0() {
        return GameFeatureUtil.f_instance
    }
    setDefault_1(l_choiceGroup) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_METHOD_NAME := "setDefault"
        l_SELECTED_ARRAY_RETURN := "selectedArray_return["
        l_SELECTED_SEP := "] = "
        l_selectedArray_return := JR.newArray(l_choiceGroup.size_0(), false)
        l_total := l_choiceGroup.getSelectedFlags_1(l_selectedArray_return)
        l_stringBuffer.append_1("Multiple Total Choices: ")
        l_stringBuffer.appendint_1(l_total)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_METHOD_NAME)
        l_features := Features.getInstance_0()
        l_index := 0
        jforN75212 := true
        while ((jforN75212 ? (jforN75212 := false, true) : (l_index++, true)) && ((l_index < l_selectedArray_return.Length))) {
            l_isSelected := l_selectedArray_return[l_index + 1]
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1(l_SELECTED_ARRAY_RETURN)
            l_stringBuffer.appendint_1(l_index)
            l_stringBuffer.append_1(l_SELECTED_SEP)
            l_stringBuffer.appendboolean_1(l_isSelected)
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_METHOD_NAME)
            l_selectedChoiceLabel := l_choiceGroup.getString_1(l_index)
            l_gameFeature := Feature.getInstance_1(l_selectedChoiceLabel)
            if (l_features.isDefault_1(l_gameFeature)) {
                l_features.add_1(l_gameFeature)
                l_choiceGroup.setSelectedIndex_2(l_index, true)
            } else {
                l_features.remove_1(l_gameFeature)
                l_choiceGroup.setSelectedIndex_2(l_index, false)
            }
        }
    }
    updateMultiple_1(l_choiceGroup) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_METHOD_NAME := "updateMultiple"
        l_SELECTED_ARRAY_RETURN := "selectedArray_return["
        l_SELECTED_SEP := "] = "
        l_selectedArray_return := JR.newArray(l_choiceGroup.size_0(), false)
        l_total := l_choiceGroup.getSelectedFlags_1(l_selectedArray_return)
        l_stringBuffer.append_1("Multiple Total Choices: ")
        l_stringBuffer.appendint_1(l_total)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_METHOD_NAME)
        l_features := Features.getInstance_0()
        l_index := 0
        jforN76315 := true
        while ((jforN76315 ? (jforN76315 := false, true) : (l_index++, true)) && ((l_index < l_selectedArray_return.Length))) {
            l_isSelected := l_selectedArray_return[l_index + 1]
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1(l_SELECTED_ARRAY_RETURN)
            l_stringBuffer.appendint_1(l_index)
            l_stringBuffer.append_1(l_SELECTED_SEP)
            l_stringBuffer.appendboolean_1(l_isSelected)
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_METHOD_NAME)
            l_selectedChoiceLabel := l_choiceGroup.getString_1(l_index)
            l_gameFeature := Feature.getInstance_1(l_selectedChoiceLabel)
            if (((!l_isSelected) && l_features.isFeature_1(l_gameFeature))) {
                l_features.remove_1(l_gameFeature)
            } else if ((l_isSelected && (!l_features.isFeature_1(l_gameFeature)))) {
                l_features.add_1(l_gameFeature)
            }
        }
    }
    updateExclusiveForChoiceGroup_1(l_choiceGroup) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_METHOD_NAME := "updateExclusive"
        l_SELECTED_ARRAY_RETURN := "selectedArray_return["
        l_SELECTED_SEP := "] = "
        l_selectedArray_return := JR.newArray(l_choiceGroup.size_0(), false)
        l_total := l_choiceGroup.getSelectedFlags_1(l_selectedArray_return)
        l_stringBuffer.append_1("Exclusive Total Choices: 1==")
        l_stringBuffer.appendint_1(l_total)
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_METHOD_NAME)
        l_index := 0
        jforN77372 := true
        while ((jforN77372 ? (jforN77372 := false, true) : (l_index++, true)) && ((l_index < l_selectedArray_return.Length))) {
            l_isSelected := l_selectedArray_return[l_index + 1]
            l_stringBuffer.delete_2(0, l_stringBuffer.length_0())
            l_stringBuffer.append_1(l_SELECTED_ARRAY_RETURN)
            l_stringBuffer.appendint_1(l_index)
            l_stringBuffer.append_1(l_SELECTED_SEP)
            l_stringBuffer.appendboolean_1(l_isSelected)
            this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_METHOD_NAME)
            if (l_isSelected) {
                l_selectedChoiceLabel := l_choiceGroup.getString_1(l_index)
                this.updateExclusive_1(l_selectedChoiceLabel)
            }
        }
    }
    isExclusive_1(l_itemLabel) {
        l_enumeration := GameFeatureChoiceGroups.getExclusiveInstance_0().get_0().keys_0()
        l_name := JNull
        while (this.f_enumerationUtil.hasMoreElements_1(l_enumeration)) {
            l_name := this.f_enumerationUtil.nextElement_1(l_enumeration)
            if ((this.f_tsUtil.compareTo_2(l_itemLabel, l_name) == 0)) {
                return true
            }
        }
        return false
    }
    updateExclusive_1(l_selectedChoiceLabel) {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_ITEM_LABEL).append_1(l_selectedChoiceLabel).toString_0(), this, "updateExclusive")
        l_gameFeature := Feature.getInstance_1(l_selectedChoiceLabel)
        l_hashtable := GameFeatureChoiceGroups.getExclusiveInstance_0().get_0()
        l_objectArray := HashtableUtil.getInstance_0().getKeysAsArray_1(l_hashtable)
        l_basicArrayList := JNull
        l_anyType := JNull
        l_size := l_objectArray.Length
        l_index := 0
        jforN78599 := true
        while ((jforN78599 ? (jforN78599 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_anyType := l_objectArray[l_index + 1]
            l_basicArrayList := l_hashtable.get_1(l_anyType)
            this.updateExclusiveList_2(l_gameFeature, l_basicArrayList)
        }
    }
    updateExclusiveList_2(l_gameFeature, l_list) {
        if (l_list.contains_1(l_gameFeature)) {
            l_features := Features.getInstance_0()
            l_addIndex := l_list.indexOf_1(l_gameFeature)
            l_size := l_list.size_0()
            l_index := 0
            jforN79043 := true
            while ((jforN79043 ? (jforN79043 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                if ((l_addIndex != l_index)) {
                    l_features.remove_1(l_list.f_objectArray[l_index + 1])
                } else {
                    l_features.add_1(l_list.f_objectArray[l_index + 1])
                }
            }
        }
    }
}


