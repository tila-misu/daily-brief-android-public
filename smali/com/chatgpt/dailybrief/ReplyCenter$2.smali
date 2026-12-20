.class Lcom/chatgpt/dailybrief/ReplyCenter$2;
.super Landroid/webkit/WebViewClient;
.source "ReplyCenter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/chatgpt/dailybrief/ReplyCenter;->makeWebView()Landroid/webkit/WebView;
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

    .line 474
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$shouldOverrideUrlLoading$0$com-chatgpt-dailybrief-ReplyCenter$2(Ljava/lang/String;)V
    .registers 3

    .line 478
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # invokes: Lcom/chatgpt/dailybrief/ReplyCenter;->openExcerpt(Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$1800(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;)V

    return-void
.end method

.method public onPageFinished(Landroid/webkit/WebView;Ljava/lang/String;)V
    .registers 4

    .line 505
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;
    invoke-static {v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$300(Lcom/chatgpt/dailybrief/ReplyCenter;)Landroid/webkit/WebView;

    move-result-object v0

    if-ne p1, v0, :cond_3f

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "https://appassets.androidplatform.net/math/reply-entry.html?v="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->generation:I
    invoke-static {v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$1500(Lcom/chatgpt/dailybrief/ReplyCenter;)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3f

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;
    invoke-static {p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$400(Lcom/chatgpt/dailybrief/ReplyCenter;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3f

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->generation:I
    invoke-static {p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$1500(Lcom/chatgpt/dailybrief/ReplyCenter;)I

    move-result p2

    # setter for: Lcom/chatgpt/dailybrief/ReplyCenter;->renderedGeneration:I
    invoke-static {p1, p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$1602(Lcom/chatgpt/dailybrief/ReplyCenter;I)I

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # invokes: Lcom/chatgpt/dailybrief/ReplyCenter;->markIfVisible()V
    invoke-static {p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$1700(Lcom/chatgpt/dailybrief/ReplyCenter;)V

    .line 506
    :cond_3f
    return-void
.end method

.method public shouldInterceptRequest(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Landroid/webkit/WebResourceResponse;
    .registers 7

    .line 488
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedPath()Ljava/lang/String;

    move-result-object v0

    .line 489
    const-string v1, "GET"

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getMethod()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_ea

    const-string p2, "https"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_ea

    const-string p2, "appassets.androidplatform.net"

    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedAuthority()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_ea

    if-nez v0, :cond_30

    goto/16 :goto_ea

    .line 491
    :cond_30
    :try_start_30
    const-string p1, "/math/reply-entry.html"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_36
    .catch Ljava/io/IOException; {:try_start_30 .. :try_end_36} :catch_e1

    const-string p2, "UTF-8"

    if-eqz p1, :cond_77

    .line 492
    :try_start_3a
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->lastPage:Ljava/lang/String;
    invoke-static {p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$1300(Lcom/chatgpt/dailybrief/ReplyCenter;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_45

    const-string p1, "[]"

    goto :goto_4b

    :cond_45
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->lastPage:Ljava/lang/String;
    invoke-static {p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$1300(Lcom/chatgpt/dailybrief/ReplyCenter;)Ljava/lang/String;

    move-result-object p1

    .line 493
    :goto_4b
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    const-string v1, "math/reply.html"

    # invokes: Lcom/chatgpt/dailybrief/ReplyCenter;->read(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$1400(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "__TRANSCRIPT__"

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const/4 v2, 0x2

    invoke-static {p1, v2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1

    .line 494
    new-instance v0, Landroid/webkit/WebResourceResponse;

    const-string v1, "text/html"

    new-instance v2, Ljava/io/ByteArrayInputStream;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1, p2, v2}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object v0

    .line 496
    :cond_77
    const-string p1, "/brief-kai.ttf"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_98

    new-instance p1, Landroid/webkit/WebResourceResponse;

    const-string p2, "font/ttf"

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;
    invoke-static {v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$100(Lcom/chatgpt/dailybrief/ReplyCenter;)Lcom/chatgpt/dailybrief/ReaderActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "brief-kai.ttf"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, p2, v1, v0}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V

    return-object p1

    .line 497
    :cond_98
    const-string p1, "/math/markdown-it.min.js"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b0

    const-string p1, "/math/reply-markdown.js"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b0

    const-string p1, "/math/(reply\\.(js|css)|katex\\.min\\.(js|css)|fonts/KaTeX_[A-Za-z0-9-]+\\.woff2)"

    invoke-virtual {v0, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_e2

    .line 498
    :cond_b0
    const-string p1, ".js"

    invoke-virtual {v0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_bb

    const-string p1, "application/javascript"

    goto :goto_c8

    :cond_bb
    const-string p1, ".css"

    invoke-virtual {v0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_c6

    const-string p1, "text/css"

    goto :goto_c8

    :cond_c6
    const-string p1, "font/woff2"

    .line 499
    :goto_c8
    new-instance v1, Landroid/webkit/WebResourceResponse;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;
    invoke-static {v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$100(Lcom/chatgpt/dailybrief/ReplyCenter;)Lcom/chatgpt/dailybrief/ReaderActivity;

    move-result-object v2

    invoke-virtual {v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v1, p1, p2, v0}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_e0
    .catch Ljava/io/IOException; {:try_start_3a .. :try_end_e0} :catch_e1

    return-object v1

    .line 501
    :catch_e1
    move-exception p1

    :cond_e2
    nop

    .line 502
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # invokes: Lcom/chatgpt/dailybrief/ReplyCenter;->blocked()Landroid/webkit/WebResourceResponse;
    invoke-static {p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$1200(Lcom/chatgpt/dailybrief/ReplyCenter;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1

    .line 489
    :cond_ea
    :goto_ea
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # invokes: Lcom/chatgpt/dailybrief/ReplyCenter;->blocked()Landroid/webkit/WebResourceResponse;
    invoke-static {p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$1200(Lcom/chatgpt/dailybrief/ReplyCenter;)Landroid/webkit/WebResourceResponse;

    move-result-object p1

    return-object p1
.end method

.method public shouldOverrideUrlLoading(Landroid/webkit/WebView;Landroid/webkit/WebResourceRequest;)Z
    .registers 7

    .line 476
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->getUrl()Landroid/net/Uri;

    move-result-object v0

    .line 477
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2c

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->hasGesture()Z

    move-result v1

    if-eqz v1, :cond_2c

    const-string v1, "https://appassets.androidplatform.net/math/open-excerpt"

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2c

    .line 478
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;
    invoke-static {p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$400(Lcom/chatgpt/dailybrief/ReplyCenter;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lcom/chatgpt/dailybrief/ReplyCenter$2$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p2}, Lcom/chatgpt/dailybrief/ReplyCenter$2$$ExternalSyntheticLambda0;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter$2;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/webkit/WebView;->post(Ljava/lang/Runnable;)Z

    return v2

    .line 480
    :cond_2c
    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->isForMainFrame()Z

    move-result p1

    if-eqz p1, :cond_7f

    invoke-interface {p2}, Landroid/webkit/WebResourceRequest;->hasGesture()Z

    move-result p1

    if-eqz p1, :cond_7f

    const-string p1, "https"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7f

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_7f

    .line 481
    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p1

    const-string p2, "appassets.androidplatform.net"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_7f

    invoke-virtual {v0}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7f

    .line 482
    :try_start_5c
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;
    invoke-static {p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$100(Lcom/chatgpt/dailybrief/ReplyCenter;)Lcom/chatgpt/dailybrief/ReaderActivity;

    move-result-object p1

    new-instance p2, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {p2, v1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v0, "android.intent.category.BROWSABLE"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_72
    .catch Landroid/content/ActivityNotFoundException; {:try_start_5c .. :try_end_72} :catch_73

    .line 483
    goto :goto_7f

    :catch_73
    move-exception p1

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter$2;->this$0:Lcom/chatgpt/dailybrief/ReplyCenter;

    # getter for: Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;
    invoke-static {p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->access$100(Lcom/chatgpt/dailybrief/ReplyCenter;)Lcom/chatgpt/dailybrief/ReaderActivity;

    move-result-object p1

    const-string p2, "\u6ca1\u6709\u53ef\u6253\u5f00\u94fe\u63a5\u7684\u6d4f\u89c8\u5668\u3002"

    invoke-virtual {p1, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyToast(Ljava/lang/String;)V

    .line 485
    :cond_7f
    :goto_7f
    return v2
.end method
