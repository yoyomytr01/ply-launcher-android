.class public Lcom/bytedance/android/bytehook/ByteHook$Config;
.super Ljava/lang/Object;
.source "ByteHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/android/bytehook/ByteHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Config"
.end annotation


# instance fields
.field private debug:Z

.field private libLoader:Lcom/bytedance/android/bytehook/ILibLoader;

.field private mode:I

.field private recordable:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 199
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getDebug()Z
    .locals 1

    .line 223
    iget-boolean v0, p0, Lcom/bytedance/android/bytehook/ByteHook$Config;->debug:Z

    return v0
.end method

.method public getLibLoader()Lcom/bytedance/android/bytehook/ILibLoader;
    .locals 1

    .line 207
    iget-object v0, p0, Lcom/bytedance/android/bytehook/ByteHook$Config;->libLoader:Lcom/bytedance/android/bytehook/ILibLoader;

    return-object v0
.end method

.method public getMode()I
    .locals 1

    .line 215
    iget v0, p0, Lcom/bytedance/android/bytehook/ByteHook$Config;->mode:I

    return v0
.end method

.method public getRecordable()Z
    .locals 1

    .line 231
    iget-boolean v0, p0, Lcom/bytedance/android/bytehook/ByteHook$Config;->recordable:Z

    return v0
.end method

.method public setDebug(Z)V
    .locals 0

    .line 219
    iput-boolean p1, p0, Lcom/bytedance/android/bytehook/ByteHook$Config;->debug:Z

    return-void
.end method

.method public setLibLoader(Lcom/bytedance/android/bytehook/ILibLoader;)V
    .locals 0

    .line 203
    iput-object p1, p0, Lcom/bytedance/android/bytehook/ByteHook$Config;->libLoader:Lcom/bytedance/android/bytehook/ILibLoader;

    return-void
.end method

.method public setMode(I)V
    .locals 0

    .line 211
    iput p1, p0, Lcom/bytedance/android/bytehook/ByteHook$Config;->mode:I

    return-void
.end method

.method public setRecordable(Z)V
    .locals 0

    .line 227
    iput-boolean p1, p0, Lcom/bytedance/android/bytehook/ByteHook$Config;->recordable:Z

    return-void
.end method
