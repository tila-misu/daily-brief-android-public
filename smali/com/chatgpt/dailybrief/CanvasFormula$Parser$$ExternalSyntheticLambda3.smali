.class public final synthetic Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chatgpt/dailybrief/CanvasFormula$Pen;


# instance fields
.field public final synthetic f$0:Landroid/graphics/Typeface;

.field public final synthetic f$1:F

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/graphics/Typeface;FLjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda3;->f$0:Landroid/graphics/Typeface;

    iput p2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda3;->f$1:F

    iput-object p3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V
    .registers 12

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda3;->f$0:Landroid/graphics/Typeface;

    iget v1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda3;->f$1:F

    iget-object v2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    move-object v3, p1

    move v4, p2

    move v5, p3

    move-object v6, p4

    invoke-static/range {v0 .. v6}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->lambda$text$0(Landroid/graphics/Typeface;FLjava/lang/String;Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V

    return-void
.end method
