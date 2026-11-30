; Generated Code Do Not Modify
; package org.allbinary.game.displayable.canvas

class EndGameInfo extends JObject {
    f_NORMAL_GAME_OVER_WIN := JNull
    f_TEASER_DEMO_GAME_END_LAST_LEVEL := JNull
    f_TEASER_DEMO_GAME_END := JNull
    f_gameOverStr := JNull
    f_winStr := JNull

    initFields_EndGameInfo() {
        this.f_NORMAL_GAME_OVER_WIN := "You Won"
        this.f_TEASER_DEMO_GAME_END_LAST_LEVEL := "End of Demo."
        this.f_TEASER_DEMO_GAME_END := "Demo Game Over."
        this.f_gameOverStr := StringUtil.getInstance_0().f_EMPTY_STRING
        this.f_winStr := this.f_gameOverStr
    }

    jinit_EndGameInfo_0() {
        this.jinit_JObject_0()
        this.initFields_EndGameInfo()
        return this
    }
    update_2(l_gameInfo, l_myCanvas) {
        if (l_gameInfo.isLastLevel_0()) {
            this.setWinStr_1(this.f_TEASER_DEMO_GAME_END_LAST_LEVEL)
            this.setGameOverStr_1(this.f_TEASER_DEMO_GAME_END_LAST_LEVEL)
        } else {
            this.setWinStr_1(this.f_NORMAL_GAME_OVER_WIN)
            this.setGameOverStr_1(this.f_TEASER_DEMO_GAME_END)
        }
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


