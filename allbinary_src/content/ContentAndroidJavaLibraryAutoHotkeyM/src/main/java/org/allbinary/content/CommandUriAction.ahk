; Generated Code Do Not Modify
; package org.allbinary.content

class CommandUriAction extends JObject {
    f_logUtil := JNull
    f_hashtable := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CommandUriAction")
            return
        CommandUriAction.f_instance := CommandUriAction().jinit_CommandUriAction_0()
    }

    initFields_CommandUriAction() {
        this.f_logUtil := LogUtil.getInstance_0()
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
            l_intent := this.getIntent_1(l_command)
            ResourceUtil.getInstance_0().getContext_0().startActivity_1(l_intent)
        } catch Any as jcaughtN71578e {
            jcaughtN71578 := JR.caught(jcaughtN71578e)
            if (JR.instanceOf(jcaughtN71578, "Exception")) {
                l_e := jcaughtN71578
            l_commonStrings := CommonStrings.getInstance_0()
            this.f_logUtil.put_4(l_commonStrings.f_EXCEPTION, this, l_commonStrings.f_PROCESS, l_e)
            } else {
                throw jcaughtN71578
            }
        }
    }
    getIntent_1(l_command) {
        l_url := this.f_hashtable.get_1(l_command)
        l_uri := Uri.parse_1(l_url)
        l_intent := Intent().jinit_Intent_2(Intent.f_ACTION_VIEW, l_uri)
        return l_intent
    }
}


