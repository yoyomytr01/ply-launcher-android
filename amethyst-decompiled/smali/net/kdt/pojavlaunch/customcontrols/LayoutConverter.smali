.class public Lnet/kdt/pojavlaunch/customcontrols/LayoutConverter;
.super Ljava/lang/Object;
.source "LayoutConverter.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static computeStrokeWidth(FFF)I
    .locals 0

    .line 203
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    const/high16 p2, 0x42c80000    # 100.0f

    div-float/2addr p0, p2

    mul-float p1, p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static convertStrokeWidth(Lnet/kdt/pojavlaunch/customcontrols/CustomControls;)V
    .locals 6

    .line 187
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    .line 188
    iget v2, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeWidth:F

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v3

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v4

    invoke-static {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/LayoutConverter;->computeStrokeWidth(FFF)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->pxToDp(F)F

    move-result v2

    iput v2, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeWidth:F

    goto :goto_0

    .line 191
    :cond_0
    iget-object p0, p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mDrawerDataList:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    .line 192
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget v2, v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeWidth:F

    iget-object v3, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {v3}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v3

    iget-object v4, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {v4}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getHeight()F

    move-result v4

    invoke-static {v2, v3, v4}, Lnet/kdt/pojavlaunch/customcontrols/LayoutConverter;->computeStrokeWidth(FFF)I

    move-result v2

    int-to-float v2, v2

    invoke-static {v2}, Lnet/kdt/pojavlaunch/Tools;->pxToDp(F)F

    move-result v2

    iput v2, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeWidth:F

    .line 193
    iget-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->buttonProperties:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    .line 194
    iget v3, v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeWidth:F

    iget-object v4, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {v4}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v4

    iget-object v5, v0, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {v5}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->getWidth()F

    move-result v5

    invoke-static {v3, v4, v5}, Lnet/kdt/pojavlaunch/customcontrols/LayoutConverter;->computeStrokeWidth(FFF)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v3}, Lnet/kdt/pojavlaunch/Tools;->pxToDp(F)F

    move-result v3

    iput v3, v2, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeWidth:F

    goto :goto_1

    :cond_2
    return-void
.end method

