; Generated Code Do Not Modify
; package org.allbinary.logic.communication.http.file.upload

class AbFileUpload extends FileUpload {

    initFields_AbFileUpload() {
    }
    jinit_AbFileUpload_1(l_fileItemFactory) {
        this.jinit_FileUpload_1(l_fileItemFactory)
        this.initFields_AbFileUpload()
        return this
    }
    getItemIterator_1(l_request) {
        return super.getItemIterator_1(ServletRequestContext().jinit_ServletRequestContext_1(l_request))
    }
}


