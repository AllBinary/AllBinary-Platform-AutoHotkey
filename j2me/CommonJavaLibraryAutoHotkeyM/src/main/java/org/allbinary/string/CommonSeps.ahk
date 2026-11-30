; Generated Code Do Not Modify
; package org.allbinary.string

class CommonSeps extends JObject {
    f_NEW_LINE := JNull
    f_SEMICOLON := JNull
    f_EQUALS := JNull
    f_SPACE := JNull
    f_COMMA := JNull
    f_COLON := JNull
    f_PERIOD := JNull
    f_UNDERSCORE := JNull
    f_COLON_SEP := JNull
    f_COMMA_SEP := JNull
    f_PARENTHESIS_OPEN := JNull
    f_PARENTHESIS_CLOSE := JNull
    f_BRACE_OPEN := JNull
    f_BRACE_CLOSE := JNull
    f_BRACKET_OPEN := JNull
    f_BRACKET_CLOSE := JNull
    f_DASH := JNull
    f_PERCENT := JNull
    f_AMPERSAND := JNull
    f_FORWARD_SLASH := JNull
    f_BACK_SLASH := JNull
    f_QUESTION := JNull
    f_QUOTE := JNull
    f_QUOTE_END := JNull
    f_COMMENT := JNull
    f_INDENT := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "CommonSeps")
            return
        CommonSeps.f_instance := CommonSeps().jinit_CommonSeps_0()
    }

    initFields_CommonSeps() {
        this.f_NEW_LINE := "`n"
        this.f_SEMICOLON := "`;"
        this.f_EQUALS := "="
        this.f_SPACE := " "
        this.f_COMMA := ","
        this.f_COLON := ":"
        this.f_PERIOD := "."
        this.f_UNDERSCORE := "_"
        this.f_COLON_SEP := StringMaker().jinit_StringMaker_0().append_1(this.f_COLON).append_1(this.f_SPACE).toString_0()
        this.f_COMMA_SEP := StringMaker().jinit_StringMaker_0().append_1(this.f_COMMA).append_1(this.f_SPACE).toString_0()
        this.f_PARENTHESIS_OPEN := "("
        this.f_PARENTHESIS_CLOSE := ")"
        this.f_BRACE_OPEN := "{"
        this.f_BRACE_CLOSE := "}"
        this.f_BRACKET_OPEN := "["
        this.f_BRACKET_CLOSE := "]"
        this.f_DASH := "-"
        this.f_PERCENT := "%"
        this.f_AMPERSAND := "&"
        this.f_FORWARD_SLASH := "/"
        this.f_BACK_SLASH := "\"
        this.f_QUESTION := "?"
        this.f_QUOTE := "`""
        this.f_QUOTE_END := "`","
        this.f_COMMENT := "//"
        this.f_INDENT := "    "
    }

    jinit_CommonSeps_0() {
        this.jinit_JObject_0()
        this.initFields_CommonSeps()
        return this
    }
    static getInstance_0() {
        return CommonSeps.f_instance
    }
}


