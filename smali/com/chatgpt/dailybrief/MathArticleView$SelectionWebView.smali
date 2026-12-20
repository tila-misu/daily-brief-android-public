.class final Lcom/chatgpt/dailybrief/MathArticleView$SelectionWebView;
.super Landroid/webkit/WebView;
.source "MathArticleView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/chatgpt/dailybrief/MathArticleView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SelectionWebView"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chatgpt/dailybrief/MathArticleView;


# direct methods
.method constructor <init>(Lcom/chatgpt/dailybrief/MathArticleView;Landroid/content/Context;)V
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

    .line 42
    iput-object p1, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionWebView;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    invoke-direct {p0, p2}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method private selectionCallback(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode$Callback;
    .registers 4

    .line 53
    const/4 v0, 0x1

    if-ne p2, v0, :cond_10

    instance-of p2, p1, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;

    if-eqz p2, :cond_8

    goto :goto_10

    .line 54
    :cond_8
    new-instance p2, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;

    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionWebView;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    invoke-direct {p2, v0, p1}, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;-><init>(Lcom/chatgpt/dailybrief/MathArticleView;Landroid/view/ActionMode$Callback;)V

    return-object p2

    .line 53
    :cond_10
    :goto_10
    return-object p1
.end method


# virtual methods
.method public startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;
    .registers 3

    .line 47
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/chatgpt/dailybrief/MathArticleView$SelectionWebView;->selectionCallback(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode$Callback;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/webkit/WebView;->startActionMode(Landroid/view/ActionMode$Callback;)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1
.end method

.method public startActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;
    .registers 3

    .line 44
    invoke-direct {p0, p1, p2}, Lcom/chatgpt/dailybrief/MathArticleView$SelectionWebView;->selectionCallback(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode$Callback;

    move-result-object p1

    invoke-super {p0, p1, p2}, Landroid/webkit/WebView;->startActionMode(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1
.end method

.method public startActionModeForChild(Landroid/view/View;Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;
    .registers 4

    .line 50
    invoke-direct {p0, p2, p3}, Lcom/chatgpt/dailybrief/MathArticleView$SelectionWebView;->selectionCallback(Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode$Callback;

    move-result-object p2

    invoke-super {p0, p1, p2, p3}, Landroid/webkit/WebView;->startActionModeForChild(Landroid/view/View;Landroid/view/ActionMode$Callback;I)Landroid/view/ActionMode;

    move-result-object p1

    return-object p1
.end method
