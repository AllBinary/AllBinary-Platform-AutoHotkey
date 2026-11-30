; Generated Code Do Not Modify
; package org.allbinary.util

class BasicArrayList extends JObject {
    f_arrayUtil := JNull
    f_objectArray := JNull
    f_currentIndex := 0
    static f_SIZE := ", Size: "

    initFields_BasicArrayList() {
        this.f_arrayUtil := ArrayUtil.getInstance_0()
        this.f_currentIndex := 0
    }
    jinit_BasicArrayList_1(l_objectArray) {
        this.jinit_JObject_0()
        this.initFields_BasicArrayList()
        this.f_objectArray := l_objectArray
        return this
    }
    addAt_2(l_index, l_element) {
        if (((l_index > this.f_currentIndex) || (l_index < 0))) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(CommonLabels.getInstance_0().f_INDEX_LABEL)
            l_stringBuffer.appendint_1(l_index)
            l_stringBuffer.append_1(BasicArrayList.f_SIZE)
            l_stringBuffer.appendint_1(this.f_currentIndex)
            throw JR.throwable(IndexOutOfBoundsException().jinit_IndexOutOfBoundsException_1(l_stringBuffer.toString_0()))
        }
        this.ensureCapacity_1(JR.i32(this.f_currentIndex + 1))
        System.arraycopy_5(this.f_objectArray, l_index, this.f_objectArray, JR.i32(l_index + 1), JR.i32(this.f_currentIndex - l_index))
        this.f_objectArray[l_index + 1] := l_element
        this.f_currentIndex++
    }
    add_1(l_anyType) {
        this.ensureCapacity_1(JR.i32(this.f_currentIndex + 1))
        this.f_objectArray[(this.f_currentIndex++) + 1] := l_anyType
        return true
    }
    removeAt_1(l_index) {
        if ((l_index >= this.f_currentIndex)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(CommonLabels.getInstance_0().f_INDEX_LABEL)
            l_stringBuffer.appendint_1(l_index)
            l_stringBuffer.append_1(BasicArrayList.f_SIZE)
            l_stringBuffer.appendint_1(this.f_currentIndex)
            throw JR.throwable(IndexOutOfBoundsException().jinit_IndexOutOfBoundsException_1(l_stringBuffer.toString_0()))
        }
        l_oldValue := this.f_objectArray[l_index + 1]
        l_numMoved := JR.i32(JR.i32(this.f_currentIndex - l_index) - 1)
        if ((l_numMoved > 0)) {
            System.arraycopy_5(this.f_objectArray, JR.i32(l_index + 1), this.f_objectArray, l_index, l_numMoved)
        }
        this.f_objectArray[(--this.f_currentIndex) + 1] := JNull
        return l_oldValue
    }
    remove_1(l_anyType) {
        if ((l_anyType == JNull)) {
            l_index := 0
            jforN69316 := true
            while ((jforN69316 ? (jforN69316 := false, true) : (l_index++, true)) && ((l_index < this.f_currentIndex))) {
                if ((this.f_objectArray[l_index + 1] == JNull)) {
                    l_numMoved := JR.i32(JR.i32(this.f_currentIndex - l_index) - 1)
                    if ((l_numMoved > 0)) {
                        System.arraycopy_5(this.f_objectArray, JR.i32(l_index + 1), this.f_objectArray, l_index, l_numMoved)
                    }
                    this.f_objectArray[(--this.f_currentIndex) + 1] := JNull
                    return true
                }
            }
        } else {
            l_index := 0
            jforN68914 := true
            while ((jforN68914 ? (jforN68914 := false, true) : (l_index++, true)) && ((l_index < this.f_currentIndex))) {
                if (((JR.eq(l_anyType, this.f_objectArray[l_index + 1])) || l_anyType.equals_1(this.f_objectArray[l_index + 1]))) {
                    l_numMoved := JR.i32(JR.i32(this.f_currentIndex - l_index) - 1)
                    if ((l_numMoved > 0)) {
                        System.arraycopy_5(this.f_objectArray, JR.i32(l_index + 1), this.f_objectArray, l_index, l_numMoved)
                    }
                    this.f_objectArray[(--this.f_currentIndex) + 1] := JNull
                    return true
                }
            }
        }
        return false
    }
    removeAll2_1(l_list) {
        l_result := true
        l_size := l_list.size_0()
        l_index := 0
        jforN69804 := true
        while ((jforN69804 ? (jforN69804 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if (this.remove_1(l_list.get_1(l_index))) {
            } else {
                l_result := false
            }
        }
        return l_result
    }
    addAll2_1(l_list) {
        this.ensureCapacity_1((this.f_currentIndex + l_list.f_currentIndex))
        l_listSize := l_list.f_currentIndex
        l_index := 0
        jforN70120 := true
        while ((jforN70120 ? (jforN70120 := false, true) : (l_index++, true)) && ((l_index < l_listSize))) {
            this.f_objectArray[(this.f_currentIndex++) + 1] := l_list.f_objectArray[l_index + 1]
        }
        return true
    }
    addAllList_1(l_list) {
        l_newObjectArray := l_list.toArray_0()
        return this.addAll_1(l_newObjectArray)
    }
    addAll_1(l_newObjectArray) {
        l_numSize := l_newObjectArray.Length
        this.ensureCapacity_1(JR.i32(this.f_currentIndex + l_numSize))
        System.arraycopy_5(l_newObjectArray, 0, this.f_objectArray, this.f_currentIndex, l_numSize)
        this.f_currentIndex := JR.i32(this.f_currentIndex + l_numSize)
        return (l_numSize != 0)
    }
    ensureCapacity_1(l_minSize) {
        l_oldCapacity := this.f_objectArray.Length
        if ((l_minSize > l_oldCapacity)) {
            l_newCapacity := JR.i32((((JR.i32(l_oldCapacity * 3)) >> ((1) & 31))) + 1)
            if ((l_newCapacity < l_minSize)) {
                l_newCapacity := l_minSize
            }
            this.f_objectArray := this.f_arrayUtil.copyOf_2(this.f_objectArray, l_newCapacity)
        }
    }
    trimToSize_0() {
        l_oldCapacity := this.f_objectArray.Length
        if ((this.f_currentIndex < l_oldCapacity)) {
            this.f_objectArray := this.f_arrayUtil.copyOf_2(this.f_objectArray, this.f_currentIndex)
        }
    }
    indexOf_1(l_anyType) {
        if ((l_anyType == JNull)) {
            l_i := 0
            jforN71436 := true
            while ((jforN71436 ? (jforN71436 := false, true) : (l_i++, true)) && ((l_i < this.f_currentIndex))) {
                if ((this.f_objectArray[l_i + 1] == JNull)) {
                    return l_i
                }
            }
        } else {
            l_i := 0
            jforN71287 := true
            while ((jforN71287 ? (jforN71287 := false, true) : (l_i++, true)) && ((l_i < this.f_currentIndex))) {
                if (l_anyType.equals_1(this.f_objectArray[l_i + 1])) {
                    return l_i
                }
            }
        }
        return JR.i32(-(1))
    }
    lastIndexOf_1(l_anyType) {
        if ((l_anyType == JNull)) {
            l_i := JR.i32(this.f_currentIndex - 1)
            jforN71830 := true
            while ((jforN71830 ? (jforN71830 := false, true) : (l_i--, true)) && ((l_i >= 0))) {
                if ((this.f_objectArray[l_i + 1] == JNull)) {
                    return l_i
                }
            }
        } else {
            l_i := JR.i32(this.f_currentIndex - 1)
            jforN71672 := true
            while ((jforN71672 ? (jforN71672 := false, true) : (l_i--, true)) && ((l_i >= 0))) {
                if (l_anyType.equals_1(this.f_objectArray[l_i + 1])) {
                    return l_i
                }
            }
        }
        return JR.i32(-(1))
    }
    get_1(l_index) {
        if ((l_index >= this.f_currentIndex)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(CommonLabels.getInstance_0().f_INDEX_LABEL)
            l_stringBuffer.appendint_1(l_index)
            l_stringBuffer.append_1(BasicArrayList.f_SIZE)
            l_stringBuffer.appendint_1(this.f_currentIndex)
            throw JR.throwable(IndexOutOfBoundsException().jinit_IndexOutOfBoundsException_1(l_stringBuffer.toString_0()))
        }
        return this.f_objectArray[l_index + 1]
    }
    set_2(l_index, l_element) {
        if ((l_index >= this.f_currentIndex)) {
            l_stringBuffer := StringMaker().jinit_StringMaker_0()
            l_stringBuffer.append_1(CommonLabels.getInstance_0().f_INDEX_LABEL)
            l_stringBuffer.appendint_1(l_index)
            l_stringBuffer.append_1(BasicArrayList.f_SIZE)
            l_stringBuffer.appendint_1(this.f_currentIndex)
            throw JR.throwable(IndexOutOfBoundsException().jinit_IndexOutOfBoundsException_1(l_stringBuffer.toString_0()))
        }
        l_oldValue := this.f_objectArray[l_index + 1]
        this.f_objectArray[l_index + 1] := l_element
        return l_oldValue
    }
    clear_0() {
        l_i := 0
        jforN72875 := true
        while ((jforN72875 ? (jforN72875 := false, true) : (l_i++, true)) && ((l_i < this.f_currentIndex))) {
            this.f_objectArray[l_i + 1] := JNull
        }
        this.f_currentIndex := 0
    }
    size_0() {
        return this.f_currentIndex
    }
    isEmpty_0() {
        return (this.f_currentIndex == 0)
    }
    contains_1(l_anyType) {
        return (this.indexOf_1(l_anyType) >= 0)
    }
    toArray_0() {
        return this.f_arrayUtil.copyOf_2(this.f_objectArray, this.f_currentIndex)
    }
    toArrayType_1(l_objectArray) {
        if ((l_objectArray.Length < this.f_currentIndex)) {
            return this.f_arrayUtil.copyOfType_3(this.f_objectArray, this.f_currentIndex, JR.getClass(l_objectArray))
        }
        System.arraycopy_5(this.f_objectArray, 0, l_objectArray, 0, this.f_currentIndex)
        if ((l_objectArray.Length > this.f_currentIndex)) {
            l_objectArray[this.f_currentIndex + 1] := JNull
        }
        return l_objectArray
    }
    clone_0() {
        l_size := this.size_0()
        l_list := BasicArrayListS().jinit_BasicArrayListS_1(l_size)
        l_anyType := JNull
        l_index := 0
        jforN73820 := true
        while ((jforN73820 ? (jforN73820 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_anyType := this.f_objectArray[l_index + 1]
            l_list.add_1(l_anyType)
        }
        return l_list
    }
    toString_0() {
        l_COMMA_SEP := CommonSeps.getInstance_0().f_COMMA_SEP
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_index := 0
        jforN74123 := true
        while ((jforN74123 ? (jforN74123 := false, true) : (l_index++, true)) && ((l_index < this.f_currentIndex))) {
            l_stringBuffer.append_1(this.f_objectArray[l_index + 1].toString_0())
            l_stringBuffer.append_1(l_COMMA_SEP)
        }
        return l_stringBuffer.toString_0()
    }
}


