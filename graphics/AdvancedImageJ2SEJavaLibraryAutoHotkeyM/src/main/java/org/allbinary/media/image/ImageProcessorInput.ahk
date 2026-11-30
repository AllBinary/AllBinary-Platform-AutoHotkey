; Generated Code Do Not Modify
; package org.allbinary.media.image

class ImageProcessorInput extends JObject {
    f_bufferedImageArray := JNull
    f_files := JNull

    initFields_ImageProcessorInput() {
    }
    jinit_ImageProcessorInput_2(l_files, l_bufferedImageArray) {
        this.jinit_JObject_0()
        this.initFields_ImageProcessorInput()
        this.f_bufferedImageArray := l_bufferedImageArray
        this.f_files := l_files
        return this
    }
    getBufferedImageArray_0() {
        return this.f_bufferedImageArray
    }
    getFiles_0() {
        return this.f_files
    }
}


