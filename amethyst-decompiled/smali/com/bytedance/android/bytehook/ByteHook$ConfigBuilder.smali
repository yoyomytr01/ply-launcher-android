.class public Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;
.super Ljava/lang/Object;
.source "ByteHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/android/bytehook/ByteHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "ConfigBuilder"
.end annotation


# instance fields
.field private debug:Z

.field private libLoader:Lcom/bytedance/android/bytehook/ILibLoader;

.field private mode:I

.field private recordable:Z


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 237
    invoke-static {}, Lcom/bytedance/android/bytehook/ByteHook;->access$000()Lcom/bytedance/android/bytehook/ILibLoader;

    move-result-object v0

    iput-object v0, p0, Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;->libLoader:Lcom/bytedance/android/bytehook/ILibLoader;

    .line 238
    invoke-static {}, Lcom/bytedance/android/bytehook/ByteHook;->access$100()I

    move-result v0

    iput v0, p0, Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;->mode:I

    const/4 v0, 0x0

    .line 239
    iput-boolean v0, p0, Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;->debug:Z

    .line 240
    iput-boolean v0, p0, Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;->recordable:Z

    return-void
.end method


# virtual methods
.method public build()Lcom/bytedance/android/bytehook/ByteHook$Config;
    .locals 2

    .line 266
    new-instance v0, Lcom/bytedance/android/bytehook/ByteHook$Config;

    invoke-direct {v0}, Lcom/bytedance/android/bytehook/ByteHook$Config;-><init>()V

    .line 267
    iget-object v1, p0, Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;->libLoader:Lcom/bytedance/android/bytehook/ILibLoader;

    invoke-virtual {v0, v1}, Lcom/bytedance/android/bytehook/ByteHook$Config;->setLibLoader(Lcom/bytedance/android/bytehook/ILibLoader;)V

    .line 268
    iget v1, p0, Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;->mode:I

    invoke-virtual {v0, v1}, Lcom/bytedance/android/bytehook/ByteHook$Config;->setMode(I)V

    .line 269
    iget-boolean v1, p0, Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;->debug:Z

    invoke-virtual {v0, v1}, Lcom/bytedance/android/bytehook/ByteHook$Config;->setDebug(Z)V

    .line 270
    iget-boolean v1, p0, Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;->recordable:Z

    invoke-virtual {v0, v1}, Lcom/bytedance/android/bytehook/ByteHook$Config;->setRecordable(Z)V

    return-object v0
.end method

.method public setDebug(Z)Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;
    .locals 0

    .line 256
    iput-boolean p1, p0, Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;->debug:Z

    return-object p0
.end method

.method public setLibLoader(Lcom/bytedance/android/bytehook/ILibLoader;)Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;
    .locals 0

    .line 246
    iput-object p1, p0, Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;->libLoader:Lcom/bytedance/android/bytehook/ILibLoader;

    return-object p0
.end method

.method public setMode(Lcom/bytedance/android/bytehook/ByteHook$Mode;)Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;
    .locals 0

    .line 251
    invoke-virtual {p1}, Lcom/bytedance/android/bytehook/ByteHook$Mode;->getValue()I

    move-result p1

    iput p1, p0, Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;->mode:I

    return-object p0
.end method

.method public setRecordable(Z)Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;
    .locals 0

    .line 261
    iput-boolean p1, p0, Lcom/bytedance/android/bytehook/ByteHook$ConfigBuilder;->recordable:Z

    return-object p0
.end method
