.class public final synthetic Lcom/chatgpt/dailybrief/ArticleImages$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ArticleImages;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:Lcom/chatgpt/dailybrief/ArticleImages$Ready;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ArticleImages;Ljava/lang/String;ILcom/chatgpt/dailybrief/ArticleImages$Ready;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ArticleImages$$ExternalSyntheticLambda0;->f$0:Lcom/chatgpt/dailybrief/ArticleImages;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ArticleImages$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput p3, p0, Lcom/chatgpt/dailybrief/ArticleImages$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Lcom/chatgpt/dailybrief/ArticleImages$$ExternalSyntheticLambda0;->f$3:Lcom/chatgpt/dailybrief/ArticleImages$Ready;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ArticleImages$$ExternalSyntheticLambda0;->f$0:Lcom/chatgpt/dailybrief/ArticleImages;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ArticleImages$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget v2, p0, Lcom/chatgpt/dailybrief/ArticleImages$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Lcom/chatgpt/dailybrief/ArticleImages$$ExternalSyntheticLambda0;->f$3:Lcom/chatgpt/dailybrief/ArticleImages$Ready;

    invoke-virtual {v0, v1, v2, v3}, Lcom/chatgpt/dailybrief/ArticleImages;->lambda$submit$0$com-chatgpt-dailybrief-ArticleImages(Ljava/lang/String;ILcom/chatgpt/dailybrief/ArticleImages$Ready;)V

    return-void
.end method
