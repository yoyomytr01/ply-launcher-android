.class public final synthetic Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

.field public final synthetic f$1:Landroid/view/MotionEvent;


# direct methods
.method public synthetic constructor <init>(Lnet/kdt/pojavlaunch/MinecraftGLSurface;Landroid/view/MotionEvent;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda8;->f$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iput-object p2, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda8;->f$1:Landroid/view/MotionEvent;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda8;->f$0:Lnet/kdt/pojavlaunch/MinecraftGLSurface;

    iget-object v1, p0, Lnet/kdt/pojavlaunch/MinecraftGLSurface$$ExternalSyntheticLambda8;->f$1:Landroid/view/MotionEvent;

    invoke-virtual {v0, v1}, Lnet/kdt/pojavlaunch/MinecraftGLSurface;->lambda$dispatchGenericMotionEvent$1$net-kdt-pojavlaunch-MinecraftGLSurface(Landroid/view/MotionEvent;)V

    return-void
.end method
