; Generated Code Do Not Modify
; package org.allbinary.logic.math.permutations

class IntPermutationVisitor extends Visitor {
    f_data := JNull
    f_stringBuilder := JNull

    initFields_IntPermutationVisitor() {
        this.f_stringBuilder := StringMaker().jinit_StringMaker_0()
    }
    jinit_IntPermutationVisitor_1(l_data) {
        this.jinit_Visitor_0()
        this.initFields_IntPermutationVisitor()
        this.f_data := l_data
        return this
    }
    visit_1(l_anyType) {
        this.f_stringBuilder.delete_2(0, this.f_stringBuilder.length_0())
        this.print_2(this.f_data, this.f_stringBuilder)
        return NullUtil.getInstance_0().f_NULL_OBJECT
    }
    print_1(l_data) {
        l_stringBuilder := StringMaker().jinit_StringMaker_0()
        this.print_2(l_data, l_stringBuilder)
    }
    print_2(l_data, l_stringBuilder) {
        l_commonSeps := CommonSeps.getInstance_0()
        l_size := l_data.Length
        l_i := 0
        jforN67429 := true
        while ((jforN67429 ? (jforN67429 := false, true) : (l_i++, true)) && ((l_i < l_size))) {
            l_stringBuilder.appendint_1(l_data[l_i + 1])
            l_stringBuilder.append_1(l_commonSeps.f_SPACE)
        }
        System.f_out.println_1(l_stringBuilder.toString_0())
    }
}


