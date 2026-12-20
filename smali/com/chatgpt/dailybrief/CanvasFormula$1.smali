.class Lcom/chatgpt/dailybrief/CanvasFormula$1;
.super Landroid/view/View;
.source "CanvasFormula.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chatgpt/dailybrief/CanvasFormula;->block(Landroid/content/Context;Ljava/lang/String;I)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$box:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

.field final synthetic val$pen:Landroid/graphics/Paint;

.field final synthetic val$size:F


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/chatgpt/dailybrief/CanvasFormula$Box;FLandroid/graphics/Paint;)V
    .registers 5

    .line 118
    iput-object p2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$1;->val$box:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iput p3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$1;->val$size:F

    iput-object p4, p0, Lcom/chatgpt/dailybrief/CanvasFormula$1;->val$pen:Landroid/graphics/Paint;

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 120
    iget-object v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$1;->val$box:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iget-object v0, v0, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->pen:Lcom/chatgpt/dailybrief/CanvasFormula$Pen;

    iget v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$1;->val$size:F

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/CanvasFormula$1;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/chatgpt/dailybrief/CanvasFormula$1;->val$box:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iget v4, v4, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->w:F

    sub-float/2addr v3, v4

    mul-float/2addr v3, v2

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$1;->val$box:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iget v2, v2, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->a:F

    iget v3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$1;->val$size:F

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    iget-object v3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$1;->val$pen:Landroid/graphics/Paint;

    invoke-interface {v0, p1, v1, v2, v3}, Lcom/chatgpt/dailybrief/CanvasFormula$Pen;->draw(Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 6

    .line 119
    iget-object v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$1;->val$box:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iget v0, v0, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->w:F

    iget v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$1;->val$size:F

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-static {v0, p1}, Lcom/chatgpt/dailybrief/CanvasFormula$1;->resolveSize(II)I

    move-result p1

    iget-object v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$1;->val$box:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iget v0, v0, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->a:F

    iget-object v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$1;->val$box:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iget v1, v1, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->d:F

    add-float/2addr v0, v1

    iget v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$1;->val$size:F

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    invoke-static {v0, p2}, Lcom/chatgpt/dailybrief/CanvasFormula$1;->resolveSize(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/chatgpt/dailybrief/CanvasFormula$1;->setMeasuredDimension(II)V

    return-void
.end method
