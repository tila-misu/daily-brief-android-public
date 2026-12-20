.class public final synthetic Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/webkit/ValueCallback;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;

.field public final synthetic f$1:Landroid/webkit/WebView;

.field public final synthetic f$2:Landroid/view/ActionMode;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;Landroid/webkit/WebView;Landroid/view/ActionMode;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback$$ExternalSyntheticLambda0;->f$0:Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback$$ExternalSyntheticLambda0;->f$1:Landroid/webkit/WebView;

    iput-object p3, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback$$ExternalSyntheticLambda0;->f$2:Landroid/view/ActionMode;

    return-void
.end method


# virtual methods
.method public final onReceiveValue(Ljava/lang/Object;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback$$ExternalSyntheticLambda0;->f$0:Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback$$ExternalSyntheticLambda0;->f$1:Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback$$ExternalSyntheticLambda0;->f$2:Landroid/view/ActionMode;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;->lambda$onActionItemClicked$0$com-chatgpt-dailybrief-MathArticleView$SelectionCallback(Landroid/webkit/WebView;Landroid/view/ActionMode;Ljava/lang/String;)V

    return-void
.end method
