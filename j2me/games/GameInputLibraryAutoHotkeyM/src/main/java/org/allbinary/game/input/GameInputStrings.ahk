; Generated Code Do Not Modify
; package org.allbinary.game.input

class GameInputStrings extends JObject {
    f_PROCESS_INPUT := JNull
    f_KEY_PRESSED := JNull
    f_KEY_RELEASED := JNull
    f_KEY_REPEATED := JNull
    f_ON_PRESS_GAME_KEY := JNull
    f_ON_DOWN_GAME_KEY := JNull
    f_ON_UP_GAME_KEY := JNull
    f_NO_KEY := JNull
    f_ADD_KEY_EVENT := JNull
    f_REMOVE_KEY_EVENT := JNull
    f_STRAFE_LEFT := JNull
    f_STRAFE_RIGHT := JNull
    f_PROCESS_MOTION_INPUT := JNull
    f_UDPATE_CURRENT_TOUCH_INPUT_FACTORY := JNull
    f_ENABLE_PLAYER_GAME_INPUTS := JNull
    f_ENABLE_PLAYER_GAME_INPUT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameInputStrings")
            return
        GameInputStrings.f_instance := GameInputStrings().jinit_GameInputStrings_0()
    }

    initFields_GameInputStrings() {
        this.f_PROCESS_INPUT := "processInput"
        this.f_KEY_PRESSED := "keyPressed"
        this.f_KEY_RELEASED := "keyReleased"
        this.f_KEY_REPEATED := "keyRepeated"
        this.f_ON_PRESS_GAME_KEY := "onPressGameKeyEvent"
        this.f_ON_DOWN_GAME_KEY := "onDownGameKeyEvent"
        this.f_ON_UP_GAME_KEY := "onUpGameKeyEvent"
        this.f_NO_KEY := "Key Code Not Mapped For Game: "
        this.f_ADD_KEY_EVENT := "addGameKeyEvent"
        this.f_REMOVE_KEY_EVENT := "removeGameKeyEvent"
        this.f_STRAFE_LEFT := "strafeLeft"
        this.f_STRAFE_RIGHT := "strafeRight"
        this.f_PROCESS_MOTION_INPUT := "processMotionInput"
        this.f_UDPATE_CURRENT_TOUCH_INPUT_FACTORY := "updateCurrentTouchInputFactory"
        this.f_ENABLE_PLAYER_GAME_INPUTS := "Enabling PlayerGameInputs: "
        this.f_ENABLE_PLAYER_GAME_INPUT := "Enabling PlayerGameInput: "
    }

    jinit_GameInputStrings_0() {
        this.jinit_JObject_0()
        this.initFields_GameInputStrings()
        return this
    }
    static getInstance_0() {
        return GameInputStrings.f_instance
    }
}


