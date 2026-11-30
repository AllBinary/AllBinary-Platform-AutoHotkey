; Generated Code Do Not Modify
; package org.allbinary.logic.io.file.directory

class TrackedStrings extends JObject {
    f_TARGET_PATH_WINDOWS := JNull
    f_TARGET_PATH_UNIX := JNull
    f_HTML_TEMP := JNull
    f_APPLICATION := JNull
    f_APP := JNull
    f_GIT_COMMAND := JNull
    f_CHANGE_DIRECTORY_OPTION := JNull
    f_LIST_FILES_COMMAND := JNull
    f_ERROR_UNMATCH_OPTION := JNull
    f_PATHSPEC_SEPARATOR := JNull
    f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "TrackedStrings")
            return
        TrackedStrings.f_instance := TrackedStrings().jinit_TrackedStrings_0()
    }

    initFields_TrackedStrings() {
        this.f_TARGET_PATH_WINDOWS := "\target\"
        this.f_TARGET_PATH_UNIX := "/target/"
        this.f_HTML_TEMP := "HTMLTemp"
        this.f_APPLICATION := "Application"
        this.f_APP := "\app"
        this.f_GIT_COMMAND := "git"
        this.f_CHANGE_DIRECTORY_OPTION := "-C"
        this.f_LIST_FILES_COMMAND := "ls-files"
        this.f_ERROR_UNMATCH_OPTION := "--error-unmatch"
        this.f_PATHSPEC_SEPARATOR := "--"
        this.f_SEP_BY_NULL_CHAR_INSTEAD_OF_NEW_LINE := "-z"
    }

    jinit_TrackedStrings_0() {
        this.jinit_JObject_0()
        this.initFields_TrackedStrings()
        return this
    }
    static getInstance_0() {
        return TrackedStrings.f_instance
    }
}


