.class public final synthetic Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chatgpt/dailybrief/ReaderActivity$Receive;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReaderActivity;Z)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda10;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iput-boolean p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda10;->f$1:Z

    return-void
.end method


# virtual methods
.method public final apply(Lcom/chatgpt/dailybrief/PrivateSync$Result;)V
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda10;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iget-boolean v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda10;->f$1:Z

    invoke-virtual {v0, v1, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->lambda$syncNotes$40$com-chatgpt-dailybrief-ReaderActivity(ZLcom/chatgpt/dailybrief/PrivateSync$Result;)V

    return-void
.end method
