.class public final synthetic Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;


# direct methods
.method public synthetic constructor <init>(Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener$$ExternalSyntheticLambda2;->f$0:Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener$$ExternalSyntheticLambda2;->f$0:Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;

    invoke-virtual {v0}, Lcom/kdt/mcgui/ProgressLayout$LayoutProgressListener;->lambda$onProgressStarted$0$com-kdt-mcgui-ProgressLayout$LayoutProgressListener()V

    return-void
.end method
