; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class EndGameInfo extends JObject {
    f_NORMAL_GAME_OVER := JNull
    f_NORMAL_GAME_OVER_WIN := JNull
    f_gameOverStr := JNull
    f_winStr := JNull

    initFields_EndGameInfo() {
        this.f_NORMAL_GAME_OVER := "Game Over"
        this.f_NORMAL_GAME_OVER_WIN := "You Won"
        this.f_gameOverStr := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_winStr := this.f_gameOverStr
    }
    jinit_EndGameInfo_0() {
        this.jinit_JObject_0()
        this.initFields_EndGameInfo()
        return this
    }
    update_2(l_gameInfo, l_myCanvas) {
        this.setGameOverStr_1(this.f_NORMAL_GAME_OVER)
        this.setWinStr_1(this.f_NORMAL_GAME_OVER_WIN)
    }
    getGameOverStr_0() {
        return this.f_gameOverStr
    }
    setGameOverStr_1(l_gameOverStr) {
        this.f_gameOverStr := l_gameOverStr
    }
    getWinStr_0() {
        return this.f_winStr
    }
    setWinStr_1(l_winStr) {
        this.f_winStr := l_winStr
    }
}


