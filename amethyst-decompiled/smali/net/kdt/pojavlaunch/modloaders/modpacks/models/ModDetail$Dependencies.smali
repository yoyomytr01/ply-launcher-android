.class public Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;
.super Ljava/lang/Object;
.source "ModDetail.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "Dependencies"
.end annotation


# instance fields
.field public dependency_type:Ljava/lang/String;

.field public file_name:Ljava/lang/String;

.field public project_id:Ljava/lang/String;

.field public version_id:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;->project_id:Ljava/lang/String;

    .line 56
    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;->version_id:Ljava/lang/String;

    .line 57
    iput-object p3, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;->file_name:Ljava/lang/String;

    .line 58
    iput-object p4, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/models/ModDetail$Dependencies;->dependency_type:Ljava/lang/String;

    return-void
.end method
