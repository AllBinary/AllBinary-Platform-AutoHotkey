; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class GameConfigurationCentral extends JObject {
    f_logUtil := JNull
    f_SCALE := JNull
    f_ORIENTATION := JNull
    f_SENSOR_UPDATE_RATE := JNull
    f_VIBRATION := JNull
    f_CHALLENGE_LEVEL := JNull
    f_COLLIDE_DAMAGE := JNull
    f_DURABILITY_CHALLENGE_LEVEL := JNull
    f_SPEED_CHALLENGE_LEVEL := JNull
    f_ATTACK_CHALLENGE_LEVEL := JNull
    f_CONTROL_LEVEL := JNull
    f_PLAYER_INPUT_WAIT := JNull
    f_SPEED := JNull
    f_SOUND_VOLUME := JNull
    f_MAX_GAME_OBJECTS := JNull
    f_MAX_LAYERS := JNull
    f_gameControlFidelity := 0
    static f_SINGLETON := JNull

    static __New() {
        if (this.Prototype.__Class != "GameConfigurationCentral")
            return
        GameConfigurationCentral.f_SINGLETON := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_GameConfigurationCentral() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_gameControlFidelity := 36
    }
    static getInstance_0() {
        if ((JR.eq(GameConfigurationCentral.f_SINGLETON, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            GameConfigurationCentral.f_SINGLETON := GameConfigurationCentral().jinit_GameConfigurationCentral_0()
        }
        return GameConfigurationCentral.f_SINGLETON
    }
    jinit_GameConfigurationCentral_0() {
        this.jinit_JObject_0()
        this.initFields_GameConfigurationCentral()
        l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
        this.f_SCALE := GameConfiguration().jinit_GameConfiguration_4("Scale", l_smallIntegerSingletonFactory.getAt_1(2), l_smallIntegerSingletonFactory.getAt_1(2), l_smallIntegerSingletonFactory.getAt_1(3))
        this.f_ORIENTATION := GameConfiguration().jinit_GameConfiguration_4("Orientation", l_smallIntegerSingletonFactory.getAt_1(0), l_smallIntegerSingletonFactory.getAt_1(0), l_smallIntegerSingletonFactory.getAt_1(8))
        this.f_SENSOR_UPDATE_RATE := GameConfiguration().jinit_GameConfiguration_4("Sensor Update Rate", l_smallIntegerSingletonFactory.getAt_1(0), l_smallIntegerSingletonFactory.getAt_1(0), l_smallIntegerSingletonFactory.getAt_1(3))
        this.f_VIBRATION := GameConfiguration().jinit_GameConfiguration_4("Vibration", l_smallIntegerSingletonFactory.getAt_1(0), l_smallIntegerSingletonFactory.getAt_1(0), l_smallIntegerSingletonFactory.getAt_1(3))
        this.f_CHALLENGE_LEVEL := GameConfiguration().jinit_GameConfiguration_4("Global Challenge Level", l_smallIntegerSingletonFactory.getAt_1(3), l_smallIntegerSingletonFactory.getAt_1(1), l_smallIntegerSingletonFactory.getAt_1(10))
        this.f_COLLIDE_DAMAGE := GameConfiguration().jinit_GameConfiguration_4("Collide Damage Challenge Level", l_smallIntegerSingletonFactory.getAt_1(3), l_smallIntegerSingletonFactory.getAt_1(1), l_smallIntegerSingletonFactory.getAt_1(10))
        this.f_DURABILITY_CHALLENGE_LEVEL := GameConfiguration().jinit_GameConfiguration_4("Enemy Durability Challenge Level", l_smallIntegerSingletonFactory.getAt_1(3), l_smallIntegerSingletonFactory.getAt_1(1), l_smallIntegerSingletonFactory.getAt_1(10))
        this.f_SPEED_CHALLENGE_LEVEL := GameConfiguration().jinit_GameConfiguration_4("Enemy Speed Challenge Level", l_smallIntegerSingletonFactory.getAt_1(3), l_smallIntegerSingletonFactory.getAt_1(1), l_smallIntegerSingletonFactory.getAt_1(10))
        this.f_ATTACK_CHALLENGE_LEVEL := GameConfiguration().jinit_GameConfiguration_4("Enemy Attack Challenge Level", l_smallIntegerSingletonFactory.getAt_1(3), l_smallIntegerSingletonFactory.getAt_1(1), l_smallIntegerSingletonFactory.getAt_1(10))
        this.f_CONTROL_LEVEL := GameConfiguration().jinit_GameConfiguration_4("Control Fidelity", l_smallIntegerSingletonFactory.getAt_1(5), l_smallIntegerSingletonFactory.getAt_1(1), l_smallIntegerSingletonFactory.getAt_1(10))
        this.f_PLAYER_INPUT_WAIT := GameConfiguration().jinit_GameConfiguration_4("Input Wait", l_smallIntegerSingletonFactory.getAt_1(5), l_smallIntegerSingletonFactory.getAt_1(1), l_smallIntegerSingletonFactory.getAt_1(10))
        this.f_SPEED := GameConfiguration().jinit_GameConfiguration_4("Game Speed (Device Specific)", l_smallIntegerSingletonFactory.getAt_1(5), l_smallIntegerSingletonFactory.getAt_1(1), l_smallIntegerSingletonFactory.getAt_1(10))
        this.f_SOUND_VOLUME := GameConfiguration().jinit_GameConfiguration_4("Sound Volume", l_smallIntegerSingletonFactory.getAt_1(6), l_smallIntegerSingletonFactory.getAt_1(0), l_smallIntegerSingletonFactory.getAt_1(10))
        this.f_MAX_GAME_OBJECTS := GameConfiguration().jinit_GameConfiguration_4("Max Game Objects", l_smallIntegerSingletonFactory.getAt_1(20), l_smallIntegerSingletonFactory.getAt_1(1), l_smallIntegerSingletonFactory.getAt_1(50))
        this.f_MAX_LAYERS := GameConfiguration().jinit_GameConfiguration_4("Max Layers", l_smallIntegerSingletonFactory.getAt_1(20), l_smallIntegerSingletonFactory.getAt_1(1), l_smallIntegerSingletonFactory.getAt_1(50))
        return this
    }
    load_1(l_abeClientInformation) {
        l_commonStrings := CommonStrings.getInstance_0()
        try {
            l_smallIntegerSingletonFactory := SmallIntegerSingletonFactory.getInstance_0()
            l_keyValuePersistance := GameConfigurationPersistanceSingleton.getInstance_0()
            l_keyValuePersistance.clear_0()
            l_keyValuePersistance.loadAll_1(l_abeClientInformation)
            l_list := l_keyValuePersistance.getIds_0()
            if ((l_list.size_0() > 0)) {
                l_hashtable := l_keyValuePersistance.get_1(0)
                l_anyType := this.f_SCALE.getName_0()
                l_value := l_hashtable.get_1(l_anyType)
                this.f_SCALE.setValue_1(l_smallIntegerSingletonFactory.getAt_1(JInteger.valueOf_1(l_value).intValue_0()))
            } else {
                this.f_logUtil.putF_3("No Game Configuration To Load", this, l_commonStrings.f_LOAD)
            }
        } catch Any as jcaughtN72314e {
            jcaughtN72314 := JR.caught(jcaughtN72314e)
            if (JR.instanceOf(jcaughtN72314, "Exception")) {
                l_e := jcaughtN72314
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_LOAD, l_e)
            } else {
                throw jcaughtN72314
            }
        }
    }
    setGameControlFidelity_1(l_gameControlFidelity) {
        this.f_gameControlFidelity := l_gameControlFidelity
    }
    getGameControlFidelity_0() {
        return this.f_gameControlFidelity
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_commonStrings := CommonSeps.getInstance_0()
        l_stringBuffer.append_1(l_commonStrings.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_SCALE.getName_0())
        l_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        l_stringBuffer.appendint_1(this.f_SCALE.getValue_0().intValue_0())
        l_stringBuffer.append_1(l_commonStrings.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_ORIENTATION.getName_0())
        l_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        l_stringBuffer.appendint_1(this.f_ORIENTATION.getValue_0().intValue_0())
        l_stringBuffer.append_1(l_commonStrings.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_SENSOR_UPDATE_RATE.getName_0())
        l_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        l_stringBuffer.appendint_1(this.f_SENSOR_UPDATE_RATE.getValue_0().intValue_0())
        l_stringBuffer.append_1(l_commonStrings.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_VIBRATION.getName_0())
        l_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        l_stringBuffer.appendint_1(this.f_VIBRATION.getValue_0().intValue_0())
        l_stringBuffer.append_1(l_commonStrings.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_CHALLENGE_LEVEL.getName_0())
        l_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        l_stringBuffer.appendint_1(this.f_CHALLENGE_LEVEL.getValue_0().intValue_0())
        l_stringBuffer.append_1(l_commonStrings.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_COLLIDE_DAMAGE.getName_0())
        l_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        l_stringBuffer.appendint_1(this.f_COLLIDE_DAMAGE.getValue_0().intValue_0())
        l_stringBuffer.append_1(l_commonStrings.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_DURABILITY_CHALLENGE_LEVEL.getName_0())
        l_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        l_stringBuffer.appendint_1(this.f_DURABILITY_CHALLENGE_LEVEL.getValue_0().intValue_0())
        l_stringBuffer.append_1(l_commonStrings.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_SPEED_CHALLENGE_LEVEL.getName_0())
        l_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        l_stringBuffer.appendint_1(this.f_SPEED_CHALLENGE_LEVEL.getValue_0().intValue_0())
        l_stringBuffer.append_1(l_commonStrings.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_ATTACK_CHALLENGE_LEVEL.getName_0())
        l_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        l_stringBuffer.appendint_1(this.f_ATTACK_CHALLENGE_LEVEL.getValue_0().intValue_0())
        l_stringBuffer.append_1(l_commonStrings.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_CONTROL_LEVEL.getName_0())
        l_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        l_stringBuffer.appendint_1(this.f_CONTROL_LEVEL.getValue_0().intValue_0())
        l_stringBuffer.append_1(l_commonStrings.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_SPEED.getName_0())
        l_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        l_stringBuffer.appendint_1(this.f_SPEED.getValue_0().intValue_0())
        l_stringBuffer.append_1(l_commonStrings.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_MAX_GAME_OBJECTS.getName_0())
        l_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        l_stringBuffer.appendint_1(this.f_MAX_GAME_OBJECTS.getValue_0().intValue_0())
        l_stringBuffer.append_1(l_commonStrings.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_MAX_LAYERS.getName_0())
        l_stringBuffer.append_1(l_commonStrings.f_EQUALS)
        l_stringBuffer.appendint_1(this.f_MAX_LAYERS.getValue_0().intValue_0())
        return l_stringBuffer.toString_0()
    }
}


