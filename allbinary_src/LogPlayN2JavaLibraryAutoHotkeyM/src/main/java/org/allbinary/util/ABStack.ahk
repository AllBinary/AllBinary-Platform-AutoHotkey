; Generated Code Do Not Modify
; package org.allbinary.util

class ABStack extends Stack {

    initFields_ABStack() {
    }

    jinit_ABStack_0() {
        this.jinit_Stack_0()
        this.initFields_ABStack()
        return this
    }
    push_1_E(l_item) {
        return super.push_1(l_item)
    }
    pop_0() {
        return super.pop_0()
    }
    peek_0() {
        return super.peek_0()
    }
    empty_0() {
        return super.empty_0()
    }
    search_1(l_obj) {
        return super.search_1(l_obj)
    }
    removeElement_1(l_obj) {
        return super.removeElement_1(l_obj)
    }
    push_1_Any(a1) {
        return JR.superCall(Stack, this, "push_1", "push_1", a1)
    }
    push_1(a1) {
        return this.push_1_E(a1)
    }
}


