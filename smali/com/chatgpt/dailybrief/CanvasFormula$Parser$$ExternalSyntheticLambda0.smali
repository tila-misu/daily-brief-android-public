.class public final synthetic Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chatgpt/dailybrief/CanvasFormula$Pen;


# instance fields
.field public final synthetic f$0:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda0;->f$0:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final draw(Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Parser$$ExternalSyntheticLambda0;->f$0:Ljava/util/ArrayList;

    invoke-static {v0, p1, p2, p3, p4}, Lcom/chatgpt/dailybrief/CanvasFormula$Parser;->lambda$line$1(Ljava/util/ArrayList;Landroid/graphics/Canvas;FFLandroid/graphics/Paint;)V

    return-void
.end method
