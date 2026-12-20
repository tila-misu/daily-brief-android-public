.class public final synthetic Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReplyCenter;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReplyCenter;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda5;->f$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda5;->f$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->lambda$list$2$com-chatgpt-dailybrief-ReplyCenter(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
