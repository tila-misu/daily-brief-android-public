.class final Lcom/chatgpt/dailybrief/CanvasFormula$Parser;
.super Ljava/lang/Object;
.source "CanvasFormula.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chatgpt/dailybrief/CanvasFormula;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Parser"
.end annotation


# instance fields
.field at:I

.field final metric:Landroid/graphics/Paint;

.field final source:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/graphics/Paint;)V
    .registers 3

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->metric:Landroid/graphics/Paint;

    return-void
.end method

.method static synthetic lambda$atom$2(Lcom/chatgpt/dailybrief/CanvasFormula$Box;FFLcom/chatgpt/dailybrief/CanvasFormula$Box;FFFLandroid/graphics/Canvas;FFLandroid/graphics/Paint;)V
    .registers 18

    .line 89
    move-object v0, p0

    move-object v1, p3

    move-object v2, p7

    move-object/from16 v3, p10

    iget-object v4, v0, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->pen:Lcom/chatgpt/dailybrief/CanvasFormula$Pen;

    iget v0, v0, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->w:F

    sub-float v0, p1, v0

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v0, v5

    add-float/2addr v0, p8

    add-float v6, p9, p2

    invoke-interface {v4, p7, v0, v6, v3}, Lcom/chatgpt/dailybrief/CanvasFormula$Pen;->draw(Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V

    iget-object v0, v1, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->pen:Lcom/chatgpt/dailybrief/CanvasFormula$Pen;

    iget v1, v1, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->w:F

    sub-float v1, p1, v1

    mul-float/2addr v1, v5

    add-float/2addr v1, p8

    add-float v4, p9, p4

    invoke-interface {v0, p7, v1, v4, v3}, Lcom/chatgpt/dailybrief/CanvasFormula$Pen;->draw(Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V

    .line 90
    const v0, 0x3d3851ec    # 0.045f

    mul-float/2addr v0, p5

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v0, 0x3d8f5c29    # 0.07f

    mul-float/2addr v0, p5

    add-float v1, p8, v0

    add-float v4, p9, p6

    add-float v5, p8, p1

    sub-float v0, v5, v0

    move-object p0, p7

    move p1, v1

    move p2, v4

    move p3, v0

    move p4, v4

    move-object/from16 p5, p10

    invoke-virtual/range {p0 .. p5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 91
    return-void
.end method

.method static synthetic lambda$line$1(Ljava/util/ArrayList;Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V
    .registers 7

    .line 58
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iget-object v1, v0, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->pen:Lcom/chatgpt/dailybrief/CanvasFormula$Pen;

    invoke-interface {v1, p1, p2, p3, p4}, Lcom/chatgpt/dailybrief/CanvasFormula$Pen;->draw(Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V

    iget v0, v0, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->w:F

    add-float/2addr p2, v0

    goto :goto_4

    :cond_19
    return-void
.end method

.method static synthetic lambda$scripts$3(Lcom/chatgpt/dailybrief/CanvasFormula$Box;Lcom/chatgpt/dailybrief/CanvasFormula$Box;FFLcom/chatgpt/dailybrief/CanvasFormula$Box;FLandroid/graphics/Canvas;FFLandroid/graphics/Paint;)V
    .registers 10

    .line 103
    iget-object p0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->pen:Lcom/chatgpt/dailybrief/CanvasFormula$Pen;

    invoke-interface {p0, p6, p7, p8, p9}, Lcom/chatgpt/dailybrief/CanvasFormula$Pen;->draw(Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V

    if-eqz p1, :cond_f

    iget-object p0, p1, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->pen:Lcom/chatgpt/dailybrief/CanvasFormula$Pen;

    add-float p1, p7, p2

    add-float/2addr p3, p8

    invoke-interface {p0, p6, p1, p3, p9}, Lcom/chatgpt/dailybrief/CanvasFormula$Pen;->draw(Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V

    :cond_f
    if-eqz p4, :cond_18

    iget-object p0, p4, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->pen:Lcom/chatgpt/dailybrief/CanvasFormula$Pen;

    add-float/2addr p7, p2

    add-float/2addr p8, p5

    invoke-interface {p0, p6, p7, p8, p9}, Lcom/chatgpt/dailybrief/CanvasFormula$Pen;->draw(Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V

    .line 104
    :cond_18
    return-void
.end method

.method static synthetic lambda$text$0(Landroid/graphics/Typeface;FLjava/lang/String;Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V
    .registers 7

    .line 38
    invoke-virtual {p6, p0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {p6, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p3, p2, p4, p5, p6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method atom(FI)Lcom/chatgpt/dailybrief/CanvasFormula$Box;
    .registers 15

    .line 61
    const/16 v0, 0x12

    if-le p2, v0, :cond_7

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->fail()V

    :cond_7
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->spaces()V

    iget v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    iget-object v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lt v0, v1, :cond_17

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->fail()V

    .line 62
    :cond_17
    iget-object v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    iget v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 63
    const/16 v1, 0x7b

    const/4 v2, 0x1

    if-ne v0, v1, :cond_2e

    add-int/2addr p2, v2

    invoke-virtual {p0, p1, p2, v2}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->line(FIZ)Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    move-result-object p1

    return-object p1

    .line 64
    :cond_2e
    const/16 v1, 0x5e

    if-eq v0, v1, :cond_42

    const/16 v1, 0x5f

    if-eq v0, v1, :cond_42

    const/16 v1, 0x7d

    if-eq v0, v1, :cond_42

    const/16 v1, 0x26

    if-eq v0, v1, :cond_42

    const/16 v1, 0x24

    if-ne v0, v1, :cond_45

    :cond_42
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->fail()V

    .line 65
    :cond_45
    const/16 v1, 0x5c

    if-eq v0, v1, :cond_85

    .line 66
    invoke-static {v0}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p2

    .line 67
    const/16 v1, 0x3d

    const/16 v2, 0x2d

    if-eq v0, v1, :cond_61

    const/16 v1, 0x2b

    if-eq v0, v1, :cond_61

    if-eq v0, v2, :cond_61

    const/16 v1, 0x3c

    if-eq v0, v1, :cond_61

    const/16 v1, 0x3e

    if-ne v0, v1, :cond_7c

    :cond_61
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-ne v0, v2, :cond_70

    const-string p2, "\u2212"

    :cond_70
    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 68
    :cond_7c
    invoke-static {v0}, Ljava/lang/Character;->isLetter(C)Z

    move-result v0

    invoke-virtual {p0, p2, p1, v0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->text(Ljava/lang/String;FZ)Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    move-result-object p1

    return-object p1

    .line 70
    :cond_85
    iget v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    .line 71
    :goto_87
    iget v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    iget-object v3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_c7

    iget-object v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    iget v3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x41

    if-lt v1, v3, :cond_a9

    iget-object v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    iget v3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x5a

    if-le v1, v3, :cond_c1

    :cond_a9
    iget-object v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    iget v3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x61

    if-lt v1, v3, :cond_c7

    iget-object v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    iget v3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {v1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v3, 0x7a

    if-gt v1, v3, :cond_c7

    :cond_c1
    iget v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    add-int/2addr v1, v2

    iput v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    goto :goto_87

    .line 72
    :cond_c7
    iget v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    const-string v3, ""

    const/4 v4, 0x0

    if-ne v1, v0, :cond_10f

    .line 73
    iget v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    iget-object v5, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-lt v1, v5, :cond_db

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->fail()V

    .line 74
    :cond_db
    iget-object v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    iget v5, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    add-int/lit8 v6, v5, 0x1

    iput v6, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {v1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v1

    .line 75
    const-string v5, ",;:! "

    invoke-virtual {v5, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-ltz v5, :cond_fb

    const/16 p2, 0x21

    if-ne v1, p2, :cond_f4

    goto :goto_f6

    :cond_f4
    const-string v3, "\u2009"

    :goto_f6
    invoke-virtual {p0, v3, p1, v4}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->text(Ljava/lang/String;FZ)Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    move-result-object p1

    return-object p1

    .line 76
    :cond_fb
    const-string v5, "{}%$#_"

    invoke-virtual {v5, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-ltz v5, :cond_10c

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2, p1, v4}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->text(Ljava/lang/String;FZ)Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    move-result-object p1

    return-object p1

    .line 77
    :cond_10c
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->fail()V

    .line 79
    :cond_10f
    iget-object v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    iget v5, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {v1, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 80
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    sparse-switch v1, :sswitch_data_1ea

    :cond_11e
    goto :goto_151

    :sswitch_11f
    const-string v1, "tfrac"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11e

    const/4 v1, 0x4

    goto :goto_152

    :sswitch_129
    const-string v1, "right"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11e

    move v1, v2

    goto :goto_152

    :sswitch_133
    const-string v1, "dfrac"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11e

    const/4 v1, 0x3

    goto :goto_152

    :sswitch_13d
    const-string v1, "left"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11e

    move v1, v4

    goto :goto_152

    :sswitch_147
    const-string v1, "frac"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11e

    const/4 v1, 0x2

    goto :goto_152

    :goto_151
    const/4 v1, -0x1

    :goto_152
    packed-switch v1, :pswitch_data_200

    .line 94
    # getter for: Lcom/chatgpt/dailybrief/CanvasFormula;->SYMBOL:Ljava/util/Map;
    invoke-static {}, Lcom/chatgpt/dailybrief/CanvasFormula;->access$000()Ljava/util/Map;

    move-result-object p2

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-nez p2, :cond_1d3

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->fail()V

    goto :goto_1d3

    .line 85
    :pswitch_165
    const v0, 0x3f6147ae    # 0.88f

    mul-float/2addr v0, p1

    add-int/2addr p2, v2

    invoke-virtual {p0, v0, p2}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->atom(FI)Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    move-result-object v2

    invoke-virtual {p0, v0, p2}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->atom(FI)Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    move-result-object v5

    .line 86
    iget p2, v2, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->w:F

    iget v0, v5, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->w:F

    invoke-static {p2, v0}, Ljava/lang/Math;->max(FF)F

    move-result p2

    const v0, 0x3eb33333    # 0.35f

    mul-float/2addr v0, p1

    add-float/2addr p2, v0

    const v0, -0x41b33333    # -0.2f

    mul-float v8, p1, v0

    .line 87
    const v0, 0x3df5c28f    # 0.12f

    mul-float/2addr v0, p1

    sub-float v1, v8, v0

    iget v3, v2, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->d:F

    sub-float v4, v1, v3

    add-float/2addr v0, v8

    iget v1, v5, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->a:F

    add-float v6, v0, v1

    .line 88
    new-instance v0, Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    neg-float v1, v4

    iget v3, v2, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->a:F

    add-float v9, v1, v3

    iget v1, v5, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->d:F

    add-float v10, v6, v1

    new-instance v11, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;

    move-object v1, v11

    move v3, p2

    move v7, p1

    invoke-direct/range {v1 .. v8}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;-><init>(Lcom/chatgpt/dailybrief/CanvasFormula$Box;FFLcom/chatgpt/dailybrief/CanvasFormula$Box;FFF)V

    invoke-direct {v0, p2, v9, v10, v11}, Lcom/chatgpt/dailybrief/CanvasFormula$Box;-><init>(FFFLcom/chatgpt/dailybrief/CanvasFormula$Pen;)V

    return-object v0

    .line 82
    :pswitch_1aa
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->spaces()V

    iget v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    iget-object v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1cd

    iget-object v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    iget v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v1, 0x2e

    if-ne v0, v1, :cond_1cd

    iget p2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    add-int/2addr p2, v2

    iput p2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {p0, v3, p1, v4}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->text(Ljava/lang/String;FZ)Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    move-result-object p1

    return-object p1

    .line 83
    :cond_1cd
    add-int/2addr p2, v2

    invoke-virtual {p0, p1, p2}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->atom(FI)Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    move-result-object p1

    return-object p1

    .line 95
    :cond_1d3
    :goto_1d3
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    if-ne v0, v2, :cond_1e4

    invoke-virtual {p2, v4}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isLetter(C)Z

    move-result v0

    if-eqz v0, :cond_1e4

    goto :goto_1e5

    :cond_1e4
    move v2, v4

    :goto_1e5
    invoke-virtual {p0, p2, p1, v2}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->text(Ljava/lang/String;FZ)Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    move-result-object p1

    return-object p1

    :sswitch_data_1ea
    .sparse-switch
        0x3015ee -> :sswitch_147
        0x32a007 -> :sswitch_13d
        0x5b14452 -> :sswitch_133
        0x677c21c -> :sswitch_129
        0x692bc62 -> :sswitch_11f
    .end sparse-switch

    :pswitch_data_200
    .packed-switch 0x0
        :pswitch_1aa
        :pswitch_1aa
        :pswitch_165
        :pswitch_165
        :pswitch_165
    .end packed-switch
.end method

.method fail()V
    .registers 3

    .line 32
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported or invalid TeX"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method line(FIZ)Lcom/chatgpt/dailybrief/CanvasFormula$Box;
    .registers 12

    .line 41
    const/16 v0, 0x12

    if-le p2, v0, :cond_7

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->fail()V

    .line 42
    :cond_7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 43
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->spaces()V

    .line 44
    :goto_f
    iget v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    iget-object v2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_88

    iget-object v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    iget v2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x7d

    if-eq v1, v2, :cond_88

    .line 45
    invoke-virtual {p0, p1, p2}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->atom(FI)Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    move-result-object v1

    .line 46
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->spaces()V

    const/4 v2, 0x0

    move-object v3, v2

    .line 47
    :goto_2e
    iget v4, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    iget-object v5, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    if-ge v4, v5, :cond_79

    iget-object v4, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    iget v5, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {v4, v5}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x5e

    if-eq v4, v5, :cond_50

    iget-object v4, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    iget v6, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {v4, v6}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v6, 0x5f

    if-ne v4, v6, :cond_79

    .line 48
    :cond_50
    iget-object v4, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    iget v6, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    add-int/lit8 v7, v6, 0x1

    iput v7, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {v4, v6}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const v6, 0x3f2b851f    # 0.67f

    mul-float/2addr v6, p1

    add-int/lit8 v7, p2, 0x1

    invoke-virtual {p0, v6, v7}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->atom(FI)Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    move-result-object v6

    .line 49
    if-ne v4, v5, :cond_6f

    if-eqz v2, :cond_6d

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->fail()V

    :cond_6d
    move-object v2, v6

    goto :goto_75

    :cond_6f
    if-eqz v3, :cond_74

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->fail()V

    :cond_74
    move-object v3, v6

    .line 50
    :goto_75
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->spaces()V

    .line 51
    goto :goto_2e

    .line 52
    :cond_79
    if-nez v2, :cond_7d

    if-eqz v3, :cond_81

    :cond_7d
    invoke-virtual {p0, v1, v2, v3, p1}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->scripts(Lcom/chatgpt/dailybrief/CanvasFormula$Box;Lcom/chatgpt/dailybrief/CanvasFormula$Box;Lcom/chatgpt/dailybrief/CanvasFormula$Box;F)Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    move-result-object v1

    .line 53
    :cond_81
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->spaces()V

    .line 54
    goto :goto_f

    .line 55
    :cond_88
    if-eqz p3, :cond_9d

    iget p1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    iget-object p2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-lt p1, p2, :cond_97

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->fail()V

    :cond_97
    iget p1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    .line 56
    :cond_9d
    nop

    .line 57
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    move p3, p2

    move v1, p3

    :goto_a5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iget v3, v2, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->w:F

    add-float/2addr p2, v3

    iget v3, v2, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->a:F

    invoke-static {p3, v3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    iget v2, v2, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->d:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_a5

    .line 58
    :cond_c1
    new-instance p1, Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    new-instance v2, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda0;-><init>(Ljava/util/ArrayList;)V

    invoke-direct {p1, p2, p3, v1, v2}, Lcom/chatgpt/dailybrief/CanvasFormula$Box;-><init>(FFFLcom/chatgpt/dailybrief/CanvasFormula$Pen;)V

    return-object p1
.end method

.method scripts(Lcom/chatgpt/dailybrief/CanvasFormula$Box;Lcom/chatgpt/dailybrief/CanvasFormula$Box;Lcom/chatgpt/dailybrief/CanvasFormula$Box;F)Lcom/chatgpt/dailybrief/CanvasFormula$Box;
    .registers 16

    .line 99
    iget v0, p1, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->w:F

    const v1, 0x3d3851ec    # 0.045f

    mul-float/2addr v1, p4

    add-float v5, v0, v1

    iget v0, p1, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->a:F

    const v1, 0x3f266666    # 0.65f

    mul-float/2addr v0, v1

    const v1, 0x3eeb851f    # 0.46f

    mul-float/2addr v1, p4

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    neg-float v6, v0

    iget v0, p1, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->d:F

    const v1, 0x3e6b851f    # 0.23f

    mul-float/2addr p4, v1

    invoke-static {v0, p4}, Ljava/lang/Math;->max(FF)F

    move-result v8

    .line 100
    const/4 p4, 0x0

    if-nez p2, :cond_26

    move v0, p4

    goto :goto_28

    :cond_26
    iget v0, p2, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->w:F

    :goto_28
    if-nez p3, :cond_2c

    move v1, p4

    goto :goto_2e

    :cond_2c
    iget v1, p3, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->w:F

    :goto_2e
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    add-float/2addr v0, v5

    .line 101
    iget v1, p1, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->a:F

    if-nez p2, :cond_39

    move v2, p4

    goto :goto_3d

    :cond_39
    neg-float v2, v6

    iget v3, p2, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->a:F

    add-float/2addr v2, v3

    :goto_3d
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget v2, p1, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->d:F

    if-nez p3, :cond_46

    goto :goto_49

    :cond_46
    iget p4, p3, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->d:F

    add-float/2addr p4, v8

    :goto_49
    invoke-static {v2, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    .line 102
    new-instance v9, Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    new-instance v10, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;

    move-object v2, v10

    move-object v3, p1

    move-object v4, p2

    move-object v7, p3

    invoke-direct/range {v2 .. v8}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;-><init>(Lcom/chatgpt/dailybrief/CanvasFormula$Box;Lcom/chatgpt/dailybrief/CanvasFormula$Box;FFLcom/chatgpt/dailybrief/CanvasFormula$Box;F)V

    invoke-direct {v9, v0, v1, p4, v10}, Lcom/chatgpt/dailybrief/CanvasFormula$Box;-><init>(FFFLcom/chatgpt/dailybrief/CanvasFormula$Pen;)V

    return-object v9
.end method

.method spaces()V
    .registers 3

    .line 33
    nop

    :goto_1
    iget v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    iget-object v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_20

    iget-object v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->source:Ljava/lang/String;

    iget v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    invoke-virtual {v0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v0

    if-eqz v0, :cond_20

    iget v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->at:I

    goto :goto_1

    :cond_20
    return-void
.end method

.method text(Ljava/lang/String;FZ)Lcom/chatgpt/dailybrief/CanvasFormula$Box;
    .registers 9

    .line 35
    const-string v0, "serif"

    if-eqz p3, :cond_6

    const/4 p3, 0x2

    goto :goto_7

    :cond_6
    const/4 p3, 0x0

    :goto_7
    invoke-static {v0, p3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p3

    .line 36
    iget-object v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->metric:Landroid/graphics/Paint;

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->metric:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 37
    iget-object v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->metric:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    .line 38
    new-instance v1, Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->metric:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->ascent()F

    move-result v2

    neg-float v2, v2

    iget-object v3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->metric:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->descent()F

    move-result v3

    new-instance v4, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda3;

    invoke-direct {v4, p3, p2, p1}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda3;-><init>(Landroid/graphics/Typeface;FLjava/lang/String;)V

    invoke-direct {v1, v0, v2, v3, v4}, Lcom/chatgpt/dailybrief/CanvasFormula$Box;-><init>(FFFLcom/chatgpt/dailybrief/CanvasFormula$Pen;)V

    return-object v1
.end method
