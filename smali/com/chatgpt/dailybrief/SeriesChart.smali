.class final Lcom/chatgpt/dailybrief/SeriesChart;
.super Landroid/view/View;
.source "SeriesChart.java"


# instance fields
.field private final data:Lorg/json/JSONObject;

.field private final paint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Lorg/json/JSONObject;Landroid/graphics/Typeface;)V
    .registers 5

    .line 16
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 13
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    .line 16
    iput-object p2, p0, Lcom/chatgpt/dailybrief/SeriesChart;->data:Lorg/json/JSONObject;

    iget-object p1, p0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 17
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "title"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "\uff1a"

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p3, "caption"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/chatgpt/dailybrief/SeriesChart;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 18
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/SeriesChart;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    const/high16 p3, 0x43320000    # 178.0f

    mul-float/2addr p2, p3

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/4 p3, -0x1

    invoke-direct {p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1}, Lcom/chatgpt/dailybrief/SeriesChart;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 19
    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 34

    .line 21
    move-object/from16 v0, p0

    move-object/from16 v7, p1

    invoke-super/range {p0 .. p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 22
    iget-object v1, v0, Lcom/chatgpt/dailybrief/SeriesChart;->data:Lorg/json/JSONObject;

    const-string v2, "series"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    if-eqz v8, :cond_237

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_19

    goto/16 :goto_237

    .line 23
    :cond_19
    nop

    .line 24
    const/4 v9, 0x0

    const-wide/high16 v1, 0x7ff0000000000000L    # Double.POSITIVE_INFINITY

    const-wide/high16 v3, -0x10000000000000L    # Double.NEGATIVE_INFINITY

    move-wide v5, v3

    move-wide v10, v5

    move v12, v9

    move-wide v3, v1

    :goto_23
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v13

    const-string v15, "points"

    if-ge v12, v13, :cond_8d

    .line 25
    invoke-virtual {v8, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    if-nez v13, :cond_33

    const/4 v13, 0x0

    goto :goto_37

    :cond_33
    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    :goto_37
    if-nez v13, :cond_3c

    move-object/from16 v17, v8

    goto :goto_85

    .line 26
    :cond_3c
    move v15, v9

    :goto_3d
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v15, v14, :cond_83

    .line 27
    invoke-virtual {v13, v15}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v14

    if-nez v14, :cond_4e

    move-object/from16 v17, v8

    move-object/from16 v16, v13

    goto :goto_79

    .line 28
    :cond_4e
    move-object/from16 v17, v8

    invoke-virtual {v14, v9}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v7

    move-object/from16 v16, v13

    const/4 v9, 0x1

    invoke-virtual {v14, v9}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v13

    invoke-static {v7, v8}, Ljava/lang/Double;->isFinite(D)Z

    move-result v9

    if-eqz v9, :cond_79

    invoke-static {v13, v14}, Ljava/lang/Double;->isFinite(D)Z

    move-result v9

    if-nez v9, :cond_68

    goto :goto_79

    .line 29
    :cond_68
    invoke-static {v1, v2, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide v1

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->max(DD)D

    move-result-wide v5

    invoke-static {v3, v4, v13, v14}, Ljava/lang/Math;->min(DD)D

    move-result-wide v3

    invoke-static {v10, v11, v13, v14}, Ljava/lang/Math;->max(DD)D

    move-result-wide v7

    move-wide v10, v7

    .line 26
    :cond_79
    :goto_79
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v7, p1

    move-object/from16 v13, v16

    move-object/from16 v8, v17

    const/4 v9, 0x0

    goto :goto_3d

    :cond_83
    move-object/from16 v17, v8

    .line 24
    :goto_85
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v7, p1

    move-object/from16 v8, v17

    const/4 v9, 0x0

    goto :goto_23

    .line 32
    :cond_8d
    move-object/from16 v17, v8

    invoke-static {v1, v2}, Ljava/lang/Double;->isFinite(D)Z

    move-result v7

    if-nez v7, :cond_96

    return-void

    .line 33
    :cond_96
    cmpg-double v7, v5, v1

    const-wide/high16 v8, 0x3ff0000000000000L    # 1.0

    if-gtz v7, :cond_9e

    sub-double/2addr v1, v8

    add-double/2addr v5, v8

    :cond_9e
    move-wide v12, v1

    move-wide/from16 v18, v5

    cmpg-double v1, v10, v3

    if-gtz v1, :cond_a7

    sub-double/2addr v3, v8

    add-double/2addr v10, v8

    :cond_a7
    move-wide v7, v3

    .line 34
    invoke-virtual/range {p0 .. p0}, Lcom/chatgpt/dailybrief/SeriesChart;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v9, v1, Landroid/util/DisplayMetrics;->density:F

    .line 35
    const/high16 v1, 0x41f00000    # 30.0f

    mul-float v14, v9, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chatgpt/dailybrief/SeriesChart;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41700000    # 15.0f

    mul-float/2addr v2, v9

    sub-float v20, v1, v2

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float v21, v9, v1

    invoke-virtual/range {p0 .. p0}, Lcom/chatgpt/dailybrief/SeriesChart;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41c80000    # 25.0f

    mul-float/2addr v2, v9

    sub-float v6, v1, v2

    .line 36
    iget-object v1, v0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    const v2, -0x8c8c88

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 37
    iget-object v5, v0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    move v2, v14

    move/from16 v3, v21

    move v4, v14

    move-object/from16 v22, v5

    move v5, v6

    move/from16 v23, v6

    move-object/from16 v6, v22

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v6, v0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    move/from16 v3, v23

    move/from16 v4, v20

    move/from16 v5, v23

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 38
    const v1, -0x53a8d0

    const v2, -0x9ac383

    const v3, -0xee9cb4

    const v4, -0xcaa65f

    filled-new-array {v3, v4, v1, v2}, [I

    move-result-object v1

    .line 39
    const/4 v2, 0x0

    :goto_110
    invoke-virtual/range {v17 .. v17}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1f2

    .line 40
    move-object/from16 v3, v17

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_120

    const/4 v5, 0x0

    goto :goto_124

    :cond_120
    invoke-virtual {v5, v15}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    :goto_124
    if-nez v5, :cond_134

    move-object/from16 v5, p1

    move-object/from16 v24, v3

    move-wide/from16 v26, v12

    move/from16 v31, v14

    move-object/from16 v30, v15

    move/from16 v6, v23

    goto/16 :goto_1e4

    .line 41
    :cond_134
    new-instance v6, Landroid/graphics/Path;

    invoke-direct {v6}, Landroid/graphics/Path;-><init>()V

    .line 42
    const/4 v4, 0x0

    const/16 v17, 0x0

    :goto_13c
    move-object/from16 v24, v3

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v4, v3, :cond_1c3

    .line 43
    invoke-virtual {v5, v4}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v3

    if-nez v3, :cond_156

    move-object/from16 v25, v5

    move-object v3, v6

    move-wide/from16 v26, v12

    move/from16 v31, v14

    move-object/from16 v30, v15

    move/from16 v6, v23

    goto :goto_1b2

    .line 44
    :cond_156
    move-object/from16 v25, v5

    const/4 v5, 0x0

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v26

    const/4 v5, 0x1

    invoke-virtual {v3, v5}, Lorg/json/JSONArray;->optDouble(I)D

    move-result-wide v28

    invoke-static/range {v26 .. v27}, Ljava/lang/Double;->isFinite(D)Z

    move-result v3

    if-eqz v3, :cond_1a9

    invoke-static/range {v28 .. v29}, Ljava/lang/Double;->isFinite(D)Z

    move-result v3

    if-nez v3, :cond_178

    move-object v3, v6

    move-wide/from16 v26, v12

    move/from16 v31, v14

    move-object/from16 v30, v15

    move/from16 v6, v23

    goto :goto_1b2

    .line 45
    :cond_178
    move-object v3, v6

    float-to-double v5, v14

    move-object/from16 v30, v15

    sub-float v15, v20, v14

    move/from16 v31, v14

    float-to-double v14, v15

    sub-double v26, v26, v12

    mul-double v14, v14, v26

    sub-double v26, v18, v12

    div-double v14, v14, v26

    add-double/2addr v5, v14

    double-to-float v5, v5

    .line 46
    move/from16 v6, v23

    float-to-double v14, v6

    move-wide/from16 v26, v12

    sub-float v12, v6, v21

    float-to-double v12, v12

    sub-double v28, v28, v7

    mul-double v12, v12, v28

    sub-double v28, v10, v7

    div-double v12, v12, v28

    sub-double/2addr v14, v12

    double-to-float v12, v14

    .line 47
    if-eqz v17, :cond_1a3

    invoke-virtual {v3, v5, v12}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_1b2

    :cond_1a3
    invoke-virtual {v3, v5, v12}, Landroid/graphics/Path;->moveTo(FF)V

    const/16 v17, 0x1

    goto :goto_1b2

    .line 44
    :cond_1a9
    move-object v3, v6

    move-wide/from16 v26, v12

    move/from16 v31, v14

    move-object/from16 v30, v15

    move/from16 v6, v23

    .line 42
    :goto_1b2
    add-int/lit8 v4, v4, 0x1

    move/from16 v23, v6

    move-object/from16 v5, v25

    move-wide/from16 v12, v26

    move-object/from16 v15, v30

    move/from16 v14, v31

    move-object v6, v3

    move-object/from16 v3, v24

    goto/16 :goto_13c

    .line 49
    :cond_1c3
    move-object v3, v6

    move-wide/from16 v26, v12

    move/from16 v31, v14

    move-object/from16 v30, v15

    move/from16 v6, v23

    iget-object v4, v0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    rem-int/lit8 v5, v2, 0x4

    aget v5, v1, v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v5, v9

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v4, v0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    move-object/from16 v5, p1

    invoke-virtual {v5, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 39
    :goto_1e4
    add-int/lit8 v2, v2, 0x1

    move/from16 v23, v6

    move-object/from16 v17, v24

    move-wide/from16 v12, v26

    move-object/from16 v15, v30

    move/from16 v14, v31

    goto/16 :goto_110

    .line 51
    :cond_1f2
    move-object/from16 v5, p1

    move/from16 v31, v14

    move/from16 v6, v23

    iget-object v1, v0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    const v2, -0xbabab6

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, v0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v1, v0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    const/high16 v2, 0x41400000    # 12.0f

    mul-float/2addr v2, v9

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 52
    iget-object v1, v0, Lcom/chatgpt/dailybrief/SeriesChart;->data:Lorg/json/JSONObject;

    const-string v2, "y_label"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41600000    # 14.0f

    mul-float/2addr v2, v9

    iget-object v3, v0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v5, v1, v4, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 53
    iget-object v1, v0, Lcom/chatgpt/dailybrief/SeriesChart;->data:Lorg/json/JSONObject;

    const-string v2, "x_label"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    add-float v14, v31, v20

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v14, v2

    const/high16 v2, 0x41900000    # 18.0f

    mul-float/2addr v9, v2

    add-float/2addr v6, v9

    iget-object v2, v0, Lcom/chatgpt/dailybrief/SeriesChart;->paint:Landroid/graphics/Paint;

    invoke-virtual {v5, v1, v14, v6, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 54
    return-void

    .line 22
    :cond_237
    :goto_237
    return-void
.end method
