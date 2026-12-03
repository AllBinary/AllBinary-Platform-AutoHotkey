#!/usr/bin/env bash

# Checks the AutoHotkey v2 files the AutoHotkey converter generated with AutoHotkey64.exe (AutoHotkey 2.0). AutoHotkey classes
# are global variables of one script, so the hand written runtime, the AutoHotkey sources of the dependencies
# (META-INF/autohotkey/src of their jars) and this project are one script: AutoHotkeyCheck.java (written below) writes a main
# script that #Includes every file (with #Warn All, StdOut) and loads it with /Validate (load only, nothing runs). /Validate
# exits 0 even on errors, so its output is read: a load error (==>) or a warning (a name that is never assigned is an
# unknown class, function or local) fails. A dependency file with a problem (a class of an optional dependency of a
# dependency, which is not transitive like Java) is left out and only counted; a class of this project replaces a
# dependency class with the same name like the Java class path. Then a strict check of this project's files: every
# method called on this, super or a class must be defined by that class chain, every other method call by some class,
# with the argument count of a definition; every field (f_name) must be declared; JR.todo (Java the converter did not
# convert) fails.
# Tier 3: between the load check and the strict check every project class's static initializer runs (jrun.ahk, the same
# files, the driver before the #Includes since a class is initialized when it is first referenced): an exception one
# leaves is reported ("AutoHotkey static initializer X left exception ...", every one printed to the log) and reset, and
# the check goes on (as Java without a device); the run ends with "AutoHotkey static initializers run: N (K left an
# exception)" and the check fails when that line is missing.
# This project's sources are written to <output>/src.
# Arguments: source_dir output_dir object_dir dependency_dir runtime_dir compiler "flags" artifactId fail_on_error

set -uo pipefail

export PATH="/usr/local/bin:/usr/bin:/bin:$PATH"

source_dir="$(cygpath -u "$1")"
output_dir="$(cygpath -u "$2")"
object_dir="$(cygpath -u "$3")"
dependency_dir="$(cygpath -u "$4")"
runtime_dir="$(cygpath -u "$5")"
compiler="$(cygpath -w "$6")"
artifact="$8"
fail_on_error="${9:-true}"

if [ ! -d "$source_dir" ]; then
    echo "No AutoHotkey sources: $source_dir"
    exit 0
fi

rm -rf "$output_dir" "$object_dir"
mkdir -p "$output_dir/src" "$output_dir/modules/$artifact" "$object_dir"
cp -R "$source_dir/." "$output_dir/src/"
# The sources again under modules/<artifactId>: all dependency jars are unpacked into one folder, so a class two modules
# have (a platform variant such as the TsUtil of J2MEOnly and the smaller one of TempBase, or a No*/Null*/None* stub) is
# only told apart there (Tier 3, as Harbour and the Goose route languages)
cp -R "$source_dir/." "$output_dir/modules/$artifact/"

echo "AutoHotkey sources: $(find "$source_dir" -name '*.ahk' | wc -l)"

# A short temporary copy (the Windows 260 character path limit)
short_tree="$(mktemp -d /tmp/ahkXXXXXX)"
trap 'rm -rf "$short_tree"' EXIT
mkdir -p "$short_tree/r" "$short_tree/d" "$short_tree/p"
cp -R "$runtime_dir/." "$short_tree/r/"
if [ -d "$dependency_dir/src" ]; then
    cp -R "$dependency_dir/src/." "$short_tree/d/"
