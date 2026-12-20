.class Lcom/chatgpt/dailybrief/ReaderActivity$3;
.super Ljava/lang/Object;
.source "ReaderActivity.java"

# interfaces
.implements Landroid/view/ActionMode$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chatgpt/dailybrief/ReaderActivity;->selectable(Lorg/json/JSONObject;Ljava/lang/String;IIZ)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

.field final synthetic val$article:Lorg/json/JSONObject;

.field final synthetic val$label:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/TextView;Lorg/json/JSONObject;)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 322
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$3;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$3;->val$label:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/chatgpt/dailybrief/ReaderActivity$3;->val$article:Lorg/json/JSONObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .registers 6

    .line 328
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result p2

    const v0, 0x426e01

    if-eq p2, v0, :cond_b

    const/4 p1, 0x0

    return p1

    .line 329
    :cond_b
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$3;->val$label:Landroid/widget/TextView;

    invoke-virtual {p2}, Landroid/widget/TextView;->getSelectionStart()I

    move-result p2

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$3;->val$label:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v0

    .line 330
    if-ltz p2, :cond_39

    if-ltz v0, :cond_39

    if-ne p2, v0, :cond_1e

    goto :goto_39

    :cond_1e
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$3;->val$label:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-static {p2, v0}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-interface {v1, v2, p2}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object p2

    invoke-interface {p2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_3b

    :cond_39
    :goto_39
    const-string p2, ""

    .line 331
    :goto_3b
    invoke-virtual {p1}, Landroid/view/ActionMode;->finish()V

    .line 332
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4c

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$3;->this$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$3;->val$article:Lorg/json/JSONObject;

    const/4 v1, 0x0

    # invokes: Lcom/chatgpt/dailybrief/ReaderActivity;->editNote(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {p1, v0, v1, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->access$400(Lcom/chatgpt/dailybrief/ReaderActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    .line 333
    :cond_4c
    const/4 p1, 0x1

    return p1
.end method

.method public onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .registers 5

    .line 324
    const p1, 0x426e01

    const-string v0, "\u6279\u6ce8\u9009\u4e2d\u6587\u5b57"

    const/4 v1, 0x0

    invoke-interface {p2, v1, p1, v1, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p1

    const/4 p2, 0x1

    invoke-interface {p1, p2}, Landroid/view/MenuItem;->setShowAsAction(I)V

    return p2
.end method

.method public onDestroyActionMode(Landroid/view/ActionMode;)V
    .registers 2

    .line 335
    return-void
.end method

.method public onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .registers 3

    .line 326
    const/4 p1, 0x0

    return p1
.end method
