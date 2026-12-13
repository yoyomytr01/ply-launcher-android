.class public Lnet/kdt/pojavlaunch/value/MinecraftAccount;
.super Ljava/lang/Object;
.source "MinecraftAccount.java"


# instance fields
.field public accessToken:Ljava/lang/String;

.field public clientToken:Ljava/lang/String;

.field public expiresAt:J

.field public isMicrosoft:Z

.field private mFaceCache:Landroid/graphics/Bitmap;

.field public msaRefreshToken:Ljava/lang/String;

.field public profileId:Ljava/lang/String;

.field public selectedVersion:Ljava/lang/String;

.field public skinFaceBase64:Ljava/lang/String;

.field public username:Ljava/lang/String;

.field public xuid:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    const-string v0, "0"

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->accessToken:Ljava/lang/String;

    .line 24
    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->clientToken:Ljava/lang/String;

    .line 25
    const-string v1, "00000000-0000-0000-0000-000000000000"

    iput-object v1, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->profileId:Ljava/lang/String;

    .line 26
    const-string v1, "Steve"

    iput-object v1, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    .line 27
    const-string v1, "1.7.10"

    iput-object v1, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->selectedVersion:Ljava/lang/String;

    const/4 v1, 0x0

    .line 28
    iput-boolean v1, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isMicrosoft:Z

    .line 29
    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->msaRefreshToken:Ljava/lang/String;

    return-void
.end method

.method private static accountExists(Ljava/lang/String;)Z
    .locals 3

    .line 129
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_ACCOUNT_NEW:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".json"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    return p0
.end method

.method public static getSkinFace(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    .line 121
    invoke-static {p0}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->getSkinFaceFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private static getSkinFaceFile(Ljava/lang/String;)Ljava/io/File;
    .locals 3

    .line 125
    new-instance v0, Ljava/io/File;

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_CACHE:Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".png"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static load(Ljava/lang/String;)Lnet/kdt/pojavlaunch/value/MinecraftAccount;
    .locals 3

    .line 74
    invoke-static {p0}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->accountExists(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 76
    :cond_0
    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lnet/kdt/pojavlaunch/Tools;->DIR_ACCOUNT_NEW:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".json"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->parse(Ljava/lang/String;)Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    move-result-object p0

    .line 77
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->accessToken:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "0"

    if-nez v0, :cond_1

    .line 78
    :try_start_1
    iput-object v2, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->accessToken:Ljava/lang/String;

    .line 80
    :cond_1
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->clientToken:Ljava/lang/String;

    if-nez v0, :cond_2

    .line 81
    iput-object v2, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->clientToken:Ljava/lang/String;

    .line 83
    :cond_2
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->profileId:Ljava/lang/String;

    if-nez v0, :cond_3

    .line 84
    const-string v0, "00000000-0000-0000-0000-000000000000"

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->profileId:Ljava/lang/String;

    .line 86
    :cond_3
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    if-nez v0, :cond_4

    .line 87
    iput-object v2, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    .line 89
    :cond_4
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->selectedVersion:Ljava/lang/String;

    if-nez v0, :cond_5

    .line 90
    const-string v0, "1.7.10"

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->selectedVersion:Ljava/lang/String;

    .line 92
    :cond_5
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->msaRefreshToken:Ljava/lang/String;

    if-nez v0, :cond_6

    .line 93
    iput-object v2, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->msaRefreshToken:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lcom/google/gson/JsonSyntaxException; {:try_start_1 .. :try_end_1} :catch_0

    :cond_6
    return-object p0

    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    goto :goto_0

    :catch_2
    move-exception p0

    .line 97
    :goto_0
    const-class v0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Caught an exception while loading the profile"

    invoke-static {v0, v2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1
.end method

.method public static parse(Ljava/lang/String;)Lnet/kdt/pojavlaunch/value/MinecraftAccount;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/google/gson/JsonSyntaxException;
        }
    .end annotation

    .line 70
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    const-class v1, Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;

    return-object p0
.end method


# virtual methods
.method public getSkinFace()Landroid/graphics/Bitmap;
    .locals 3

    .line 103
    invoke-virtual {p0}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->isLocal()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return-object v1

    .line 105
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->getSkinFaceFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 106
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    .line 108
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->skinFaceBase64:Ljava/lang/String;

    if-nez v0, :cond_1

    return-object v1

    :cond_1
    const/4 v1, 0x0

    .line 109
    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    .line 110
    array-length v2, v0

    invoke-static {v0, v1, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BII)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 112
    :cond_2
    iget-object v1, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->mFaceCache:Landroid/graphics/Bitmap;

    if-nez v1, :cond_3

    .line 113
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->mFaceCache:Landroid/graphics/Bitmap;

    .line 117
    :cond_3
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->mFaceCache:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method public isDemo()Z
    .locals 2

    .line 53
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    const-string v1, "Demo."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    return v0
.end method

.method public isLocal()Z
    .locals 2

    .line 49
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->accessToken:Ljava/lang/String;

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    const-string v1, "Demo."

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public save()Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 66
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lnet/kdt/pojavlaunch/Tools;->DIR_ACCOUNT_NEW:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".json"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->save(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public save(Ljava/lang/String;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 61
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/Tools;->write(Ljava/lang/String;Ljava/lang/String;)V

    .line 62
    iget-object p1, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    return-object p1
.end method

.method public updateSkinFace()V
    .locals 1

    .line 57
    iget-object v0, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->profileId:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->updateSkinFace(Ljava/lang/String;)V

    return-void
.end method

.method updateSkinFace(Ljava/lang/String;)V
    .locals 4

    .line 37
    const-string v0, "SkinLoader"

    .line 0
    const-string v1, "https://mc-heads.net/head/"

    .line 37
    :try_start_0
    iget-object v2, p0, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->username:Ljava/lang/String;

    invoke-static {v2}, Lnet/kdt/pojavlaunch/value/MinecraftAccount;->getSkinFaceFile(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    .line 38
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/100"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lnet/kdt/pojavlaunch/Tools;->downloadFile(Ljava/lang/String;Ljava/lang/String;)V

    .line 40
    const-string p1, "Update skin face success"

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 44
    const-string v1, "Could not update skin face"

    invoke-static {v0, v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    return-void
.end method
