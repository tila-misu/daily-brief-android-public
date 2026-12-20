.class public final synthetic Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda67;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:Landroid/widget/ImageView;

.field public final synthetic f$4:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReaderActivity;ILandroid/graphics/Bitmap;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda67;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iput p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda67;->f$1:I

    iput-object p3, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda67;->f$2:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda67;->f$3:Landroid/widget/ImageView;

    iput-object p5, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda67;->f$4:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda67;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iget v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda67;->f$1:I

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda67;->f$2:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda67;->f$3:Landroid/widget/ImageView;

    iget-object v4, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda67;->f$4:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->lambda$showArticleImages$20$com-chatgpt-dailybrief-ReaderActivity(ILandroid/graphics/Bitmap;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    return-void
.end method
