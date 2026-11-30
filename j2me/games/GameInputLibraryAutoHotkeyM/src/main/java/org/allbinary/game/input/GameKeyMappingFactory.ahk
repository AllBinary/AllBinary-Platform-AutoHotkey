; Generated Code Do Not Modify
; package org.allbinary.game.input

class GameKeyMappingFactory extends JObject {
    f_intKeyToGameKey := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameKeyMappingFactory")
            return
        GameKeyMappingFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_GameKeyMappingFactory() {
        this.f_intKeyToGameKey := JR.newArray(InputFactory.getInstance_0().f_MAX, JNull)
    }
    static getInstance_0() {
        if ((JR.eq(GameKeyMappingFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            GameKeyMappingFactory.f_instance := GameKeyMappingFactory().jinit_GameKeyMappingFactory_0()
        }
        return GameKeyMappingFactory.f_instance
    }
    jinit_GameKeyMappingFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameKeyMappingFactory()
        l_gameKeyFactory := GameKeyFactory.getInstance_0()
        this.setGameKey_1(l_gameKeyFactory.f_NONE)
        this.setGameKey_1(l_gameKeyFactory.f_UP)
        this.setGameKey_1(l_gameKeyFactory.f_DOWN)
        this.setGameKey_1(l_gameKeyFactory.f_LEFT)
        this.setGameKey_1(l_gameKeyFactory.f_RIGHT)
        this.setGameKey_1(l_gameKeyFactory.f_KEY_POUND)
        this.setGameKey_1(l_gameKeyFactory.f_KEY_STAR)
        this.setGameKey_1(l_gameKeyFactory.f_KEY_NUM0)
        this.setGameKey_1(l_gameKeyFactory.f_KEY_NUM1)
        this.setGameKey_1(l_gameKeyFactory.f_KEY_NUM2)
        this.setGameKey_1(l_gameKeyFactory.f_KEY_NUM3)
        this.setGameKey_1(l_gameKeyFactory.f_KEY_NUM4)
        this.setGameKey_1(l_gameKeyFactory.f_KEY_NUM5)
        this.setGameKey_1(l_gameKeyFactory.f_KEY_NUM6)
        this.setGameKey_1(l_gameKeyFactory.f_KEY_NUM7)
        this.setGameKey_1(l_gameKeyFactory.f_KEY_NUM8)
        this.setGameKey_1(l_gameKeyFactory.f_KEY_NUM9)
        this.setGameKey_1(l_gameKeyFactory.f_GAME_A)
        this.setGameKey_1(l_gameKeyFactory.f_GAME_B)
        this.setGameKey_1(l_gameKeyFactory.f_GAME_C)
        this.setGameKey_1(l_gameKeyFactory.f_GAME_D)
        this.setGameKey_1(l_gameKeyFactory.f_FIRE)
        this.setGameKey_1(l_gameKeyFactory.f_LEVEL_DOWN)
        this.setGameKey_1(l_gameKeyFactory.f_LEVEL_UP)
        return this
    }
    getGameKey_1(l_key) {
        return this.f_intKeyToGameKey[l_key + 1]
    }
    setGameKey_1(l_gameKey) {
        this.f_intKeyToGameKey[l_gameKey.getId_0() + 1] := l_gameKey
    }
}


