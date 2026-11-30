; Generated Code Do Not Modify
; package org.allbinary.game.configuration

class GameConfiguration extends JObject {
    f_name := JNull
    f_defaultValue := JNull
    f_value := JNull
    f_minValue := JNull
    f_maxValue := JNull
    f_modifiable := JNull
    static f_MIN_VALUE := JNull

    static __New() {
        if (this.Prototype.__Class != "GameConfiguration")
            return
        GameConfiguration.f_MIN_VALUE := JInteger.f_MIN_VALUE
    }

    initFields_GameConfiguration() {
        this.f_name := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_defaultValue := SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
        this.f_value := GameConfiguration.f_MIN_VALUE
        this.f_minValue := this.f_defaultValue
        this.f_maxValue := this.f_defaultValue
        this.f_modifiable := BooleanFactory.getInstance_0().f_TRUE
    }
    jinit_GameConfiguration_4(l_name, l_defaultValue, l_minValue, l_maxValue) {
        this.jinit_JObject_0()
        this.initFields_GameConfiguration()
        this.setName_1(l_name)
        this.setDefaultValue_1(l_defaultValue)
        this.f_value := this.getDefaultValue_0()
        this.setMinValue_1(l_minValue)
        this.setMaxValue_1(l_maxValue)
        GameConfigurationSingleton.getInstance_0().getHashtable_0().put_2(this.getName_0(), this)
        return this
    }
    setValue_1(l_value) {
        if ((!JR.eq(this.f_value, l_value))) {
            l_oldValue := this.f_value
            this.f_value := l_value
            GameFeatureEventHandler.getInstance_0().fireEvent_1(GameFeatureEvent().jinit_GameFeatureEvent_2(this, StringMaker().jinit_StringMaker_0().append_1(this.f_name).append_1(" value: from: ").appendint_1(l_oldValue.intValue_0()).append_1(" to ").appendint_1(this.f_value.intValue_0()).toString_0()))
        }
    }
    getValue_0() {
        return this.f_value
    }
    setMaxValue_1(l_maxValue) {
        this.f_maxValue := l_maxValue
    }
    getMaxValue_0() {
        return this.f_maxValue
    }
    setMinValue_1(l_minValue) {
        this.f_minValue := l_minValue
    }
    getMinValue_0() {
        return this.f_minValue
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    getName_0() {
        return this.f_name
    }
    setDefaultValue_1(l_defaultValue) {
        this.f_defaultValue := l_defaultValue
    }
    getDefaultValue_0() {
        return this.f_defaultValue
    }
    setDefault_0() {
        this.setValue_1(this.getDefaultValue_0())
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("Name: ")
        l_stringBuffer.append_1(this.f_name)
        l_stringBuffer.append_1(" Min: ")
        l_stringBuffer.appendint_1(this.getMinValue_0().intValue_0())
        l_stringBuffer.append_1(" Max: ")
        l_stringBuffer.appendint_1(this.getMaxValue_0().intValue_0())
        l_stringBuffer.append_1(" Value: ")
        l_stringBuffer.appendint_1(this.getValue_0().intValue_0())
        l_stringBuffer.append_1(" Default: ")
        l_stringBuffer.appendint_1(this.getDefaultValue_0().intValue_0())
        l_stringBuffer.append_1(" Modifiable: ")
        l_stringBuffer.appendboolean_1(this.isModifiable_0().booleanValue_0())
        return l_stringBuffer.toString_0()
    }
    setModifiable_1(l_modifiable) {
        this.f_modifiable := l_modifiable
    }
    isModifiable_0() {
        return this.f_modifiable
    }
}


