.class public final synthetic Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/extra/ExtraListener;


# instance fields
.field public final synthetic f$0:Lcom/kdt/mcgui/mcAccountSpinner;


# direct methods
.method public synthetic constructor <init>(Lcom/kdt/mcgui/mcAccountSpinner;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda6;->f$0:Lcom/kdt/mcgui/mcAccountSpinner;

    return-void
.end method


# virtual methods
.method public final onValueSet(Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/kdt/mcgui/mcAccountSpinner$$ExternalSyntheticLambda6;->f$0:Lcom/kdt/mcgui/mcAccountSpinner;

    check-cast p2, [Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Lcom/kdt/mcgui/mcAccountSpinner;->lambda$new$4$com-kdt-mcgui-mcAccountSpinner(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
