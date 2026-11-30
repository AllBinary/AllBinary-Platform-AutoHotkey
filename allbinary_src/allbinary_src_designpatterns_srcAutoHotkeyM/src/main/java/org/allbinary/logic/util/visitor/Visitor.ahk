; Generated Code Do Not Modify
; package org.allbinary.logic.util.visitor

class Visitor extends JObject {
    static jinterfaces := " VisitorInterface "
    f_nullUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "Visitor")
            return
        Visitor.f_instance := Visitor().jinit_Visitor_0()
    }

    initFields_Visitor() {
        this.f_nullUtil := NullUtil.getInstance_0()
    }

    jinit_Visitor_0() {
        this.jinit_JObject_0()
        this.initFields_Visitor()
        return this
    }
    visit_1(l_anyType) {
        return this.f_nullUtil.f_NULL_OBJECT
    }
    static getInstance_0() {
        return Visitor.f_instance
    }
}


