.class public final synthetic Lcom/kdt/LoggerView$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/Logger$eventLogListener;


# instance fields
.field public final synthetic f$0:Lcom/kdt/LoggerView;


# direct methods
.method public synthetic constructor <init>(Lcom/kdt/LoggerView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/kdt/LoggerView$$ExternalSyntheticLambda3;->f$0:Lcom/kdt/LoggerView;

    return-void
.end method


# virtual methods
.method public final onEventLogged(Ljava/lang/String;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lcom/kdt/LoggerView$$ExternalSyntheticLambda3;->f$0:Lcom/kdt/LoggerView;

    invoke-virtual {v0, p1}, Lcom/kdt/LoggerView;->lambda$init$4$com-kdt-LoggerView(Ljava/lang/String;)V

    return-void
.end method
