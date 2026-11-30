; Generated Code Do Not Modify
; package org.allbinary.game

class GameInfo extends JObject {
    f_logUtil := JNull
    f_gameInfoData := JNull
    f_gameType := JNull
    f_gameMode := JNull
    f_playerType := JNull
    f_highestLevel := 0
    f_currentLevel := 0
    f_NEW_LEVEL := JNull
    f_SET_CURRENT_LEVEL := JNull
    f_NEXT_GAME_LEVEL := JNull
    static f_NONE := JNull
    static f_LEVEL_NAME := "LEVEL"

    static __New() {
        if (this.Prototype.__Class != "GameInfo")
            return
        GameInfo.f_NONE := GameInfo().jinit_GameInfo_5(GameTypeFactory.getInstance_0().f_NONE, GameMode.f_NONE, PlayerTypesFactory.getInstance_0().f_PLAYER_TYPE_ONE, JR.i32(-(1)), JR.i32(-(1)))
    }

    initFields_GameInfo() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_gameInfoData := GameInfoData.getInstance_0()
        this.f_NEW_LEVEL := "New Level: "
        this.f_SET_CURRENT_LEVEL := "setCurrentLevel"
        this.f_NEXT_GAME_LEVEL := "nextGameLevel"
    }
    jinit_GameInfo_5(l_gameType, l_gameMode, l_playerType, l_highestLevel, l_currentLevel) {
        this.jinit_JObject_0()
        this.initFields_GameInfo()
        this.f_gameType := l_gameType
        this.f_gameMode := l_gameMode
        this.setHighestLevel_1(l_highestLevel)
        this.f_currentLevel := l_currentLevel
        this.f_playerType := l_playerType
        return this
    }
    getGameType_0() {
        return this.f_gameType
    }
    getGameMode_0() {
        return this.f_gameMode
    }
    getPlayerType_0() {
        return this.f_playerType
    }
    getHighestLevel_0() {
        return this.f_highestLevel
    }
    setHighestLevel_1(l_highestLevel) {
        this.f_highestLevel := l_highestLevel
    }
    getCurrentLevel_0() {
        return this.f_currentLevel
    }
    setCurrentLevel_1(l_currentLevel) {
        this.f_currentLevel := l_currentLevel
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_NEW_LEVEL).appendint_1(this.getCurrentLevel_0()).toString_0(), this, this.f_SET_CURRENT_LEVEL)
    }
    nextGameLevel_0() {
        if ((this.getCurrentLevel_0() < this.getHighestLevel_0())) {
            this.f_currentLevel++
        }
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(CommonLabels.getInstance_0().f_NEXT).append_1(CommonSeps.getInstance_0().f_SPACE).append_1(this.f_NEW_LEVEL).appendint_1(this.getCurrentLevel_0()).toString_0(), this, this.f_NEXT_GAME_LEVEL)
    }
    previousGameLevel_0() {
        if ((this.getCurrentLevel_0() > 1)) {
            this.f_currentLevel--
        }
    }
    isLastLevel_0() {
        if ((this.getCurrentLevel_0() >= this.getHighestLevel_0())) {
            return true
        } else {
            return false
        }
    }
    toHashtable_0() {
        l_hashtable := StdUtil.getInstance_0().createHashtable_0()
        l_hashtable.put_2(this.f_gameInfoData.f_GAME_TYPE, this.getGameType_0().toString_0())
        l_hashtable.put_2(this.f_gameInfoData.f_GAME_MODE, this.f_gameMode.toString_0())
        l_hashtable.put_2(this.f_gameInfoData.f_PLAYER_TYPE, this.f_playerType.toString_0())
        l_hashtable.put_2(this.f_gameInfoData.f_HIGHEST_LEVEL, JInteger.toString_1(this.getHighestLevel_0()))
        l_hashtable.put_2(this.f_gameInfoData.f_CURRENT_LEVEL, JInteger.toString_1(this.f_currentLevel))
        return l_hashtable
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_commonSeps := CommonSeps.getInstance_0()
        l_stringBuffer.append_1(this.f_gameInfoData.f_GAME_TYPE)
        l_stringBuffer.append_1(l_commonSeps.f_EQUALS)
        l_stringBuffer.append_1(this.getGameType_0().toString_0())
        l_stringBuffer.append_1(l_commonSeps.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_gameInfoData.f_GAME_MODE)
        l_stringBuffer.append_1(l_commonSeps.f_EQUALS)
        l_stringBuffer.append_1(this.f_gameMode.toString_0())
        l_stringBuffer.append_1(l_commonSeps.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_gameInfoData.f_PLAYER_TYPE)
        l_stringBuffer.append_1(l_commonSeps.f_EQUALS)
        l_stringBuffer.append_1(StringUtil.getInstance_0().toString_1(this.f_playerType))
        l_stringBuffer.append_1(l_commonSeps.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_gameInfoData.f_HIGHEST_LEVEL)
        l_stringBuffer.append_1(l_commonSeps.f_EQUALS)
        l_stringBuffer.appendint_1(this.getHighestLevel_0())
        l_stringBuffer.append_1(l_commonSeps.f_COMMA_SEP)
        l_stringBuffer.append_1(this.f_gameInfoData.f_CURRENT_LEVEL)
        l_stringBuffer.append_1(l_commonSeps.f_EQUALS)
        l_stringBuffer.appendint_1(this.f_currentLevel)
        return l_stringBuffer.toString_0()
    }
}


