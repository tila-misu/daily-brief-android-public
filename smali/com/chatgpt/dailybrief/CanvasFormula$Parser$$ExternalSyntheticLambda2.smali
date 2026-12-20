.class public final synthetic Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chatgpt/dailybrief/CanvasFormula$Pen;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

.field public final synthetic f$1:F

.field public final synthetic f$2:F

.field public final synthetic f$3:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

.field public final synthetic f$4:F

.field public final synthetic f$5:F

.field public final synthetic f$6:F


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/CanvasFormula$Box;FFLcom/chatgpt/dailybrief/CanvasFormula$Box;FFF)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;->f$0:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iput p2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;->f$1:F

    iput p3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;->f$2:F

    iput-object p4, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;->f$3:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iput p5, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;->f$4:F

    iput p6, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;->f$5:F

    iput p7, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;->f$6:F

    return-void
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V
    .registers 16

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;->f$0:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iget v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;->f$1:F

    iget v2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;->f$2:F

    iget-object v3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;->f$3:Lcom/chatgpt/dailybrief/CanvasFormula$Box;

    iget v4, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;->f$4:F

    iget v5, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;->f$5:F

    iget v6, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda2;->f$6:F

    move-object v7, p1

    move v8, p2

    move v9, p3

    move-object v10, p4

    invoke-static/range {v0 .. v10}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->lambda$atom$2(Lcom/chatgpt/dailybrief/CanvasFormula$Box;FFLcom/chatgpt/dailybrief/CanvasFormula$Box;FFFLandroid/graphics/Canvas;FFLandroid/graphics/Paint;)V

    return-void
.end method
