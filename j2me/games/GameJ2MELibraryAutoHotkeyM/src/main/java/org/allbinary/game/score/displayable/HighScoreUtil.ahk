; Generated Code Do Not Modify
; package org.allbinary.game.score.displayable

class HighScoreUtil extends JObject {
    static jinterfaces := " HighScoresResultsListener "
    f_logUtil := JNull
    f_commonStrings := JNull
    f_highScoresFactoryInterface := JNull
    f_highScoresArray := JNull
    f_highScore := JNull
    f_abeClientInformation := JNull
    f_gameInfo := JNull
    f_highScoresHelper := JNull
    f_firstTime := false
    static f_SUBMIT_TEXTBOX_COMMAND := JNull

    static __New() {
        if (this.Prototype.__Class != "HighScoreUtil")
            return
        HighScoreUtil.f_SUBMIT_TEXTBOX_COMMAND := Command().jinit_Command_4("Submit", StringUtil.getInstance_0().f_EMPTY_STRING, Command.f_SCREEN, 1)
    }

    initFields_HighScoreUtil() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_firstTime := true
    }
    jinit_HighScoreUtil_7(l_highScoresFactoryInterface, l_highScoresHelper, l_abeClientInformation, l_gameInfo, l_cmdListener, l_name, l_highScore) {
        this.jinit_JObject_0()
        this.initFields_HighScoreUtil()
        this.f_highScoresFactoryInterface := l_highScoresFactoryInterface
        this.f_highScoresHelper := l_highScoresHelper
        this.f_highScoresArray := this.f_highScoresHelper.getHighScoresArray_0()
        this.f_highScore := l_highScore
        this.f_abeClientInformation := l_abeClientInformation
        this.f_gameInfo := l_gameInfo
        return this
    }
    setHighScoresArray_1(l_highScoresArray) {
        this.f_highScoresArray := l_highScoresArray
        this.f_firstTime := false
        this.saveHighScore_0()
    }
    update_1(l_name) {
        HighScoreNamePersistanceSingleton.getInstance_0().save_3(this.f_abeClientInformation, this.f_gameInfo, l_name)
        this.f_highScore.setName_1(l_name)
    }
    saveHighScore_0() {
        this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_START).append_1(StringUtil.getInstance_0().toString_1(this.f_highScore)).toString_0(), this, "saveHighScore")
        l_size := this.f_highScoresArray.Length
        if ((this.f_firstTime && (l_size == 0))) {
            this.f_logUtil.putF_3("Games canvas did not give us any HighScores", this, "saveHighScore")
            this.f_highScoresFactoryInterface.fetchHighScores_2(this.f_gameInfo, this)
            return
        }
        l_highScores := JNull
        l_highScoresAsString := JNull
        l_index := 0
        jforN80088 := true
        while ((jforN80088 ? (jforN80088 := false, true) : (l_index++, true)) && ((l_index < l_size))) {
            l_highScores := this.f_highScoresArray[l_index + 1]
            l_highScores.addHighScore_1(this.f_highScore)
            l_highScoresAsString := l_highScores.toString_0()
            this.f_logUtil.putF_3(StringMaker().jinit_StringMaker_0().append_1("Added/Adding Score: ").append_1(l_highScoresAsString).toString_0(), this, "saveHighScore")
        }
        this.f_highScoresHelper.setHighScoresArray_1(this.f_highScoresArray)
    }
    submit_1(l_myCanvas) {
        l_commandListener := l_myCanvas.getCustomCommandListener_0()
        l_commandListener.commandAction_2(HighScoreUtil.f_SUBMIT_TEXTBOX_COMMAND, l_myCanvas)
    }
}


