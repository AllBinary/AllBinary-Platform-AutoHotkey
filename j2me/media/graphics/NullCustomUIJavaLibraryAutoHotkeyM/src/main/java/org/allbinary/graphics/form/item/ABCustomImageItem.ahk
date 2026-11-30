; Generated Code Do Not Modify
; package org.allbinary.graphics.form.item

class ABCustomImageItem extends ABCustomItem {
    f_yOffset := 0

    initFields_ABCustomImageItem() {
        this.f_yOffset := 0
    }
    jinit_ABCustomImageItem_6(l_label, l_image, l_layout, l_altText, l_basicColor, l_yOffset) {
        this.jinit_ABCustomItem_3(l_label, l_basicColor, l_basicColor)
        this.initFields_ABCustomImageItem()
        return this
    }
    getImage_0() {
        return NullImage.f_NULL_IMAGE
    }
}


