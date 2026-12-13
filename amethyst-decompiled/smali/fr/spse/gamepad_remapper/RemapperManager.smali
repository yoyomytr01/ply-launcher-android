.class public Lfr/spse/gamepad_remapper/RemapperManager;
.super Ljava/lang/Object;
.source "RemapperManager.java"


# instance fields
.field private final builder:Lfr/spse/gamepad_remapper/RemapperView$Builder;

.field private remapperView:Lfr/spse/gamepad_remapper/RemapperView;

.field private remappers:Landroid/util/ArrayMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/ArrayMap<",
            "Ljava/lang/String;",
            "Lfr/spse/gamepad_remapper/Remapper;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lfr/spse/gamepad_remapper/RemapperView$Builder;)V
    .locals 4

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    new-instance v0, Landroid/util/ArrayMap;

    invoke-direct {v0}, Landroid/util/ArrayMap;-><init>()V

    iput-object v0, p0, Lfr/spse/gamepad_remapper/RemapperManager;->remappers:Landroid/util/ArrayMap;

    .line 30
    iput-object p2, p0, Lfr/spse/gamepad_remapper/RemapperManager;->builder:Lfr/spse/gamepad_remapper/RemapperView$Builder;

    .line 31
    const-string p2, "remapper_preference"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    .line 32
    invoke-interface {p2}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 34
    :try_start_0
    iget-object v1, p0, Lfr/spse/gamepad_remapper/RemapperManager;->remappers:Landroid/util/ArrayMap;

    new-instance v2, Lfr/spse/gamepad_remapper/Remapper;

    invoke-direct {v2, p1, v0}, Lfr/spse/gamepad_remapper/Remapper;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 36
    :catch_0
    const-class v1, Lfr/spse/gamepad_remapper/RemapperManager;

    invoke-virtual {v1}, Ljava/lang/Class;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Could not create the following remapper:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_0
    return-void
.end method

.method private buildView(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 3

    .line 71
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperManager;->remappers:Landroid/util/ArrayMap;

    invoke-virtual {v0, p2}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    return p1

    .line 72
    :cond_0
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperManager;->remapperView:Lfr/spse/gamepad_remapper/RemapperView;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    return v1

    .line 74
    :cond_1
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperManager;->builder:Lfr/spse/gamepad_remapper/RemapperView$Builder;

    new-instance v2, Lfr/spse/gamepad_remapper/RemapperManager$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, p2, p1}, Lfr/spse/gamepad_remapper/RemapperManager$$ExternalSyntheticLambda0;-><init>(Lfr/spse/gamepad_remapper/RemapperManager;Ljava/lang/String;Landroid/content/Context;)V

    invoke-virtual {v0, v2}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->setRemapListener(Lfr/spse/gamepad_remapper/RemapperView$Listener;)Lfr/spse/gamepad_remapper/RemapperView$Builder;

    .line 82
    iget-object p2, p0, Lfr/spse/gamepad_remapper/RemapperManager;->builder:Lfr/spse/gamepad_remapper/RemapperView$Builder;

    invoke-virtual {p2, p1}, Lfr/spse/gamepad_remapper/RemapperView$Builder;->build(Landroid/content/Context;)Lfr/spse/gamepad_remapper/RemapperView;

    move-result-object p1

    iput-object p1, p0, Lfr/spse/gamepad_remapper/RemapperManager;->remapperView:Lfr/spse/gamepad_remapper/RemapperView;

    return v1
.end method

.method private getGamepadIdentifier(Landroid/view/KeyEvent;)Ljava/lang/String;
    .locals 0

    .line 90
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/InputDevice;->getDescriptor()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getGamepadIdentifier(Landroid/view/MotionEvent;)Ljava/lang/String;
    .locals 0

    .line 97
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getDevice()Landroid/view/InputDevice;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/InputDevice;->getDescriptor()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public handleKeyEventInput(Landroid/content/Context;Landroid/view/KeyEvent;Lfr/spse/gamepad_remapper/GamepadHandler;)Z
    .locals 1

    .line 63
    invoke-direct {p0, p2}, Lfr/spse/gamepad_remapper/RemapperManager;->getGamepadIdentifier(Landroid/view/KeyEvent;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lfr/spse/gamepad_remapper/RemapperManager;->buildView(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 64
    :cond_0
    iget-object p1, p0, Lfr/spse/gamepad_remapper/RemapperManager;->remappers:Landroid/util/ArrayMap;

    invoke-direct {p0, p2}, Lfr/spse/gamepad_remapper/RemapperManager;->getGamepadIdentifier(Landroid/view/KeyEvent;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lfr/spse/gamepad_remapper/Remapper;

    invoke-virtual {p1, p2, p3}, Lfr/spse/gamepad_remapper/Remapper;->handleKeyEventInput(Landroid/view/KeyEvent;Lfr/spse/gamepad_remapper/GamepadHandler;)Z

    move-result p1

    return p1
.end method

.method public handleMotionEventInput(Landroid/content/Context;Landroid/view/MotionEvent;Lfr/spse/gamepad_remapper/GamepadHandler;)Z
    .locals 1

    .line 50
    invoke-direct {p0, p2}, Lfr/spse/gamepad_remapper/RemapperManager;->getGamepadIdentifier(Landroid/view/MotionEvent;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lfr/spse/gamepad_remapper/RemapperManager;->buildView(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    .line 51
    :cond_0
    iget-object p1, p0, Lfr/spse/gamepad_remapper/RemapperManager;->remappers:Landroid/util/ArrayMap;

    invoke-direct {p0, p2}, Lfr/spse/gamepad_remapper/RemapperManager;->getGamepadIdentifier(Landroid/view/MotionEvent;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/ArrayMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lfr/spse/gamepad_remapper/Remapper;

    invoke-virtual {p1, p2, p3}, Lfr/spse/gamepad_remapper/Remapper;->handleMotionEventInput(Landroid/view/MotionEvent;Lfr/spse/gamepad_remapper/GamepadHandler;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$buildView$0$fr-spse-gamepad_remapper-RemapperManager(Ljava/lang/String;Landroid/content/Context;Lfr/spse/gamepad_remapper/Remapper;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 75
    iput-object v0, p0, Lfr/spse/gamepad_remapper/RemapperManager;->remapperView:Lfr/spse/gamepad_remapper/RemapperView;

    if-nez p3, :cond_0

    return-void

    .line 79
    :cond_0
    iget-object v0, p0, Lfr/spse/gamepad_remapper/RemapperManager;->remappers:Landroid/util/ArrayMap;

    invoke-virtual {v0, p1, p3}, Landroid/util/ArrayMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 80
    invoke-virtual {p3, p2, p1}, Lfr/spse/gamepad_remapper/Remapper;->save(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method
