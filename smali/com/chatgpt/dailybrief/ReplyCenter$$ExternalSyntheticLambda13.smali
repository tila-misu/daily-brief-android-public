.class public final synthetic Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

.field public final synthetic f$1:Landroid/widget/ScrollView;

.field public final synthetic f$2:Lcom/chatgpt/dailybrief/MathArticleView;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Lcom/chatgpt/dailybrief/MathArticleView;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;->f$1:Landroid/widget/ScrollView;

    iput-object p3, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;->f$2:Lcom/chatgpt/dailybrief/MathArticleView;

    iput-object p4, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;->f$4:Ljava/lang/String;

    iput p6, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;->f$5:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;->f$1:Landroid/widget/ScrollView;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;->f$2:Lcom/chatgpt/dailybrief/MathArticleView;

    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;->f$4:Ljava/lang/String;

    iget v5, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;->f$5:I

    invoke-static/range {v0 .. v5}, Lcom/chatgpt/dailybrief/ReplyCenter;->lambda$findMath$17(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Lcom/chatgpt/dailybrief/MathArticleView;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