.method private static convertV1Layout(Lorg/json/JSONObject;)Lnet/kdt/pojavlaunch/customcontrols/CustomControls;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 128
    new-instance v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    invoke-direct {v0}, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;-><init>()V

    .line 129
    const-string v1, "mControlDataList"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 130
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    const/4 v5, 0x3

    if-ge v3, v4, :cond_6

    .line 131
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 132
    new-instance v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-direct {v6}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;-><init>()V

    const/4 v7, 0x4

    .line 133
    new-array v7, v7, [I

    aput v2, v7, v2

    const/4 v8, 0x1

    aput v2, v7, v8

    const/4 v9, 0x2

    aput v2, v7, v9

    aput v2, v7, v5

    .line 137
    const-string v5, "dynamicX"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    .line 138
    const-string v5, "dynamicY"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    .line 139
    iget-object v5, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    invoke-static {v5}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_0

    const-string/jumbo v5, "x"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_0

    .line 140
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v9

    .line 141
    sget v5, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    int-to-double v11, v5

    div-double/2addr v9, v11

    .line 142
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v9, " * ${screen_width}"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    .line 144
    :cond_0
    iget-object v5, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    invoke-static {v5}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_1

    const-string/jumbo v5, "y"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1

    .line 145
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v9

    .line 146
    sget v5, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    int-to-double v11, v5

    div-double/2addr v9, v11

    .line 147
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    const-string v9, " * ${screen_height}"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    .line 149
    :cond_1
    const-string v5, "name"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->name:Ljava/lang/String;

    .line 150
    const-string/jumbo v5, "transparency"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    add-int/lit8 v5, v5, -0x64

    mul-int/lit8 v5, v5, -0x1

    int-to-float v5, v5

    const/high16 v9, 0x42c80000    # 100.0f

    div-float/2addr v5, v9

    iput v5, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->opacity:F

    .line 151
    const-string v5, "passThruEnabled"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    iput-boolean v5, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->passThruEnabled:Z

    .line 152
    const-string v5, "isToggle"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    iput-boolean v5, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->isToggle:Z

    .line 153
    const-string v5, "height"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v6, v5}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setHeight(F)V

    .line 154
    const-string/jumbo v5, "width"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v6, v5}, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->setWidth(F)V

    const/high16 v5, 0x4d000000    # 1.3421773E8f

    .line 155
    iput v5, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->bgColor:I

    const/4 v5, 0x0

    .line 156
    iput v5, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->strokeWidth:F

    .line 157
    const-string v5, "isRound"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    const/high16 v5, 0x420c0000    # 35.0f

    .line 158
    iput v5, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->cornerRadius:F

    .line 161
    :cond_2
    const-string v5, "holdShift"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/16 v5, 0x154

    .line 162
    aput v5, v7, v2

    goto :goto_1

    :cond_3
    const/4 v8, 0x0

    .line 165
    :goto_1
    const-string v5, "holdCtrl"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v5, 0x155

    .line 166
    aput v5, v7, v8

    add-int/lit8 v8, v8, 0x1

    .line 169
    :cond_4
    const-string v5, "holdAlt"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    const/16 v5, 0x156

    .line 170
    aput v5, v7, v8

    add-int/lit8 v8, v8, 0x1

    .line 173
    :cond_5
    const-string v5, "keycode"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    aput v4, v7, v8

    .line 174
    iput-object v7, v6, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->keycodes:[I

    .line 175
    iget-object v4, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 177
    :cond_6
    const-string v1, "scaledAt"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v1

    double-to-float p0, v1

    iput p0, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->scaledAt:F

    .line 178
    iput v5, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->version:I

    return-object v0
.end method

.method private static convertV2Layout(Lorg/json/JSONObject;)Lnet/kdt/pojavlaunch/customcontrols/CustomControls;
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 85
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    const-class v2, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    invoke-virtual {v0, v1, v2}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    .line 86
    const-string v1, "mControlDataList"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 87
    new-instance v2, Ljava/util/ArrayList;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v2, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    const/4 v2, 0x0

    const/4 v3, 0x0

    .line 88
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    const-string v5, " * ${screen_height}"

    const-string v6, " * ${screen_width}"

    const-string/jumbo v7, "y"

    const-string/jumbo v8, "x"

    if-ge v3, v4, :cond_2

    .line 89
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 90
    sget-object v9, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v10

    const-class v11, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    invoke-virtual {v9, v10, v11}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    .line 91
    iget-object v10, v9, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    invoke-static {v10}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_0

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_0

    .line 92
    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v10

    .line 93
    sget v8, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    int-to-double v12, v8

    div-double/2addr v10, v12

    .line 94
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v10, v11}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v9, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    .line 96
    :cond_0
    iget-object v6, v9, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    invoke-static {v6}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 97
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v6

    .line 98
    sget v4, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    int-to-double v10, v4

    div-double/2addr v6, v10

    .line 99
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v6, v7}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v9, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    .line 101
    :cond_1
    iget-object v4, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mControlDataList:Ljava/util/List;

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 103
    :cond_2
    const-string v1, "mDrawerDataList"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 104
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mDrawerDataList:Ljava/util/List;

    .line 105
    :goto_1
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v2, v1, :cond_5

    .line 106
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 107
    const-string v3, "properties"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 108
    sget-object v4, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    const-class v9, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    invoke-virtual {v4, v1, v9}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;

    .line 109
    iget-object v4, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget-object v4, v4, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    invoke-static {v4}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 110
    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v9

    .line 111
    sget v4, Lorg/lwjgl/glfw/CallbackBridge;->physicalWidth:I

    int-to-double v11, v4

    div-double/2addr v9, v11

    .line 112
    iget-object v4, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9, v10}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v4, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicX:Ljava/lang/String;

    .line 114
    :cond_3
    iget-object v4, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    iget-object v4, v4, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    invoke-static {v4}, Lnet/kdt/pojavlaunch/Tools;->isValidString(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_4

    .line 115
    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->getDouble(Ljava/lang/String;)D

    move-result-wide v3

    .line 116
    sget v9, Lorg/lwjgl/glfw/CallbackBridge;->physicalHeight:I

    int-to-double v9, v9

    div-double/2addr v3, v9

    .line 117
    iget-object v9, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlDrawerData;->properties:Lnet/kdt/pojavlaunch/customcontrols/ControlData;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3, v4}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v9, Lnet/kdt/pojavlaunch/customcontrols/ControlData;->dynamicY:Ljava/lang/String;

    .line 119
    :cond_4
    iget-object v3, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mDrawerDataList:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 121
    :cond_5
    invoke-static {v0}, Lnet/kdt/pojavlaunch/customcontrols/LayoutConverter;->convertStrokeWidth(Lnet/kdt/pojavlaunch/customcontrols/CustomControls;)V

    const/4 p0, 0x3

    .line 123
    iput p0, v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->version:I

    return-object v0
.end method

