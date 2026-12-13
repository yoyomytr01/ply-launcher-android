.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller;
.super Ljava/lang/Object;
.source "ModpackInstaller.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$InstallFunction;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static importModpack(Ljava/io/File;ILnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$InstallFunction;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 23
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 83
    const-string/jumbo v2, "version"

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Object;

    const-string v5, "install_modpack"

    const/4 v6, 0x1

    const v7, 0x7f1000db

    invoke-static {v5, v6, v7, v4}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    if-eqz v0, :cond_c

    .line 87
    const-string v4, "Unknown API source: "

    if-eqz v1, :cond_1

    if-ne v1, v6, :cond_0

    .line 90
    const-string v7, "manifest.json"

    goto :goto_0

    .line 95
    :cond_0
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 93
    :cond_1
    const-string v7, "modrinth.index.json"

    .line 98
    :goto_0
    new-instance v8, Ljava/util/zip/ZipFile;

    invoke-direct {v8, v0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    invoke-static {v8, v7}, Lnet/kdt/pojavlaunch/utils/ZipUtils;->getEntryStream(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v7

    invoke-static {v7}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/google/gson/JsonParser;->parseString(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v7

    .line 99
    invoke-virtual {v7}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v7

    const v8, 0x7f1000da

    .line 102
    new-array v9, v3, [Ljava/lang/Object;

    invoke-static {v5, v6, v8, v9}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    .line 107
    const-string v8, "minecraft"

    const-string v9, "name"

    const-string v10, ""

    if-eqz v1, :cond_3

    if-ne v1, v6, :cond_2

    .line 110
    :try_start_0
    invoke-virtual {v7, v9}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2

    .line 111
    :try_start_1
    invoke-virtual {v7, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v4

    invoke-virtual {v4}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 112
    :try_start_2
    invoke-virtual {v7, v8}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v7

    invoke-virtual {v7}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v7

    invoke-virtual {v7, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v10
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_1

    :catch_0
    nop

    goto :goto_1

    :catch_1
    nop

    move-object v4, v10

    goto :goto_1

    :catch_2
    nop

    move-object v1, v10

    move-object v4, v1

    goto :goto_1

    .line 123
    :cond_2
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 117
    :cond_3
    :try_start_3
    invoke-virtual {v7, v9}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v1
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_2

    .line 118
    :try_start_4
    const-string/jumbo v2, "versionId"

    invoke-virtual {v7, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v4
    :try_end_4
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_1

    .line 119
    :try_start_5
    const-string v2, "dependencies"

    invoke-virtual {v7, v2}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    invoke-virtual {v2, v8}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v10
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0

    .line 125
    :goto_1
    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticBackport6;->m(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b

    invoke-static {v4}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticBackport6;->m(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b

    invoke-static {v10}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticBackport6;->m(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 128
    const-string v2, "SHA-1"

    invoke-static {v2}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v2

    .line 130
    new-instance v7, Ljava/security/DigestInputStream;

    new-instance v8, Ljava/io/FileInputStream;

    invoke-direct {v8, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v7, v8, v2}, Ljava/security/DigestInputStream;-><init>(Ljava/io/InputStream;Ljava/security/MessageDigest;)V

    .line 131
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->length()J

    move-result-wide v8

    const/high16 v11, 0x40000

    .line 133
    new-array v11, v11, [B

    const-wide/16 v14, 0x0

    .line 135
    :goto_2
    invoke-virtual {v7, v11}, Ljava/security/DigestInputStream;->read([B)I

    move-result v12

    const/4 v13, -0x1

    const/4 v3, 0x2

    if-ne v12, v13, :cond_7

    .line 143
    invoke-virtual {v7}, Ljava/security/DigestInputStream;->close()V

    .line 144
    invoke-virtual {v2}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v2

    .line 145
    new-instance v7, Ljava/lang/StringBuilder;

    array-length v8, v2

    mul-int/lit8 v8, v8, 0x2

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 146
    array-length v8, v2

    const/4 v9, 0x0

    :goto_3
    if-ge v9, v8, :cond_4

    aget-byte v11, v2, v9

    .line 147
    invoke-static {v11}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v11

    new-array v12, v6, [Ljava/lang/Object;

    const/4 v13, 0x0

    aput-object v11, v12, v13

    const-string v11, "%02x"

    invoke-static {v11, v12}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :cond_4
    const/4 v13, 0x0

    .line 149
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v7, 0x5

    .line 150
    new-array v7, v7, [Ljava/lang/CharSequence;

    aput-object v1, v7, v13

    aput-object v4, v7, v6

    const-string v4, "for"

    aput-object v4, v7, v3

    const/4 v3, 0x3

    aput-object v10, v7, v3

    const/4 v3, 0x4

    aput-object v2, v7, v3

    const-string v2, " "

    invoke-static {v2, v7}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticBackport6;->m(Ljava/lang/CharSequence;[Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    .line 151
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    const-string v3, "[\\\\/:*?\"<>| \\t\\n]"

    const-string v4, "_"

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 154
    new-instance v3, Ljava/io/File;

    sget-object v4, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "custom_instances/"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v4, v6}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    move-object/from16 v13, p2

    invoke-interface {v13, v0, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$InstallFunction;->installModpack(Ljava/io/File;Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object v0

    .line 155
    invoke-static {v5}, Lcom/kdt/mcgui/ProgressLayout;->clearProgress(Ljava/lang/String;)V

    .line 158
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->getDefaultProfile()Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    move-result-object v3

    .line 159
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "./custom_instances/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    .line 160
    iput-object v1, v3, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->name:Ljava/lang/String;

    .line 161
    invoke-static {v10}, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticBackport6;->m(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    iput-object v10, v3, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    :cond_5
    if-eqz v0, :cond_6

    .line 162
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->getVersionId()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_6

    .line 163
    invoke-virtual {v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->getVersionId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    .line 164
    :cond_6
    sget-object v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object v1, v1, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 165
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->write()V

    return-object v0

    :cond_7
    move-object/from16 v13, p2

    move-object/from16 p1, v4

    int-to-long v3, v12

    add-long/2addr v14, v3

    const-wide/high16 v3, 0x4130000000000000L    # 1048576.0

    .line 138
    const-string v12, "%.2f"

    const-string/jumbo v18, "unknown"

    const-wide/16 v16, 0x0

    cmp-long v19, v8, v16

    if-lez v19, :cond_8

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    move-object/from16 v20, v1

    long-to-double v0, v14

    div-double/2addr v0, v3

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    const/4 v1, 0x1

    new-array v3, v1, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    invoke-static {v6, v12, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_8
    move-object/from16 v20, v1

    const/4 v1, 0x1

    const/4 v4, 0x0

    move-object/from16 v0, v18

    :goto_4
    if-lez v19, :cond_9

    .line 139
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    move-object v6, v5

    long-to-double v4, v8

    const-wide/high16 v21, 0x4130000000000000L    # 1048576.0

    div-double v4, v4, v21

    invoke-static {v4, v5}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object v4, v5, v1

    invoke-static {v3, v12, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v18

    goto :goto_5

    :cond_9
    move-object v6, v5

    :goto_5
    if-lez v19, :cond_a

    const-wide/16 v3, 0x64

    mul-long v3, v3, v14

    .line 140
    div-long/2addr v3, v8

    long-to-int v1, v3

    goto :goto_6

    :cond_a
    const/4 v1, 0x0

    :goto_6
    const/4 v3, 0x2

    .line 141
    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v18, v3, v0

    const v5, 0x7f1000d9

    invoke-static {v6, v1, v5, v3}, Lcom/kdt/mcgui/ProgressLayout;->setProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    move-object/from16 v0, p0

    move-object/from16 v4, p1

    move-object v5, v6

    move-object/from16 v1, v20

    const/4 v3, 0x0

    const/4 v6, 0x1

    goto/16 :goto_2

    .line 125
    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Corrupt Modpack manifest file."

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 85
    :cond_c
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Can\'t open modpack file, try again?"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public static installModpack(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;ILnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$InstallFunction;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 31
    const-string v0, "install_modpack"

    .line 0
    const-string v1, "custom_instances/"

    .line 31
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionUrls:[Ljava/lang/String;

    aget-object v2, v2, p1

    .line 32
    iget-object v3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionHashes:[Ljava/lang/String;

    aget-object v3, v3, p1

    .line 33
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->title:Ljava/lang/String;

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->versionNames:[Ljava/lang/String;

    aget-object p1, v5, p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 34
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v4, "[\\\\/:*?\"<>| \\t\\n]"

    const-string v5, "_"

    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz v3, :cond_0

    .line 36
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 38
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v5, 0xff

    if-le v4, v5, :cond_1

    const/4 v4, 0x0

    .line 39
    invoke-virtual {p1, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 45
    :cond_1
    new-instance v4, Ljava/io/File;

    sget-object v5, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ".cf"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/16 v5, 0x2000

    .line 48
    :try_start_0
    new-array v5, v5, [B

    .line 49
    new-instance v6, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$$ExternalSyntheticLambda1;

    invoke-direct {v6, v2, v4, v5}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Ljava/io/File;[B)V

    invoke-static {v4, v3, v6}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->ensureSha1(Ljava/io/File;Ljava/lang/String;Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    .line 57
    new-instance v2, Ljava/io/File;

    sget-object v3, Lnet/kdt/pojavlaunch/Tools;->DIR_GAME_HOME:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v4, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$InstallFunction;->installModpack(Ljava/io/File;Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 61
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 62
    invoke-static {v0}, Lcom/kdt/mcgui/ProgressLayout;->clearProgress(Ljava/lang/String;)V

    if-nez p2, :cond_2

    const/4 p0, 0x0

    return-object p0

    .line 69
    :cond_2
    new-instance v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;-><init>()V

    .line 70
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "./custom_instances/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->gameDir:Ljava/lang/String;

    .line 71
    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->title:Ljava/lang/String;

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->name:Ljava/lang/String;

    .line 72
    invoke-virtual {p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;->getVersionId()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->lastVersionId:Ljava/lang/String;

    .line 73
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;->getIconCacheTag()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/imagecache/ModIconCache;->getBase64Image(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    iput-object p0, v0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftProfile;->icon:Ljava/lang/String;

    .line 76
    sget-object p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->mainProfileJson:Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;

    iget-object p0, p0, Lnet/kdt/pojavlaunch/value/launcherprofiles/MinecraftLauncherProfiles;->profiles:Ljava/util/Map;

    invoke-interface {p0, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 77
    invoke-static {}, Lnet/kdt/pojavlaunch/value/launcherprofiles/LauncherProfiles;->write()V

    return-object p2

    :catchall_0
    move-exception p0

    .line 61
    invoke-virtual {v4}, Ljava/io/File;->delete()Z

    .line 62
    invoke-static {v0}, Lcom/kdt/mcgui/ProgressLayout;->clearProgress(Ljava/lang/String;)V

    .line 63
    throw p0
.end method

.method static synthetic lambda$installModpack$0(Ljava/lang/String;Ljava/io/File;[B)Ljava/lang/Void;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 50
    new-instance v0, Lnet/kdt/pojavlaunch/progresskeeper/DownloaderProgressWrapper;

    const v1, 0x7f10014d

    const-string v2, "install_modpack"

    invoke-direct {v0, v1, v2}, Lnet/kdt/pojavlaunch/progresskeeper/DownloaderProgressWrapper;-><init>(ILjava/lang/String;)V

    invoke-static {p0, p1, p2, v0}, Lnet/kdt/pojavlaunch/utils/DownloadUtils;->downloadFileMonitored(Ljava/lang/String;Ljava/io/File;[BLnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V

    const/4 p0, 0x0

    return-object p0
.end method
