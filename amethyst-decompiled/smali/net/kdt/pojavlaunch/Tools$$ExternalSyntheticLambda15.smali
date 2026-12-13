.class public final synthetic Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda15;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda15;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda15;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/Tools$$ExternalSyntheticLambda15;->f$1:Ljava/io/File;

    invoke-static {v0, v1}, Lnet/kdt/pojavlaunch/Tools;->lambda$startControllableMitigation$9(Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method
