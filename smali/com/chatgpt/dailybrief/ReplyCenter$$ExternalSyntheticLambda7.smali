.class public final synthetic Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReplyCenter;

.field public final synthetic f$1:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReplyCenter;Lorg/json/JSONObject;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda7;->f$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda7;->f$1:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda7;->f$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda7;->f$1:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->lambda$list$4$com-chatgpt-dailybrief-ReplyCenter(Lorg/json/JSONObject;)V

    return-void
.end method
