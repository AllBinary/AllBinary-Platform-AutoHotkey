; Generated Code Do Not Modify
; package org.allbinary.game.identification

class GroupFactory extends JObject {
    f_logUtil := JNull
    f_NULL_GROUP_ARRAY := JNull
    f_list := JNull
    f_index := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GroupFactory")
            return
        GroupFactory.f_instance := GroupFactory().jinit_GroupFactory_0()
    }

    initFields_GroupFactory() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_NULL_GROUP_ARRAY := JR.newArray(0, JNull)
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_index := 0
    }

    jinit_GroupFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GroupFactory()
        return this
    }
    static getInstance_0() {
        return GroupFactory.f_instance
    }
    getNextGroup_0() {
        l_group := this.f_list.f_objectArray[this.f_index + 1]
        this.f_index++
        return l_group
    }
    getNextGroupByName_1(l_name) {
        l_group := this.getNextGroup_0()
        l_group.setName_1(l_name)
        return l_group
    }
    init_2(l_groups, l_nameArray) {
        l_stringMaker := StringMaker().jinit_StringMaker_0()
        l_stringUtil := StringUtil.getInstance_0()
        l_TEAM := "Team "
        this.f_list.clear_0()
        this.f_index := 0
        l_size := this.f_list.size_0()
        l_name := JNull
        while ((l_size < l_groups)) {
            l_name := l_stringUtil.f_EMPTY_STRING
            if ((l_size < l_nameArray.Length)) {
                l_name := l_nameArray[l_size + 1]
            } else {
                l_stringMaker.delete_2(0, l_stringMaker.length_0())
                l_name := l_stringMaker.append_1(l_TEAM).appendint_1(l_size).toString_0()
            }
            this.f_list.add_1(Group().jinit_Group_2(l_name, JR.i16((JR.i32(l_size + 3)))))
            l_size++
        }
    }
}


