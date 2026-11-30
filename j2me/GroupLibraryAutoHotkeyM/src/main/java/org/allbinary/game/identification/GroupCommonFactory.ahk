; Generated Code Do Not Modify
; package org.allbinary.game.identification

class GroupCommonFactory extends JObject {
    f_ID := JNull
    f_GROUP_NAME_LABEL := JNull
    f_ID_LABEL := JNull
    f_ADDING_LABEL := JNull
    f_TO_LABEL := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GroupCommonFactory")
            return
        GroupCommonFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_GroupCommonFactory() {
        this.f_ID := SmallIntegerSingletonFactory.getInstance_0().getAt_1(10)
        this.f_GROUP_NAME_LABEL := "Group Name: "
        this.f_ID_LABEL := " Id: "
        this.f_ADDING_LABEL := "Adding: "
        this.f_TO_LABEL := " to: "
    }

    jinit_GroupCommonFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GroupCommonFactory()
        return this
    }
    static getInstance_0() {
        if ((JR.eq(GroupCommonFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            GroupCommonFactory.f_instance := GroupCommonFactory().jinit_GroupCommonFactory_0()
        }
        return GroupCommonFactory.f_instance
    }
}


