.class public Lorg/htmlcleaner/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# static fields
.field private static final ASCII_CHAR:Ljava/util/regex/Pattern;

.field public static DECIMAL:Ljava/util/regex/Pattern;

.field public static HEX_RELAXED:Ljava/util/regex/Pattern;

.field public static HEX_STRICT:Ljava/util/regex/Pattern;

.field private static ampNcr:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 163
    const-string v0, "\\p{Print}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/htmlcleaner/Utils;->ASCII_CHAR:Ljava/util/regex/Pattern;

    .line 216
    const-string v0, "^([x|X][\\p{XDigit}]+)(;?)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/htmlcleaner/Utils;->HEX_STRICT:Ljava/util/regex/Pattern;

    .line 217
    const-string v0, "^0*([x|X][\\p{XDigit}]+)(;?)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/htmlcleaner/Utils;->HEX_RELAXED:Ljava/util/regex/Pattern;

    .line 218
    const-string v0, "^([\\p{Digit}]+)(;?)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lorg/htmlcleaner/Utils;->DECIMAL:Ljava/util/regex/Pattern;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static convertToUnicode(Ljava/lang/String;ZZZLjava/lang/StringBuilder;I)I
    .locals 7

    .line 174
    const-string v0, ";"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x1

    .line 175
    invoke-static {p0, p5, v2, v1}, Lorg/htmlcleaner/Utils;->extractCharCode(Ljava/lang/String;IZLjava/lang/StringBuilder;)I

    move-result p0

    .line 176
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result p5

    const-string v3, "&amp;"

    if-lez p5, :cond_9

    const/4 p5, 0x0

    .line 178
    :try_start_0
    invoke-virtual {v1, p5, v2}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "x"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 179
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->substring(I)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x10

    invoke-static {v5, v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v5

    :goto_0
    int-to-char v5, v5

    goto :goto_1

    :cond_0
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    goto :goto_0

    .line 182
    :goto_1
    sget-object v6, Lorg/htmlcleaner/SpecialEntities;->INSTANCE:Lorg/htmlcleaner/SpecialEntities;

    invoke-virtual {v6, v5}, Lorg/htmlcleaner/SpecialEntities;->getSpecialEntityByUnicode(I)Lorg/htmlcleaner/SpecialEntity;

    move-result-object v6

    if-nez v5, :cond_1

    .line 186
    invoke-virtual {p4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_3

    :cond_1
    if-eqz v6, :cond_6

    .line 187
    invoke-virtual {v6}, Lorg/htmlcleaner/SpecialEntity;->isHtmlSpecialEntity()Z

    move-result v3

    if-eqz v3, :cond_2

    if-nez p2, :cond_6

    :cond_2
    if-eqz p1, :cond_3

    .line 192
    invoke-virtual {v6}, Lorg/htmlcleaner/SpecialEntity;->getHtmlString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    if-eqz p3, :cond_5

    if-eqz v4, :cond_4

    invoke-virtual {v6}, Lorg/htmlcleaner/SpecialEntity;->getHexNCR()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_4
    invoke-virtual {v6}, Lorg/htmlcleaner/SpecialEntity;->getDecimalNCR()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_5
    invoke-virtual {v6}, Lorg/htmlcleaner/SpecialEntity;->getEscapedXmlString()Ljava/lang/String;

    move-result-object p1

    :goto_2
    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_6
    if-eqz p2, :cond_7

    .line 197
    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 198
    :cond_7
    sget-object p1, Lorg/htmlcleaner/Utils;->ASCII_CHAR:Ljava/util/regex/Pattern;

    new-instance p2, Ljava/lang/String;

    new-array p3, v2, [C

    aput-char v5, p3, p5

    invoke-direct {p2, p3}, Ljava/lang/String;-><init>([C)V

    invoke-virtual {p1, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_8

    .line 201
    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 203
    :cond_8
    const-string p1, "&#"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    .line 207
    :catch_0
    const-string p1, "&amp;#"

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    .line 210
    :cond_9
    invoke-virtual {p4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_3
    return p0
.end method

.method public static escapeXml(Ljava/lang/String;Lorg/htmlcleaner/CleanerProperties;Z)Ljava/lang/String;
    .locals 7

    .line 89
    invoke-virtual {p1}, Lorg/htmlcleaner/CleanerProperties;->isAdvancedXmlEscape()Z

    move-result v1

    .line 90
    invoke-virtual {p1}, Lorg/htmlcleaner/CleanerProperties;->isRecognizeUnicodeChars()Z

    move-result v2

    .line 91
    invoke-virtual {p1}, Lorg/htmlcleaner/CleanerProperties;->isTranslateSpecialEntities()Z

    move-result v3

    .line 92
    invoke-virtual {p1}, Lorg/htmlcleaner/CleanerProperties;->isTransResCharsToNCR()Z

    move-result v5

    .line 93
    invoke-virtual {p1}, Lorg/htmlcleaner/CleanerProperties;->isTransSpecialEntitiesToNCR()Z

    move-result v6

    move-object v0, p0

    move v4, p2

    .line 94
    invoke-static/range {v0 .. v6}, Lorg/htmlcleaner/Utils;->escapeXml(Ljava/lang/String;ZZZZZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static escapeXml(Ljava/lang/String;ZZZZZZ)Ljava/lang/String;
    .locals 8

    if-eqz p0, :cond_e

    .line 112
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 113
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_d

    .line 116
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x26

    if-ne v2, v3, :cond_a

    if-nez p1, :cond_0

    if-eqz p2, :cond_1

    :cond_0
    add-int/lit8 v2, v0, -0x1

    if-ge v1, v2, :cond_1

    add-int/lit8 v2, v1, 0x1

    .line 120
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x23

    if-ne v2, v3, :cond_1

    add-int/lit8 v6, v1, 0x2

    move-object v1, p0

    move v2, p4

    move v3, p2

    move v4, p6

    move-object v5, v7

    .line 121
    invoke-static/range {v1 .. v6}, Lorg/htmlcleaner/Utils;->convertToUnicode(Ljava/lang/String;ZZZLjava/lang/StringBuilder;I)I

    move-result v1

    goto/16 :goto_5

    .line 122
    :cond_1
    const-string v2, "&amp;"

    if-nez p3, :cond_2

    if-eqz p1, :cond_8

    :cond_2
    sget-object v3, Lorg/htmlcleaner/SpecialEntities;->INSTANCE:Lorg/htmlcleaner/SpecialEntities;

    const/16 v4, 0xa

    sub-int v5, v0, v1

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/2addr v4, v1

    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lorg/htmlcleaner/SpecialEntities;->getSpecialEntity(Ljava/lang/String;)Lorg/htmlcleaner/SpecialEntity;

    move-result-object v3

    if-eqz v3, :cond_8

    if-eqz p3, :cond_4

    .line 124
    invoke-virtual {v3}, Lorg/htmlcleaner/SpecialEntity;->isHtmlSpecialEntity()Z

    move-result v4

    if-eqz v4, :cond_4

    if-eqz p2, :cond_3

    .line 126
    invoke-virtual {v3}, Lorg/htmlcleaner/SpecialEntity;->intValue()I

    move-result v2

    int-to-char v2, v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 128
    :cond_3
    invoke-virtual {v3}, Lorg/htmlcleaner/SpecialEntity;->getDecimalNCR()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 130
    :goto_1
    invoke-virtual {v3}, Lorg/htmlcleaner/SpecialEntity;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    goto :goto_3

    :cond_4
    if-eqz p1, :cond_6

    if-eqz p5, :cond_5

    .line 132
    invoke-virtual {v3}, Lorg/htmlcleaner/SpecialEntity;->getDecimalNCR()Ljava/lang/String;

    move-result-object v2

    goto :goto_2

    :cond_5
    invoke-virtual {v3, p4}, Lorg/htmlcleaner/SpecialEntity;->getEscaped(Z)Ljava/lang/String;

    move-result-object v2

    :goto_2
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 133
    invoke-virtual {v3}, Lorg/htmlcleaner/SpecialEntity;->getKey()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    :goto_3
    add-int/lit8 v2, v2, 0x1

    add-int/2addr v1, v2

    goto :goto_5

    :cond_6
    if-eqz p5, :cond_7

    .line 135
    invoke-static {}, Lorg/htmlcleaner/Utils;->getAmpNcr()Ljava/lang/String;

    move-result-object v2

    :cond_7
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    :cond_8
    if-eqz p5, :cond_9

    .line 138
    invoke-static {}, Lorg/htmlcleaner/Utils;->getAmpNcr()Ljava/lang/String;

    move-result-object v2

    :cond_9
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 140
    :cond_a
    sget-object v3, Lorg/htmlcleaner/SpecialEntities;->INSTANCE:Lorg/htmlcleaner/SpecialEntities;

    invoke-virtual {v3, v2}, Lorg/htmlcleaner/SpecialEntities;->getSpecialEntityByUnicode(I)Lorg/htmlcleaner/SpecialEntity;

    move-result-object v3

    if-eqz v3, :cond_c

    if-eqz p5, :cond_b

    .line 141
    invoke-virtual {v3}, Lorg/htmlcleaner/SpecialEntity;->getDecimalNCR()Ljava/lang/String;

    move-result-object v2

    goto :goto_4

    :cond_b
    invoke-virtual {v3, p4}, Lorg/htmlcleaner/SpecialEntity;->getEscaped(Z)Ljava/lang/String;

    move-result-object v2

    :goto_4
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    .line 143
    :cond_c
    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    .line 147
    :cond_d
    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e
    const/4 p0, 0x0

    return-object p0
.end method

.method private static extractCharCode(Ljava/lang/String;IZLjava/lang/StringBuilder;)I
    .locals 2

    .line 234
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v1, p1, 0xf

    .line 235
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p0

    if-eqz p2, :cond_0

    .line 238
    sget-object p2, Lorg/htmlcleaner/Utils;->HEX_RELAXED:Ljava/util/regex/Pattern;

    invoke-virtual {p2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    goto :goto_0

    .line 240
    :cond_0
    sget-object p2, Lorg/htmlcleaner/Utils;->HEX_STRICT:Ljava/util/regex/Pattern;

    invoke-virtual {p2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    .line 243
    :goto_0
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object p2, Lorg/htmlcleaner/Utils;->DECIMAL:Ljava/util/regex/Pattern;

    invoke-virtual {p2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    if-eqz p0, :cond_2

    .line 245
    :cond_1
    invoke-virtual {p2}, Ljava/util/regex/Matcher;->end()I

    move-result p0

    const/4 v0, 0x1

    sub-int/2addr p0, v0

    add-int/2addr p1, p0

    .line 246
    invoke-virtual {p2, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_2
    return p1
.end method

.method private static getAmpNcr()Ljava/lang/String;
    .locals 2

    .line 156
    sget-object v0, Lorg/htmlcleaner/Utils;->ampNcr:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 157
    sget-object v0, Lorg/htmlcleaner/SpecialEntities;->INSTANCE:Lorg/htmlcleaner/SpecialEntities;

    const/16 v1, 0x26

    invoke-virtual {v0, v1}, Lorg/htmlcleaner/SpecialEntities;->getSpecialEntityByUnicode(I)Lorg/htmlcleaner/SpecialEntity;

    move-result-object v0

    invoke-virtual {v0}, Lorg/htmlcleaner/SpecialEntity;->getDecimalNCR()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lorg/htmlcleaner/Utils;->ampNcr:Ljava/lang/String;

    .line 160
    :cond_0
    sget-object v0, Lorg/htmlcleaner/Utils;->ampNcr:Ljava/lang/String;

    return-object v0
.end method

.method public static getXmlNSPrefix(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x3a

    .line 321
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    .line 323
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getXmlName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x3a

    .line 334
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    .line 335
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 336
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method public static isEmptyString(Ljava/lang/Object;)Z
    .locals 8

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    .line 294
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 295
    invoke-static/range {v1 .. v7}, Lorg/htmlcleaner/Utils;->escapeXml(Ljava/lang/String;ZZZZZZ)Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0xa0

    const/16 v2, 0x20

    .line 297
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 298
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static isIdentifierHelperChar(C)Z
    .locals 1

    const/16 v0, 0x3a

    if-eq v0, p0, :cond_1

    const/16 v0, 0x2e

    if-eq v0, p0, :cond_1

    const/16 v0, 0x2d

    if-eq v0, p0, :cond_1

    const/16 v0, 0x5f

    if-ne v0, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method static isValidInt(Ljava/lang/String;I)Z
    .locals 0

    .line 344
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method static isValidXmlChar(C)Z
    .locals 1

    const/16 v0, 0x20

    if-lt p0, v0, :cond_0

    const v0, 0xd7ff

    if-le p0, v0, :cond_3

    :cond_0
    const/16 v0, 0x9

    if-eq p0, v0, :cond_3

    const/16 v0, 0xa

    if-eq p0, v0, :cond_3

    const/16 v0, 0xd

    if-eq p0, v0, :cond_3

    const v0, 0xe000

    if-lt p0, v0, :cond_1

    const v0, 0xfffd

    if-le p0, v0, :cond_3

    :cond_1
    const/high16 v0, 0x10000

    if-lt p0, v0, :cond_2

    const v0, 0x10ffff

    if-gt p0, v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static isValidXmlIdentifier(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    .line 269
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_0

    return v0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    .line 274
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-nez v2, :cond_1

    .line 275
    invoke-static {v3}, Ljava/lang/Character;->isUnicodeIdentifierStart(C)Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_1
    invoke-static {v3}, Ljava/lang/Character;->isUnicodeIdentifierStart(C)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-nez v4, :cond_3

    invoke-static {v3}, Lorg/htmlcleaner/Utils;->isIdentifierHelperChar(C)Z

    move-result v3

    if-nez v3, :cond_3

    :cond_2
    return v0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    const/4 p0, 0x1

    return p0

    :cond_5
    return v0
.end method

.method static readUrl(Ljava/net/URL;Ljava/lang/String;)Ljava/lang/CharSequence;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 62
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x400

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 63
    invoke-virtual {p0}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object p0

    .line 65
    :try_start_0
    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, p0, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 66
    new-array p1, v1, [C

    .line 70
    :cond_0
    invoke-virtual {v2, p1}, Ljava/io/InputStreamReader;->read([C)I

    move-result v1

    if-ltz v1, :cond_1

    const/4 v3, 0x0

    .line 72
    invoke-virtual {v0, p1, v3, v1}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    if-gtz v1, :cond_0

    .line 76
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object v0

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    throw p1
.end method

.method public static tokenize(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 303
    new-array p0, v0, [Ljava/lang/String;

    return-object p0

    .line 306
    :cond_0
    new-instance v1, Ljava/util/StringTokenizer;

    invoke-direct {v1, p0, p1}, Ljava/util/StringTokenizer;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->countTokens()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    .line 309
    :goto_0
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->hasMoreTokens()Z

    move-result p1

    if-eqz p1, :cond_1

    add-int/lit8 p1, v0, 0x1

    .line 310
    invoke-virtual {v1}, Ljava/util/StringTokenizer;->nextToken()Ljava/lang/String;

    move-result-object v2

    aput-object v2, p0, v0

    move v0, p1

    goto :goto_0

    :cond_1
    return-object p0
.end method
