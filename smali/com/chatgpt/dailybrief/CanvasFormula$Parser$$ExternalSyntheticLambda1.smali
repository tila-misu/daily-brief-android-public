.class public final synthetic Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chatgpt/dailybrief/CanvasFormula$Pen;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

.field public final synthetic f$1:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

.field public final synthetic f$2:F

.field public final synthetic f$3:F

.field public final synthetic f$4:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

.field public final synthetic f$5:F


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/CanvasFormula$Box;Lcom/chatgpt/dailybrief/CanvasFormula$Box;FFLcom/chatgpt/dailybrief/CanvasFormula$Box;F)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;->f$0:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;->f$1:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iput p3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;->f$2:F

    iput p4, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;->f$3:F

    iput-object p5, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;->f$4:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iput p6, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;->f$5:F

    return-void
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V
    .registers 15

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;->f$0:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;->f$1:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iget v2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;->f$2:F

    iget v3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;->f$3:F

    iget-object v4, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;->f$4:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iget v5, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda1;->f$5:F

    move-object v6, p1

    move v7, p2

    move v8, p3

    move-object v9, p4

    invoke-static/range {v0 .. v9}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->lambda$scripts$3(Lcom/chatgpt/dailybrief/CanvasFormula$Box;Lcom/chatgpt/dailybrief/CanvasFormula$Box;FFLcom/chatgpt/dailybrief/CanvasFormula$Box;FLandroid/graphics/Canvas;FFLandroid/graphics/Paint;)V

    return-void
.end method
