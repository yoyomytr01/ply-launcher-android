.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest;
.super Ljava/lang/Object;
.source "CurseManifest.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseModLoader;,
        Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;,
        Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;
    }
.end annotation


# instance fields
.field public author:Ljava/lang/String;

.field public files:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseFile;

.field public manifestType:Ljava/lang/String;

.field public manifestVersion:I

.field public minecraft:Lnet/kdt/pojavlaunch/modloaders/modpacks/models/CurseManifest$CurseMinecraft;

.field public name:Ljava/lang/String;

.field public overrides:Ljava/lang/String;

.field public version:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
