.class public Lorg/htmlcleaner/CommandLine;
.super Ljava/lang/Object;
.source "CommandLine.java"


# static fields
.field private static final OMITXMLDECL:Ljava/lang/String; = "omitxmldecl"

.field private static final className:Ljava/lang/String; = "org.htmlcleaner.CommandLine"

.field private static final logger:Ljava/util/logging/Logger;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 78
    const-class v0, Lorg/htmlcleaner/CommandLine;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    .line 79
    invoke-static {v0}, Ljava/util/logging/Logger;->getLogger(Ljava/lang/String;)Ljava/util/logging/Logger;

    move-result-object v0

    sput-object v0, Lorg/htmlcleaner/CommandLine;->logger:Ljava/util/logging/Logger;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 59
    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p0, v2

    const/16 v4, 0x3d

    .line 60
    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    if-ltz v4, :cond_0

    .line 62
    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    .line 63
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    .line 65
    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object p2
.end method

.method public static main([Ljava/lang/String;)V
    .locals 31
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lorg/htmlcleaner/XPatherException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 82
    const-string v1, "src"

    const-string v2, ""

    invoke-static {v0, v1, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 83
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 84
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "Usage: java -jar htmlcleanerXX.jar src=<url | file> [incharset=<charset>] [dest=<file>] [outcharset=<charset>] [taginfofile=<file>] [options...]"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 86
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    invoke-virtual {v3, v2}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 87
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string/jumbo v4, "where options include:"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 88
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    outputtype=simple* | compact | browser-compact | pretty"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 89
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    advancedxmlescape=true* | false"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 90
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    usecdata=true* | false"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 91
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    specialentities=true* | false"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 92
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    unicodechars=true* | false"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 93
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    omitunknowntags=true | false*"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 94
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    treatunknowntagsascontent=true | false*"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 95
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    omitdeprtags=true | false*"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 96
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    treatdeprtagsascontent=true | false*"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 97
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    omitcomments=true | false*"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 98
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    omitxmldecl=true* | false"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 99
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    omitdoctypedecl=true* | false"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 100
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    omithtmlenvelope=true | false*"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 101
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    useemptyelementtags=true* | false"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 102
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    allowmultiwordattributes=true* | false"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 103
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    allowhtmlinsideattributes=true | false*"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 104
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    ignoreqe=true | false*"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 105
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    namespacesaware=true* | false"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 106
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    hyphenreplacement=<string value> [=]"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 107
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    prunetags=<string value> []"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 108
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    booleanatts=self* | empty | true"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 109
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    nodebyxpath=<xpath expression>"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 110
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    t:<sourcetagX>[=<desttag>[,<preserveatts>]]"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    .line 111
    sget-object v3, Ljava/lang/System;->err:Ljava/io/PrintStream;

    const-string v4, "    t:<sourcetagX>.<destattrY>[=<template>]"

    invoke-virtual {v3, v4}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    const/4 v3, 0x1

    .line 112
    invoke-static {v3}, Ljava/lang/System;->exit(I)V

    .line 115
    :cond_0
    const-string v3, "incharset"

    invoke-static {v0, v3, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 116
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, "UTF-8"

    if-eqz v4, :cond_1

    move-object v3, v5

    .line 120
    :cond_1
    const-string v4, "outcharset"

    invoke-static {v0, v4, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 121
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_0

    :cond_2
    move-object v5, v4

    .line 125
    :goto_0
    const-string v4, "dest"

    invoke-static {v0, v4, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 126
    const-string v6, "outputtype"

    invoke-static {v0, v6, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 127
    const-string v7, "advancedxmlescape"

    invoke-static {v0, v7, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 128
    const-string/jumbo v8, "usecdata"

    invoke-static {v0, v8, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 129
    const-string v9, "specialentities"

    invoke-static {v0, v9, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 130
    const-string/jumbo v10, "unicodechars"

    invoke-static {v0, v10, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 131
    const-string v11, "omitunknowntags"

    invoke-static {v0, v11, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 132
    const-string/jumbo v12, "treatunknowntagsascontent"

    invoke-static {v0, v12, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 133
    const-string v13, "omitdeprtags"

    invoke-static {v0, v13, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 134
    const-string/jumbo v14, "treatdeprtagsascontent"

    invoke-static {v0, v14, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 135
    const-string v15, "omitcomments"

    invoke-static {v0, v15, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v16, v5

    .line 136
    const-string v5, "omitxmldecl"

    invoke-static {v0, v5, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v17, v6

    .line 137
    const-string v6, "omitdoctypedecl"

    invoke-static {v0, v6, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v18, v4

    .line 138
    const-string v4, "omithtmlenvelope"

    invoke-static {v0, v4, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v19, v3

    .line 139
    const-string/jumbo v3, "useemptyelementtags"

    invoke-static {v0, v3, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v20, v1

    .line 140
    const-string v1, "allowmultiwordattributes"

    invoke-static {v0, v1, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v21, v1

    .line 141
    const-string v1, "allowhtmlinsideattributes"

    invoke-static {v0, v1, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v22, v1

    .line 142
    const-string v1, "ignoreqe"

    invoke-static {v0, v1, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v23, v1

    .line 143
    const-string v1, "namespacesaware"

    invoke-static {v0, v1, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v24, v1

    .line 144
    const-string v1, "hyphenreplacement"

    invoke-static {v0, v1, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v25, v1

    .line 145
    const-string v1, "prunetags"

    invoke-static {v0, v1, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v26, v1

    .line 146
    const-string v1, "booleanatts"

    invoke-static {v0, v1, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v27, v1

    .line 147
    const-string v1, "nodebyxpath"

    invoke-static {v0, v1, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v28, v1

    .line 151
    const-string v1, "taginfofile"

    invoke-static {v0, v1, v2}, Lorg/htmlcleaner/CommandLine;->getArgValue([Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 152
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v29

    if-nez v29, :cond_3

    .line 153
    new-instance v0, Lorg/htmlcleaner/HtmlCleaner;

    move-object/from16 v29, v3

    new-instance v3, Lorg/htmlcleaner/ConfigFileTagProvider;

    move-object/from16 v30, v4

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v3, v4}, Lorg/htmlcleaner/ConfigFileTagProvider;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v3}, Lorg/htmlcleaner/HtmlCleaner;-><init>(Lorg/htmlcleaner/ITagInfoProvider;)V

    goto :goto_1

    :cond_3
    move-object/from16 v29, v3

    move-object/from16 v30, v4

    .line 155
    new-instance v0, Lorg/htmlcleaner/HtmlCleaner;

    invoke-direct {v0}, Lorg/htmlcleaner/HtmlCleaner;-><init>()V

    .line 158
    :goto_1
    invoke-virtual {v0}, Lorg/htmlcleaner/HtmlCleaner;->getProperties()Lorg/htmlcleaner/CleanerProperties;

    move-result-object v1

    .line 160
    new-instance v3, Lorg/htmlcleaner/audit/HtmlModificationListenerLogger;

    sget-object v4, Lorg/htmlcleaner/CommandLine;->logger:Ljava/util/logging/Logger;

    invoke-direct {v3, v4}, Lorg/htmlcleaner/audit/HtmlModificationListenerLogger;-><init>(Ljava/util/logging/Logger;)V

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->addHtmlModificationListener(Lorg/htmlcleaner/audit/HtmlModificationListener;)V

    .line 162
    invoke-virtual {v2, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    .line 163
    invoke-static {v11}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setOmitUnknownTags(Z)V

    .line 166
    :cond_4
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    .line 167
    invoke-static {v12}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setTreatUnknownTagsAsContent(Z)V

    .line 170
    :cond_5
    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 171
    invoke-static {v13}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setOmitDeprecatedTags(Z)V

    .line 174
    :cond_6
    invoke-virtual {v2, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    .line 175
    invoke-static {v14}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setTreatDeprecatedTagsAsContent(Z)V

    .line 178
    :cond_7
    invoke-virtual {v2, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 179
    invoke-static {v7}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setAdvancedXmlEscape(Z)V

    .line 182
    :cond_8
    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9

    .line 183
    invoke-static {v8}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setUseCdataForScriptAndStyle(Z)V

    .line 186
    :cond_9
    invoke-virtual {v2, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    .line 187
    invoke-static {v9}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setTranslateSpecialEntities(Z)V

    .line 190
    :cond_a
    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_b

    .line 191
    invoke-static {v10}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setRecognizeUnicodeChars(Z)V

    .line 194
    :cond_b
    invoke-virtual {v2, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_c

    .line 195
    invoke-static {v15}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setOmitComments(Z)V

    .line 198
    :cond_c
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_d

    .line 199
    invoke-static {v5}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setOmitXmlDeclaration(Z)V

    .line 202
    :cond_d
    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_e

    .line 203
    invoke-static {v6}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setOmitDoctypeDeclaration(Z)V

    :cond_e
    move-object/from16 v3, v30

    .line 206
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f

    .line 207
    invoke-static {v3}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setOmitHtmlEnvelope(Z)V

    :cond_f
    move-object/from16 v3, v29

    .line 210
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_10

    .line 211
    invoke-static {v3}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setUseEmptyElementTags(Z)V

    :cond_10
    move-object/from16 v3, v21

    .line 214
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_11

    .line 215
    invoke-static {v3}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setAllowMultiWordAttributes(Z)V

    :cond_11
    move-object/from16 v3, v22

    .line 218
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_12

    .line 219
    invoke-static {v3}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setAllowHtmlInsideAttributes(Z)V

    :cond_12
    move-object/from16 v3, v23

    .line 222
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_13

    .line 223
    invoke-static {v3}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setIgnoreQuestAndExclam(Z)V

    :cond_13
    move-object/from16 v3, v24

    .line 226
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_14

    .line 227
    invoke-static {v3}, Lorg/htmlcleaner/CommandLine;->toBoolean(Ljava/lang/String;)Z

    move-result v3

    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setNamespacesAware(Z)V

    :cond_14
    move-object/from16 v3, v25

    .line 230
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_15

    .line 231
    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setHyphenReplacementInComment(Ljava/lang/String;)V

    :cond_15
    move-object/from16 v3, v26

    .line 234
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_16

    .line 235
    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setPruneTags(Ljava/lang/String;)V

    :cond_16
    move-object/from16 v3, v27

    .line 238
    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_17

    .line 239
    invoke-virtual {v1, v3}, Lorg/htmlcleaner/CleanerProperties;->setBooleanAttributeValues(Ljava/lang/String;)V

    .line 243
    :cond_17
    new-instance v3, Ljava/util/TreeMap;

    invoke-direct {v3}, Ljava/util/TreeMap;-><init>()V

    move-object/from16 v4, p0

    .line 244
    array-length v5, v4

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_2
    if-ge v7, v5, :cond_1b

    aget-object v8, v4, v7

    .line 246
    const-string v9, "t:"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1a

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v10, 0x2

    if-le v9, v10, :cond_1a

    .line 247
    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0x3d

    .line 248
    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    if-gtz v9, :cond_18

    move-object v10, v8

    goto :goto_3

    .line 249
    :cond_18
    invoke-virtual {v8, v6, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    :goto_3
    if-gtz v9, :cond_19

    const/4 v8, 0x0

    goto :goto_4

    :cond_19
    add-int/lit8 v9, v9, 0x1

    .line 250
    invoke-virtual {v8, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 251
    :goto_4
    invoke-interface {v3, v10, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1a
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 254
    :cond_1b
    invoke-virtual {v0, v3}, Lorg/htmlcleaner/HtmlCleaner;->initCleanerTransformations(Ljava/util/Map;)V

    .line 256
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    .line 260
    invoke-virtual/range {v20 .. v20}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    .line 261
    const-string v7, "http://"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1d

    const-string v7, "https://"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_1c

    goto :goto_5

    .line 264
    :cond_1c
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object/from16 v8, v19

    invoke-virtual {v0, v7, v8}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/io/File;Ljava/lang/String;)Lorg/htmlcleaner/TagNode;

    move-result-object v0

    goto :goto_6

    :cond_1d
    :goto_5
    move-object/from16 v8, v19

    .line 262
    new-instance v7, Ljava/net/URL;

    invoke-direct {v7, v5}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v7, v8}, Lorg/htmlcleaner/HtmlCleaner;->clean(Ljava/net/URL;Ljava/lang/String;)Lorg/htmlcleaner/TagNode;

    move-result-object v0

    :goto_6
    move-object/from16 v5, v28

    .line 269
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_20

    .line 270
    invoke-virtual {v0, v5}, Lorg/htmlcleaner/TagNode;->evaluateXPath(Ljava/lang/String;)[Ljava/lang/Object;

    move-result-object v5

    .line 272
    :goto_7
    array-length v7, v5

    if-ge v6, v7, :cond_1f

    .line 273
    aget-object v7, v5, v6

    instance-of v8, v7, Lorg/htmlcleaner/TagNode;

    if-eqz v8, :cond_1e

    .line 274
    check-cast v7, Lorg/htmlcleaner/TagNode;

    .line 275
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v8, "Node successfully found by XPath."

    invoke-virtual {v0, v8}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    move-object v0, v7

    goto :goto_8

    :cond_1e
    add-int/lit8 v6, v6, 0x1

    goto :goto_7

    .line 279
    :cond_1f
    :goto_8
    array-length v5, v5

    if-ne v6, v5, :cond_20

    .line 280
    sget-object v5, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v6, "Node not found by XPath expression - whole html tree is going to be serialized!"

    invoke-virtual {v5, v6}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_20
    if-eqz v18, :cond_22

    .line 285
    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    goto :goto_9

    .line 288
    :cond_21
    new-instance v2, Ljava/io/FileOutputStream;

    move-object/from16 v5, v18

    invoke-direct {v2, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    goto :goto_a

    .line 286
    :cond_22
    :goto_9
    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    .line 291
    :goto_a
    const-string v5, "compact"

    move-object/from16 v6, v17

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_23

    .line 292
    new-instance v5, Lorg/htmlcleaner/CompactXmlSerializer;

    invoke-direct {v5, v1}, Lorg/htmlcleaner/CompactXmlSerializer;-><init>(Lorg/htmlcleaner/CleanerProperties;)V

    move-object/from16 v7, v16

    invoke-virtual {v5, v0, v2, v7}, Lorg/htmlcleaner/CompactXmlSerializer;->writeXmlToStream(Lorg/htmlcleaner/TagNode;Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_b

    :cond_23
    move-object/from16 v7, v16

    .line 293
    const-string v5, "browser-compact"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_24

    .line 294
    new-instance v5, Lorg/htmlcleaner/BrowserCompactXmlSerializer;

    invoke-direct {v5, v1}, Lorg/htmlcleaner/BrowserCompactXmlSerializer;-><init>(Lorg/htmlcleaner/CleanerProperties;)V

    invoke-virtual {v5, v0, v2, v7}, Lorg/htmlcleaner/BrowserCompactXmlSerializer;->writeXmlToStream(Lorg/htmlcleaner/TagNode;Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_b

    .line 295
    :cond_24
    const-string v5, "pretty"

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_25

    .line 296
    new-instance v5, Lorg/htmlcleaner/PrettyXmlSerializer;

    invoke-direct {v5, v1}, Lorg/htmlcleaner/PrettyXmlSerializer;-><init>(Lorg/htmlcleaner/CleanerProperties;)V

    invoke-virtual {v5, v0, v2, v7}, Lorg/htmlcleaner/PrettyXmlSerializer;->writeXmlToStream(Lorg/htmlcleaner/TagNode;Ljava/io/OutputStream;Ljava/lang/String;)V

    goto :goto_b

    .line 298
    :cond_25
    new-instance v5, Lorg/htmlcleaner/SimpleXmlSerializer;

    invoke-direct {v5, v1}, Lorg/htmlcleaner/SimpleXmlSerializer;-><init>(Lorg/htmlcleaner/CleanerProperties;)V

    invoke-virtual {v5, v0, v2, v7}, Lorg/htmlcleaner/SimpleXmlSerializer;->writeXmlToStream(Lorg/htmlcleaner/TagNode;Ljava/io/OutputStream;Ljava/lang/String;)V

    .line 301
    :goto_b
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Finished successfully in "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    sub-long/2addr v5, v3

    invoke-virtual {v1, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "ms."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method private static toBoolean(Ljava/lang/String;)Z
    .locals 1

    if-eqz p0, :cond_1

    .line 75
    const-string v0, "on"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string/jumbo v0, "true"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string/jumbo v0, "yes"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
