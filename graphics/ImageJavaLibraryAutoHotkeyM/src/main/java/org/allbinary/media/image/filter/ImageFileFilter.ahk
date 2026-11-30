; Generated Code Do Not Modify
; package org.allbinary.media.image.filter

class ImageFileFilter extends FileFilter {

    initFields_ImageFileFilter() {
    }

    jinit_ImageFileFilter_0() {
        this.jinit_FileFilter_0()
        this.initFields_ImageFileFilter()
        return this
    }
    accept_1(l_f) {
        if (l_f.isDirectory_0()) {
            return true
        }
        l_s := l_f.getName_0()
        l_i := l_s.lastIndexOf_1(JR.charString(46))
        if (((l_i > 0) && (l_i < JR.i32(l_s.length_0() - 1)))) {
            l_ext := l_s.substring_1(JR.i32(l_i + 1)).toLowerCase_0()
            if ((l_ext.equals_1("jpg") || l_ext.equals_1("jpeg"))) {
                return true
            }
        }
        return false
    }
    getDescription_0() {
        return "Accepts .jpg and .jpeg files"
    }
}


