; Generated Code Do Not Modify
; package org.allbinary.media.audio

class PlayerQueue extends JObject {
    f_commonStrings := JNull
    f_list := JNull
    f_max := 0
    static f_TOTAL := "Sounds In Queue: "

    initFields_PlayerQueue() {
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_list := BasicArrayListD().jinit_BasicArrayListD_0()
    }
    jinit_PlayerQueue_1(l_max) {
        this.jinit_JObject_0()
        this.initFields_PlayerQueue()
        this.f_max := l_max
        return this
    }
    add_1(l_sound) {
        try {
            if ((!this.f_list.contains_1(l_sound))) {
                this.f_list.add_1(l_sound)
            }
        } catch Any as jcaughtN67772e {
            jcaughtN67772 := JR.caught(jcaughtN67772e)
            if (JR.instanceOf(jcaughtN67772, "Exception")) {
                l_e := jcaughtN67772
            PreLogUtil.put_3(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_ADD)
            } else {
                throw jcaughtN67772
            }
        }
    }
    process_0() {
        l_sound := NoSound.getInstance_0()
        try {
            l_played := false
            if ((this.f_list.size_0() > 0)) {
                l_sound := this.f_list.removeAt_1(0)
                if ((l_sound != JNull)) {
                    l_sound.getPlayerP_0().start_0()
                }
                while ((this.f_list.size_0() > this.f_max)) {
                    this.f_list.removeAt_1(0)
                }
                l_played := true
            }
            return l_played
        } catch Any as jcaughtN68051e {
            jcaughtN68051 := JR.caught(jcaughtN68051e)
            if (JR.instanceOf(jcaughtN68051, "Exception")) {
                l_e := jcaughtN68051
            l_resource := StringUtil.getInstance_0().f_EMPTY_STRING
            if ((l_sound != JNull)) {
                l_resource := l_sound.getResource_0()
            }
            PreLogUtil.put_3(StringMaker().jinit_StringMaker_0().append_1(this.f_commonStrings.f_EXCEPTION_LABEL).append_1(l_resource).toString_0(), this, this.f_commonStrings.f_PROCESS)
            return false
            } else {
                throw jcaughtN68051
            }
        }
    }
    clear_0() {
        this.f_list.clear_0()
    }
    toString_0() {
        return StringMaker().jinit_StringMaker_0().append_1(PlayerQueue.f_TOTAL).appendint_1(this.f_list.size_0()).toString_0()
    }
}


