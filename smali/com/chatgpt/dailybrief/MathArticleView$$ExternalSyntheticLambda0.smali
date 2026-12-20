.class public final synthetic Lcom/chatgpt/dailybrief/MathArticleView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/MathArticleView;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/MathArticleView;Landroid/view/View;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/MathArticleView$$ExternalSyntheticLambda0;->f$0:Lcom/chatgpt/dailybrief/MathArticleView;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/MathArticleView$$ExternalSyntheticLambda0;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 22

    .line 0
    move-object v0, p0

    iget-object v1, v0, Lcom/chatgpt/dailybrief/MathArticleView$$ExternalSyntheticLambda0;->f$0:Lcom/chatgpt/dailybrief/MathArticleView;

    iget-object v2, v0, Lcom/chatgpt/dailybrief/MathArticleView$$ExternalSyntheticLambda0;->f$1:Landroid/view/View;

    move-object v3, p1

    move v4, p2

    move v5, p3

    move/from16 v6, p4

    move/from16 v7, p5

    move/from16 v8, p6

    move/from16 v9, p7

    move/from16 v10, p8

    move/from16 v11, p9

    invoke-virtual/range {v1 .. v11}, Lcom/chatgpt/dailybrief/MathArticleView;->lambda$new$0$com-chatgpt-dailybrief-MathArticleView(Landroid/view/View;Landroid/view/View;IIIIIIII)V

    return-void
.end method
