; Generated Code Do Not Modify
; package org.allbinary.game.configuration.feature

class GameFeatureFormUtil extends JObject {
    f_logUtil := JNull
    f_meUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameFeatureFormUtil")
            return
        GameFeatureFormUtil.f_instance := GameFeatureFormUtil().jinit_GameFeatureFormUtil_0()
    }

    initFields_GameFeatureFormUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_meUtil := MIDPUtil.getInstance_0()
    }

    jinit_GameFeatureFormUtil_0() {
        this.jinit_JObject_0()
        this.initFields_GameFeatureFormUtil()
        return this
    }
    static getInstance_0() {
        return GameFeatureFormUtil.f_instance
    }
    getChoiceGroup_3(l_hashtable, l_name, l_option) {
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_choiceGroup := ChoiceGroup().jinit_ChoiceGroup_4(l_name, l_option, StringUtil.getInstance_0().getArrayInstance_0(), NullImage.f_NULL_IMAGE_ARRAY)
        l_list := l_hashtable.get_1(l_name)
        l_features := Features.getInstance_0()
        l_ADD_CHOICE := ": Adding Choice: "
        l_GET_CHOICE_GROUP := "getChoiceGroup"
        l_size := l_list.size_0()
        l_index := 0
        jforN80681 := true
        while ((jforN80681 ? (jforN80681 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_gameFeature := l_list.f_objectArray[l_index + 1]
            l_stringMaker.delete_2(0, l_stringMaker.length_0())
            this.f_logUtil.putF_3(l_stringMaker.append_1(l_name).append_1(l_ADD_CHOICE).append_1(l_gameFeature.toString_0()).toString_0(), this, l_GET_CHOICE_GROUP)
            l_choiceGroup.append_2(l_gameFeature.toString_0(), NullImage.f_NULL_IMAGE)
            if (l_features.isFeature_1(l_gameFeature)) {
                l_choiceGroup.setSelectedIndex_2(l_index, true)
            }
        }
        return l_choiceGroup
    }
    addChoiceGroup_3(l_form, l_hashtable, l_option) {
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_ADDING_CHOICE_GROUP := "Adding Choice Group: "
        l_ADD_CHOICE_GROUP := "addChoiceGroup"
        l_size := l_hashtable.size_0()
        l_objectArray := HashtableUtil.getInstance_0().getKeysAsArray_1(l_hashtable)
        l_name := JNull
        l_index := 0
        jforN81499 := true
        while ((jforN81499 ? (jforN81499 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_name := l_objectArray[l_index + 1]
            l_stringMaker.delete_2(0, l_stringMaker.length_0())
            this.f_logUtil.putF_3(l_stringMaker.append_1(l_ADDING_CHOICE_GROUP).append_1(l_name).toString_0(), this, l_ADD_CHOICE_GROUP)
            this.f_meUtil.appendItem_2(l_form, this.getChoiceGroup_3(l_hashtable, l_name, l_option))
        }
    }
    setDefault_1(l_form) {
        l_size := l_form.size_0()
        l_index := 0
        jforN81990 := true
        while ((jforN81990 ? (jforN81990 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_item := l_form.get_1(l_index)
            if (JR.instanceOf(l_item, "GameConfigurationGauge")) {
                GameConfigurationUtil.getInstance_0().setDefault_1(l_item)
            } else if (JR.instanceOf(l_item, "ChoiceGroup")) {
                GameFeatureUtil.getInstance_0().setDefault_1(l_item)
            }
        }
    }
}


