; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.workarea.color

class ColorChooser extends JPanel {
    f_jColorChooser1 := JNull

    initFields_ColorChooser() {
    }
    jinit_ColorChooser_0() {
        this.jinit_JPanel_0()
        this.initFields_ColorChooser()
        this.initComponents_0()
        return this
    }
    initComponents_0() {
        this.f_jColorChooser1 := JColorChooser().jinit_JColorChooser_0()
        this.setLayout_1(BorderLayout().jinit_BorderLayout_0())
        this.add_2(this.f_jColorChooser1, BorderLayout.f_CENTER)
    }
}


