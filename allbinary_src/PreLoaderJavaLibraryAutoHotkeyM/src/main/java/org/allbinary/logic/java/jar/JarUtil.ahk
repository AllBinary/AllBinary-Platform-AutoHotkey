; Generated Code Do Not Modify
; package org.allbinary.logic.java.jar

class JarUtil extends JObject {
    f_jarURL := JNull

    initFields_JarUtil() {
    }
    jinit_JarUtil_1(l_jarURL) {
        this.jinit_JObject_0()
        this.initFields_JarUtil()
        this.f_jarURL := l_jarURL
        return this
    }
    show_0() {
        l_cache := JR.newArray(1024, 0)
        try {
            l_conn := this.f_jarURL.openConnection_0()
            l_jis := JarInputStream().jinit_JarInputStream_1(l_conn.getInputStream_0())
            while (true) {
                l_entry := l_jis.getNextJarEntry_0()
                if ((l_entry != JNull)) {
                    if ((!l_entry.isDirectory_0())) {
                        l_offset := 0
                        l_i := 0
                        while ((!JR.eq(((l_i := l_jis.read_3(l_cache, l_offset, JR.i32(l_cache.Length - l_offset)))), JR.i32(-(1))))) {
                            l_offset := JR.i32(l_offset + l_i)
                            if ((l_offset >= l_cache.Length)) {
                                l_newcache := JR.newArray(JR.i32(l_cache.Length + 1024), 0)
                                System.arraycopy_5(l_cache, 0, l_newcache, 0, l_cache.Length)
                                l_cache := l_newcache
                            }
                        }
                        l_tmp := JR.newArray(l_offset, 0)
                        System.arraycopy_5(l_cache, 0, l_tmp, 0, l_offset)
                        System.f_out.println_1(l_entry.getName_0())
                    }
                } else {
                    break
                }
            }
        } catch Any as jcaughtN67116e {
            jcaughtN67116 := JR.caught(jcaughtN67116e)
            if (JR.instanceOf(jcaughtN67116, "IOException")) {
                l_ex := jcaughtN67116
            System.f_err.println_1(l_ex)
            l_ex.printStackTrace_0()
            } else {
                throw jcaughtN67116
            }
        }
    }
    static main_1(l_args) {
        JarUtil().jinit_JarUtil_1(URL().jinit_URL_1("file:///G:/mnt/bc/mydev/working/j2me/MiniSpaceWars/MiniSpaceWars/dist/MiniSpaceWars.jar")).show_0()
    }
}


