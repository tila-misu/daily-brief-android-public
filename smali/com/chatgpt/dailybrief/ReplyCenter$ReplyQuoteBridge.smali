.class final Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;
.super Ljava/lang/Object;
.source "ReplyCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chatgpt/dailybrief/ReplyCenter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ReplyQuoteBridge"
.end annotation


# instance fields
.field private final owner:Landroid/webkit/WebView;

.field final synthetic this$0:Lcom/chatgpt/dailybrief/ReplyCenter;


# direct methods
.method constructor <init>(Lcom/chatgpt/dailybrief/ReplyCenter;Landroid/webkit/WebView;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 348
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->owner:Landroid/webkit/WebView;

    return-void
.end method


# virtual methods
.method synthetic lambda$select$0$com-chatgpt-dailybrief-ReplyCenter$ReplyQuoteBridge(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 352
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->owner:Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;
    invoke-static {v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$300(Lcom/chatgpt/dailybrief/ReplyCenter;)Landroid/webkit/WebView;

    move-result-object v1

    if-ne v0, v1, :cond_89

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;
    invoke-static {v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$400(Lcom/chatgpt/dailybrief/ReplyCenter;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_89

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;
    invoke-static {v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$500(Lcom/chatgpt/dailybrief/ReplyCenter;)Landroid/widget/EditText;

    move-result-object v0

    if-eqz v0, :cond_89

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;
    invoke-static {v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$400(Lcom/chatgpt/dailybrief/ReplyCenter;)Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/chatgpt/dailybrief/ReplyCenter;->turns(Ljava/lang/String;)Ljava/util/List;
    invoke-static {v0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$600(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_89

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;
    invoke-static {v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$700(Lcom/chatgpt/dailybrief/ReplyCenter;)Lcom/chatgpt/dailybrief/NotesStore;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    # invokes: Lcom/chatgpt/dailybrief/ReplyCenter;->answered(Lorg/json/JSONObject;)Z
    invoke-static {v0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$800(Lcom/chatgpt/dailybrief/ReplyCenter;Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_3f

    goto :goto_89

    .line 353
    :cond_3f
    const-string v0, "[\\p{Cc}\\p{Zl}\\p{Zp}]+"

    const-string v1, " "

    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    const/16 v0, 0x4b0

    invoke-static {p2, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->crop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p2

    .line 354
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_58

    return-void

    .line 355
    :cond_58
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # setter for: Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSource:Ljava/lang/String;
    invoke-static {v0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$902(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # setter for: Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSelection:Ljava/lang/String;
    invoke-static {p1, p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$1002(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;)Ljava/lang/String;

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # invokes: Lcom/chatgpt/dailybrief/ReplyCenter;->showQuoteDraft()V
    invoke-static {p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$1100(Lcom/chatgpt/dailybrief/ReplyCenter;)V

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;
    invoke-static {p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$500(Lcom/chatgpt/dailybrief/ReplyCenter;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 356
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;
    invoke-static {p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$100(Lcom/chatgpt/dailybrief/ReplyCenter;)Lcom/chatgpt/dailybrief/ReaderActivity;

    move-result-object p1

    const-string p2, "input_method"

    invoke-virtual {p1, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;
    invoke-static {p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$500(Lcom/chatgpt/dailybrief/ReplyCenter;)Landroid/widget/EditText;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    .line 357
    return-void

    .line 352
    :cond_89
    :goto_89
    return-void
.end method

.method public select(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation runtime Landroid/webkit/JavascriptInterface;
    .end annotation

    .line 350
    if-eqz p1, :cond_20

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x64

    if-gt v0, v1, :cond_20

    if-eqz p2, :cond_20

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x4c4

    if-le v0, v1, :cond_15

    goto :goto_20

    .line 351
    :cond_15
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;->owner:Landroid/webkit/WebView;

    new-instance v1, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge$$ExternalSyntheticLambda0;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    .line 358
    return-void

    .line 350
    :cond_20
    :goto_20
    return-void
.end method
