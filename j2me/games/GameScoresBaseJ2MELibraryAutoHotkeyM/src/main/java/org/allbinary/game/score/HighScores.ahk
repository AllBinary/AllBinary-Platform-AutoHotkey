; Generated Code Do Not Modify
; package org.allbinary.game.score

class HighScores extends JObject {
    static jinterfaces := " HighScoresInterface "
    f_orderedHighScoresList := JNull
    f_name := JNull
    f_heading := JNull
    f_columnOneHeading := JNull
    f_columnTwoHeading := JNull

    initFields_HighScores() {
        this.f_orderedHighScoresList := BasicArrayListD().jinit_BasicArrayListD_0()
        this.f_columnOneHeading := "Name"
    }
    jinit_HighScores_3(l_name, l_heading, l_columnTwoHeading) {
        this.jinit_JObject_0()
        this.initFields_HighScores()
        this.f_name := l_name
        this.f_heading := l_heading
        this.f_columnTwoHeading := l_columnTwoHeading
        return this
    }
    setList_1(l_orderedHighScoresList) {
        this.f_orderedHighScoresList := l_orderedHighScoresList
    }
    getList_0() {
        return this.f_orderedHighScoresList
    }
    getName_0() {
        return this.f_name
    }
    getTotal_0() {
        return this.getList_0().size_0()
    }
    addHighScore_1(l_newHighScore) {
        this.f_orderedHighScoresList.add_1(l_newHighScore)
    }
    getHeading_0() {
        return this.f_heading
    }
    getColumnOneHeading_0() {
        return this.f_columnOneHeading
    }
    getColumnTwoHeading_0() {
        return this.f_columnTwoHeading
    }
    isBestScore_1(l_newHighScore) {
        return false
    }
    toString_0() {
        l_stringBuffer := StringMaker().jinit_StringMaker_0()
        l_stringBuffer.append_1("HighScores: ")
        l_stringBuffer.append_1(this.f_heading)
        l_stringBuffer.append_1(CommonSeps.getInstance_0().f_SPACE)
        l_stringBuffer.append_1(CommonLabels.getInstance_0().f_TOTAL_LABEL)
        l_stringBuffer.appendint_1(this.f_orderedHighScoresList.size_0())
        return l_stringBuffer.toString_0()
    }
}


