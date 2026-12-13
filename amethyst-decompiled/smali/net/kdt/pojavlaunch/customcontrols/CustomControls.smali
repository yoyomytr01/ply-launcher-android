.class public Lnet/kdt/pojavlaunch/customcontrols/CustomControls;
.super Ljava/lang/Object;
.source "CustomControls.java"


# instance fields
.field public mControlDataList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/customcontrols/ControlData;",
            ">;"
        }
    .end annotation
.end field

.field public mDrawerDataList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;",
            ">;"
        }
    .end annotation
.end field

.field public mJoystickDataList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;",
            ">;"
        }
    .end annotation
.end field

.field public scaledAt:F

.field public version:I


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 18
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-direct {p0, v0, v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;-><init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 19

    move-object/from16 v0, p0

    .line 35
    invoke-direct/range {p0 .. p0}, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;-><init>()V

    .line 36
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getSpecialButtons()[Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v3

    const/4 v4, 0x0

    aget-object v3, v3, v4

    invoke-direct {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 37
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getSpecialButtons()[Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v3

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-direct {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 38
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getSpecialButtons()[Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v3

    const/4 v5, 0x2

    aget-object v3, v3, v5

    invoke-direct {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 39
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getSpecialButtons()[Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v3

    const/4 v5, 0x3

    aget-object v3, v3, v5

    invoke-direct {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 40
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-static {}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getSpecialButtons()[Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    move-result-object v3

    const/4 v5, 0x4

    aget-object v3, v3, v5

    invoke-direct {v2, v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 42
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/16 v3, 0x124

    filled-new-array {v3}, [I

    move-result-object v8

    const-string v10, "${margin}"

    const/4 v11, 0x0

    const v7, 0x7f10003e

    const-string v9, "${margin}"

    move-object v5, v2

    move-object/from16 v6, p1

    invoke-direct/range {v5 .. v11}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Landroid/content/Context;I[ILjava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 43
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/16 v3, 0x54

    filled-new-array {v3}, [I

    move-result-object v8

    const-string v10, "${margin}"

    const v7, 0x7f10003c

    const-string v9, "${margin} * 2 + ${width}"

    move-object v5, v2

    invoke-direct/range {v5 .. v11}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Landroid/content/Context;I[ILjava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 44
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/16 v3, 0x102

    filled-new-array {v3}, [I

    move-result-object v8

    const-string v10, "${margin}"

    const v7, 0x7f100044

    const-string v9, "${margin} * 4 + ${width} * 3"

    move-object v5, v2

    invoke-direct/range {v5 .. v11}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Landroid/content/Context;I[ILjava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 45
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/16 v3, 0x126

    filled-new-array {v3}, [I

    move-result-object v8

    const-string v10, "${height} + ${margin}"

    const v7, 0x7f10004c

    const-string v9, "${margin}"

    move-object v5, v2

    invoke-direct/range {v5 .. v11}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Landroid/content/Context;I[ILjava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 47
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/16 v3, 0x57

    filled-new-array {v3}, [I

    move-result-object v8

    const-string v10, "${bottom} - ${margin} * 3 - ${height} * 2"

    const/4 v11, 0x1

    const v7, 0x7f10004d

    const-string v9, "${margin} * 2 + ${width}"

    move-object v5, v2

    invoke-direct/range {v5 .. v11}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Landroid/content/Context;I[ILjava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 48
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/16 v3, 0x41

    filled-new-array {v3}, [I

    move-result-object v8

    const-string v10, "${bottom} - ${margin} * 2 - ${height}"

    const v7, 0x7f100043

    const-string v9, "${margin}"

    move-object v5, v2

    invoke-direct/range {v5 .. v11}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Landroid/content/Context;I[ILjava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 49
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/16 v3, 0x53

    filled-new-array {v3}, [I

    move-result-object v8

    const-string v10, "${bottom} - ${margin}"

    const v7, 0x7f10003f

    const-string v9, "${margin} * 2 + ${width}"

    move-object v5, v2

    invoke-direct/range {v5 .. v11}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Landroid/content/Context;I[ILjava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 50
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/16 v3, 0x44

    filled-new-array {v3}, [I

    move-result-object v8

    const-string v10, "${bottom} - ${margin} * 2 - ${height}"

    const v7, 0x7f100049

    const-string v9, "${margin} * 3 + ${width} * 2"

    move-object v5, v2

    invoke-direct/range {v5 .. v11}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Landroid/content/Context;I[ILjava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 52
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/16 v3, 0x45

    filled-new-array {v3}, [I

    move-result-object v8

    const-string v10, "${bottom} - ${margin}"

    const v7, 0x7f100041

    const-string v9, "${margin} * 3 + ${width} * 2"

    move-object v5, v2

    invoke-direct/range {v5 .. v11}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Landroid/content/Context;I[ILjava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 54
    new-instance v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/16 v2, 0x154

    filled-new-array {v2}, [I

    move-result-object v15

    const-string v17, "${screen_height} - ${margin} * 2 - ${height} * 2"

    const/16 v18, 0x1

    const v14, 0x7f10004b

    const-string v16, "${margin} * 2 + ${width}"

    move-object v12, v1

    move-object/from16 v13, p1

    invoke-direct/range {v12 .. v18}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Landroid/content/Context;I[ILjava/lang/String;Ljava/lang/String;Z)V

    .line 55
    iput-boolean v4, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isToggle:Z

    .line 56
    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 57
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    new-instance v9, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    const/16 v2, 0x20

    filled-new-array {v2}, [I

    move-result-object v5

    const-string v7, "${bottom} - ${margin} * 2 - ${height}"

    const/4 v8, 0x1

    const v4, 0x7f100042

    const-string v6, "${right} - ${margin} * 2 - ${width}"

    move-object v2, v9

    move-object/from16 v3, p1

    invoke-direct/range {v2 .. v8}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>(Landroid/content/Context;I[ILjava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/16 v1, 0x8

    .line 60
    iput v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->version:I

    return-void
.end method

.method public constructor <init>(Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/customcontrols/ControlData;",
            ">;",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;",
            ">;",
            "Ljava/util/List<",
            "Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;",
            ">;)V"
        }
    .end annotation

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 12
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->version:I

    .line 24
    iput-object p1, p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    .line 25
    iput-object p2, p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mDrawerDataList:Ljava/util/List;

    .line 26
    iput-object p3, p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mJoystickDataList:Ljava/util/List;

    const/high16 p1, 0x42c80000    # 100.0f

    .line 27
    iput p1, p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->scaledAt:F

    return-void
.end method


# virtual methods
.method public save(Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x8

    .line 66
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->version:I

    .line 68
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {v0, p0}, Lcom/google/gson/Gson;->toJson(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lnet/kdt/pojavlaunch/Tools;->write(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
