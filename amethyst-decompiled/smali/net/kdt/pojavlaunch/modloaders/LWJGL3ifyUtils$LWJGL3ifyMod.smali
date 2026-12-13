.class public Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;
.super Ljava/lang/Object;
.source "LWJGL3ifyUtils.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LWJGL3ifyMod"
.end annotation


# instance fields
.field public final dependencies:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;

.field public final downloadUrl:Ljava/lang/String;

.field public final hash:Ljava/lang/String;

.field public final iconUrl:Ljava/lang/String;

.field public final id:Ljava/lang/String;

.field public final versionName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;)V
    .locals 0

    .line 256
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 257
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->versionName:Ljava/lang/String;

    .line 258
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->downloadUrl:Ljava/lang/String;

    .line 259
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->iconUrl:Ljava/lang/String;

    .line 260
    iput-object p4, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->id:Ljava/lang/String;

    .line 261
    iput-object p5, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->hash:Ljava/lang/String;

    .line 262
    iput-object p6, p0, Lnet/kdt/pojavlaunch/modloaders/LWJGL3ifyUtils$LWJGL3ifyMod;->dependencies:[Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;

    return-void
.end method