.method private static convertV3_4Layout(Lorg/json/JSONObject;)Lnet/kdt/pojavlaunch/customcontrols/CustomControls;
    .locals 2

    .line 77
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-class v1, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    .line 78
    invoke-static {p0}, Lnet/kdt/pojavlaunch/customcontrols/LayoutConverter;->convertStrokeWidth(Lnet/kdt/pojavlaunch/customcontrols/CustomControls;)V

    const/4 v0, 0x6

    .line 79
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->version:I

    return-object p0
.end method

.method public static convertV6_7Layout(Lorg/json/JSONObject;)Lnet/kdt/pojavlaunch/customcontrols/CustomControls;
    .locals 9

    .line 57
    sget-object v0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    invoke-virtual {p0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-class v1, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    invoke-virtual {v0, p0, v1}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    .line 58
    iget-object v0, p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->mJoystickDataList:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;

    .line 59
    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->getHeight()F

    move-result v2

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->getWidth()F

    move-result v3

    cmpl-float v2, v2, v3

    if-lez v2, :cond_0

    .line 61
    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->getHeight()F

    move-result v2

    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->getWidth()F

    move-result v3

    div-float/2addr v2, v3

    .line 63
    iget-object v3, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->dynamicX:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v6, " * ${height})"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v7, "${height}"

    invoke-virtual {v3, v7, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->dynamicX:Ljava/lang/String;

    .line 64
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->dynamicY:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v7, v5}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " + ("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/high16 v4, 0x3f800000    # 1.0f

    sub-float/2addr v2, v4

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->dynamicY:Ljava/lang/String;

    .line 66
    invoke-virtual {v1}, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->getWidth()F

    move-result v2

    invoke-virtual {v1, v2}, Lnet/kdt/pojavlaunch/customcontrols/ControlJoystickData;->setHeight(F)V

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    .line 69
    iput v0, p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->version:I

    return-object p0
.end method

.method public static loadAndConvertIfNecessary(Ljava/lang/String;)Lnet/kdt/pojavlaunch/customcontrols/CustomControls;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/google/gson/JsonSyntaxException;
        }
    .end annotation

    .line 19
    const-string/jumbo v0, "version"

    invoke-static {p0}, Lnet/kdt/pojavlaunch/Tools;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 21
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 23
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 24
    invoke-static {v2}, Lnet/kdt/pojavlaunch/customcontrols/LayoutConverter;->convertV1Layout(Lorg/json/JSONObject;)Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    move-result-object v0

    .line 25
    invoke-virtual {v0, p0}, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->save(Ljava/lang/String;)V

    return-object v0

    .line 28
    :cond_0
    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    .line 30
    invoke-static {v2}, Lnet/kdt/pojavlaunch/customcontrols/LayoutConverter;->convertV2Layout(Lorg/json/JSONObject;)Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    move-result-object v0

    .line 31
    invoke-virtual {v0, p0}, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;->save(Ljava/lang/String;)V

    return-object v0

    :cond_1
    const/4 p0, 0x3

    if-eq v0, p0, :cond_6

    const/4 p0, 0x4

    if-eq v0, p0, :cond_6

    const/4 p0, 0x5

    if-ne v0, p0, :cond_2

    goto :goto_1

    :cond_2
    const/4 p0, 0x6

    if-eq v0, p0, :cond_5

    const/4 p0, 0x7

    if-ne v0, p0, :cond_3

    goto :goto_0

    :cond_3
    const/16 p0, 0x8

    if-ne v0, p0, :cond_4

    .line 41
    sget-object p0, Lnet/kdt/pojavlaunch/Tools;->GLOBAL_GSON:Lcom/google/gson/Gson;

    const-class v0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    invoke-virtual {p0, v1, v0}, Lcom/google/gson/Gson;->fromJson(Ljava/lang/String;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    return-object p0

    :cond_4
    const/4 p0, 0x0

    return-object p0

    .line 38
    :cond_5
    :goto_0
    invoke-static {v2}, Lnet/kdt/pojavlaunch/customcontrols/LayoutConverter;->convertV6_7Layout(Lorg/json/JSONObject;)Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    move-result-object p0

    return-object p0

    .line 35
    :cond_6
    :goto_1
    invoke-static {v2}, Lnet/kdt/pojavlaunch/customcontrols/LayoutConverter;->convertV3_4Layout(Lorg/json/JSONObject;)Lnet/kdt/pojavlaunch/customcontrols/CustomControls;

    move-result-object p0
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    .line 46
    new-instance v0, Lcom/google/gson/JsonSyntaxException;

    const-string v1, "Failed to load"

    invoke-direct {v0, v1, p0}, Lcom/google/gson/JsonSyntaxException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v0
.end method
