; Generated Code Do Not Modify
; package org.allbinary.game.input

class GameKeyFactory extends JObject {
    f_NONE := JNull
    f_UP := JNull
    f_DOWN := JNull
    f_LEFT := JNull
    f_RIGHT := JNull
    f_KEY_POUND := JNull
    f_KEY_STAR := JNull
    f_KEY_NUM0 := JNull
    f_KEY_NUM1 := JNull
    f_KEY_NUM2 := JNull
    f_KEY_NUM3 := JNull
    f_KEY_NUM4 := JNull
    f_KEY_NUM5 := JNull
    f_KEY_NUM6 := JNull
    f_KEY_NUM7 := JNull
    f_KEY_NUM8 := JNull
    f_KEY_NUM9 := JNull
    f_GAME_A := JNull
    f_GAME_B := JNull
    f_GAME_C := JNull
    f_GAME_D := JNull
    f_FIRE := JNull
    f_LEVEL_DOWN := JNull
    f_LEVEL_UP := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameKeyFactory")
            return
        GameKeyFactory.f_instance := NullUtil.getInstance_0().f_NULL_OBJECT
    }

    initFields_GameKeyFactory() {
        this.f_NONE := GameKey().jinit_GameKey_2(JR.i32(InputFactory.getInstance_0().f_MAX - 1), "None")
        this.f_UP := GameKey().jinit_GameKey_2(Canvas.f_UP, CommonPhoneStrings.getInstance_0().f_UP)
        this.f_DOWN := GameKey().jinit_GameKey_2(Canvas.f_DOWN, CommonPhoneStrings.getInstance_0().f_DOWN)
        this.f_LEFT := GameKey().jinit_GameKey_2(Canvas.f_LEFT, CommonPhoneStrings.getInstance_0().f_LEFT)
        this.f_RIGHT := GameKey().jinit_GameKey_2(Canvas.f_RIGHT, CommonPhoneStrings.getInstance_0().f_RIGHT)
        this.f_KEY_POUND := GameKey().jinit_GameKey_2(Canvas.f_KEY_POUND, "POUND")
        this.f_KEY_STAR := GameKey().jinit_GameKey_2(Canvas.f_KEY_STAR, "STAR")
        this.f_KEY_NUM0 := GameKey().jinit_GameKey_2(Canvas.f_KEY_NUM0, CommonPhoneStrings.getInstance_0().f_ZERO)
        this.f_KEY_NUM1 := GameKey().jinit_GameKey_2(Canvas.f_KEY_NUM1, CommonPhoneStrings.getInstance_0().f_ONE)
        this.f_KEY_NUM2 := GameKey().jinit_GameKey_2(Canvas.f_KEY_NUM2, CommonPhoneStrings.getInstance_0().f_TWO)
        this.f_KEY_NUM3 := GameKey().jinit_GameKey_2(Canvas.f_KEY_NUM3, CommonPhoneStrings.getInstance_0().f_THREE)
        this.f_KEY_NUM4 := GameKey().jinit_GameKey_2(Canvas.f_KEY_NUM4, CommonPhoneStrings.getInstance_0().f_FOUR)
        this.f_KEY_NUM5 := GameKey().jinit_GameKey_2(Canvas.f_KEY_NUM5, CommonPhoneStrings.getInstance_0().f_FIVE)
        this.f_KEY_NUM6 := GameKey().jinit_GameKey_2(Canvas.f_KEY_NUM6, CommonPhoneStrings.getInstance_0().f_SIX)
        this.f_KEY_NUM7 := GameKey().jinit_GameKey_2(Canvas.f_KEY_NUM7, CommonPhoneStrings.getInstance_0().f_SEVEN)
        this.f_KEY_NUM8 := GameKey().jinit_GameKey_2(Canvas.f_KEY_NUM8, CommonPhoneStrings.getInstance_0().f_EIGHT)
        this.f_KEY_NUM9 := GameKey().jinit_GameKey_2(Canvas.f_KEY_NUM9, CommonPhoneStrings.getInstance_0().f_NINE)
        this.f_GAME_A := GameKey().jinit_GameKey_2(Canvas.f_GAME_A, "Game A")
        this.f_GAME_B := GameKey().jinit_GameKey_2(Canvas.f_GAME_B, "Game B")
        this.f_GAME_C := GameKey().jinit_GameKey_2(Canvas.f_GAME_C, "Game C")
        this.f_GAME_D := GameKey().jinit_GameKey_2(Canvas.f_GAME_D, "Game D")
        this.f_FIRE := GameKey().jinit_GameKey_2(Canvas.f_FIRE, CommonPhoneStrings.getInstance_0().f_FIRE)
        this.f_LEVEL_DOWN := GameKey().jinit_GameKey_2((Canvas.f_KEY_NUM9 + 1), "Cheat Level Up")
        this.f_LEVEL_UP := GameKey().jinit_GameKey_2((Canvas.f_KEY_NUM9 + 2), "Cheat Level Down")
    }

    jinit_GameKeyFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameKeyFactory()
        return this
    }
    static getInstance_0() {
        if ((JR.eq(GameKeyFactory.f_instance, NullUtil.getInstance_0().f_NULL_OBJECT))) {
            GameKeyFactory.f_instance := GameKeyFactory().jinit_GameKeyFactory_0()
        }
        return GameKeyFactory.f_instance
    }
}


