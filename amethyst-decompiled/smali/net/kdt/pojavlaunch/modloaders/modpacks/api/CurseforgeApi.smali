.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;
.super Ljava/lang/Object;
.source "CurseforgeApi.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$CurseforgeSearchResult;
    }
.end annotation


# static fields
.field private static final ALGO_SHA_1:I = 0x1

.field private static final CURSEFORGE_MINECRAFT_GAME_ID:I = 0x1b0

.field private static final CURSEFORGE_MODPACK_CLASS_ID:I = 0x1177

.field private static final CURSEFORGE_MOD_CLASS_ID:I = 0x6

.field private static final CURSEFORGE_PAGINATION_END_REACHED:I = -0x1

.field private static final CURSEFORGE_PAGINATION_ERROR:I = -0x2

.field private static final CURSEFORGE_PAGINATION_SIZE:I = 0x32

.field private static final CURSEFORGE_SORT_RELEVANCY:I = 0x1

.field private static final sMcVersionPattern:Ljava/util/regex/Pattern;


# instance fields
.field private final mApiHandler:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;


# direct methods
.method public static synthetic $r8$lambda$ojA6KndzIxFubu3AUgk2z4gIR64(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;Ljava/io/File;Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 0

    invoke-direct {p0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->installCurseforgeZip(Ljava/io/File;Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 37
    const-string v0, "([0-9]+)\\.([0-9]+)\\.?([0-9]+)?"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->sMcVersionPattern:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;

    const-string v1, "https://api.curseforge.com/v1"

    invoke-direct {v0, v1, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->mApiHandler:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;

    return-void
.end method

.method private createInfo(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 7

    .line 237
    iget-object v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;->modLoaders:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseModLoader;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    const/4 v4, 0x0

    if-ge v3, v1, :cond_1

    aget-object v5, v0, v3

    .line 238
    iget-boolean v6, v5, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseModLoader;->primary:Z

    if-eqz v6, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    move-object v5, v4

    :goto_1
    if-nez v5, :cond_2

    .line 243
    iget-object v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;->modLoaders:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseModLoader;

    aget-object v5, v0, v2

    .line 244
    :cond_2
    iget-object v0, v5, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseModLoader;->id:Ljava/lang/String;

    const/16 v1, 0x2d

    .line 245
    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    .line 246
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x1

    add-int/2addr v1, v5

    .line 247
    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 248
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v6, "CurseforgeApi"

    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 250
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v6, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_2

    :sswitch_0
    const-string v0, "neoforge"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    const/4 v6, 0x2

    goto :goto_2

    :sswitch_1
    const-string v0, "forge"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    const/4 v6, 0x1

    goto :goto_2

    :sswitch_2
    const-string v0, "fabric"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_2

    :cond_5
    const/4 v6, 0x0

    :goto_2
    packed-switch v6, :pswitch_data_0

    return-object v4

    :pswitch_0
    const/4 v2, 0x3

    goto :goto_3

    :pswitch_1
    const/4 v2, 0x1

    .line 264
    :goto_3
    :pswitch_2
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;->version:Ljava/lang/String;

    invoke-direct {v0, v2, v1, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4c6c835b -> :sswitch_2
        0x5d18b67 -> :sswitch_1
        0x44d220cf -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch
.end method

.method private fillInMissingModItemData(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)V
    .locals 4

    .line 154
    iget-object v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->title:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->description:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->imageUrl:Ljava/lang/String;

    if-eqz v0, :cond_0

    return-void

    .line 155
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->mApiHandler:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;

    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->id:Ljava/lang/String;

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "mods/%s"

    invoke-static {v1, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/google/gson/JsonObject;

    invoke-virtual {v0, v1, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;->get(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/gson/JsonObject;

    .line 156
    const-string v1, "data"

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/utils/GsonJsonUtils;->getJsonObjectSafe(Lcom/google/gson/JsonObject;Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 158
    :cond_1
    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->title:Ljava/lang/String;

    const-string v2, ""

    if-nez v1, :cond_3

    .line 159
    const-string v1, "name"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 160
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    move-object v1, v2

    :goto_0
    iput-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->title:Ljava/lang/String;

    .line 162
    :cond_3
    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->description:Ljava/lang/String;

    if-nez v1, :cond_5

    .line 163
    const-string v1, "summary"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 164
    invoke-virtual {v1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v2

    :cond_4
    iput-object v2, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->description:Ljava/lang/String;

    .line 166
    :cond_5
    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->imageUrl:Ljava/lang/String;

    if-nez v1, :cond_7

    .line 167
    const-string v1, "logo"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->getAsJsonObject(Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object v0

    const-string/jumbo v1, "thumbnailUrl"

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 168
    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_6
    const/4 v0, 0x0

    :goto_1
    iput-object v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->imageUrl:Ljava/lang/String;

    :cond_7
    return-void
.end method

.method private getDownloadSha1(JJ)Ljava/lang/String;
    .locals 3

    .line 286
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->mApiHandler:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mods/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, "/files/"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-class p2, Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p1, p2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;->get(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/gson/JsonObject;

    .line 287
    const-string p2, "data"

    invoke-static {p1, p2}, Lnet/kdt/pojavlaunch/utils/GsonJsonUtils;->getJsonObjectSafe(Lcom/google/gson/JsonObject;Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 289
    :cond_0
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->getSha1FromModData(Lcom/google/gson/JsonObject;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getDownloadUrl(JJ)Ljava/lang/String;
    .locals 3

    .line 269
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->mApiHandler:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mods/"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "/files/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, "/download-url"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-class v2, Lcom/google/gson/JsonObject;

    invoke-virtual {v0, v1, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;->get(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/gson/JsonObject;

    .line 270
    const-string v1, "data"

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v2

    if-nez v2, :cond_0

    .line 271
    invoke-virtual {v0, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p1

    invoke-virtual {p1}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 274
    :cond_0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->mApiHandler:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    const/4 p3, 0x2

    new-array p4, p3, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, p4, v2

    const/4 p1, 0x1

    aput-object p2, p4, p1

    const-string p2, "mods/%s/files/%s"

    invoke-static {p2, p4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p2

    const-class p4, Lcom/google/gson/JsonObject;

    invoke-virtual {v0, p2, p4}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;->get(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/google/gson/JsonObject;

    if-eqz p2, :cond_1

    .line 275
    invoke-virtual {p2, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p4

    invoke-virtual {p4}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result p4

    if-nez p4, :cond_1

    .line 276
    invoke-virtual {p2, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p2

    invoke-virtual {p2}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object p2

    .line 277
    const-string p4, "id"

    invoke-virtual {p2, p4}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p4

    invoke-virtual {p4}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result p4

    .line 278
    div-int/lit16 v0, p4, 0x3e8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    rem-int/lit16 p4, p4, 0x3e8

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p4

    const-string v1, "fileName"

    invoke-virtual {p2, v1}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object p2

    invoke-virtual {p2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object p2

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v2

    aput-object p4, v1, p1

    aput-object p2, v1, p3

    const-string p1, "https://edge.forgecdn.net/files/%s/%s/%s"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private getPaginatedDetails(Ljava/util/ArrayList;ILjava/lang/String;)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/google/gson/JsonObject;",
            ">;I",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 185
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 186
    const-string v1, "index"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x32

    .line 187
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const-string v3, "pageSize"

    invoke-virtual {v0, v3, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    iget-object v2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->mApiHandler:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mods/"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "/files"

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    const-class v3, Lcom/google/gson/JsonObject;

    invoke-virtual {v2, p3, v0, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;->get(Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/google/gson/JsonObject;

    .line 190
    const-string v0, "data"

    invoke-static {p3, v0}, Lnet/kdt/pojavlaunch/utils/GsonJsonUtils;->getJsonArraySafe(Lcom/google/gson/JsonObject;Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object p3

    if-nez p3, :cond_0

    const/4 p1, -0x2

    return p1

    :cond_0
    const/4 v0, 0x0

    .line 193
    :goto_0
    invoke-virtual {p3}, Lcom/google/gson/JsonArray;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 194
    invoke-virtual {p3, v0}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 195
    const-string v3, "isServerPack"

    invoke-virtual {v2, v3}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v3

    invoke-virtual {v3}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 196
    :cond_1
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 198
    :cond_2
    invoke-virtual {p3}, Lcom/google/gson/JsonArray;->size()I

    move-result p1

    if-ge p1, v1, :cond_3

    const/4 p1, -0x1

    return p1

    .line 201
    :cond_3
    invoke-virtual {p3}, Lcom/google/gson/JsonArray;->size()I

    move-result p1

    add-int/2addr p2, p1

    return p2
.end method

.method private getSha1FromModData(Lcom/google/gson/JsonObject;)Ljava/lang/String;
    .locals 4

    .line 293
    const-string v0, "hashes"

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/utils/GsonJsonUtils;->getJsonArraySafe(Lcom/google/gson/JsonObject;Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 295
    :cond_0
    invoke-virtual {p1}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/gson/JsonElement;

    .line 297
    invoke-static {v1}, Lnet/kdt/pojavlaunch/utils/GsonJsonUtils;->getJsonObjectSafe(Lcom/google/gson/JsonElement;)Lcom/google/gson/JsonObject;

    move-result-object v1

    .line 298
    const-string v2, "algo"

    const/4 v3, -0x1

    invoke-static {v1, v2, v3}, Lnet/kdt/pojavlaunch/utils/GsonJsonUtils;->getIntSafe(Lcom/google/gson/JsonObject;Ljava/lang/String;I)I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1

    .line 302
    const-string/jumbo p1, "value"

    invoke-static {v1, p1}, Lnet/kdt/pojavlaunch/utils/GsonJsonUtils;->getStringSafe(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_2
    return-object v0
.end method

.method private installCurseforgeZip(Ljava/io/File;Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 205
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V

    .line 206
    :try_start_0
    sget-object p1, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    const-string v1, "manifest.json"

    .line 207
    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/utils/ZipUtils;->getEntryStream(Ljava/util/zip/ZipFile;Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    invoke-static {v1}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v1

    const-class v2, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;

    .line 206
    invoke-virtual {p1, v1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;

    .line 209
    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->verifyManifest(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 210
    const-string p1, "CurseforgeApi"

    const-string p2, "manifest verification failed"

    invoke-static {p1, p2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 232
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    const/4 p1, 0x0

    return-object p1

    .line 213
    :cond_0
    :try_start_1
    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;

    new-instance v2, Ljava/io/File;

    const-string v3, "mods"

    invoke-direct {v2, p2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-direct {v1, v2, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;-><init>(Ljava/io/File;Z)V

    .line 214
    iget-object v2, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;->files:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;

    array-length v2, v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_1

    .line 216
    iget-object v4, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;->files:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;

    aget-object v4, v4, v3

    .line 217
    new-instance v5, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda0;

    invoke-direct {v5, p0, v4}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda0;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;)V

    invoke-virtual {v1, v5}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->submitDownload(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfoProvider;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 225
    :cond_1
    new-instance v2, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda1;

    invoke-direct {v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v1, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader;->awaitFinish(Lnet/kdt/pojavlaunch/Tools$DownloaderFeedback;)V

    .line 228
    const-string v1, "overrides"

    .line 229
    iget-object v2, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;->overrides:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;->overrides:Ljava/lang/String;

    .line 230
    :cond_2
    invoke-static {v0, v1, p2}, Lnet/kdt/pojavlaunch/utils/ZipUtils;->zipExtract(Ljava/util/zip/ZipFile;Ljava/lang/String;Ljava/io/File;)V

    .line 231
    iget-object p1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;->minecraft:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;

    invoke-direct {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->createInfo(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 232
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V

    return-object p1

    :catchall_0
    move-exception p1

    .line 205
    :try_start_2
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
.end method

.method static synthetic lambda$installCurseforgeZip$1(II)V
    .locals 3

    int-to-float v0, p0

    int-to-float v1, p1

    div-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float v0, v0, v1

    const/4 v1, 0x0

    .line 226
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    float-to-int v0, v0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 p0, 0x1

    aput-object p1, v1, p0

    const-string p0, "install_modpack"

    const p1, 0x7f10014f

    invoke-static {p0, v0, p1, v1}, Lnet/kdt/pojavlaunch/progresskeeper/ProgressKeeper;->submitProgress(Ljava/lang/String;II[Ljava/lang/Object;)V

    return-void
.end method

.method private verifyManifest(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;)Z
    .locals 3

    .line 309
    const-string v0, "minecraftModpack"

    iget-object v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;->manifestType:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 310
    :cond_0
    iget v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;->manifestVersion:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    return v1

    .line 311
    :cond_1
    iget-object v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;->minecraft:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;

    if-nez v0, :cond_2

    return v1

    .line 312
    :cond_2
    iget-object v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;->minecraft:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;->version:Ljava/lang/String;

    if-nez v0, :cond_3

    return v1

    .line 313
    :cond_3
    iget-object v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;->minecraft:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;

    iget-object v0, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;->modLoaders:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseModLoader;

    if-nez v0, :cond_4

    return v1

    .line 314
    :cond_4
    iget-object p1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;->minecraft:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;

    iget-object p1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;->modLoaders:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseModLoader;

    array-length p1, p1

    if-lt p1, v2, :cond_5

    const/4 v1, 0x1

    :cond_5
    return v1
.end method


# virtual methods
.method public getModDetails(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;
    .locals 18

    move-object/from16 v0, p0

    .line 103
    invoke-direct/range {p0 .. p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->fillInMissingModItemData(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;)V

    .line 104
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    :goto_0
    const/4 v4, -0x1

    const/4 v5, -0x2

    if-eq v3, v4, :cond_0

    if-eq v3, v5, :cond_0

    move-object/from16 v4, p1

    .line 108
    iget-object v5, v4, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;->id:Ljava/lang/String;

    invoke-direct {v0, v1, v3, v5}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->getPaginatedDetails(Ljava/util/ArrayList;ILjava/lang/String;)I

    move-result v3

    goto :goto_0

    :cond_0
    move-object/from16 v4, p1

    const/4 v6, 0x0

    if-ne v3, v5, :cond_1

    return-object v6

    .line 111
    :cond_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    .line 112
    new-array v8, v3, [Ljava/lang/String;

    .line 113
    new-array v9, v3, [Ljava/lang/String;

    .line 114
    new-array v10, v3, [Ljava/lang/String;

    .line 115
    new-array v11, v3, [Ljava/lang/String;

    .line 116
    new-array v12, v3, [Ljava/lang/String;

    .line 117
    new-array v13, v3, [[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;

    const/4 v3, 0x0

    .line 118
    :goto_1
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v3, v5, :cond_5

    .line 119
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/gson/JsonObject;

    .line 120
    const-string v7, "displayName"

    invoke-virtual {v5, v7}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v7

    invoke-virtual {v7}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v8, v3

    .line 121
    const-string v7, "id"

    invoke-virtual {v5, v7}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v7

    invoke-virtual {v7}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v9, v3

    .line 122
    const-string v7, "downloadUrl"

    invoke-virtual {v5, v7}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v7

    .line 123
    invoke-virtual {v7}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v11, v3

    .line 125
    const-string v7, "gameVersions"

    invoke-virtual {v5, v7}, Lcom/google/gson/JsonObject;->getAsJsonArray(Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object v7

    .line 127
    :try_start_0
    const-string v14, "dependencies"

    invoke-virtual {v5, v14}, Lcom/google/gson/JsonObject;->getAsJsonArray(Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object v14

    .line 128
    invoke-virtual {v14}, Lcom/google/gson/JsonArray;->size()I

    move-result v15

    new-array v15, v15, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;

    aput-object v15, v13, v3

    const/4 v15, 0x0

    .line 129
    :goto_2
    invoke-virtual {v14}, Lcom/google/gson/JsonArray;->size()I

    move-result v2

    if-ge v15, v2, :cond_2

    .line 130
    invoke-virtual {v14, v15}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v2

    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 131
    aget-object v16, v13, v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    :try_start_1
    new-instance v6, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object/from16 v17, v1

    :try_start_2
    const-string v1, "modId"

    .line 132
    invoke-static {v2, v1}, Lnet/kdt/pojavlaunch/utils/GsonJsonUtils;->getStringSafe(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "relationType"

    .line 135
    invoke-static {v2, v4}, Lnet/kdt/pojavlaunch/utils/GsonJsonUtils;->getStringSafe(Lcom/google/gson/JsonObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    const/4 v4, 0x0

    :try_start_3
    invoke-direct {v6, v1, v4, v4, v2}, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    aput-object v6, v16, v15
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_3

    add-int/lit8 v15, v15, 0x1

    move-object v6, v4

    move-object/from16 v1, v17

    move-object/from16 v4, p1

    goto :goto_2

    :catch_0
    move-object/from16 v17, v1

    :catch_1
    const/4 v4, 0x0

    goto :goto_3

    :catch_2
    :cond_2
    move-object/from16 v17, v1

    move-object v4, v6

    .line 139
    :catch_3
    :goto_3
    invoke-virtual {v7}, Lcom/google/gson/JsonArray;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/gson/JsonElement;

    .line 140
    invoke-virtual {v2}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v2

    .line 141
    sget-object v6, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->sMcVersionPattern:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/regex/Matcher;->matches()Z

    move-result v6

    if-nez v6, :cond_3

    goto :goto_4

    .line 144
    :cond_3
    aput-object v2, v10, v3

    .line 148
    :cond_4
    invoke-direct {v0, v5}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->getSha1FromModData(Lcom/google/gson/JsonObject;)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v12, v3

    add-int/lit8 v3, v3, 0x1

    move-object v6, v4

    move-object/from16 v1, v17

    move-object/from16 v4, p1

    goto/16 :goto_1

    .line 150
    :cond_5
    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;

    move-object v6, v1

    move-object/from16 v7, p1

    invoke-direct/range {v6 .. v13}, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;[[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;)V

    return-object v1
.end method

.method public synthetic handleInstallation(Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$-CC;->$default$handleInstallation(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Landroid/content/Context;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;I)V

    return-void
.end method

.method public importModpack(Ljava/io/File;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    .line 180
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;)V

    const/4 v1, 0x1

    invoke-static {p1, v1, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller;->importModpack(Ljava/io/File;ILnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$InstallFunction;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object p1

    return-object p1
.end method

.method public installMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;I)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 175
    new-instance v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$$ExternalSyntheticLambda2;-><init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;)V

    invoke-static {p1, p2, v0}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller;->installModpack(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;ILnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackInstaller$InstallFunction;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModLoader;

    move-result-object p1

    return-object p1
.end method

.method synthetic lambda$installCurseforgeZip$0$net-kdt-pojavlaunch-modloaders-modpacks-api-CurseforgeApi(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;)Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 218
    iget-wide v0, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;->projectID:J

    iget-wide v2, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;->fileID:J

    invoke-direct {p0, v0, v1, v2, v3}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->getDownloadUrl(JJ)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    .line 219
    iget-boolean v1, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;->required:Z

    if-nez v1, :cond_0

    goto :goto_0

    .line 220
    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Failed to obtain download URL for "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v2, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;->projectID:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v2, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;->fileID:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    if-nez v0, :cond_2

    const/4 p1, 0x0

    return-object p1

    .line 222
    :cond_2
    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;

    invoke-static {v0}, Lnet/kdt/pojavlaunch/utils/FileUtils;->getFileName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-wide v3, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;->projectID:J

    iget-wide v5, p1, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;->fileID:J

    invoke-direct {p0, v3, v4, v5, v6}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->getDownloadSha1(JJ)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v0, v2, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModDownloader$FileInfo;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1
.end method

.method public synthetic searchMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;
    .locals 0

    invoke-static {p0, p1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi$-CC;->$default$searchMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ModpackApi;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;

    move-result-object p1

    return-object p1
.end method

.method public searchMod(Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;)Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchResult;
    .locals 17

    move-object/from16 v0, p1

    .line 57
    move-object/from16 v1, p2

    check-cast v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$CurseforgeSearchResult;

    .line 59
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const/16 v3, 0x1b0

    .line 60
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "gameId"

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 61
    iget-boolean v3, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->isModpack:Z

    if-eqz v3, :cond_0

    const/16 v3, 0x1177

    goto :goto_0

    :cond_0
    const/4 v3, 0x6

    :goto_0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "classId"

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 62
    const-string v3, "searchFilter"

    iget-object v4, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->name:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 63
    const-string v3, "sortField"

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 64
    const-string v3, "sortOrder"

    const-string v4, "desc"

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 65
    iget-object v3, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->mcVersion:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v3, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->mcVersion:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    .line 66
    const-string v3, "gameVersion"

    iget-object v4, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->mcVersion:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    if-eqz p2, :cond_2

    .line 68
    iget v3, v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$CurseforgeSearchResult;->previousOffset:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const-string v4, "index"

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    move-object/from16 v3, p0

    .line 70
    iget-object v4, v3, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi;->mApiHandler:Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;

    const-string v5, "mods/search"

    const-class v6, Lcom/google/gson/JsonObject;

    invoke-virtual {v4, v5, v2, v6}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/ApiHandler;->get(Ljava/lang/String;Ljava/util/HashMap;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/gson/JsonObject;

    const/4 v4, 0x0

    if-nez v2, :cond_3

    return-object v4

    .line 72
    :cond_3
    const-string v5, "data"

    invoke-virtual {v2, v5}, Lcom/google/gson/JsonObject;->getAsJsonArray(Ljava/lang/String;)Lcom/google/gson/JsonArray;

    move-result-object v5

    if-nez v5, :cond_4

    return-object v4

    .line 74
    :cond_4
    const-string v4, "pagination"

    invoke-virtual {v2, v4}, Lcom/google/gson/JsonObject;->getAsJsonObject(Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object v2

    .line 75
    new-instance v4, Ljava/util/ArrayList;

    invoke-virtual {v5}, Lcom/google/gson/JsonArray;->size()I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 76
    :goto_1
    invoke-virtual {v5}, Lcom/google/gson/JsonArray;->size()I

    move-result v8

    if-ge v7, v8, :cond_6

    .line 77
    invoke-virtual {v5, v7}, Lcom/google/gson/JsonArray;->get(I)Lcom/google/gson/JsonElement;

    move-result-object v8

    invoke-virtual {v8}, Lcom/google/gson/JsonElement;->getAsJsonObject()Lcom/google/gson/JsonObject;

    move-result-object v8

    .line 78
    const-string v9, "allowModDistribution"

    invoke-virtual {v8, v9}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v9

    .line 81
    invoke-virtual {v9}, Lcom/google/gson/JsonElement;->isJsonNull()Z

    move-result v10

    const-string v11, "name"

    if-nez v10, :cond_5

    invoke-virtual {v9}, Lcom/google/gson/JsonElement;->getAsBoolean()Z

    move-result v9

    if-nez v9, :cond_5

    .line 82
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "Skipping modpack "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v11}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v8

    invoke-virtual {v8}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " because curseforge sucks"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const-string v9, "CurseforgeApi"

    invoke-static {v9, v8}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_2

    .line 85
    :cond_5
    new-instance v9, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    iget-boolean v12, v0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/SearchFilters;->isModpack:Z

    const-string v10, "id"

    .line 87
    invoke-virtual {v8, v10}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v10

    invoke-virtual {v10}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v13

    .line 88
    invoke-virtual {v8, v11}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v10

    invoke-virtual {v10}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v14

    const-string v10, "summary"

    .line 89
    invoke-virtual {v8, v10}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v10

    invoke-virtual {v10}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v15

    const-string v10, "logo"

    .line 90
    invoke-virtual {v8, v10}, Lcom/google/gson/JsonObject;->getAsJsonObject(Ljava/lang/String;)Lcom/google/gson/JsonObject;

    move-result-object v8

    const-string/jumbo v10, "thumbnailUrl"

    invoke-virtual {v8, v10}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v8

    invoke-virtual {v8}, Lcom/google/gson/JsonElement;->getAsString()Ljava/lang/String;

    move-result-object v16

    const/4 v11, 0x1

    move-object v10, v9

    invoke-direct/range {v10 .. v16}, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;-><init>(IZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 91
    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_6
    if-nez v1, :cond_7

    .line 93
    new-instance v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$CurseforgeSearchResult;

    invoke-direct {v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$CurseforgeSearchResult;-><init>()V

    .line 94
    :cond_7
    new-array v0, v6, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    iput-object v0, v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$CurseforgeSearchResult;->results:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModItem;

    .line 95
    const-string/jumbo v0, "totalCount"

    invoke-virtual {v2, v0}, Lcom/google/gson/JsonObject;->get(Ljava/lang/String;)Lcom/google/gson/JsonElement;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/gson/JsonElement;->getAsInt()I

    move-result v0

    iput v0, v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$CurseforgeSearchResult;->totalResultCount:I

    .line 96
    iget v0, v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$CurseforgeSearchResult;->previousOffset:I

    invoke-virtual {v5}, Lcom/google/gson/JsonArray;->size()I

    move-result v2

    add-int/2addr v0, v2

    iput v0, v1, Lnet/kdt/pojavlaunch/modloaders/modpacks/api/CurseforgeApi$CurseforgeSearchResult;->previousOffset:I

    return-object v1
.end method
