; Generated Code Do Not Modify
; package org.allbinary.game.score

class HighScoresHelper extends HighScoresHelperBase {
    f_circularIndexUtil := JNull
    f_lastIndex := 0

    initFields_HighScoresHelper() {
        this.f_circularIndexUtil := CircularIndexUtil.createInstanceAt_2(0, 0)
        this.f_lastIndex := JR.i32(-(1))
    }

    jinit_HighScoresHelper_0() {
        this.jinit_HighScoresHelperBase_0()
        this.initFields_HighScoresHelper()
        return this
    }
    setHighScoresArray_1(l_highScoresArrayP) {
        super.setHighScoresArray_1(l_highScoresArrayP)
        this.f_circularIndexUtil.setSize_1(this.f_highScoresArrayP.Length)
    }
    getNextHighScores_0() {
        l_highScores := this.f_highScoresArrayP[this.f_circularIndexUtil.getIndex_0() + 1]
        l_index := 0
        while (((((l_highScores.getTotal_0() < 1) || (this.f_lastIndex == this.f_circularIndexUtil.getIndex_0()))) && (l_index < this.f_highScoresArrayP.Length))) {
            this.f_circularIndexUtil.next_0()
            l_highScores := this.f_highScoresArrayP[this.f_circularIndexUtil.getIndex_0() + 1]
            l_index++
        }
        this.f_lastIndex := this.f_circularIndexUtil.getIndex_0()
        return l_highScores
    }
    isAnyHighScores_0() {
        if ((this.f_highScoresArrayP.Length < 1)) {
            return false
        }
        l_anyScores := false
        l_highScores := JNull
        l_index := JR.i32(this.f_highScoresArrayP.Length - 1)
        jforN67272 := true
        while ((jforN67272 ? (jforN67272 := false, true) : (l_index--, true)) && ((l_index >= 0))) {
            l_highScores := this.f_highScoresArrayP[l_index + 1]
            if ((l_highScores.getTotal_0() > 0)) {
                l_anyScores := true
            }
        }
        return l_anyScores
    }
}


