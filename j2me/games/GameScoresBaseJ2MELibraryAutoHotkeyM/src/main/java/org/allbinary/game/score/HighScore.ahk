; Generated Code Do Not Modify
; package org.allbinary.game.score

class HighScore extends JObject {
    f_id := 0
    f_name := JNull
    f_gameInfo := JNull
    f_score := 0
    f_scoreString := JNull

    initFields_HighScore() {
    }
    jinit_HighScore_4(l_id, l_name, l_gameInfo, l_score) {
        this.jinit_JObject_0()
        this.initFields_HighScore()
        this.f_id := l_id
        this.f_name := l_name
        this.f_gameInfo := l_gameInfo
        this.f_score := l_score
        this.f_scoreString := Long.toString_1(this.f_score)
        return this
    }
    getId_0() {
        return this.f_id
    }
    getName_0() {
        return this.f_name
    }
    getScore_0() {
        return this.f_score
    }
    getAsBytes_0() {
        l_byteArrayOutputStream := ByteArrayOutputStream().jinit_ByteArrayOutputStream_0()
        l_outputStream := DataOutputStream().jinit_DataOutputStream_1(l_byteArrayOutputStream)
        l_outputStream.writeUTF_1(this.getName_0())
        l_outputStream.writeLong_1(this.getScore_0())
        return l_byteArrayOutputStream.toByteArray_0()
    }
    getGameInfo_0() {
        return this.f_gameInfo
    }
    getScoreString_0() {
        return this.f_scoreString
    }
    setName_1(l_name) {
        this.f_name := l_name
    }
    toString_0() {
        l_commonSeps := CommonSeps.getInstance_0()
        return StringMaker().jinit_StringMaker_0().append_1(this.f_name).append_1(l_commonSeps.f_COLON).appendlong_1(this.f_score).append_1(l_commonSeps.f_FORWARD_SLASH).append_1(this.f_scoreString).toString_0()
    }
}


