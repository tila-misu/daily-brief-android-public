.class Lcom/chatgpt/dailybrief/ReplyCenter$1;
.super Ljava/lang/Object;
.source "ReplyCenter.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chatgpt/dailybrief/ReplyCenter;->open(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chatgpt/dailybrief/ReplyCenter;


# direct methods
.method constructor <init>(Lcom/chatgpt/dailybrief/ReplyCenter;)V
    .registers 2
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010
        }
        names = {
            null
        }
    .end annotation

    .line 258
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$1;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    .line 261
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 259
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 260
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$1;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # invokes: Lcom/chatgpt/dailybrief/ReplyCenter;->updateCompose()V
    invoke-static {p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$000(Lcom/chatgpt/dailybrief/ReplyCenter;)V

    return-void
.end method
