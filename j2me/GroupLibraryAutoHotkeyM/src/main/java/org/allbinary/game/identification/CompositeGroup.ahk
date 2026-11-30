; Generated Code Do Not Modify
; package org.allbinary.game.identification

class CompositeGroup extends JObject {
    f_logUtil := JNull
    f_groupInterface := JNull
    f_list := JNull

    initFields_CompositeGroup() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_CompositeGroup_1(l_groupInterface) {
        this.jinit_JObject_0()
        this.initFields_CompositeGroup()
        this.f_groupInterface := l_groupInterface
        return this
    }
    clear_0() {
        this.f_list.clear_0()
    }
    add_1(l_groupInterface) {
        l_commonStrings := CommonStrings.getInstance_0()
        l_groupCommonFactory := GroupCommonFactory.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(l_groupCommonFactory.f_ADDING_LABEL)
        l_stringBuffer.append_1(l_groupInterface.toString_0())
        l_stringBuffer.append_1(l_groupCommonFactory.f_TO_LABEL)
        l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(this.f_groupInterface))
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, l_commonStrings.f_ADD)
        this.f_list.add_1(l_groupInterface)
    }
    isInGroup_1(l_groupInterface) {
        if (this.f_list.contains_1(l_groupInterface)) {
            return true
        } else {
            return false
        }
    }
    getGroup_0() {
        return this.f_groupInterface
    }
}


