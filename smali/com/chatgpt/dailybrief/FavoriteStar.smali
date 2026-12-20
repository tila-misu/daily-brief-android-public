.class final Lcom/chatgpt/dailybrief/FavoriteStar;
.super Landroid/view/View;
.source "FavoriteStar.java"


# static fields
.field private static final ICON_SCALE:F = 0.5f


# instance fields
.field private marked:Z

.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 7

    .line 20
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 16
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->paint:Landroid/graphics/Paint;

    .line 17
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->path:Landroid/graphics/Path;

    .line 21
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/FavoriteStar;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    .line 22
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v2, p1

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 23
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v3, p1, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const v4, -0x1f1f1d

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 25
    const/high16 v3, 0x42380000    # 46.0f

    mul-float/2addr p1, v3

    mul-float/2addr p1, v2

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 26
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    const v3, 0x20808080

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    new-instance v4, Landroid/graphics/drawable/InsetDrawable;

    invoke-direct {v4, v1, p1}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;I)V

    const/4 p1, 0x0

    invoke-direct {v2, v3, v4, p1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0, v2}, Lcom/chatgpt/dailybrief/FavoriteStar;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 27
    invoke-virtual {p0, v0}, Lcom/chatgpt/dailybrief/FavoriteStar;->setFocusable(Z)V

    .line 28
    return-void
.end method


# virtual methods
.method public getAccessibilityClassName()Ljava/lang/CharSequence;
    .registers 2

    .line 51
    const-string v0, "android.widget.Button"

    return-object v0
.end method

.method mark(Z)V
    .registers 2

    .line 30
    iput-boolean p1, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->marked:Z

    invoke-virtual {p0, p1}, Lcom/chatgpt/dailybrief/FavoriteStar;->setSelected(Z)V

    .line 31
    if-eqz p1, :cond_a

    const-string p1, "\u53d6\u6d88\u6536\u85cf"

    goto :goto_c

    :cond_a
    const-string p1, "\u6536\u85cf"

    :goto_c
    invoke-virtual {p0, p1}, Lcom/chatgpt/dailybrief/FavoriteStar;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 32
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/FavoriteStar;->invalidate()V

    .line 33
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .line 35
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 36
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/FavoriteStar;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/FavoriteStar;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    .line 37
    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v3, 0x3f11eb85    # 0.57f

    mul-float/2addr v1, v3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v1, v3

    iget-object v4, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->reset()V

    .line 38
    const/4 v4, 0x0

    :goto_22
    const/16 v5, 0xa

    if-ge v4, v5, :cond_60

    .line 39
    const-wide v5, 0x400921fb54442d18L    # Math.PI

    int-to-double v7, v4

    mul-double/2addr v7, v5

    const-wide/high16 v5, 0x4014000000000000L    # 5.0

    div-double/2addr v7, v5

    const-wide v5, 0x3ff921fb54442d18L    # 1.5707963267948966

    sub-double/2addr v7, v5

    .line 40
    rem-int/lit8 v5, v4, 0x2

    if-nez v5, :cond_3d

    const-wide/high16 v5, 0x3ff0000000000000L    # 1.0

    goto :goto_42

    :cond_3d
    const-wide v5, 0x3fde147ae147ae14L    # 0.47

    :goto_42
    float-to-double v9, v1

    mul-double/2addr v5, v9

    .line 41
    invoke-static {v7, v8}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    mul-double/2addr v9, v5

    double-to-float v9, v9

    add-float/2addr v9, v0

    .line 42
    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    mul-double/2addr v7, v5

    double-to-float v5, v7

    add-float/2addr v5, v2

    .line 43
    iget-object v6, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->path:Landroid/graphics/Path;

    if-nez v4, :cond_5a

    invoke-virtual {v6, v9, v5}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_5d

    :cond_5a
    invoke-virtual {v6, v9, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 38
    :goto_5d
    add-int/lit8 v4, v4, 0x1

    goto :goto_22

    .line 45
    :cond_60
    iget-object v0, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 46
    iget-object v0, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->paint:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/FavoriteStar;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    const v2, 0x3fd33333    # 1.65f

    mul-float/2addr v1, v2

    mul-float/2addr v1, v3

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 47
    iget-object v0, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 48
    iget-boolean v0, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->marked:Z

    if-eqz v0, :cond_9f

    iget-object v0, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->paint:Landroid/graphics/Paint;

    const/16 v1, -0x2cb3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 49
    :cond_9f
    iget-object v0, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->paint:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->marked:Z

    if-eqz v1, :cond_b0

    const v1, -0x659400

    goto :goto_b3

    :cond_b0
    const v1, -0xa6a6a2

    :goto_b3
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/FavoriteStar;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 50
    return-void
.end method
