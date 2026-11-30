; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.game.skill

class GameSkill extends JObject {
    f_gameSkillType := JNull
    f_extra := JNull
    f_time := 0
    f_vector := JNull
    f_GAME_SKILL_LABEL := JNull
    f_EXTRA_LABEL := JNull
    f_TIME_LABEL := JNull
    static f_hashMap := JNull

    static __New() {
        if (this.Prototype.__Class != "GameSkill")
            return
        GameSkill.f_hashMap := StdUtil.getInstance_0().createHashMap_0()
    }

    initFields_GameSkill() {
        this.f_GAME_SKILL_LABEL := "GameSkill: "
        this.f_EXTRA_LABEL := "Extra: "
        this.f_TIME_LABEL := "Time: "
    }
    jinit_GameSkill_3(l_gameSkillType, l_extra, l_time) {
        this.jinit_JObject_0()
        this.initFields_GameSkill()
        this.setGameSkillType_1(l_gameSkillType)
        this.setExtra_1(l_extra)
        this.setTime_1(l_time)
        this.f_vector := BasicArrayListD().jinit_BasicArrayListD_0()
        GameSkill.f_hashMap.put_2(StringMaker().jinit_StringMaker_0().append_1(this.getGameSkillType_0().getName_0()).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(l_extra).toString_0(), this)
        return this
    }
    getGameSkillType_0() {
        return this.f_gameSkillType
    }
    setGameSkillType_1(l_gameSkillType) {
        this.f_gameSkillType := l_gameSkillType
    }
    getExtra_0() {
        return this.f_extra
    }
    setExtra_1(l_extra) {
        this.f_extra := l_extra
    }
    getTime_0() {
        return this.f_time
    }
    setTime_1(l_time) {
        this.f_time := l_time
    }
    addProperty_1(l_gameSkillPropertyInterface) {
        this.f_vector.add_1(l_gameSkillPropertyInterface)
    }
    getProperties_0() {
        return this.f_vector
    }
    static getInstance_2(l_gameSkillType, l_extra) {
        return GameSkill.f_hashMap.get_1(StringMaker().jinit_StringMaker_0().append_1(l_gameSkillType.getName_0()).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(l_extra).toString_0())
    }
    toString_0() {
        l_commonSeps := CommonSeps.getInstance_0()
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_GAME_SKILL_LABEL)
        l_stringBuffer.append_1(this.getGameSkillType_0().toString_0())
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(this.f_EXTRA_LABEL)
        l_stringBuffer.append_1(this.getExtra_0())
        l_stringBuffer.append_1(l_commonSeps.f_SPACE)
        l_stringBuffer.append_1(this.f_TIME_LABEL)
        l_stringBuffer.appendlong_1(this.getTime_0())
        return l_stringBuffer.toString_0()
    }
}


