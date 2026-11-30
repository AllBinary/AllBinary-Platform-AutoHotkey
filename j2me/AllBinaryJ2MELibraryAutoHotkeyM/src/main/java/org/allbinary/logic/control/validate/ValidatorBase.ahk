; Generated Code Do Not Modify
; package org.allbinary.logic.control.validate

class ValidatorBase extends JObject {
    static jinterfaces := " ValidatorBaseInterface "
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "ValidatorBase")
            return
        ValidatorBase.f_instance := ValidatorBase().jinit_ValidatorBase_0()
    }

    initFields_ValidatorBase() {
    }
    static getInstance_0() {
        return ValidatorBase.f_instance
    }
    jinit_ValidatorBase_0() {
        this.jinit_JObject_0()
        this.initFields_ValidatorBase()
        return this
    }
    isValid_0() {
        return BooleanFactory.getInstance_0().f_TRUE
    }
    validationInfo_0() {
        return StringUtil.getInstance_0().f_EMPTY_STRING
    }
    toHashtable_0() {
        return StdUtil.getInstance_0().f_NULL_TABLE
    }
    toList_0() {
        return BasicArrayListUtil.getInstance_0().getImmutableInstance_0()
    }
}


