.class final Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;
.super Landroid/view/ActionMode$Callback2;
.source "MathArticleView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chatgpt/dailybrief/MathArticleView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SelectionCallback"
.end annotation


# static fields
.field private static final NOTE:I = 0x426e02


# instance fields
.field private final original:Landroid/view/ActionMode$Callback;

.field final synthetic this$0:Lcom/chatgpt/dailybrief/MathArticleView;


# direct methods
.method constructor <init>(Lcom/chatgpt/dailybrief/MathArticleView;Landroid/view/ActionMode$Callback;)V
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

    .line 60
    iput-object p1, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    invoke-direct {p0}, Landroid/view/ActionMode$Callback2;-><init>()V

    iput-object p2, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->original:Landroid/view/ActionMode$Callback;

    return-void
.end method

.method private decorate(Landroid/view/Menu;)V
    .registers 5

    .line 62
    const v0, 0x426e02

    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    if-nez v1, :cond_14

    const-string v1, "\u6279\u6ce8\u9009\u4e2d\u6587\u5b57"

    const/4 v2, 0x0

    invoke-interface {p1, v2, v0, v2, v1}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    move-result-object p1

    .line 63
    const/4 v0, 0x1

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setShowAsAction(I)V

    .line 64
    :cond_14
    return-void
.end method


# virtual methods
.method synthetic lambda$onActionItemClicked$0$com-chatgpt-dailybrief-MathArticleView$SelectionCallback(Landroid/webkit/WebView;Landroid/view/ActionMode;Ljava/lang/String;)V
    .registers 5

    .line 75
    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    # getter for: Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/chatgpt/dailybrief/MathArticleView;->access$000(Lcom/chatgpt/dailybrief/MathArticleView;)Landroid/webkit/WebView;

    move-result-object v0

    if-ne v0, p1, :cond_39

    iget-object p1, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    # getter for: Lcom/chatgpt/dailybrief/MathArticleView;->disposed:Z
    invoke-static {p1}, Lcom/chatgpt/dailybrief/MathArticleView;->access$100(Lcom/chatgpt/dailybrief/MathArticleView;)Z

    move-result p1

    if-eqz p1, :cond_11

    goto :goto_39

    .line 76
    :cond_11
    invoke-virtual {p2}, Landroid/view/ActionMode;->finish()V

    .line 78
    :try_start_14
    new-instance p1, Lorg/json/JSONTokener;

    invoke-direct {p1, p3}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;

    move-result-object p1

    .line 79
    instance-of p2, p1, Ljava/lang/String;

    if-eqz p2, :cond_37

    move-object p2, p1

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_37

    iget-object p2, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    # getter for: Lcom/chatgpt/dailybrief/MathArticleView;->quoteReceiver:Lcom/chatgpt/dailybrief/MathArticleView$QuoteReceiver;
    invoke-static {p2}, Lcom/chatgpt/dailybrief/MathArticleView;->access$200(Lcom/chatgpt/dailybrief/MathArticleView;)Lcom/chatgpt/dailybrief/MathArticleView$QuoteReceiver;

    move-result-object p2

    check-cast p1, Ljava/lang/String;

    invoke-interface {p2, p1}, Lcom/chatgpt/dailybrief/MathArticleView$QuoteReceiver;->quote(Ljava/lang/String;)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_35} :catch_36

    goto :goto_37

    .line 80
    :catch_36
    move-exception p1

    :cond_37
    :goto_37
    nop

    .line 81
    return-void

    .line 75
    :cond_39
    :goto_39
    return-void
.end method

.method public onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z
    .registers 5

    .line 72
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v1, 0x426e02

    if-eq v0, v1, :cond_10

    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->original:Landroid/view/ActionMode$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/ActionMode$Callback;->onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    .line 73
    :cond_10
    iget-object p2, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    # getter for: Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;
    invoke-static {p2}, Lcom/chatgpt/dailybrief/MathArticleView;->access$000(Lcom/chatgpt/dailybrief/MathArticleView;)Landroid/webkit/WebView;

    move-result-object p2

    const/4 v0, 0x1

    if-eqz p2, :cond_2d

    iget-object v1, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    # getter for: Lcom/chatgpt/dailybrief/MathArticleView;->disposed:Z
    invoke-static {v1}, Lcom/chatgpt/dailybrief/MathArticleView;->access$100(Lcom/chatgpt/dailybrief/MathArticleView;)Z

    move-result v1

    if-eqz v1, :cond_22

    goto :goto_2d

    .line 74
    :cond_22
    new-instance v1, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p1}, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback$$ExternalSyntheticLambda0;-><init>(Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;Landroid/webkit/WebView;Landroid/view/ActionMode;)V

    const-string p1, "String(window.getSelection() || \'\').trim().slice(0, 1600)"

    invoke-virtual {p2, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 82
    return v0

    .line 73
    :cond_2d
    :goto_2d
    return v0
.end method

.method public onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .registers 4

    .line 66
    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->original:Landroid/view/ActionMode$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/ActionMode$Callback;->onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-direct {p0, p2}, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->decorate(Landroid/view/Menu;)V

    :cond_b
    return p1
.end method

.method public onDestroyActionMode(Landroid/view/ActionMode;)V
    .registers 3

    .line 84
    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->original:Landroid/view/ActionMode$Callback;

    invoke-interface {v0, p1}, Landroid/view/ActionMode$Callback;->onDestroyActionMode(Landroid/view/ActionMode;)V

    return-void
.end method

.method public onGetContentRect(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V
    .registers 5

    .line 86
    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->original:Landroid/view/ActionMode$Callback;

    instance-of v0, v0, Landroid/view/ActionMode$Callback2;

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->original:Landroid/view/ActionMode$Callback;

    check-cast v0, Landroid/view/ActionMode$Callback2;

    invoke-virtual {v0, p1, p2, p3}, Landroid/view/ActionMode$Callback2;->onGetContentRect(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V

    goto :goto_11

    .line 87
    :cond_e
    invoke-super {p0, p1, p2, p3}, Landroid/view/ActionMode$Callback2;->onGetContentRect(Landroid/view/ActionMode;Landroid/view/View;Landroid/graphics/Rect;)V

    .line 88
    :goto_11
    return-void
.end method

.method public onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z
    .registers 4

    .line 69
    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->original:Landroid/view/ActionMode$Callback;

    invoke-interface {v0, p1, p2}, Landroid/view/ActionMode$Callback;->onPrepareActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    move-result p1

    invoke-direct {p0, p2}, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->decorate(Landroid/view/Menu;)V

    return p1
.end method
