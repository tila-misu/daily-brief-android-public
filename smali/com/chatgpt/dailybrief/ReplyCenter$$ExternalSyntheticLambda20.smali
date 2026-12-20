.class public final synthetic Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReplyCenter;

.field public final synthetic f$1:Landroid/widget/LinearLayout$LayoutParams;

.field public final synthetic f$2:Landroid/widget/LinearLayout;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReplyCenter;Landroid/widget/LinearLayout$LayoutParams;Landroid/widget/LinearLayout;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda20;->f$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda20;->f$1:Landroid/widget/LinearLayout$LayoutParams;

    iput-object p3, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda20;->f$2:Landroid/widget/LinearLayout;

    return-void
.end method


# virtual methods
.method public final onLayoutChange(Landroid/view/View;IIIIIIII)V
    .registers 23

    .line 0
    move-object v0, p0

    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda20;->f$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    iget-object v2, v0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda20;->f$1:Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, v0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda20;->f$2:Landroid/widget/LinearLayout;

    move-object v4, p1

    move v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move/from16 v8, p5

    move/from16 v9, p6

    move/from16 v10, p7

    move/from16 v11, p8

    move/from16 v12, p9

    invoke-virtual/range {v1 .. v12}, Lcom/chatgpt/dailybrief/ReplyCenter;->lambda$open$14$com-chatgpt-dailybrief-ReplyCenter(Landroid/widget/LinearLayout$LayoutParams;Landroid/widget/LinearLayout;Landroid/view/View;IIIIIIII)V

    return-void
.end method
