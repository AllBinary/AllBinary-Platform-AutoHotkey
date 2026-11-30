; Generated Code Do Not Modify
; package org.allbinary.game.score

class Scoreable extends JObject {
    static jinterfaces := " ScoreableInterface "
    f_points := 0
    static f_ID := JNull

    static __New() {
        if (this.Prototype.__Class != "Scoreable")
            return
        Scoreable.f_ID := SmallIntegerSingletonFactory.getInstance_0().getAt_1(3)
    }

    initFields_Scoreable() {
    }
    jinit_Scoreable_1(l_points) {
        this.jinit_JObject_0()
        this.initFields_Scoreable()
        this.f_points := l_points
        return this
    }
    addPoints_1(l_points) {
        this.f_points := JR.i32(this.f_points + l_points)
    }
    removePoints_1(l_points) {
        this.f_points := JR.i32(this.f_points - l_points)
    }
    setPoints_1(l_points) {
        this.f_points := l_points
    }
    getPoints_0() {
        return this.f_points
    }
}


