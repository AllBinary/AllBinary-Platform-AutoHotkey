; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item.validation

class TextItemVisitor extends Visitor {

    initFields_TextItemVisitor() {
    }
    jinit_TextItemVisitor_0() {
        this.jinit_Visitor_0()
        this.initFields_TextItemVisitor()
        return this
    }
    visit_1(l_anyType) {
        l_value := l_anyType
        if ((l_value.length_0() < 2)) {
            return BooleanFactory.getInstance_0().f_TRUE
        } else {
            return BooleanFactory.getInstance_0().f_FALSE
        }
    }
}


