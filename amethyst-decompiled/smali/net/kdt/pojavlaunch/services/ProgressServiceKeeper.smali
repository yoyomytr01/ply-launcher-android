.class public Lnet/kdt/pojavlaunch/services/ProgressServiceKeeper;
.super Ljava/lang/Object;
.source "ProgressServiceKeeper.java"

# interfaces
.implements Lnet/kdt/pojavlaunch/progresskeeper/TaskCountListener;


# instance fields
.field private final context:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Lnet/kdt/pojavlaunch/services/ProgressServiceKeeper;->context:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public onUpdateTaskCount(I)V
    .locals 0

    if-lez p1, :cond_0

    .line 15
    iget-object p1, p0, Lnet/kdt/pojavlaunch/services/ProgressServiceKeeper;->context:Landroid/content/Context;

    invoke-static {p1}, Lnet/kdt/pojavlaunch/services/ProgressService;->startService(Landroid/content/Context;)V

    :cond_0
    return-void
.end method
