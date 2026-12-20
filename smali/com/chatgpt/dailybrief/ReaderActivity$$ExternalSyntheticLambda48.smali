.class public final synthetic Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda48;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lcom/chatgpt/dailybrief/ReaderActivity$Receive;

.field public final synthetic f$3:Lcom/chatgpt/dailybrief/PrivateSync$Result;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;Lcom/chatgpt/dailybrief/PrivateSync$Result;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda48;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda48;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda48;->f$2:Lcom/chatgpt/dailybrief/ReaderActivity$Receive;

    iput-object p4, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda48;->f$3:Lcom/chatgpt/dailybrief/PrivateSync$Result;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda48;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda48;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda48;->f$2:Lcom/chatgpt/dailybrief/ReaderActivity$Receive;

    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda48;->f$3:Lcom/chatgpt/dailybrief/PrivateSync$Result;

    invoke-virtual {v0, v1, v2, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->lambda$request$45$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;Lcom/chatgpt/dailybrief/PrivateSync$Result;)V

    return-void
.end method
