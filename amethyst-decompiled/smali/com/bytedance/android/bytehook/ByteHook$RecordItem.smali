.class public final enum Lcom/bytedance/android/bytehook/ByteHook$RecordItem;
.super Ljava/lang/Enum;
.source "ByteHook.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/bytedance/android/bytehook/ByteHook;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "RecordItem"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/bytedance/android/bytehook/ByteHook$RecordItem;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

.field public static final enum CALLER_LIB_NAME:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

.field public static final enum ERRNO:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

.field public static final enum LIB_NAME:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

.field public static final enum NEW_ADDR:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

.field public static final enum OP:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

.field public static final enum STUB:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

.field public static final enum SYM_NAME:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

.field public static final enum TIMESTAMP:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;


# direct methods
.method static constructor <clinit>()V
    .locals 16

    .line 299
    new-instance v0, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    const-string v1, "TIMESTAMP"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;->TIMESTAMP:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    .line 300
    new-instance v1, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    const-string v3, "CALLER_LIB_NAME"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;->CALLER_LIB_NAME:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    .line 301
    new-instance v3, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    const-string v5, "OP"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;->OP:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    .line 302
    new-instance v5, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    const-string v7, "LIB_NAME"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;->LIB_NAME:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    .line 303
    new-instance v7, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    const-string v9, "SYM_NAME"

    const/4 v10, 0x4

    invoke-direct {v7, v9, v10}, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;-><init>(Ljava/lang/String;I)V

    sput-object v7, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;->SYM_NAME:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    .line 304
    new-instance v9, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    const-string v11, "NEW_ADDR"

    const/4 v12, 0x5

    invoke-direct {v9, v11, v12}, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;-><init>(Ljava/lang/String;I)V

    sput-object v9, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;->NEW_ADDR:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    .line 305
    new-instance v11, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    const-string v13, "ERRNO"

    const/4 v14, 0x6

    invoke-direct {v11, v13, v14}, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;-><init>(Ljava/lang/String;I)V

    sput-object v11, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;->ERRNO:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    .line 306
    new-instance v13, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    const-string v15, "STUB"

    const/4 v14, 0x7

    invoke-direct {v13, v15, v14}, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;-><init>(Ljava/lang/String;I)V

    sput-object v13, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;->STUB:Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    const/16 v15, 0x8

    .line 298
    new-array v15, v15, [Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    aput-object v0, v15, v2

    aput-object v1, v15, v4

    aput-object v3, v15, v6

    aput-object v5, v15, v8

    aput-object v7, v15, v10

    aput-object v9, v15, v12

    const/4 v0, 0x6

    aput-object v11, v15, v0

    aput-object v13, v15, v14

    sput-object v15, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;->$VALUES:[Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 298
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/bytedance/android/bytehook/ByteHook$RecordItem;
    .locals 1

    .line 298
    const-class v0, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    return-object p0
.end method

.method public static values()[Lcom/bytedance/android/bytehook/ByteHook$RecordItem;
    .locals 1

    .line 298
    sget-object v0, Lcom/bytedance/android/bytehook/ByteHook$RecordItem;->$VALUES:[Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    invoke-virtual {v0}, [Lcom/bytedance/android/bytehook/ByteHook$RecordItem;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/bytedance/android/bytehook/ByteHook$RecordItem;

    return-object v0
.end method
