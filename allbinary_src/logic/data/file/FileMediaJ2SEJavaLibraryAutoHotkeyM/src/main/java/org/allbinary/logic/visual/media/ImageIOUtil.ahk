; Generated Code Do Not Modify
; package org.allbinary.logic.visual.media

class ImageIOUtil extends JObject {

    initFields_ImageIOUtil() {
    }

    jinit_ImageIOUtil_0() {
        this.jinit_JObject_0()
        this.initFields_ImageIOUtil()
        return this
    }
    static read_1(l_file) {
        return ImageIO.read_1(AbFileNativeUtil.get_1(l_file))
    }
    static write_3(l_renderedImage, l_name, l_file) {
        return ImageIO.write_3(l_renderedImage, l_name, AbFileNativeUtil.get_1(l_file))
    }
}


