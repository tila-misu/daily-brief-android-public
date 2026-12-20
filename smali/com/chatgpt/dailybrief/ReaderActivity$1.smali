.class Lcom/chatgpt/dailybrief/ReaderActivity$1;
.super Ljava/lang/Object;
.source "ReaderActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chatgpt/dailybrief/ReaderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chatgpt/dailybrief/ReaderActivity;


# direct methods
.method constructor <init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 92
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$1;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 93
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$1;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    # getter for: Lcom/chatgpt/dailybrief/ReaderActivity;->active:Z
    invoke-static {v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$000(Lcom/chatgpt/dailybrief/ReaderActivity;)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$1;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    const/4 v1, 0x0

    # invokes: Lcom/chatgpt/dailybrief/ReaderActivity;->syncNotes(Z)V
    invoke-static {v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$100(Lcom/chatgpt/dailybrief/ReaderActivity;Z)V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$1;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    # getter for: Lcom/chatgpt/dailybrief/ReaderActivity;->pulse:Landroid/os/Handler;
    invoke-static {v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$200(Lcom/chatgpt/dailybrief/ReaderActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x4e20

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_19
    return-void
.end method
