; Generated Code Do Not Modify
; package org.allbinary.image.gui

class ImageJPanel extends JPanel {
    f_logUtil := JNull
    f_commonStrings := JNull
    f_canvasStrings := JNull
    f_isDrawn := false
    f_bufferedImage := JNull

    initFields_ImageJPanel() {
        this.f_logUtil := LogUtil.getInstance_0()
        this.f_commonStrings := CommonStrings.getInstance_0()
        this.f_canvasStrings := CanvasStrings.getInstance_0()
        this.f_isDrawn := false
    }
    jinit_ImageJPanel_1(l_bufferedImage) {
        this.jinit_JPanel_0()
        this.initFields_ImageJPanel()
        this.initComponents_0()
        this.f_bufferedImage := l_bufferedImage
        this.setSize_2(this.f_bufferedImage.getWidth_1(JNull), this.f_bufferedImage.getHeight_1(JNull))
        return this
    }
    paint_1(l_graphics) {
        if ((!this.f_isDrawn)) {
            this.f_logUtil.putF_3(this.f_commonStrings.f_START, this, this.f_canvasStrings.f_PAINT)
            l_graphics.drawImage_6(this.f_bufferedImage, 0, 0, this.f_bufferedImage.getWidth_1(JNull), this.f_bufferedImage.getHeight_1(JNull), JNull)
            this.f_isDrawn := true
        }
    }
    initComponents_0() {
        l_layout := GroupLayout().jinit_GroupLayout_1(this)
        this.setLayout_1(l_layout)
        l_layout.setHorizontalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 400, Short.f_MAX_VALUE))
        l_layout.setVerticalGroup_1(l_layout.createParallelGroup_1(GroupLayout.f_Alignment.f_LEADING).addGap_3(0, 300, Short.f_MAX_VALUE))
    }
}