fi
# A file more dependency modules have: the one of a module that is not a No*/Null*/None* stub, else the one with more
# methods (a superset satisfies code written against the smaller one), as for Harbour, Goose and Ring
if [ -d "$dependency_dir/modules" ]; then
    perl -e '
        use strict;
        my ($modules, $target) = @ARGV;
        my %candidates;
        opendir(my $dir, $modules) or exit 0;
        my @names = sort grep { !/^\./ && -d "$modules/$_" } readdir($dir);
        closedir($dir);
        for my $module (@names) {
            my @stack = ("");
            while (@stack) {
                my $relative = shift @stack;
                my $path = $relative eq "" ? "$modules/$module" : "$modules/$module/$relative";
                if (-d $path) {
                    opendir(my $sub, $path) or next;
                    push @stack, map { $relative eq "" ? $_ : "$relative/$_" } grep { !/^\./ } readdir($sub);
                    closedir($sub);
                } elsif ($relative =~ /\.ahk$/) {
                    push @{$candidates{$relative}}, $module;
                }
            }
        }
        sub stub { return $_[0] =~ /^(No|Null|None)[A-Z]/ ? 1 : 0; }
        sub members {
            my ($file) = @_;
            open(my $in, "<", $file) or return 0;
            my $count = 0;
            while (my $line = <$in>) { $count++ if $line =~ /^\s+(static\s+)?[A-Za-z_]\w*\([^)]*\)\s*\{\s*$/; }
            close($in);
            return $count;
        }
        for my $relative (sort keys %candidates) {
            my @list = @{$candidates{$relative}};
            next if @list < 2;
            my $best = $list[0];
            for my $module (@list[1..$#list]) {
                my ($a, $b) = (stub($best), stub($module));
                if ($a != $b) {
                    $best = $module if $a;
                } elsif (members("$modules/$module/$relative") > members("$modules/$best/$relative")) {
                    $best = $module;
                }
            }
            print "AutoHotkey duplicate file $relative: using $best (of @list)\n";
            system("cp", "$modules/$best/$relative", "$target/$relative");
        }
    ' "$dependency_dir/modules" "$short_tree/d"
fi
cp -R "$source_dir/." "$short_tree/p/"

cat > "$short_tree/AutoHotkeyCheck.java" <<'AHKCHECK'
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.TimeUnit;
import java.util.regex.*;

/** See build-cygwin.sh. Arguments: compiler runtimeDir dependencyDir projectDir workDir */
public class AutoHotkeyCheck {

    static class ClassInfo {
        String name; String base = ""; String file;
        Map<String, Integer> methods = new HashMap<>();
        Map<String, Integer> staticMethods = new HashMap<>();
        Set<String> fields = new HashSet<>();
        Set<String> staticFields = new HashSet<>();
    }

    static final Pattern CLASS = Pattern.compile("^class\\s+(\\w+)(?:\\s+extends\\s+(\\w+))?", Pattern.MULTILINE);
    static final Pattern MEMBER_METHOD = Pattern.compile("^\\s*(static\\s+)?([A-Za-z_]\\w*)\\(([^)]*)\\)\\s*\\{\\s*$");
    static final Pattern MEMBER_FIELD = Pattern.compile("^\\s*(static\\s+)?([A-Za-z_]\\w*)\\s*:=");
    static final Pattern ISSUE = Pattern.compile("^(.*?) \\((\\d+)\\) : ==> (.*)$");

    final Map<String, ClassInfo> classes = new HashMap<>();
    final Map<String, Set<Integer>> allMethods = new HashMap<>();
    final Set<String> allFields = new HashSet<>();
    final List<String> errors = new ArrayList<>();

    static String key(String name) { return name.toLowerCase(Locale.ROOT); }

    static List<File> ahkFiles(File directory) {
        List<File> files = new ArrayList<>();
        if (directory.isDirectory()) {
            try (java.util.stream.Stream<Path> stream = Files.walk(directory.toPath())) {
                stream.filter(p -> p.toString().endsWith(".ahk")).sorted().forEach(p -> files.add(p.toFile()));
            } catch (IOException e) { throw new UncheckedIOException(e); }
        }
        return files;
    }

    static String read(File file) throws IOException { return new String(Files.readAllBytes(file.toPath()), StandardCharsets.UTF_8); }

    static Set<String> classNames(String text) {
        Set<String> names = new LinkedHashSet<>();
        Matcher matcher = CLASS.matcher(text);
        while (matcher.find()) names.add(key(matcher.group(1)));
        return names;
    }

    /** The text with the contents of strings and ; comments blanked (same length, same lines) */
    static String code(String text) {
        StringBuilder builder = new StringBuilder(text);
        boolean inString = false; char quote = 0; boolean lineStart = true;
        for (int i = 0; i < builder.length(); i++) {
            char c = builder.charAt(i);
            if (c == '\n') { inString = false; lineStart = true; continue; }
            if (inString) {
                if (c == '`') { builder.setCharAt(i, ' '); if (i + 1 < builder.length() && builder.charAt(i + 1) != '\n') builder.setCharAt(++i, ' '); continue; }
                if (c == quote) { inString = false; continue; }
                builder.setCharAt(i, ' ');
                continue;
            }
            if (c == '"' || c == '\'') { inString = true; quote = c; continue; }
            if (c == ';' && (lineStart || i == 0 || Character.isWhitespace(builder.charAt(i - 1)))) {
                while (i < builder.length() && builder.charAt(i) != '\n') { builder.setCharAt(i, ' '); i++; }
                i--; continue;
            }
            if (!Character.isWhitespace(c)) lineStart = false;
        }
        return builder.toString();
    }

    static int parameterCount(String parameters) {
        String trimmed = parameters.trim();
        if (trimmed.isEmpty()) return 0;
        if (trimmed.endsWith("*")) return -1;
        return trimmed.split(",").length;
    }

    void model(File file, String text) {
        String[] lines = code(text).split("\n", -1);
        ClassInfo current = null; int depth = 0;
        for (String line : lines) {
            if (depth == 0) {
                Matcher matcher = CLASS.matcher(line);
                if (matcher.find()) {
                    current = new ClassInfo(); current.name = matcher.group(1); current.file = file.getPath();
                    current.base = matcher.group(2) == null ? "" : matcher.group(2);
                    if (!classes.containsKey(key(current.name))) classes.put(key(current.name), current);
                }
            } else if (depth == 1 && current != null) {
                Matcher method = MEMBER_METHOD.matcher(line);
                Matcher field = MEMBER_FIELD.matcher(line);
                if (method.find()) {
                    int count = parameterCount(method.group(3));
                    (method.group(1) != null ? current.staticMethods : current.methods).put(key(method.group(2)), count);
                    allMethods.computeIfAbsent(key(method.group(2)), k -> new HashSet<>()).add(count);
                } else if (field.find()) {
                    (field.group(1) != null ? current.staticFields : current.fields).add(key(field.group(2)));
                    allFields.add(key(field.group(2)));
                }
            }
            for (int i = 0; i < line.length(); i++) {
                if (line.charAt(i) == '{') depth++;
                else if (line.charAt(i) == '}') { depth--; if (depth == 0) current = null; }
            }
        }
    }

    ClassInfo chainFind(String className, String member, int kind) {
        ClassInfo info = classes.get(key(className));
        for (int guard = 0; info != null && guard < 40; guard++) {
            boolean found;
            switch (kind) {
                case 0: found = info.methods.containsKey(member) || info.staticMethods.containsKey(member); break;
                case 1: found = info.staticMethods.containsKey(member) || info.methods.containsKey(member); break;
                default: found = info.fields.contains(member) || info.staticFields.contains(member); break;
            }
            if (found) return info;
            info = classes.get(key(info.base));
        }
        return null;
    }

    Integer chainCount(String className, String member) {
        ClassInfo info = classes.get(key(className));
        for (int guard = 0; info != null && guard < 40; guard++) {
            if (info.methods.containsKey(member)) return info.methods.get(member);
            if (info.staticMethods.containsKey(member)) return info.staticMethods.get(member);
            info = classes.get(key(info.base));
        }
        return null;
    }

    /** The argument count of the call whose ( is at open, or -2 when it does not close on the line */
    static int argumentCount(String line, int open) {
        int depth = 0; int count = 0; boolean any = false;
        for (int i = open + 1; i < line.length(); i++) {
            char c = line.charAt(i);
            if (c == '(' || c == '[' || c == '{') depth++;
            else if (c == ')' || c == ']' || c == '}') { if (depth == 0) return any ? count + 1 : 0; depth--; }
            else if (c == ',' && depth == 0) count++;
            else if (!Character.isWhitespace(c)) any = true;
        }
        return -2;
    }

    static final Pattern MEMBER_USE = Pattern.compile("([A-Za-z_]\\w*|\\)|\\])\\s*\\.\\s*([A-Za-z_]\\w*)(\\s*\\()?");
    static final Set<String> BUILT_IN_MEMBERS = new HashSet<>(Arrays.asList("length", "prototype", "__class", "base", "push", "pop",
        "has", "insertat", "removeat", "clone", "capacity", "count", "delete", "get", "set", "ptr", "size", "message", "extra",
        "what", "file", "line", "stack", "call", "bind", "name", "minparams", "maxparams", "isvariadic", "hasprop", "hasmethod",
        "defineprop", "ownprops", "hasownprop", "getownpropdesc", "deleteprop", "getmethod", "hasbase", "isbuiltin", "default"));

    void strict(File file, String text) {
        String[] lines = code(text).split("\n", -1);
        String[] raw = text.split("\n", -1);
        String currentClass = null; int depth = 0;
        for (int number = 0; number < lines.length; number++) {
            String line = lines[number];
            if (depth == 0) {
                Matcher matcher = CLASS.matcher(line);
                if (matcher.find()) currentClass = matcher.group(1);
            }
            if (raw[number].contains("JR.todo(")) error(file, number, "not converted: " + raw[number].trim());
            Matcher use = MEMBER_USE.matcher(line);
            while (use.find()) {
                String receiver = use.group(1);
                String member = key(use.group(2));
                boolean isCall = use.group(3) != null;
                if (BUILT_IN_MEMBERS.contains(member)) continue;
                if (Character.isDigit(receiver.charAt(0))) continue;
                String receiverKey = key(receiver);
                String chainClass = null;
                if (receiverKey.equals("this") && currentClass != null) chainClass = currentClass;
                else if (receiverKey.equals("super") && currentClass != null) chainClass = classes.containsKey(key(currentClass)) ? classes.get(key(currentClass)).base : null;
                else if (classes.containsKey(receiverKey) && !receiver.startsWith("l_")) chainClass = receiver;
                if (isCall) {
                    int arguments = argumentCount(line, use.end() - 1);
                    if (chainClass != null) {
                        Integer count = chainCount(chainClass, member);
                        if (count == null) { error(file, number, "method " + use.group(2) + " is not defined by " + chainClass + " or its base classes"); continue; }
                        if (count >= 0 && arguments >= 0 && count != arguments) error(file, number, "method " + use.group(2) + " of " + chainClass + " takes " + count + " arguments, called with " + arguments);
                    } else {
                        Set<Integer> counts = allMethods.get(member);
                        if (counts == null) { error(file, number, "method " + use.group(2) + " is not defined by any class"); continue; }
                        if (arguments >= 0 && !counts.contains(arguments) && !counts.contains(-1)) error(file, number, "method " + use.group(2) + " takes " + counts + " arguments, called with " + arguments);
                    }
                } else if (member.startsWith("f_") || member.equals("jouter")) {
                    if (chainClass != null) {
                        if (chainFind(chainClass, member, 2) == null) error(file, number, "field " + use.group(2) + " is not declared by " + chainClass + " or its base classes");
                    } else if (!allFields.contains(member)) {
                        error(file, number, "field " + use.group(2) + " is not declared by any class");
                    }
                }
            }
            for (int i = 0; i < line.length(); i++) {
                if (line.charAt(i) == '{') depth++;
                else if (line.charAt(i) == '}') { depth--; if (depth == 0) currentClass = null; }
            }
        }
    }

    void error(File file, int line, String message) {
        errors.add("AHKCHECK ERROR " + file.getPath() + " (" + (line + 1) + "): " + message);
    }

    static String run(String compiler, File main) throws Exception {
        return run(Arrays.asList(compiler, "/ErrorStdOut=UTF-8", "/Validate", main.getPath()), 300);
    }

    /** The output of the command, or null when it did not end within the seconds (it is stopped) */
    static String run(List<String> command, int seconds) throws Exception {
        ProcessBuilder builder = new ProcessBuilder(command);
        builder.redirectErrorStream(true);

        Process process = builder.start();
        process.getOutputStream().close();
        ByteArrayOutputStream output = new ByteArrayOutputStream();
        Thread reader = new Thread(() -> { try { process.getInputStream().transferTo(output); } catch (IOException e) { } });
        reader.start();
        if (!process.waitFor(seconds, TimeUnit.SECONDS)) {
            process.descendants().forEach(ProcessHandle::destroyForcibly);
            process.destroyForcibly();
            if (command.contains("/Validate")) throw new IOException("AutoHotkey /Validate timed out");
            return null;
        }
        reader.join();
        return output.toString(StandardCharsets.UTF_8).replace("\r", "");
    }

    /** The run script: the driver first (a class is initialized when it is first referenced, or when the flow of the
     * auto-execute section reaches its definition, so the driver runs before the #Includes), then the same files as the
     * load check. Each project class in file order is referenced inside try (its static variables and static __New run,
     * the Java static initialization); an exception one leaves is reported and reset and the run goes on. */
    static String runScript(List<File> includes, List<String> projectClasses) {
        StringBuilder script = new StringBuilder("#Requires AutoHotkey v2.0\n#Warn All, Off\n#NoTrayIcon\n");
        script.append("OnError(JCheckOnError)\nJCheckRun()\nExitApp(0)\n\n");
        script.append("JCheckOnError(jcError, jcMode) {\n");
        script.append("    FileAppend(\"AHKCHECK ERROR uncaught \" . JCheckText(jcError) . \"`n\", \"*\")\n");
        script.append("    ExitApp(3)\n}\n");
        script.append("JCheckText(jcError) {\n");
        script.append("    try {\n");
        script.append("        jcThrowable := JR.caught(jcError)\n");
        script.append("        jcMessage := jcThrowable.getMessage_0()\n");
        script.append("        jcText := jcThrowable.__Class . ((jcMessage == JNull) ? \"\" : \": \" . JR.str(jcMessage))\n");
        script.append("    } catch Any {\n");
        script.append("        jcText := Type(jcError)\n");
        script.append("    }\n");
        script.append("    if (jcError is Error)\n");
        script.append("        jcText .= \" (\" . jcError.What . \" \" . jcError.File . \" (\" . jcError.Line . \"))\"\n");
        script.append("    return StrReplace(StrReplace(jcText, \"`r\", \" \"), \"`n\", \" \")\n}\n");
        script.append("JCheckInit(jcName) {\n");
        script.append("    try {\n");
        script.append("        jcReference := %jcName%\n");
        script.append("        return 0\n");
        script.append("    } catch Any as jcError {\n");
        script.append("        FileAppend(\"AutoHotkey static initializer \" . jcName . \" left exception (reported and reset, the check goes on): \" . JCheckText(jcError) . \"`n\", \"*\")\n");
        script.append("        return 1\n");
        script.append("    }\n}\n");
        script.append("JCheckRun() {\n    JR.setup()\n    jcLeft := 0\n");
        for (String name : projectClasses) script.append("    jcLeft += JCheckInit(\"").append(name).append("\")\n");
        script.append("    FileAppend(\"AutoHotkey static initializers run: ").append(projectClasses.size()).append(" (\" . jcLeft . \" left an exception)`n\", \"*\")\n");
        script.append("    FileAppend(\"AHKCHECK DONE`n\", \"*\")\n}\n\n");
        for (File f : includes) script.append("#Include ").append(f.getPath()).append('\n');
        return script.toString();
    }

    public static void main(String[] args) throws Exception {
        String compiler = args[0];
        File runtime = new File(args[1]), dependencies = new File(args[2]), project = new File(args[3]), work = new File(args[4]);
        AutoHotkeyCheck check = new AutoHotkeyCheck();
        List<File> projectFiles = ahkFiles(project);
        Set<String> taken = new HashSet<>();
        for (File file : projectFiles) taken.addAll(classNames(read(file)));
        List<File> runtimeFiles = new ArrayList<>();
        for (File file : ahkFiles(runtime)) {
            Set<String> names = classNames(read(file));
            if (!Collections.disjoint(names, taken) && !names.isEmpty()) continue;
            taken.addAll(names); runtimeFiles.add(file);
        }
        // allbinary_java.ahk (the core) first
        runtimeFiles.sort(Comparator.comparing((File f) -> !f.getName().equals("allbinary_java.ahk")).thenComparing(File::getPath));
        List<File> dependencyFiles = new ArrayList<>();
        int replaced = 0;
        for (File file : ahkFiles(dependencies)) {
            Set<String> names = classNames(read(file));
            if (!Collections.disjoint(names, taken)) { replaced++; continue; }
            taken.addAll(names); dependencyFiles.add(file);
        }
        Set<String> projectPaths = new HashSet<>(); for (File f : projectFiles) projectPaths.add(key(f.getPath()));
        Set<String> dependencyPaths = new HashSet<>(); for (File f : dependencyFiles) dependencyPaths.add(key(f.getPath()));
        File main = new File(work, "jmain.ahk");
        int leftOut = 0;
        String output = "";
        for (int attempt = 0; attempt < 400; attempt++) {
            StringBuilder script = new StringBuilder("#Requires AutoHotkey v2.0\n#Warn All, StdOut\n");
            for (File f : runtimeFiles) script.append("#Include ").append(f.getPath()).append('\n');
            for (File f : dependencyFiles) script.append("#Include ").append(f.getPath()).append('\n');
            for (File f : projectFiles) script.append("#Include ").append(f.getPath()).append('\n');
            script.append("ExitApp\n");
            Files.write(main.toPath(), script.toString().getBytes(StandardCharsets.UTF_8));
            output = run(compiler, main);
            List<String[]> issues = new ArrayList<>();
            String[] outputLines = output.split("\n");
            for (int i = 0; i < outputLines.length; i++) {
                Matcher matcher = ISSUE.matcher(outputLines[i]);
                if (matcher.find()) {
                    String detail = matcher.group(3);
                    if (i + 1 < outputLines.length && outputLines[i + 1].trim().startsWith("Specifically:")) detail = detail + " " + outputLines[i + 1].trim();
                    issues.add(new String[] {matcher.group(1), matcher.group(2), detail});
                }
            }
            if (issues.isEmpty() && !output.trim().isEmpty()) {
                check.errors.add("AHKCHECK ERROR AutoHotkey: " + output.trim());
            }
            Set<String> dependencyProblems = new LinkedHashSet<>();
            for (String[] issue : issues) {
                if (dependencyPaths.contains(key(issue[0]))) dependencyProblems.add(key(issue[0]));
            }
            if (!dependencyProblems.isEmpty()) {
                for (String[] issue : issues) {
                    if (dependencyProblems.contains(key(issue[0]))) System.out.println("AHKCHECK DEPENDENCY " + issue[0] + " (" + issue[1] + "): " + issue[2]);
                }
                dependencyFiles.removeIf(f -> dependencyProblems.contains(key(f.getPath())));
                dependencyPaths.removeAll(dependencyProblems);
                leftOut += dependencyProblems.size();
                continue;
            }
            for (String[] issue : issues) check.errors.add("AHKCHECK ERROR " + issue[0] + " (" + issue[1] + "): " + issue[2]);
            break;
        }
        // Tier 3: run every project class's static initializer (the loaded script, without /Validate). Every report
        // reaches the log (an exception one leaves is reported, not a failure, like Java without a device); the count
        // line must be there.
        if (check.errors.isEmpty()) {
            List<String> projectClasses = new ArrayList<>();
            for (File f : projectFiles) {
                Matcher matcher = CLASS.matcher(read(f));
                while (matcher.find()) projectClasses.add(matcher.group(1));
            }
            List<File> includes = new ArrayList<>(runtimeFiles); includes.addAll(dependencyFiles); includes.addAll(projectFiles);
            File runMain = new File(work, "jrun.ahk");
            Files.write(runMain.toPath(), runScript(includes, projectClasses).getBytes(StandardCharsets.UTF_8));
            String runOutput = run(Arrays.asList(compiler, "/ErrorStdOut=UTF-8", runMain.getPath()), 900);
            if (runOutput == null) {
                check.errors.add("AHKCHECK ERROR the static initializer run did not end in 900 s");
            } else {
                boolean done = false, counted = false;
                for (String line : runOutput.split("\n")) {
                    if (line.startsWith("AHKCHECK DONE")) { done = true; continue; }
                    if (line.startsWith("AutoHotkey static initializers run: ")) { counted = true; System.out.println(line); continue; }
                    if (line.startsWith("AutoHotkey static initializer ")) { System.out.println(line); continue; }
                    if (line.startsWith("AHKCHECK ERROR")) { check.errors.add(line); continue; }
                    if (ISSUE.matcher(line).find()) check.errors.add("AHKCHECK ERROR run: " + line);
                }
                if (!done && check.errors.isEmpty()) check.errors.add("AHKCHECK ERROR the static initializer run did not finish: " + runOutput.trim());
                if (done && !counted) check.errors.add("AHKCHECK ERROR the run printed no AutoHotkey static initializers run: line");
            }
        }
        if (check.errors.isEmpty()) {
            List<File> all = new ArrayList<>(projectFiles); all.addAll(runtimeFiles); all.addAll(dependencyFiles);
            for (File f : all) check.model(f, read(f));
            for (File f : projectFiles) check.strict(f, read(f));
        }
        for (String error : check.errors) System.out.println(error);
        System.out.println("AutoHotkey check: " + projectFiles.size() + " project files, " + runtimeFiles.size() + " runtime files, "
            + dependencyFiles.size() + " dependency files (" + replaced + " replaced by this project, " + leftOut + " left out), "
            + check.errors.size() + " errors");
        System.exit(check.errors.isEmpty() ? 0 : 1);
    }
}
AHKCHECK

java_command="java"
if [ -n "${JAVA_HOME:-}" ] && [ -x "$(cygpath -u "$JAVA_HOME")/bin/java" ]; then java_command="$(cygpath -u "$JAVA_HOME")/bin/java"; fi

output="$("$java_command" "$(cygpath -w "$short_tree/AutoHotkeyCheck.java")" "$compiler" \
    "$(cygpath -w "$short_tree/r")" "$(cygpath -w "$short_tree/d")" "$(cygpath -w "$short_tree/p")" "$(cygpath -w "$short_tree")" < /dev/null 2>&1 | tr -d '\r')"
status=$?
short_windows="$(cygpath -w "$short_tree")"
strip() { AHK_TREE="$short_windows" awk '{ t = ENVIRON["AHK_TREE"]; while ((i = index($0, t)) > 0) $0 = substr($0, 1, i - 1) substr($0, i + length(t)); print }'; }
echo "$output" | grep -v '^AHKCHECK DEPENDENCY' | grep -v '^AHKCHECK ERROR' | strip
dependency_problems="$(echo "$output" | grep -c '^AHKCHECK DEPENDENCY')"
if [ "$dependency_problems" != "0" ]; then
    echo "AutoHotkey dependency problems (files left out, optional dependencies): $dependency_problems"
    echo "$output" | grep '^AHKCHECK DEPENDENCY' | head -5 | strip
fi
problems="$(echo "$output" | grep '^AHKCHECK ERROR')"
if [ -z "$problems" ] && [ "$status" = "0" ] && echo "$output" | grep -q '^AutoHotkey check: ' \
    && echo "$output" | grep -q '^AutoHotkey static initializers run: '; then
    echo "AutoHotkey loaded: $artifact"
    exit 0
fi
echo "$problems" | head -${AHKCHECK_SHOW:-60} | strip
echo "AutoHotkey build failed: $artifact" >&2
if [ "$fail_on_error" = "true" ]; then
    exit 1
fi
exit 0
