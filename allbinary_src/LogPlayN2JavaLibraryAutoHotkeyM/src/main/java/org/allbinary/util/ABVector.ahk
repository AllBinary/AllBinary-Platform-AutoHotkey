; Generated Code Do Not Modify
; package org.allbinary.util

class ABVector extends Vector {

    initFields_ABVector() {
    }

    jinit_ABVector_0() {
        this.jinit_Vector_0()
        this.initFields_ABVector()
        return this
    }
    ensureCapacity_1(l_minCapacity) {
        super.ensureCapacity_1(l_minCapacity)
    }
    capacity_0() {
        return super.capacity_0()
    }
    size_0() {
        return super.size_0()
    }
    isEmpty_0() {
        return super.isEmpty_0()
    }
    contains_1(l_obj) {
        return super.contains_1(l_obj)
    }
    indexOf_1(l_obj) {
        return super.indexOf_1(l_obj)
    }
    lastIndexOf_1(l_obj) {
        return super.lastIndexOf_1(l_obj)
    }
    elementAt_1(l_index) {
        return super.elementAt_1(l_index)
    }
    firstElement_0() {
        return super.firstElement_0()
    }
    lastElement_0() {
        return super.lastElement_0()
    }
    setElementAt_2_E_int(l_obj, l_index) {
        super.setElementAt_2(l_obj, l_index)
    }
    removeElementAt_1(l_index) {
        super.removeElementAt_1(l_index)
    }
    addElement_1_E(l_obj) {
        super.addElement_1(l_obj)
    }
    insertElementAt_2_E_int(l_obj, l_index) {
        super.insertElementAt_2(l_obj, l_index)
    }
    removeElement_1(l_obj) {
        return super.removeElement_1(l_obj)
    }
    removeAllElements_0() {
        super.removeAllElements_0()
    }
    clone_0() {
        return super.clone_0()
    }
    toArray_0() {
        return super.toArray_0()
    }
    set_2(l_index, l_element) {
        return super.set_2(l_index, l_element)
    }
    add_1(l_element) {
        return super.add_1(l_element)
    }
    remove_1_Any(l_obj) {
        return super.remove_1(l_obj)
    }
    add_2(l_index, l_element) {
        super.add_2(l_index, l_element)
    }
    remove_1_int(l_index) {
        return super.remove_1(l_index)
    }
    clear_0() {
        super.clear_0()
    }
    equals_1(l_obj) {
        return super.equals_1(l_obj)
    }
    hashCode_0() {
        return super.hashCode_0()
    }
    toString_0() {
        return super.toString_0()
    }
    removeRange_2(l_fromIndex, l_toIndex) {
        super.removeRange_2(l_fromIndex, l_toIndex)
    }
    setElementAt_2_Any_int(a1, a2) {
        return JR.superCall(Vector, this, "setElementAt_2", "setElementAt_2", a1, a2)
    }
    setElementAt_2(a1, a2) {
        if (JR.isInt(a2))
            return this.setElementAt_2_E_int(a1, a2)
        if (JR.isInt(a2))
            return this.setElementAt_2_Any_int(a1, a2)
        return this.setElementAt_2_E_int(a1, a2)
    }
    addElement_1_Any(a1) {
        return JR.superCall(Vector, this, "addElement_1", "addElement_1", a1)
    }
    addElement_1(a1) {
        return this.addElement_1_E(a1)
    }
    insertElementAt_2_Any_int(a1, a2) {
        return JR.superCall(Vector, this, "insertElementAt_2", "insertElementAt_2", a1, a2)
    }
    insertElementAt_2(a1, a2) {
        if (JR.isInt(a2))
            return this.insertElementAt_2_E_int(a1, a2)
        if (JR.isInt(a2))
            return this.insertElementAt_2_Any_int(a1, a2)
        return this.insertElementAt_2_E_int(a1, a2)
    }
    remove_1(a1) {
        if (JR.isInt(a1))
            return this.remove_1_int(a1)
        return this.remove_1_Any(a1)
    }
}


