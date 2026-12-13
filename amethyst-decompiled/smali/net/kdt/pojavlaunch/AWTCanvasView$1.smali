.class Lnet/kdt/pojavlaunch/AWTCanvasView$1;
.super Ljava/util/LinkedList;
.source "AWTCanvasView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lnet/kdt/pojavlaunch/AWTCanvasView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedList<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lnet/kdt/pojavlaunch/AWTCanvasView;


# direct methods
.method constructor <init>(Lnet/kdt/pojavlaunch/AWTCanvasView;)V
    .locals 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 21
    iput-object p1, p0, Lnet/kdt/pojavlaunch/AWTCanvasView$1;->this$0:Lnet/kdt/pojavlaunch/AWTCanvasView;

    invoke-direct {p0}, Ljava/util/LinkedList;-><init>()V

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p0, p1}, Lnet/kdt/pojavlaunch/AWTCanvasView$1;->add(Ljava/lang/Object;)Z

    return-void
.end method
