; Generated Code Do Not Modify
; package org.allbinary.game.score

class HighScoresHelper2 extends HighScoresHelperBase {
    f_circularIndexUtil := JNull
    f_selectedHighScores := JNull

    initFields_HighScoresHelper2() {
        this.f_circularIndexUtil := CircularIndexUtil.createInstanceAt_2(0, 0)
        this.f_selectedHighScores := NullHighScoresSingletonFactory.getInstance_0()
    }

    jinit_HighScoresHelper2_0() {
        this.jinit_HighScoresHelperBase_0()
        this.initFields_HighScoresHelper2()
        return this
    }
    setSelectedHighScores_1(l_selectedHighScores) {
        this.f_selectedHighScores := l_selectedHighScores
    }
    getSelectedHighScores_0() {
        return this.f_selectedHighScores
    }
    setHighScoresArray_1(l_highScoresArrayP) {
        super.setHighScoresArray_1(l_highScoresArrayP)
        this.f_circularIndexUtil.setSize_1(this.f_highScoresArrayP.Length)
        this.selectHighScores_0()
    }
    selectHighScores_0() {
        if ((this.f_highScoresArrayP.Length == 0)) {
            this.setSelectedHighScores_1(NullHighScoresSingletonFactory.getInstance_0())
            return
        }
        this.f_circularIndexUtil.next_0()
        l_highScores := this.f_highScoresArrayP[this.f_circularIndexUtil.getIndex_0() + 1]
        l_index := 0
        while (((l_highScores.getTotal_0() < 1) && (l_index < this.f_highScoresArrayP.Length))) {
            l_highScores := this.f_highScoresArrayP[this.f_circularIndexUtil.next_0() + 1]
            l_index++
        }
        this.setSelectedHighScores_1(l_highScores)
    }
}


