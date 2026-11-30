; Generated Code Do Not Modify
; package org.allbinary.game.ag.ai

class NumberOnOwnGroupSequenceAIFactory extends JObject {
    f_logUtil := JNull

    initFields_NumberOnOwnGroupSequenceAIFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
    }

    jinit_NumberOnOwnGroupSequenceAIFactory_0() {
        this.jinit_JObject_0()
        this.initFields_NumberOnOwnGroupSequenceAIFactory()
        return this
    }
    getInstance_4(l_hashtable, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput) {
        l_integerArray := NumberInSameGroupSequence.getInstance_0().f_NUMBER_ON_SAME_TEAM_SEQUENCE
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_index := 0
        jforN71224 := true
        while ((jforN71224 ? (jforN71224 := false, true) : (l_index++, true)) && ((l_index < l_integerArray.Length))) {
            l_integerCanBeNull := l_hashtable.get_1(l_integerArray[l_index + 1])
            if ((l_integerCanBeNull == JNull)) {
                break
            }
            l_list.add_1(l_integerCanBeNull)
        }
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Total AI Properties: ")
        l_stringBuffer.appendint_1(l_list.size_0())
        l_stringBuffer.append_1(" == Total AI: ")
        l_stringBuffer.appendint_1(l_artificialIntelligenceInterface.Length)
        l_stringBuffer.append_1(" + 1")
        l_commonStrings := CommonStrings.getInstance_0()
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_commonStrings.f_GET_INSTANCE)
        if ((JR.i32(l_artificialIntelligenceInterface.Length - 1) > l_list.size_0())) {
            throw JR.throwable(Exception().jinit_Exception_1("Not enough AI properties."))
        }
        if ((JR.i32(l_artificialIntelligenceInterface.Length - 1) < l_list.size_0())) {
            throw JR.throwable(Exception().jinit_Exception_1("Too Many AI properties."))
        }
        l_numberOnSameTeam := JR.newArray(l_list.size_0(), JNull)
        l_index := 0
        jforN71988 := true
        while ((jforN71988 ? (jforN71988 := false, true) : (l_index++, true)) && ((l_index < l_numberOnSameTeam.Length))) {
            l_numberOnSameTeam[l_index + 1] := l_list.f_objectArray[l_index + 1]
        }
        return NumberOnOwnGroupSequenceAI().jinit_NumberOnOwnGroupSequenceAI_4(l_numberOnSameTeam, l_artificialIntelligenceInterface, l_ownerLayerInterface, l_gameInput)
    }
}


