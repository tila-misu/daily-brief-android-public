.class public final synthetic Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda39;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chatgpt/dailybrief/ReaderActivity$Receive;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda39;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda39;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda39;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final apply(Lcom/chatgpt/dailybrief/PrivateSync$Result;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda39;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda39;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda39;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->lambda$submitNote$37$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;Ljava/lang/String;Lcom/chatgpt/dailybrief/PrivateSync$Result;)V

    return-void
.end method
