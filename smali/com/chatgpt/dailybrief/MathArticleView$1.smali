.class Lcom/chatgpt/dailybrief/MathArticleView$1;
.super Landroid/webkit/WebViewClient;
.source "MathArticleView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chatgpt/dailybrief/MathArticleView;-><init>(Landroid/content/Context;Lorg/json/JSONObject;Landroid/view/View;Lcom/chatgpt/dailybrief/MathArticleView$QuoteReceiver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/chatgpt/dailybrief/MathArticleView;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$document:[B

.field final synthetic val$fallback:Landroid/view/View;


# direct methods
.method constructor <init>(Lcom/chatgpt/dailybrief/MathArticleView;[BLandroid/content/Context;Landroid/view/View;)V
    .registers 5
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x1010,
            0x1010,
            0x1010
        }
        names = {
            null,
            null,
            null,
            null
        }
    .end annotation

    .line 146
    iput-object p1, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->val$document:[B

    iput-object p3, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->val$context:Landroid/content/Context;

    iput-object p4, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->val$fallback:Landroid/view/View;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onPageFinished$0$com-chatgpt-dailybrief-MathArticleView$1(Landroid/view/View;)V
    .registers 3

    .line 159
    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    # invokes: Lcom/chatgpt/dailybrief/MathArticleView;->measure(Landroid/view/View;)V
    invoke-static {v0, p1}, Lcom/chatgpt/dailybrief/MathArticleView;->access$600(Lcom/chatgpt/dailybrief/MathArticleView;Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$onPageFinished$1$com-chatgpt-dailybrief-MathArticleView$1(Landroid/view/View;)V
    .registers 3

    .line 160
    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    # invokes: Lcom/chatgpt/dailybrief/MathArticleView;->measure(Landroid/view/View;)V
    invoke-static {v0, p1}, Lcom/chatgpt/dailybrief/MathArticleView;->access$600(Lcom/chatgpt/dailybrief/MathArticleView;Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$onPageFinished$2$com-chatgpt-dailybrief-MathArticleView$1(Landroid/view/View;)V
    .registers 3

    .line 161
    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    # invokes: Lcom/chatgpt/dailybrief/MathArticleView;->measure(Landroid/view/View;)V
    invoke-static {v0, p1}, Lcom/chatgpt/dailybrief/MathArticleView;->access$600(Lcom/chatgpt/dailybrief/MathArticleView;Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$onPageFinished$3$com-chatgpt-dailybrief-MathArticleView$1(Landroid/view/View;)V
    .registers 3

    .line 162
    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    # invokes: Lcom/chatgpt/dailybrief/MathArticleView;->measure(Landroid/view/View;)V
    invoke-static {v0, p1}, Lcom/chatgpt/dailybrief/MathArticleView;->access$600(Lcom/chatgpt/dailybrief/MathArticleView;Landroid/view/View;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 6

    .line 158
    iget-object p2, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    const/4 v0, 0x1

    # setter for: Lcom/chatgpt/dailybrief/MathArticleView;->started:Z
    invoke-static {p2, v0}, Lcom/chatgpt/dailybrief/MathArticleView;->access$502(Lcom/chatgpt/dailybrief/MathArticleView;Z)Z

    iget-object p2, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->val$fallback:Landroid/view/View;

    # invokes: Lcom/chatgpt/dailybrief/MathArticleView;->measure(Landroid/view/View;)V
    invoke-static {p2, v0}, Lcom/chatgpt/dailybrief/MathArticleView;->access$600(Lcom/chatgpt/dailybrief/MathArticleView;Landroid/view/View;)V

    .line 159
    iget-object p2, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->val$fallback:Landroid/view/View;

    new-instance v0, Lcom/chatgpt/dailybrief/MathArticleView$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/chatgpt/dailybrief/MathArticleView$1$$ExternalSyntheticLambda0;-><init>(Lcom/chatgpt/dailybrief/MathArticleView$1;Landroid/view/View;)V

    const-wide/16 v1, 0xa0

    invoke-virtual {p1, v0, v1, v2}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 160
    iget-object p2, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->val$fallback:Landroid/view/View;

    new-instance v0, Lcom/chatgpt/dailybrief/MathArticleView$1$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p2}, Lcom/chatgpt/dailybrief/MathArticleView$1$$ExternalSyntheticLambda1;-><init>(Lcom/chatgpt/dailybrief/MathArticleView$1;Landroid/view/View;)V

    const-wide/16 v1, 0x1d6

    invoke-virtual {p1, v0, v1, v2}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 161
    iget-object p2, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->val$fallback:Landroid/view/View;

    new-instance v0, Lcom/chatgpt/dailybrief/MathArticleView$1$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p2}, Lcom/chatgpt/dailybrief/MathArticleView$1$$ExternalSyntheticLambda2;-><init>(Lcom/chatgpt/dailybrief/MathArticleView$1;Landroid/view/View;)V

    const-wide/16 v1, 0x44c

    invoke-virtual {p1, v0, v1, v2}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 162
    iget-object p2, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->val$fallback:Landroid/view/View;

    new-instance v0, Lcom/chatgpt/dailybrief/MathArticleView$1$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p2}, Lcom/chatgpt/dailybrief/MathArticleView$1$$ExternalSyntheticLambda3;-><init>(Lcom/chatgpt/dailybrief/MathArticleView$1;Landroid/view/View;)V

    const-wide/16 v1, 0xa28

    invoke-virtual {p1, v0, v1, v2}, Landroid/webkit/WebView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 163
    return-void
.end method

.method public onRenderProcessGone(Landroid/webkit/WebView;Landroid/webkit/RenderProcessGoneDetail;)Z
    .registers 3

    .line 165
    iget-object p1, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->val$fallback:Landroid/view/View;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 166
    iget-object p1, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->this$0:Lcom/chatgpt/dailybrief/MathArticleView;

    invoke-virtual {p1}, Lcom/chatgpt/dailybrief/MathArticleView;->close()V

    .line 167
    const/4 p1, 0x1

    return p1
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .registers 10

    .line 148
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-eqz p1, :cond_45

    .line 149
    const-string p1, "GET"

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_40

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "https://appassets.androidplatform.net/math/reader-entry.html"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_40

    .line 150
    new-instance p1, Landroid/webkit/WebResourceResponse;

    .line 151
    const-string p2, "Cache-Control"

    const-string v0, "no-store"

    invoke-static {p2, v0}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v5

    new-instance v6, Ljava/io/ByteArrayInputStream;

    iget-object p2, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->val$document:[B

    invoke-direct {v6, p2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v1, "text/html"

    const-string v2, "UTF-8"

    const/16 v3, 0xc8

    const-string v4, "OK"

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    .line 150
    return-object p1

    .line 152
    :cond_40
    # invokes: Lcom/chatgpt/dailybrief/MathArticleView;->rejected()Landroid/webkit/WebResourceResponse;
    invoke-static {}, Lcom/chatgpt/dailybrief/MathArticleView;->access$300()Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 154
    :cond_45
    iget-object p1, p0, Lcom/chatgpt/dailybrief/MathArticleView$1;->val$context:Landroid/content/Context;

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object p2

    # invokes: Lcom/chatgpt/dailybrief/MathArticleView;->localAsset(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    invoke-static {p1, v0, p2}, Lcom/chatgpt/dailybrief/MathArticleView;->access$400(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 3

    .line 156
    const/4 p1, 0x1

    return p1
.end method
