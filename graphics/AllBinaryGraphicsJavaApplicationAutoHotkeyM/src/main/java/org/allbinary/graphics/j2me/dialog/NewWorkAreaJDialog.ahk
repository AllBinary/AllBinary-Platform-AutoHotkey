; Generated Code Do Not Modify
; package org.allbinary.graphics.j2me.dialog

class NewWorkAreaJDialog extends JDialog {
    f_parent := JNull
    f_dimension := JNull
    f_xSizeJTextField := JNull
    f_ySizeJTextField := JNull
    f_nameJTextField := JNull

    initFields_NewWorkAreaJDialog() {
    }
    jinit_NewWorkAreaJDialog_4(l_parent, l_modal, l_dimension, l_newName) {
        this.jinit_JDialog_2(l_parent, l_modal)
        this.initFields_NewWorkAreaJDialog()
        try {
            this.initComponents_0()
            this.f_parent := l_parent
            this.f_xSizeJTextField := JTextField().jinit_JTextField_1("12")
            this.f_ySizeJTextField := JTextField().jinit_JTextField_1("12")
            this.f_nameJTextField := JTextField().jinit_JTextField_1(l_newName)
            this.f_dimension := l_dimension
            l_submitButton := JButton().jinit_JButton_1("Ok")
            l_submitButton.addActionListener_1(NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1().jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1_1(this))
            this.setSize_2(150, 100)
            this.getContentPane_0().setLayout_1(GridLayout().jinit_GridLayout_2(5, 2))
            this.getContentPane_0().add_1(JLabel().jinit_JLabel_1("Please enter"))
            this.getContentPane_0().add_1(JLabel().jinit_JLabel_1(" the size."))
            this.getContentPane_0().add_1(JLabel().jinit_JLabel_1("Name:"))
            this.getContentPane_0().add_1(this.f_nameJTextField)
            this.getContentPane_0().add_1(JLabel().jinit_JLabel_1("X: "))
            this.getContentPane_0().add_1(this.f_xSizeJTextField)
            this.getContentPane_0().add_1(JLabel().jinit_JLabel_1("Y: "))
            this.getContentPane_0().add_1(this.f_ySizeJTextField)
            this.getContentPane_0().add_1(l_submitButton)
            this.show_0()
        } catch Any as jcaughtN77236e {
            jcaughtN77236 := JR.caught(jcaughtN77236e)
            if (JR.instanceOf(jcaughtN77236, "Exception")) {
                l_e := jcaughtN77236
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN77236
            }
        }
        return this
    }
    disposeNewDialog_0() {
        try {
            l_canvasWidth := this.f_xSizeJTextField.getText_0()
            l_canvasHeight := this.f_ySizeJTextField.getText_0()
            l_newName := this.f_nameJTextField.getText_0()
            if ((l_newName == JNull)) {
                throw JR.throwable(GraphicsException().jinit_GraphicsException_3("No Name", this, "disposeNewDialog"))
            }
            l_workAreaJPanel := WorkAreaJPanel().jinit_WorkAreaJPanel_4(l_newName, this.f_dimension, l_canvasWidth.intValue_0(), l_canvasHeight.intValue_0())
            l_workAreaJPanel.setLayout_1(GridLayout().jinit_GridLayout_2(1, 1))
            this.f_parent.add_1(l_workAreaJPanel)
            this.dispose_0()
        } catch Any as jcaughtN78127e {
            jcaughtN78127 := JR.caught(jcaughtN78127e)
            if (JR.instanceOf(jcaughtN78127, "Exception")) {
                l_e := jcaughtN78127
            throw JR.throwable(l_e)
            } else {
                throw jcaughtN78127
            }
        }
    }
    initComponents_0() {
        this.addWindowListener_1(NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1().jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1_1(this))
        this.pack_0()
    }
    closeDialog_1(l_evt) {
        this.setVisible_1(false)
        this.dispose_0()
    }
    static main_1(l_args) {
        try {
            NewWorkAreaJDialog().jinit_NewWorkAreaJDialog_4(MyFrame().jinit_MyFrame_0(), true, Dimension().jinit_Dimension_2(100, 100), "testing").show_0()
        } catch Any as jcaughtN78799e {
            jcaughtN78799 := JR.caught(jcaughtN78799e)
            if (JR.instanceOf(jcaughtN78799, "Exception")) {
                l_e := jcaughtN78799
            } else {
                throw jcaughtN78799
            }
        }
    }
}

class NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1 extends JObject {
    static jinterfaces := " ActionListener "
    f_jouter := JNull

    initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1() {
    }
        jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1_1(l_jouter) {
            this.jinit_JObject_0()
            this.initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_init_1()
            this.f_jouter := l_jouter
            return this
        }
        actionPerformed_1(l_evt) {
            try {
                this.f_jouter.disposeNewDialog_0()
            } catch Any as jcaughtN79060e {
                jcaughtN79060 := JR.caught(jcaughtN79060e)
                if (JR.instanceOf(jcaughtN79060, "Exception")) {
                    l_e := jcaughtN79060
                } else {
                    throw jcaughtN79060
                }
            }
        }
}

class NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1 extends WindowAdapter {
    f_jouter := JNull

    initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1() {
    }
        jinit_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1_1(l_jouter) {
            this.jinit_WindowAdapter_0()
            this.initFields_NewWorkAreaJDialog_NewWorkAreaJDialog_Anon_initComponents_1()
            this.f_jouter := l_jouter
            return this
        }
        windowClosing_1(l_evt) {
            this.f_jouter.closeDialog_1(l_evt)
        }
}


