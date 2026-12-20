.class public final synthetic Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

.field public final synthetic f$1:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReaderActivity;Lorg/json/JSONArray;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda26;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda26;->f$1:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda26;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda26;->f$1:Lorg/json/JSONArray;

    invoke-virtual {v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->lambda$onActivityResult$62$com-chatgpt-dailybrief-ReaderActivity(Lorg/json/JSONArray;)V

    return-void
.end method
