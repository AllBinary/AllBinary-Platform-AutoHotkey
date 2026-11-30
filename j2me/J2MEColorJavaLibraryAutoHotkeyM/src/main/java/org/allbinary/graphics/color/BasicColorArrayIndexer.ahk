; Generated Code Do Not Modify
; package org.allbinary.graphics.color

class BasicColorArrayIndexer extends JObject {
    f_basicColorArray := JNull
    f_circularIndexUtil := JNull

    initFields_BasicColorArrayIndexer() {
    }
    jinit_BasicColorArrayIndexer_1(l_basicColorArray) {
        this.jinit_JObject_0()
        this.initFields_BasicColorArrayIndexer()
        this.f_basicColorArray := l_basicColorArray
        this.f_circularIndexUtil := CircularIndexUtil.createInstance_1(this.f_basicColorArray.Length)
        return this
    }
    next_0() {
        this.f_circularIndexUtil.next_0()
    }
    get_0() {
        return this.f_basicColorArray[this.f_circularIndexUtil.getIndex_0() + 1]
    }
    getBasicColorArray_0() {
        return this.f_basicColorArray
    }
}


