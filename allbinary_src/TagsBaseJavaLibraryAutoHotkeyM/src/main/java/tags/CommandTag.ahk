; Generated Code Do Not Modify
; package tags

class CommandTag extends CustomTagSupport {
    f_tagStrings := JNull
    f_command := JNull

    initFields_CommandTag() {
        this.f_tagStrings := TagStrings.getInstance_0()
    }
    jinit_CommandTag_0() {
        this.jinit_CustomTagSupport_0()
        this.initFields_CommandTag()
        return this
    }
    setCommand_1(l_command) {
        this.f_command := l_command
    }
    getCommand_0() {
        return this.f_command
    }
}


