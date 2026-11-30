; Generated Code Do Not Modify
; package org.allbinary.game.ag.life

class Life extends JObject {
    static jinterfaces := " LifeInterface "
    f_lives := 0
    f_startLives := 0
    f_maxlives := 0
    static f_NO_LIFE := JNull

    static __New() {
        if (this.Prototype.__Class != "Life")
            return
        Life.f_NO_LIFE := Life.createLife_0()
    }

    initFields_Life() {
    }
    static createLife_0() {
        try {
            return Life().jinit_Life_2(JR.i16(0), JR.i16(0))
        } catch Any as jcaughtN66085e {
            jcaughtN66085 := JR.caught(jcaughtN66085e)
            if (JR.instanceOf(jcaughtN66085, "Exception")) {
                l_e := jcaughtN66085
            throw JR.throwable(RuntimeException().jinit_RuntimeException_0())
            } else {
                throw jcaughtN66085
            }
        }
    }
    jinit_Life_2(l_lives, l_maxlives) {
        this.jinit_JObject_0()
        this.initFields_Life()
        this.f_maxlives := l_maxlives
        if ((l_lives > this.f_maxlives)) {
            throw JR.throwable(Exception().jinit_Exception_1("To Many Lives"))
        }
        this.f_lives := l_lives
        this.f_startLives := l_lives
        return this
    }
    get_0() {
        return this.f_lives
    }
    set_1(l_lives) {
        this.f_lives := l_lives
    }
    reset_0() {
        this.f_lives := this.f_startLives
    }
    add_1(l_lives) {
        if ((!this.reachedLimit_0())) {
            if ((JR.i32(this.f_lives + l_lives) <= this.getMaxlives_0())) {
                this.f_lives := JR.i16((JR.i32(this.f_lives + l_lives)))
            } else {
                this.f_lives := this.getMaxlives_0()
            }
        }
    }
    isAlive_0() {
        if ((this.f_lives <= 0)) {
            return false
        } else {
            return true
        }
    }
    getMaxlives_0() {
        return this.f_maxlives
    }
    reachedLimit_0() {
        if (((this.f_lives > this.f_maxlives) || (this.f_lives < 0))) {
            return true
        } else {
            return false
        }
    }
    deaths_1(l_lives) {
        if ((!this.reachedLimit_0())) {
            if ((JR.i32(this.f_lives - l_lives) >= 0)) {
                this.f_lives := JR.i16((JR.i32(this.f_lives - l_lives)))
            } else {
                this.f_lives := 0
            }
        }
    }
    getStartLives_0() {
        return this.f_startLives
    }
    setStartLives_1(l_startLives) {
        this.f_startLives := l_startLives
    }
}


