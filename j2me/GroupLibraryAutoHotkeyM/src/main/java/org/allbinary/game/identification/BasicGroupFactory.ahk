; Generated Code Do Not Modify
; package org.allbinary.game.identification

class BasicGroupFactory extends JObject {
    f_NAME := JNull
    f_NO_SUCH_GROUP := JNull
    f_GOOD := JNull
    f_ENEMY := JNull
    f_ENEMY_ON_LEVEL := JNull
    f_NONE := JNull
    f_GOOD_ARRAY := JNull
    f_ENEMY_ARRAY := JNull
    f_ENEMY_ON_LEVEL_ARRAY := JNull
    f_NONE_ARRAY := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicGroupFactory")
            return
        BasicGroupFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_BasicGroupFactory() {
        this.f_NAME := "GROUP_NAME"
        this.f_NO_SUCH_GROUP := "No Such Group: "
        this.f_GOOD := Group().jinit_Group_2("Good Guys", JR.i16(0))
        this.f_ENEMY := Group().jinit_Group_2("Bad Guys", JR.i16(1))
        this.f_ENEMY_ON_LEVEL := Group().jinit_Group_2("Bad Guys on Level", JR.i16(2))
        this.f_NONE := Group().jinit_Group_2("Not On A Team", JR.i16(3))
        this.f_GOOD_ARRAY := [this.f_GOOD]
        this.f_ENEMY_ARRAY := [this.f_ENEMY]
        this.f_ENEMY_ON_LEVEL_ARRAY := [this.f_ENEMY, this.f_ENEMY_ON_LEVEL]
        this.f_NONE_ARRAY := [this.f_NONE]
    }

    jinit_BasicGroupFactory_0() {
        this.jinit_JObject_0()
        this.initFields_BasicGroupFactory()
        return this
    }
    static getInstance_0() {
        if ((JR.eq(BasicGroupFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            BasicGroupFactory.f_instance := BasicGroupFactory().jinit_BasicGroupFactory_0()
        }
        return BasicGroupFactory.f_instance
    }
}


