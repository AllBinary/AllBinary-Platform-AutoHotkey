; Generated Code Do Not Modify
; package org.allbinary.game.identification

class Group extends JObject {
    static jinterfaces := " GroupInterface "
    f_name := JNull
    f_teamId := 0
    f_string := JNull

    initFields_Group() {
        this.f_name := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_string := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    jinit_Group_2(l_teamName, l_teamId) {
        this.jinit_JObject_0()
        this.initFields_Group()
        this.f_teamId := l_teamId
        this.setName_1(l_teamName)
        return this
    }
    getGroupName_0() {
        return this.f_name
    }
    setName_1(l_name) {
        this.f_name := l_name
        l_groupCommonFactory := GroupCommonFactory.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_groupCommonFactory.f_GROUP_NAME_LABEL)
        l_stringBuffer.append_1(this.f_name)
        l_stringBuffer.append_1(l_groupCommonFactory.f_ID_LABEL)
        l_stringBuffer.appendshort_1(this.f_teamId)
        this.f_string := l_stringBuffer.toString_0()
    }
    getGroupId_0() {
        return this.f_teamId
    }
    toString_0() {
        return this.f_string
    }
}


