; Generated Code Do Not Modify
; package org.allbinary.util

class ArrayUtil extends JObject {
    f_mathUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ArrayUtil")
            return
        ArrayUtil.f_instance := ArrayUtil().jinit_ArrayUtil_0()
    }

    initFields_ArrayUtil() {
        this.f_mathUtil := MathUtil.getInstance_0()
    }

    jinit_ArrayUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ArrayUtil()
        return this
    }
    static getInstance_0() {
        return ArrayUtil.f_instance
    }
    copyOf_2(l_original, l_newLength) {
        return this.copyOfType_3(l_original, l_newLength, JR.getClass(l_original))
    }
    copyOfType_3(l_original, l_newLength, l_newType) {
        l_copy := JR.newArray(l_newLength, JNull)
        System.arraycopy_5(l_original, 0, l_copy, 0, this.f_mathUtil.min_2(l_original.Length, l_newLength))
        return l_copy
    }
    copyOfbyte_2(l_original, l_newLength) {
        l_copy := JR.newArray(l_newLength, 0)
        System.arraycopy_5(l_original, 0, l_copy, 0, this.f_mathUtil.min_2(l_original.Length, l_newLength))
        return l_copy
    }
    copyOfshort_2(l_original, l_newLength) {
        l_copy := JR.newArray(l_newLength, 0)
        System.arraycopy_5(l_original, 0, l_copy, 0, this.f_mathUtil.min_2(l_original.Length, l_newLength))
        return l_copy
    }
    copyOfint_2(l_original, l_newLength) {
        l_copy := JR.newArray(l_newLength, 0)
        System.arraycopy_5(l_original, 0, l_copy, 0, this.f_mathUtil.min_2(l_original.Length, l_newLength))
        return l_copy
    }
    copyOflong_2(l_original, l_newLength) {
        l_copy := JR.newArray(l_newLength, 0)
        System.arraycopy_5(l_original, 0, l_copy, 0, this.f_mathUtil.min_2(l_original.Length, l_newLength))
        return l_copy
    }
    copyOfchar_2(l_original, l_newLength) {
        l_copy := JR.newArray(l_newLength, 0)
        System.arraycopy_5(l_original, 0, l_copy, 0, this.f_mathUtil.min_2(l_original.Length, l_newLength))
        return l_copy
    }
    copyOffloat_2(l_original, l_newLength) {
        l_copy := JR.newArray(l_newLength, 0.0)
        System.arraycopy_5(l_original, 0, l_copy, 0, this.f_mathUtil.min_2(l_original.Length, l_newLength))
        return l_copy
    }
    copyOfdouble_2(l_original, l_newLength) {
        l_copy := JR.newArray(l_newLength, 0.0)
        System.arraycopy_5(l_original, 0, l_copy, 0, this.f_mathUtil.min_2(l_original.Length, l_newLength))
        return l_copy
    }
    copyOfboolean_2(l_original, l_newLength) {
        l_copy := JR.newArray(l_newLength, false)
        System.arraycopy_5(l_original, 0, l_copy, 0, this.f_mathUtil.min_2(l_original.Length, l_newLength))
        return l_copy
    }
    reverse_1(l_intArray) {
        l_length := JR.i32(l_intArray.Length - 1)
        l_temp := 0
        l_size := JR.idiv(l_length, 2)
        l_index := 0
        jforN70036 := true
        while ((jforN70036 ? (jforN70036 := false, true) : (l_index++, true)) && ((l_index <= l_size))) {
            l_temp := l_intArray[l_index + 1]
            l_intArray[l_index + 1] := l_intArray[JR.i32(l_length - l_index) + 1]
            l_intArray[JR.i32(l_length - l_index) + 1] := l_temp
        }
    }
    flip_3(l_intArray, l_width, l_height) {
        l_length := JR.i32(l_height - 1)
        l_temp := 0
        l_index := 0
        l_rowIndex := 0
        l_y := 0
        jforN70440 := true
        while ((jforN70440 ? (jforN70440 := false, true) : (l_y++, true)) && ((l_y <= JR.idiv(l_length, 2)))) {
            l_x := 0
            jforN70448 := true
            while ((jforN70448 ? (jforN70448 := false, true) : (l_x++, true)) && ((l_x < l_width))) {
                l_rowIndex := (JR.i32((JR.i32(l_length - l_y)) * l_width))
                l_index := JR.i32(l_x + (JR.i32(l_y * l_width)))
                l_temp := l_intArray[l_index + 1]
                l_intArray[l_index + 1] := l_intArray[JR.i32(l_rowIndex + l_x) + 1]
                l_intArray[JR.i32(l_rowIndex + l_x) + 1] := l_temp
            }
        }
    }
    toStringFromTwoDimensionaArray_1(l_twoDimensionalIntArray) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_commonSeps := CommonSeps.getInstance_0()
        l_endIndex := l_twoDimensionalIntArray.Length
        l_endIndex2 := l_twoDimensionalIntArray[1].Length
        l_index := 0
        jforN71161 := true
        while ((jforN71161 ? (jforN71161 := false, true) : (l_index++, true)) && ((l_index < l_endIndex))) {
            l_stringBuffer.append_1(l_commonSeps.f_BRACE_OPEN)
            l_index2 := 0
            jforN71208 := true
            while ((jforN71208 ? (jforN71208 := false, true) : (l_index2++, true)) && ((l_index2 < l_endIndex2))) {
                l_stringBuffer.appendint_1(JR.d2i(l_twoDimensionalIntArray[l_index + 1][l_index2 + 1]))
                l_stringBuffer.append_1(l_commonSeps.f_COMMA_SEP)
            }
            l_stringBuffer.append_1(l_commonSeps.f_BRACE_CLOSE)
            l_stringBuffer.append_1(l_commonSeps.f_NEW_LINE)
        }
        return l_stringBuffer.toString_0()
    }
    toStringFromObjectArray_1(l_objectArray) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_commonSeps := CommonSeps.getInstance_0()
        l_index := 0
        jforN71711 := true
        while ((jforN71711 ? (jforN71711 := false, true) : (l_index++, true)) && ((l_index < l_objectArray.Length))) {
            l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(l_objectArray[l_index + 1]))
            l_stringBuffer.append_1(l_commonSeps.f_COMMA_SEP)
        }
        return l_stringBuffer.toString_0()
    }
    toStringFromByteArray_1(l_byteArray) {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_commonSeps := CommonSeps.getInstance_0()
        l_index := 0
        jforN72092 := true
        while ((jforN72092 ? (jforN72092 := false, true) : (l_index++, true)) && ((l_index < l_byteArray.Length))) {
            l_stringBuffer.appendbyte_1(l_byteArray[l_index + 1])
            l_stringBuffer.append_1(l_commonSeps.f_COMMA_SEP)
        }
        return l_stringBuffer.toString_0()
    }
}


