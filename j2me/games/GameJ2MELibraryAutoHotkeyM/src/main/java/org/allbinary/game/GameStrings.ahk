; Generated Code Do Not Modify
; package org.allbinary.game

class GameStrings extends JObject {
    f_PROCESS_TICK := JNull
    f_ON_GAME_INITIALIZED := JNull
    f_UPDATESURFACE := JNull
    f_ON_SET_DISPLAYABLE := JNull
    f_UNPAUSE := JNull
    f_TOGGLE_MENU := JNull
    f_SET_GAME_OVER := JNull
    f_GAME_STATE := JNull
    f_SET_GAME_STATE := JNull
    f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "GameStrings")
            return
        GameStrings.f_instance := GameStrings().jinit_GameStrings_0()
    }

    initFields_GameStrings() {
        this.f_PROCESS_TICK := "processTick"
        this.f_ON_GAME_INITIALIZED := "onGameInitialized"
        this.f_UPDATESURFACE := "updateSurface"
        this.f_ON_SET_DISPLAYABLE := "onSetDisplayable"
        this.f_UNPAUSE := "unPause"
        this.f_TOGGLE_MENU := "toggleMenu"
        this.f_SET_GAME_OVER := "setGameOver"
        this.f_GAME_STATE := "Game State: "
        this.f_SET_GAME_STATE := "setGameState"
        this.f_STOP_GAME_CANVAS_RUNNABLE_INTERFACE := "stopGameCanvasRunnableInterface"
    }

    jinit_GameStrings_0() {
        this.jinit_JObject_0()
        this.initFields_GameStrings()
        return this
    }
    static getInstance_0() {
        return GameStrings.f_instance
    }
}


