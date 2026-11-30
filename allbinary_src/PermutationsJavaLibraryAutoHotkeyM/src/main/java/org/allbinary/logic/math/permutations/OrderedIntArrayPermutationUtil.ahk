; Generated Code Do Not Modify
; package org.allbinary.logic.math.permutations

class OrderedIntArrayPermutationUtil extends JObject {
    f_TOTAL_ITERATIONS_TABLE := JNull
    f_FINISHED := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "OrderedIntArrayPermutationUtil")
            return
        OrderedIntArrayPermutationUtil.f_instance := OrderedIntArrayPermutationUtil().jinit_OrderedIntArrayPermutationUtil_0()
    }

    initFields_OrderedIntArrayPermutationUtil() {
        this.f_TOTAL_ITERATIONS_TABLE := "Total Iterations: "
        this.f_FINISHED := "`nFINISHED"
    }
    static getInstance_0() {
        return OrderedIntArrayPermutationUtil.f_instance
    }
    jinit_OrderedIntArrayPermutationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_OrderedIntArrayPermutationUtil()
        return this
    }
    getNext_1(l_data) {
        l_length := l_data.Length
        l_i := JR.i32(l_length - 1)
        while ((l_data[JR.i32(l_i - 1) + 1] >= l_data[l_i + 1])) {
            l_i := JR.i32(l_i - 1)
        }
        l_j := l_length
        while ((l_data[JR.i32(l_j - 1) + 1] <= l_data[JR.i32(l_i - 1) + 1])) {
            l_j := JR.i32(l_j - 1)
        }
        this.swap_3(l_data, JR.i32(l_i - 1), JR.i32(l_j - 1))
        l_i++
        l_j := l_length
        while ((l_i < l_j)) {
            this.swap_3(l_data, JR.i32(l_i - 1), JR.i32(l_j - 1))
            l_i++
            l_j--
        }
    }
    swap_3(l_data, l_a, l_b) {
        l_temp := l_data[l_a + 1]
        l_data[l_a + 1] := l_data[l_b + 1]
        l_data[l_b + 1] := l_temp
    }
    factorial_1(l_dataLength) {
        l_temp := 1
        if ((l_dataLength > 1)) {
            l_i := 1
            jforN67712 := true
            while ((jforN67712 ? (jforN67712 := false, true) : (l_i++, true)) && ((l_i <= l_dataLength))) {
                l_temp := (l_temp * l_i)
            }
        }
        return l_temp
    }
    generate_2(l_data, l_visitor) {
        l_iterations := this.factorial_1(l_data.Length)
        System.f_out.print_1(this.f_TOTAL_ITERATIONS_TABLE)
        System.f_out.println_1(l_iterations)
        l_count := 0
        jforN68003 := true
        while ((jforN68003 ? (jforN68003 := false, true) : (l_count++, true)) && ((l_count < (l_iterations - 1)))) {
            this.getNext_1(l_data)
            l_visitor.visit_1(this)
        }
        System.f_out.println_1(this.f_FINISHED)
    }
    static main_1(l_args) {
        l_TOTAL := 3
        l_data := JR.newArray(l_TOTAL, 0)
        l_i := 0
        jforN68340 := true
        while ((jforN68340 ? (jforN68340 := false, true) : (l_i++, true)) && ((l_i < l_TOTAL))) {
            l_data[l_i + 1] := l_i
        }
        l_permutationVisitor := IntPermutationVisitor().jinit_IntPermutationVisitor_1(l_data)
        l_ORIGINAL_DATA_LABEL := "Original Data: "
        System.f_out.print_1(l_ORIGINAL_DATA_LABEL)
        l_permutationVisitor.print_2(l_data, StringMaker().jinit_StringMaker_0())
        OrderedIntArrayPermutationUtil.getInstance_0().generate_2(l_data, l_permutationVisitor)
    }
}


