.class public final synthetic Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/chatgpt/dailybrief/ReaderActivity$Receive;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:I

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    iput p5, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;->f$4:I

    iput p6, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;->f$5:I

    return-void
.end method


# virtual methods
.method public final apply(Lcom/chatgpt/dailybrief/PrivateSync$Result;)V
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;->f$3:Ljava/lang/String;

    iget v4, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;->f$4:I

    iget v5, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;->f$5:I

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->lambda$saveTopics$58$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/chatgpt/dailybrief/PrivateSync$Result;)V

    return-void
.end method
