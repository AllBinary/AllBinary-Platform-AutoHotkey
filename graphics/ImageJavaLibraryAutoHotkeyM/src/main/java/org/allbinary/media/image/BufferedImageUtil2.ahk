; Generated Code Do Not Modify
; package org.allbinary.media.image

class BufferedImageUtil2 extends JObject {
    f_imageUtil := JNull
    static f_instance := JNull

    static __New() {
        if (this.Prototype.__Class != "BufferedImageUtil2")
            return
        BufferedImageUtil2.f_instance := BufferedImageUtil2().jinit_BufferedImageUtil2_0()
    }

    initFields_BufferedImageUtil2() {
        this.f_imageUtil := ImageUtil.getInstance_0()
    }

    jinit_BufferedImageUtil2_0() {
        this.jinit_JObject_0()
        this.initFields_BufferedImageUtil2()
        return this
    }
    static getInstance_0() {
        return BufferedImageUtil2.f_instance
    }
    createSpriteImage_1(l_bufferedImageArray) {
        l_columns := l_bufferedImageArray.Length
        l_max := l_columns
        l_rows := 0
        if ((l_bufferedImageArray.Length < l_columns)) {
            l_columns := l_bufferedImageArray.Length
        }
        l_rows := (JR.idiv(l_bufferedImageArray.Length, l_columns))
        if ((Mod(l_bufferedImageArray.Length, l_columns) != 0)) {
            l_rows++
        }
        l_bufferedImage := this.f_imageUtil.create_2((l_bufferedImageArray[1].getWidth_1(JNull) * l_columns), (l_bufferedImageArray[1].getHeight_1(JNull) * l_rows))
        l_g := l_bufferedImage.createGraphics_0()
        l_columnIndex := 0
        l_rowIndex := 0
        l_index := 0
        jforN68825 := true
        while ((jforN68825 ? (jforN68825 := false, true) : (l_index++, true)) && ((l_index < l_bufferedImageArray.Length))) {
            if (((JR.idiv(l_index, l_max) != 0) && (Mod(l_index, l_max) == 0))) {
                l_rowIndex++
                l_columnIndex := 0
            }
            l_g.drawImage_6(l_bufferedImageArray[l_index + 1], (l_bufferedImageArray[l_index + 1].getWidth_1(JNull) * l_columnIndex), (l_bufferedImageArray[l_index + 1].getHeight_1(JNull) * l_rowIndex), l_bufferedImageArray[l_index + 1].getWidth_1(JNull), l_bufferedImageArray[l_index + 1].getHeight_1(JNull), JNull)
            l_columnIndex++
        }
        l_g.dispose_0()
        return l_bufferedImage
    }
}


