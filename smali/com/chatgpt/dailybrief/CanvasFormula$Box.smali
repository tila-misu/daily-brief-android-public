.class final Lcom/chatgpt/dailybrief/CanvasFormula$Box;
.super Ljava/lang/Object;
.source "CanvasFormula.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chatgpt/dailybrief/CanvasFormula;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Box"
.end annotation


# instance fields
.field final a:F

.field final d:F

.field final pen:Lcom/chatgpt/dailybrief/CanvasFormula$Pen;

.field final w:F


# direct methods
.method constructor <init>(FFFLcom/chatgpt/dailybrief/CanvasFormula$Pen;)V
    .registers 5

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->w:F

    iput p2, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->a:F

    iput p3, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->d:F

    iput-object p4, p0, Lcom/chatgpt/dailybrief/CanvasFormula$Box;->pen:Lcom/chatgpt/dailybrief/CanvasFormula$Pen;

    return-void
.end method
