.class public final synthetic Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReplyCenter;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReplyCenter;ZLjava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda10;->f$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    iput-boolean p2, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda10;->f$1:Z

    iput-object p3, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda10;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda10;->f$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    iget-boolean v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda10;->f$1:Z

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda10;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->lambda$list$7$com-chatgpt-dailybrief-ReplyCenter(ZLjava/lang/String;)V

    return-void
.end method
