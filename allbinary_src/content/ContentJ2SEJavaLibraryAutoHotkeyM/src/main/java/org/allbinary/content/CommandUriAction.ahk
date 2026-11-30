; Generated Code Do Not Modify
; package org.allbinary.content

class CommandUriAction extends JObject {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_hashtable := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CommandUriAction")
            return
        CommandUriAction.f_instance := CommandUriAction().jinit_CommandUriAction_0()
    }

    initFields_CommandUriAction() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_hashtable := StdUtil.getInstance_0().createHashtable_0()
    }

    jinit_CommandUriAction_0() {
        this.jinit_JObject_0()
        this.initFields_CommandUriAction()
        return this
    }
    static getInstance_0() {
        return CommandUriAction.f_instance
    }
    add_2(l_command, l_url) {
        this.f_hashtable.put_2(l_command, l_url)
    }
    process_1(l_command) {
        try {
        } catch Any as jcaughtN71008e {
            jcaughtN71008 := JR.caught(jcaughtN71008e)
            if (JR.instanceOf(jcaughtN71008, "Exception")) {
                l_e := jcaughtN71008
            this.f_logUtil.put_4(this.f_commonStrings.f_EXCEPTION, this, this.f_commonStrings.f_PROCESS, l_e)
            } else {
                throw jcaughtN71008
            }
        }
    }
    getIntent_1(l_command) {
        l_url := this.f_hashtable.get_1(l_command)
        return this.f_intent
    }
}


