; Generated Code Do Not Modify
; package org.allbinary.game.rand

class MyRandomFactory extends JObject {
    f_mathUtil := JNull
    f_rand := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "MyRandomFactory")
            return
        MyRandomFactory.f_instance := MyRandomFactory().jinit_MyRandomFactory_0()
    }

    initFields_MyRandomFactory() {
        this.f_mathUtil := MathUtil.getInstance_0()
    }
    static getInstance_0() {
        return MyRandomFactory.f_instance
    }
    jinit_MyRandomFactory_0() {
        this.jinit_JObject_0()
        this.initFields_MyRandomFactory()
        this.f_rand := JRandom().jinit_JRandom_1(System.currentTimeMillis_0())
        return this
    }
    setSeed_1(l_seed) {
        this.f_rand := JRandom().jinit_JRandom_1(l_seed)
    }
    getNextInt_1(l_range) {
        l_div := JR.i32((JR.idiv(JInteger.f_MAX_VALUE, l_range)) + 1)
        return (JR.idiv(this.f_rand.nextInt_0(), l_div))
    }
    getAbsoluteNextInt_1(l_range) {
        return this.f_mathUtil.abs_1(this.getNextInt_1(l_range))
    }
    getAbsoluteNextIntAllowZero_1(l_range) {
        if ((l_range == 0)) {
            return 0
        } else {
            return this.f_mathUtil.abs_1(this.getNextInt_1(l_range))
        }
    }
    shuffle_1(l_intArray) {
        this.shuffleTotal_2(l_intArray, JR.i32(l_intArray.Length * 7))
    }
    shuffleTotal_2(l_intArray, l_shuffleTotal) {
        l_size := l_intArray.Length
        l_randomIndex := 0
        l_randomIndex2 := 0
        l_value := 0
        l_index := 0
        jforN68063 := true
        while ((jforN68063 ? (jforN68063 := false, true) : (l_index++, true)) && ((l_index < l_shuffleTotal))) {
            l_randomIndex := this.getAbsoluteNextIntAllowZero_1(l_size)
            l_randomIndex2 := this.getAbsoluteNextIntAllowZero_1(l_size)
            l_value := l_intArray[l_randomIndex + 1]
            l_intArray[l_randomIndex + 1] := l_intArray[l_randomIndex2 + 1]
            l_intArray[l_randomIndex2 + 1] := l_value
        }
    }
    shuffle2_2(l_intArray, l_intArray2) {
        this.shuffle2Total_3(l_intArray, l_intArray2, JR.i32(l_intArray.Length * 7))
    }
    shuffle2Total_3(l_intArray, l_intArray2, l_shuffleTotal) {
        l_size := l_intArray.Length
        l_randomIndex := 0
        l_randomIndex2 := 0
        l_value := 0
        l_value2 := 0
        l_index := 0
        jforN68710 := true
        while ((jforN68710 ? (jforN68710 := false, true) : (l_index++, true)) && ((l_index < l_shuffleTotal))) {
            l_randomIndex := this.getAbsoluteNextIntAllowZero_1(l_size)
            l_randomIndex2 := this.getAbsoluteNextIntAllowZero_1(l_size)
            l_value := l_intArray[l_randomIndex + 1]
            l_value2 := l_intArray2[l_randomIndex + 1]
            l_intArray[l_randomIndex + 1] := l_intArray[l_randomIndex2 + 1]
            l_intArray[l_randomIndex2 + 1] := l_value
            l_intArray2[l_randomIndex + 1] := l_intArray2[l_randomIndex2 + 1]
            l_intArray2[l_randomIndex2 + 1] := l_value2
        }
    }
    static main_1(l_args) {
        l_randomFactory := MyRandomFactory.getInstance_0()
        l_stringBuilder := StringMaker().jinit_StringMaker_0()
        l_commonSeps := CommonSeps.getInstance_0()
        l_size2 := 100
        l_index := 0
        jforN69398 := true
        while ((jforN69398 ? (jforN69398 := false, true) : (l_index++, true)) && ((l_index < l_size2))) {
            l_stringBuilder.appendint_1(l_randomFactory.getAbsoluteNextInt_1(3)).append_1(l_commonSeps.f_COMMA)
        }
        System.f_out.println_1(l_stringBuilder.toString_0())
        l_stringBuilder.delete_2(0, l_stringBuilder.length_0())
        l_intArray := JR.newArray(52, 0)
        l_intArray2 := JR.newArray(52, 0)
        l_size := l_intArray.Length
        l_index := 0
        jforN69789 := true
        while ((jforN69789 ? (jforN69789 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_intArray[l_index + 1] := l_index
            l_intArray2[l_index + 1] := l_index
        }
        l_randomFactory.shuffle2_2(l_intArray, l_intArray2)
        l_index := 0
        jforN69976 := true
        while ((jforN69976 ? (jforN69976 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_stringBuilder.appendint_1(l_intArray[l_index + 1]).append_1(l_commonSeps.f_COMMA)
        }
        System.f_out.println_1(l_stringBuilder.toString_0())
        l_stringBuilder.delete_2(0, l_stringBuilder.length_0())
        l_index := 0
        jforN70210 := true
        while ((jforN70210 ? (jforN70210 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_stringBuilder.appendint_1(l_intArray2[l_index + 1]).append_1(l_commonSeps.f_COMMA)
        }
        System.f_out.println_1(l_stringBuilder.toString_0())
        l_found := false
        l_index := 0
        jforN70428 := true
        while ((jforN70428 ? (jforN70428 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_found := false
            l_index2 := 0
            jforN70457 := true
            while ((jforN70457 ? (jforN70457 := false, true) : (l_index2++, true)) && ((l_index2 < l_size))) {
                if ((l_intArray[l_index2 + 1] == l_index)) {
                    l_found := true
                }
            }
            if ((!l_found)) {
                throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
            }
        }
    }
}


