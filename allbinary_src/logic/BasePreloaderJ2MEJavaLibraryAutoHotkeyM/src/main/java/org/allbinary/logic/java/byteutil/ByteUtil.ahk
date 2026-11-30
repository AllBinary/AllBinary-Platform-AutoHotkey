; Generated Code Do Not Modify
; package org.allbinary.logic.java.byteutil

class ByteUtil extends JObject {
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ByteUtil")
            return
        ByteUtil.f_instance := ByteUtil().jinit_ByteUtil_0()
    }

    initFields_ByteUtil() {
    }
    static getInstance_0() {
        return ByteUtil.f_instance
    }
    jinit_ByteUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ByteUtil()
        return this
    }
    xor_2(l_array, l_mask) {
        l_bytes := JR.newArray(l_array.Length, 0)
        l_size := l_array.Length
        l_index := 0
        l_currentByte := 0
        while ((l_index < l_size)) {
            l_currentByte := l_array[l_index + 1]
            l_bytes[l_index + 1] := JR.i8(((l_currentByte ^ l_mask)))
            l_index++
        }
        return l_bytes
    }
    not_1(l_array) {
        l_bytes := JR.newArray(l_array.Length, 0)
        l_size := l_array.Length
        l_index := 0
        while ((l_index < l_size)) {
            l_bytes[l_index + 1] := JR.i8((~(l_array[l_index + 1])))
            l_index++
        }
        return l_bytes
    }
    xorByte_2(l_array, l_index) {
        l_mask := 0
        if ((l_index == 0)) {
            l_mask := 1
        }
        if ((l_index == 1)) {
            l_mask := 2
        }
        if ((l_index == 2)) {
            l_mask := 4
        }
        if ((l_index == 3)) {
            l_mask := 8
        }
        if ((l_index == 4)) {
            l_mask := 16
        }
        if ((l_index == 5)) {
            l_mask := 32
        }
        if ((l_index == 6)) {
            l_mask := 64
        }
        if ((l_index == 7)) {
            l_mask := JR.i8(JR.i32(-(127)))
        }
        return this.xor_2(l_array, l_mask)
    }
    compare_2(l_newByteArray, l_oldByteArray) {
        if ((l_newByteArray.Length != l_oldByteArray.Length)) {
            return false
        } else {
        }
        l_size := l_newByteArray.Length
        l_index := 0
        jforN67097 := true
        while ((jforN67097 ? (jforN67097 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if ((l_newByteArray[l_index + 1] != l_oldByteArray[l_index + 1])) {
                return false
            }
        }
        return true
    }
    compareWithStats_4(l_newByteArray, l_newSize, l_oldByteArray, l_stats) {
        if ((l_newSize != l_oldByteArray.Length)) {
            l_stats[1] := JR.i32(-(1))
            l_stats[3] := l_newSize
            l_stats[4] := l_oldByteArray.Length
            return false
        } else {
            l_stats[1] := l_newSize
        }
        l_stats[2] := 0
        l_size := l_newSize
        l_index := 0
        jforN67586 := true
        while ((jforN67586 ? (jforN67586 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            if ((l_newByteArray[l_index + 1] != l_oldByteArray[l_index + 1])) {
                return false
            }
            l_stats[2]++
        }
        return true
    }
}


