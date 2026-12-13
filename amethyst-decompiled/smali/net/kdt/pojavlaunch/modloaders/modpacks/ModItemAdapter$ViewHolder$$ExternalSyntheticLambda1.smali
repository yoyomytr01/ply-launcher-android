.class public final synthetic Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;

.field public final synthetic f$1:Ljava/util/concurrent/Future;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;Ljava/util/concurrent/Future;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda1;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/Future;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda1;->f$0:Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder$$ExternalSyntheticLambda1;->f$1:Ljava/util/concurrent/Future;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/modloaders/modpacks/ModItemAdapter$ViewHolder;->lambda$new$1$net-kdt-pojavlaunch-modloaders-modpacks-ModItemAdapter$ViewHolder(Ljava/util/concurrent/Future;)V

    return-void
.end method
