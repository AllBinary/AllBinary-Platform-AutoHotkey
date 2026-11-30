; Generated Code Do Not Modify
; package org.allbinary.game.ag.layer.hud.basic.score

class ScoreableAddOnlyForHud extends Scoreable {
    f_scoreHudWidget := JNull

    initFields_ScoreableAddOnlyForHud() {
    }
    jinit_ScoreableAddOnlyForHud_1(l_scoreVectorGraphic) {
        this.jinit_Scoreable_1(0)
        this.initFields_ScoreableAddOnlyForHud()
        this.f_scoreHudWidget := l_scoreVectorGraphic
        this.getScoreHudWidget_0().set_1(0)
        return this
    }
    removePoints_1(l_points) {
    }
    addPoints_1(l_points) {
        super.addPoints_1(l_points)
        this.getScoreHudWidget_0().add_1(l_points)
    }
    getScoreHudWidget_0() {
        return this.f_scoreHudWidget
    }
}


