; Generated Code Do Not Modify
; package org.allbinary.logic.util.event

class AllBinaryEventObject extends JObject {
    f_source := JNull
    static f_NULL_EVENT := JNull

    static __New() {
        if (this.Prototype.__Class != "AllBinaryEventObject")
            return
        AllBinaryEventObject.f_NULL_EVENT := AllBinaryEventObject().jinit_AllBinaryEventObject_1(NullUtil.getInstance_0().f_NULL_OBJECT)
    }

    initFields_AllBinaryEventObject() {
    }
    jinit_AllBinaryEventObject_1(l_anyType) {
        this.jinit_JObject_0()
        this.initFields_AllBinaryEventObject()
        this.f_source := l_anyType
        return this
    }
    getSource_0() {
        return this.f_source
    }
    setSource_1(l_source) {
        this.f_source := l_source
    }
}


