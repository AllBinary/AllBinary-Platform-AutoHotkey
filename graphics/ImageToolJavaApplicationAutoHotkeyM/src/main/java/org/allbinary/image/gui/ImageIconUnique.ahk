; Generated Code Do Not Modify
; package org.allbinary.image.gui

class ImageIconUnique extends ImageIcon {
    f_id := 0

    initFields_ImageIconUnique() {
    }
    jinit_ImageIconUnique_2(l_bufferedImage, l_index) {
        this.jinit_ImageIcon_1(l_bufferedImage)
        this.initFields_ImageIconUnique()
        this.setId_1(l_index)
        return this
    }
    getId_0() {
        return this.f_id
    }
    setId_1(l_id) {
        this.f_id := l_id
    }
}


