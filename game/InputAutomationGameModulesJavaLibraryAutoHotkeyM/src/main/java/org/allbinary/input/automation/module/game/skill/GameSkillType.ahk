; Generated Code Do Not Modify
; package org.allbinary.input.automation.module.game.skill

class GameSkillType extends JObject {
    f_SPELL_GAME_SKILL_TYPE := JNull
    f_name := JNull
    static f_MANA := JNull
    static f_REPLENISH := JNull
    static f_TIMED := JNull
    static f_ATTACK := JNull
    static f_TRANSPORT := JNull

    static __New() {
        if (this.Prototype.__Class != "GameSkillType")
            return
        GameSkillType.f_MANA := GameSkillType().jinit_GameSkillType_1("Mana")
        GameSkillType.f_REPLENISH := GameSkillType().jinit_GameSkillType_1("Replenish")
        GameSkillType.f_TIMED := GameSkillType().jinit_GameSkillType_1("Timed")
        GameSkillType.f_ATTACK := GameSkillType().jinit_GameSkillType_1("Attack")
        GameSkillType.f_TRANSPORT := GameSkillType().jinit_GameSkillType_1("Transport")
    }

    initFields_GameSkillType() {
        this.f_SPELL_GAME_SKILL_TYPE := "SpellGameSkillType: "
    }
    jinit_GameSkillType_1(l_name) {
        this.jinit_JObject_0()
        this.initFields_GameSkillType()
        this.setName_1(l_name)
        return this
    }
    getName_0() {
        return this.f_name
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    toString_0() {
        return (this.f_SPELL_GAME_SKILL_TYPE . this.getName_0())
    }
}


