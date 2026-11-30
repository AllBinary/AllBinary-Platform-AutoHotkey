; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class GameConfigurationUtil extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_GAUGE_UPDATE := JNull
    f_FROM := JNull
    f_TO := JNull
    f_COMPETITION_VALUE := 0
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameConfigurationUtil")
            return
        GameConfigurationUtil.f_instance := GameConfigurationUtil().jinit_GameConfigurationUtil_0()
    }

    initFields_GameConfigurationUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_GAUGE_UPDATE := "Gauge Update: "
        this.f_FROM := " from: "
        this.f_TO := " to: "
        this.f_COMPETITION_VALUE := 1
    }

    jinit_GameConfigurationUtil_0() {
        this.jinit_JObject_0()
        this.initFields_GameConfigurationUtil()
        return this
    }
    static getInstance_0() {
        return GameConfigurationUtil.f_instance
    }
    change_2(l_gameOptionsForm, l_gauge) {
        this.update_1(l_gauge)
        l_gameConfigurationSingleton := GameConfigurationSingleton.getInstance_0()
        l_gameConfiguration := l_gameConfigurationSingleton.getInstanceByName_1(l_gauge.getLabel_0())
        this.updateChallange_2(l_gameOptionsForm, l_gameConfiguration)
    }
    update_1(l_gauge) {
        l_gameConfigurationSingleton := GameConfigurationSingleton.getInstance_0()
        l_gameConfiguration := l_gameConfigurationSingleton.getInstanceByName_1(l_gauge.getLabel_0())
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
        l_value := l_smallIntegerSingletonFactory.getAt_1((l_gauge.getValue_0() + l_gameConfiguration.getMinValue_0().intValue_0()))
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1(this.f_GAUGE_UPDATE)
        l_stringBuffer.append_1(l_gameConfiguration.getName_0())
        l_stringBuffer.append_1(this.f_FROM)
        l_stringBuffer.appendint_1(l_gameConfiguration.getValue_0().intValue_0())
        l_stringBuffer.append_1(this.f_TO)
        l_stringBuffer.appendint_1(l_value.intValue_0())
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, this.f_commonStrings.f_UPDATE)
        l_gameConfiguration.setValue_1(l_value)
    }
    setDefault_1(l_gauge) {
        l_gameConfigurationSingleton := GameConfigurationSingleton.getInstance_0()
        l_gameConfiguration := l_gameConfigurationSingleton.getInstanceByName_1(l_gauge.getLabel_0())
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Gauge Default: ")
        l_stringBuffer.append_1(l_gameConfiguration.getName_0())
        l_stringBuffer.append_1(this.f_TO)
        l_stringBuffer.appendint_1(l_gameConfiguration.getDefaultValue_0().intValue_0())
        this.f_logUtil.putF_3(l_stringBuffer.toString_0(), this, "setDefault")
        l_gauge.setValue_1(JR.i32(l_gameConfiguration.getDefaultValue_0().intValue_0() - l_gameConfiguration.getMinValue_0().intValue_0()))
        l_gameConfiguration.setValue_1(l_gameConfiguration.getDefaultValue_0())
    }
    updateChallange_2(l_gameOptionsForm, l_gameConfiguration) {
        l_gameConfigurationSingleton := GameConfigurationSingleton.getInstance_0()
        l_gameConfigurationCentral := GameConfigurationCentral.getInstance_0()
        if ((JR.eq(l_gameConfiguration, l_gameConfigurationCentral.f_CHALLENGE_LEVEL))) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "updateChallange")
            l_gameConfigurationCentral.f_COLLIDE_DAMAGE.setValue_1(l_gameConfiguration.getValue_0())
            l_gameConfigurationCentral.f_ATTACK_CHALLENGE_LEVEL.setValue_1(l_gameConfiguration.getValue_0())
            l_gameConfigurationCentral.f_DURABILITY_CHALLENGE_LEVEL.setValue_1(l_gameConfiguration.getValue_0())
            l_gameConfigurationCentral.f_SPEED_CHALLENGE_LEVEL.setValue_1(l_gameConfiguration.getValue_0())
            l_size := l_gameOptionsForm.size_0()
            l_index := 0
            jforN79835 := true
            while ((jforN79835 ? (jforN79835 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
                l_item := l_gameOptionsForm.get_1(l_index)
                if (JR.instanceOf(l_item, "GameConfigurationGauge")) {
                    l_gauge := l_item
                    l_name := l_item.getLabel_0()
                    l_nextGameConfiguration := l_gameConfigurationSingleton.getInstanceByName_1(l_name)
                    if ((JR.eq(l_nextGameConfiguration, l_gameConfigurationCentral.f_COLLIDE_DAMAGE))) {
                        l_gauge.setValue_1(JR.i32(l_gameConfigurationCentral.f_COLLIDE_DAMAGE.getValue_0().intValue_0() - l_gameConfiguration.getMinValue_0().intValue_0()))
                    } else if ((JR.eq(l_nextGameConfiguration, l_gameConfigurationCentral.f_DURABILITY_CHALLENGE_LEVEL))) {
                        l_gauge.setValue_1(JR.i32(l_gameConfigurationCentral.f_DURABILITY_CHALLENGE_LEVEL.getValue_0().intValue_0() - l_gameConfiguration.getMinValue_0().intValue_0()))
                    } else if ((JR.eq(l_nextGameConfiguration, l_gameConfigurationCentral.f_ATTACK_CHALLENGE_LEVEL))) {
                        l_gauge.setValue_1(JR.i32(l_gameConfigurationCentral.f_ATTACK_CHALLENGE_LEVEL.getValue_0().intValue_0() - l_gameConfiguration.getMinValue_0().intValue_0()))
                    } else if ((JR.eq(l_nextGameConfiguration, l_gameConfigurationCentral.f_SPEED_CHALLENGE_LEVEL))) {
                        l_gauge.setValue_1(JR.i32(l_gameConfigurationCentral.f_SPEED_CHALLENGE_LEVEL.getValue_0().intValue_0() - l_gameConfiguration.getMinValue_0().intValue_0()))
                    }
                }
            }
        }
    }
    updateCompetitionValue_0() {
        this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, "updateCompetitionValue")
        l_gameConfigurationCentral := GameConfigurationCentral.getInstance_0()
        this.f_COMPETITION_VALUE := JR.i32(JR.i32(JR.i32(l_gameConfigurationCentral.f_COLLIDE_DAMAGE.getValue_0().intValue_0() + l_gameConfigurationCentral.f_ATTACK_CHALLENGE_LEVEL.getValue_0().intValue_0()) + l_gameConfigurationCentral.f_DURABILITY_CHALLENGE_LEVEL.getValue_0().intValue_0()) + l_gameConfigurationCentral.f_SPEED_CHALLENGE_LEVEL.getValue_0().intValue_0())
        this.f_COMPETITION_VALUE := ((this.f_COMPETITION_VALUE >> ((2) & 31)))
    }
    getCompetitionValue_0() {
        return this.f_COMPETITION_VALUE
    }
}


