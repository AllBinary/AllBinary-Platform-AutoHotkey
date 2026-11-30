; Generated Code Do Not Modify
; package org.allbinary.game.layer.resources

class BasicGameResources extends JObject {
    f_logUtil := JNull
    f_RESOURCE := JNull
    f_RESOURCE_DESTROY := JNull
    static f_stringBuffer := JNull

    static __New() {
        if (this.Prototype.__Class != "BasicGameResources")
            return
        BasicGameResources.f_stringBuffer := StringMaker().jinit_StringMaker_0()
    }

    initFields_BasicGameResources() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_RESOURCE := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_RESOURCE_DESTROY := StringUtil.getInstance_0().f_EMPTY_STRING
    }
    jinit_BasicGameResources_0() {
        this.jinit_JObject_0()
        this.initFields_BasicGameResources()
        return this
    }
    init_2(l_ROOT, l_SIZE) {
        try {
            l_scale := GameConfigurationCentral.getInstance_0().f_SCALE.getValue_0().intValue_0()
            if (((l_scale > 1) && (JR.i32(l_scale - 1) < l_SIZE.Length))) {
                this.append_2(l_ROOT, l_SIZE[JR.i32(l_scale - 1) + 1])
            } else {
                throw JR.throwable(Exception().jinit_Exception_1(StringMaker().jinit_StringMaker_0().append_1("Invalid Value: ").appendint_1(l_scale).toString_0()))
            }
        } catch Any as jcaughtN68068e {
            jcaughtN68068 := JR.caught(jcaughtN68068e)
            if (JR.instanceOf(jcaughtN68068, "Exception")) {
                l_e := jcaughtN68068
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_INIT, l_e)
            } else {
                throw jcaughtN68068
            }
        }
    }
    append_2(l_ROOT, l_sizeString) {
        l_DESTROY := "_destroy"
        l_string := this.getString_0()
        BasicGameResources.f_stringBuffer.delete_2(0, BasicGameResources.f_stringBuffer.length_0())
        BasicGameResources.f_stringBuffer.append_1(l_ROOT)
        BasicGameResources.f_stringBuffer.append_1(l_string)
        BasicGameResources.f_stringBuffer.append_1(l_sizeString)
        this.f_RESOURCE := BasicGameResources.f_stringBuffer.toString_0()
        BasicGameResources.f_stringBuffer.delete_2(0, BasicGameResources.f_stringBuffer.length_0())
        BasicGameResources.f_stringBuffer.append_1(l_ROOT)
        BasicGameResources.f_stringBuffer.append_1(l_DESTROY)
        BasicGameResources.f_stringBuffer.append_1(l_string)
        BasicGameResources.f_stringBuffer.append_1(l_sizeString)
        this.f_RESOURCE_DESTROY := BasicGameResources.f_stringBuffer.toString_0()
    }
    getString_0() {
        return GameGraphicsResourceUtil.getInstance_0().getName_0()
    }
}


