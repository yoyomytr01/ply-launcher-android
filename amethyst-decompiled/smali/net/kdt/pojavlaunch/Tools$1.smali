.class Lnet/kdt/pojavlaunch/Tools$1;
.super Lnet/kdt/pojavlaunch/value/DependentLibrary;
.source "Tools.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lnet/kdt/pojavlaunch/Tools;->generateLibClasspath(Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;)[Ljava/lang/String;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 1

    .line 1246
    invoke-direct {p0}, Lnet/kdt/pojavlaunch/value/DependentLibrary;-><init>()V

    .line 1247
    const-string v0, "org.ow2.asm:asm-all:5.0.4"

    iput-object v0, p0, Lnet/kdt/pojavlaunch/Tools$1;->name:Ljava/lang/String;

    return-void
.end method
