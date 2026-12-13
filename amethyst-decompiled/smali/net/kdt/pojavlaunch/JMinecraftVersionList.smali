.class public Lnet/kdt/pojavlaunch/JMinecraftVersionList;
.super Ljava/lang/Object;
.source "JMinecraftVersionList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/JMinecraftVersionList$AssetIndex;,
        Lnet/kdt/pojavlaunch/JMinecraftVersionList$Arguments;,
        Lnet/kdt/pojavlaunch/JMinecraftVersionList$LoggingConfig;,
        Lnet/kdt/pojavlaunch/JMinecraftVersionList$JavaVersionInfo;,
        Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;,
        Lnet/kdt/pojavlaunch/JMinecraftVersionList$FileProperties;
    }
.end annotation


# instance fields
.field public latest:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public versions:[Lnet/kdt/pojavlaunch/JMinecraftVersionList$Version;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
