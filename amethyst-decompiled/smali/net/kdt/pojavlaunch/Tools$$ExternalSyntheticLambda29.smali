.class public final synthetic Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lnet/kdt/pojavlaunch/Logger$eventLogListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda29;->f$0:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onEventLogged(Ljava/lang/String;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda29;->f$0:Landroid/app/Activity;

    invoke-static {v0, p1}, Lnet/kdt/pojavlaunch/Tools;->lambda$startOldLegacy4JMitigation$13(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method
