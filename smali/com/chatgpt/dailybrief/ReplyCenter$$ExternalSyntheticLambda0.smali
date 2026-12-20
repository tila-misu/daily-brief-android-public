.class public final synthetic Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReplyCenter;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReplyCenter;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda0;->f$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    return-void
.end method


# virtual methods
.method public final onWindowFocusChanged(Z)V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda0;->f$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    invoke-virtual {v0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->lambda$makeWebView$20$com-chatgpt-dailybrief-ReplyCenter(Z)V

    return-void
.end method
