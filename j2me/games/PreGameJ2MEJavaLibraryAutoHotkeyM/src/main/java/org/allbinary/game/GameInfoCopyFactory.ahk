; Generated Code Do Not Modify
; package org.allbinary.game

class GameInfoCopyFactory extends JObject {

    initFields_GameInfoCopyFactory() {
    }

    jinit_GameInfoCopyFactory_0() {
        this.jinit_JObject_0()
        this.initFields_GameInfoCopyFactory()
        return this
    }
    static getInstanceMaxLevel_2(l_gameInfo, l_maxLevel) {
        return GameInfo().jinit_GameInfo_5(l_gameInfo.getGameType_0(), l_gameInfo.getGameMode_0(), l_gameInfo.getPlayerType_0(), l_maxLevel, l_gameInfo.getCurrentLevel_0())
    }
    static getInstance_1(l_gameInfo) {
        return GameInfo().jinit_GameInfo_5(l_gameInfo.getGameType_0(), l_gameInfo.getGameMode_0(), l_gameInfo.getPlayerType_0(), l_gameInfo.getHighestLevel_0(), l_gameInfo.getCurrentLevel_0())
    }
}


