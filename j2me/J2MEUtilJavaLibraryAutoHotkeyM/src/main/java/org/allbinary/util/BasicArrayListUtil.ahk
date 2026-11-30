; Generated Code Do Not Modify
; package org.allbinary.util

class BasicArrayListUtil extends JObject {
    f_NULL_ARRAY_OF_ARRAY := JNull
    f_myRandomFactory := JNull
    f_immutableInstance := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicArrayListUtil")
            return
        BasicArrayListUtil.f_instance := BasicArrayListUtil().jinit_BasicArrayListUtil_0()
    }

    initFields_BasicArrayListUtil() {
        this.f_NULL_ARRAY_OF_ARRAY := JR.newArray2(0, 0, JNull)
        this.f_myRandomFactory := MyRandomFactory.getInstance_0()
        this.f_immutableInstance := ImmutableBasicArrayList().jinit_ImmutableBasicArrayList_2("Immutable", 0)
    }

    jinit_BasicArrayListUtil_0() {
        this.jinit_JObject_0()
        this.initFields_BasicArrayListUtil()
        return this
    }
    static getInstance_0() {
        return BasicArrayListUtil.f_instance
    }
    getRandom_1(l_list) {
        l_i_random := this.getRandomIndex_1(l_list)
        return l_list.f_objectArray[l_i_random + 1]
    }
    getRandomIndex_1(l_list) {
        return this.f_myRandomFactory.getAbsoluteNextInt_1(l_list.size_0())
    }
    reverse_1(l_list) {
        l_lastMinusOneIndex := JR.i32(l_list.size_0() - 2)
        l_temp := JNull
        l_size := JR.idiv(l_lastMinusOneIndex, 2)
        l_secondSwapIndex := 0
        l_index := 0
        jforN68135 := true
        while ((jforN68135 ? (jforN68135 := false, true) : (l_index++, true)) && ((l_index <= l_size))) {
            l_secondSwapIndex := JR.i32(l_lastMinusOneIndex - l_index)
            l_temp := l_list.removeAt_1(l_index)
            l_list.addAt_2(l_index, l_list.removeAt_1(l_secondSwapIndex))
            l_list.addAt_2(JR.i32(l_secondSwapIndex + 1), l_temp)
        }
    }
    log_1(l_list) {
        l_S_LABEL := " s: "
        l_size := l_list.size_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(CommonLabels.getInstance_0().f_TOTAL_LABEL)
        l_stringBuffer.appendint_1(l_size)
        l_index := JR.i32(l_size - 1)
        jforN68662 := true
        while ((jforN68662 ? (jforN68662 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_usedList := l_list.f_objectArray[l_index + 1]
            l_stringBuffer.append_1(l_S_LABEL)
            l_stringBuffer.appendint_1(l_usedList.size_0())
        }
        return l_stringBuffer.toString_0()
    }
    getImmutableInstance_0() {
        return this.f_immutableInstance
    }
    static main_1(l_args) {
        l_commonPhoneStrings := CommonPhoneStrings.getInstance_0()
        l_list := BasicArrayListD().jinit_BasicArrayListD_0()
        l_list.add_1(l_commonPhoneStrings.f_ONE)
        l_list.add_1(l_commonPhoneStrings.f_TWO)
        l_list.add_1(l_commonPhoneStrings.f_THREE)
        l_list.add_1(l_commonPhoneStrings.f_FOUR)
        l_list.add_1(l_commonPhoneStrings.f_FIVE)
        l_list.add_1(l_commonPhoneStrings.f_SIX)
        l_list.add_1(l_commonPhoneStrings.f_SEVEN)
        l_list.add_1(l_commonPhoneStrings.f_EIGHT)
        l_list.add_1(l_commonPhoneStrings.f_NINE)
        BasicArrayListUtil.getInstance_0().reverse_1(l_list)
        System.f_out.println_1(l_list.toString_0())
    }
}


