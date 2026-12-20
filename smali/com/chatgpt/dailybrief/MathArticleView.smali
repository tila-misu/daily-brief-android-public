.class final Lcom/chatgpt/dailybrief/MathArticleView;
.super Landroid/widget/FrameLayout;
.source "MathArticleView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chatgpt/dailybrief/MathArticleView$QuoteReceiver;,
        Lcom/chatgpt/dailybrief/MathArticleView$SelectionWebView;,
        Lcom/chatgpt/dailybrief/MathArticleView$SelectionCallback;
    }
.end annotation


# static fields
.field private static final ENTRY:Ljava/lang/String; = "https://appassets.androidplatform.net/math/reader-entry.html"

.field private static final FONT:Ljava/util/regex/Pattern;

.field private static final FORMULA:Ljava/util/regex/Pattern;

.field private static final HOST:Ljava/lang/String; = "appassets.androidplatform.net"


# instance fields
.field private final density:F

.field private disposed:Z

.field private final quoteReceiver:Lcom/chatgpt/dailybrief/MathArticleView$QuoteReceiver;

.field private shown:Z

.field private started:Z

.field private view:Landroid/webkit/WebView;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 35
    const-string v0, "\\\\\\[[\\s\\S]*?\\\\\\]|\\$\\$[\\s\\S]*?\\$\\$|\\\\\\([\\s\\S]*?\\\\\\)|\\$[^$\\n]+?\\$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/chatgpt/dailybrief/MathArticleView;->FORMULA:Ljava/util/regex/Pattern;

    .line 37
    const-string v0, "/math/fonts/KaTeX_[A-Za-z0-9-]+\\.woff2"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/chatgpt/dailybrief/MathArticleView;->FONT:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lorg/json/JSONObject;Landroid/view/View;Lcom/chatgpt/dailybrief/MathArticleView$QuoteReceiver;)V
    .registers 9

    .line 121
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 122
    iput-object p4, p0, Lcom/chatgpt/dailybrief/MathArticleView;->quoteReceiver:Lcom/chatgpt/dailybrief/MathArticleView$QuoteReceiver;

    .line 123
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/MathArticleView;->getResources()Landroid/content/res/Resources;

    move-result-object p4

    invoke-virtual {p4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p4

    iget p4, p4, Landroid/util/DisplayMetrics;->density:F

    iput p4, p0, Lcom/chatgpt/dailybrief/MathArticleView;->density:F

    .line 124
    new-instance p4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x2

    const/4 v1, -0x1

    invoke-direct {p4, v1, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p3, p4}, Lcom/chatgpt/dailybrief/MathArticleView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    :try_start_1b
    invoke-static {p1, p2}, Lcom/chatgpt/dailybrief/MathArticleView;->html(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p2

    sget-object p4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, p4}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p2

    .line 127
    new-instance p4, Lcom/chatgpt/dailybrief/MathArticleView$SelectionWebView;

    invoke-direct {p4, p0, p1}, Lcom/chatgpt/dailybrief/MathArticleView$SelectionWebView;-><init>(Lcom/chatgpt/dailybrief/MathArticleView;Landroid/content/Context;)V

    iput-object p4, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    .line 128
    iget-object p4, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    const/4 v0, 0x0

    invoke-virtual {p4, v0}, Landroid/webkit/WebView;->setVerticalScrollBarEnabled(Z)V

    .line 129
    iget-object p4, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    const/4 v2, 0x2

    invoke-virtual {p4, v2}, Landroid/webkit/WebView;->setOverScrollMode(I)V

    .line 130
    iget-object p4, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    invoke-virtual {p4, v0}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 131
    iget-object p4, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    const/4 v2, 0x0

    invoke-virtual {p4, v2}, Landroid/webkit/WebView;->setAlpha(F)V

    .line 132
    iget-object p4, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    const/4 v2, 0x4

    invoke-virtual {p4, v2}, Landroid/webkit/WebView;->setImportantForAccessibility(I)V

    .line 133
    iget-object p4, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    invoke-virtual {p4}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object p4

    .line 134
    const/4 v2, 0x1

    invoke-virtual {p4, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    .line 135
    invoke-virtual {p4, v0}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    .line 136
    invoke-virtual {p4, v0}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 137
    invoke-virtual {p4, v0}, Landroid/webkit/WebSettings;->setAllowFileAccessFromFileURLs(Z)V

    .line 138
    invoke-virtual {p4, v0}, Landroid/webkit/WebSettings;->setAllowUniversalAccessFromFileURLs(Z)V

    .line 139
    invoke-virtual {p4, v0}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    .line 140
    invoke-virtual {p4, v0}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    .line 141
    invoke-virtual {p4, v0}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 142
    invoke-virtual {p4, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    .line 143
    invoke-virtual {p4, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    .line 144
    invoke-virtual {p4, v0}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    .line 145
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/MathArticleView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->fontScale:F

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-virtual {p4, v0}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 146
    iget-object p4, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    new-instance v0, Lcom/chatgpt/dailybrief/MathArticleView$1;

    invoke-direct {v0, p0, p2, p1, p3}, Lcom/chatgpt/dailybrief/MathArticleView$1;-><init>(Lcom/chatgpt/dailybrief/MathArticleView;[BLandroid/content/Context;Landroid/view/View;)V

    invoke-virtual {p4, v0}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 171
    iget-object p1, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, p2}, Lcom/chatgpt/dailybrief/MathArticleView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    iget-object p1, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    new-instance p2, Lcom/chatgpt/dailybrief/MathArticleView$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p3}, Lcom/chatgpt/dailybrief/MathArticleView$$ExternalSyntheticLambda0;-><init>(Lcom/chatgpt/dailybrief/MathArticleView;Landroid/view/View;)V

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 175
    iget-object p1, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    const-string p2, "https://appassets.androidplatform.net/math/reader-entry.html"

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_1b .. :try_end_aa} :catch_ab

    .line 178
    goto :goto_af

    .line 176
    :catch_ab
    move-exception p1

    .line 177
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/MathArticleView;->close()V

    .line 179
    :goto_af
    return-void
.end method

.method static synthetic access$000(Lcom/chatgpt/dailybrief/MathArticleView;)Landroid/webkit/WebView;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$100(Lcom/chatgpt/dailybrief/MathArticleView;)Z
    .registers 1

    .line 33
    iget-boolean p0, p0, Lcom/chatgpt/dailybrief/MathArticleView;->disposed:Z

    return p0
.end method

.method static synthetic access$200(Lcom/chatgpt/dailybrief/MathArticleView;)Lcom/chatgpt/dailybrief/MathArticleView$QuoteReceiver;
    .registers 1

    .line 33
    iget-object p0, p0, Lcom/chatgpt/dailybrief/MathArticleView;->quoteReceiver:Lcom/chatgpt/dailybrief/MathArticleView$QuoteReceiver;

    return-object p0
.end method

.method static synthetic access$300()Landroid/webkit/WebResourceResponse;
    .registers 1

    .line 33
    invoke-static {}, Lcom/chatgpt/dailybrief/MathArticleView;->rejected()Landroid/webkit/WebResourceResponse;

    move-result-object v0

    return-object v0
.end method

.method static synthetic access$400(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .registers 3

    .line 33
    invoke-static {p0, p1, p2}, Lcom/chatgpt/dailybrief/MathArticleView;->localAsset(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$502(Lcom/chatgpt/dailybrief/MathArticleView;Z)Z
    .registers 2

    .line 33
    iput-boolean p1, p0, Lcom/chatgpt/dailybrief/MathArticleView;->started:Z

    return p1
.end method

.method static synthetic access$600(Lcom/chatgpt/dailybrief/MathArticleView;Landroid/view/View;)V
    .registers 2

    .line 33
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/MathArticleView;->measure(Landroid/view/View;)V

    return-void
.end method

.method private static hasMath(Ljava/lang/String;)Z
    .registers 2

    .line 93
    sget-object v0, Lcom/chatgpt/dailybrief/MathArticleView;->FORMULA:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p0

    return p0
.end method

.method private static html(Landroid/content/Context;Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 106
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 107
    const-string v1, "body"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 108
    const-string v1, "detail"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 109
    const-string v1, "sections"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 110
    if-eqz p1, :cond_22

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 111
    :cond_22
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const/4 v0, 0x2

    invoke-static {p1, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    .line 112
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v0, "math/reader.html"

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 113
    :try_start_3b
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 114
    const/16 v1, 0x1000

    new-array v1, v1, [B

    :goto_44
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_50

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_44

    .line 115
    :cond_50
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v0, "__ARTICLE_DATA__"

    invoke-virtual {v1, v0, p1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p1
    :try_end_61
    .catchall {:try_start_3b .. :try_end_61} :catchall_67

    .line 116
    if-eqz p0, :cond_66

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    .line 115
    :cond_66
    return-object p1

    .line 112
    :catchall_67
    move-exception p1

    if-eqz p0, :cond_72

    :try_start_6a
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_6d
    .catchall {:try_start_6a .. :try_end_6d} :catchall_6e

    goto :goto_72

    :catchall_6e
    move-exception p0

    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_72
    :goto_72
    throw p1
.end method

.method private static localAsset(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Landroid/webkit/WebResourceResponse;
    .registers 7

    .line 202
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 203
    const-string v1, "GET"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_b0

    const-string p2, "https"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_b0

    const-string p2, "appassets.androidplatform.net"

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_b0

    .line 204
    invoke-virtual {p1}, Landroid/net/Uri;->getPort()I

    move-result p2

    const/4 v1, -0x1

    if-ne p2, v1, :cond_b0

    invoke-virtual {p1}, Landroid/net/Uri;->getEncodedUserInfo()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_b0

    invoke-virtual {p1}, Landroid/net/Uri;->getQuery()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_b0

    if-eqz v0, :cond_b0

    .line 205
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result p1

    const/4 p2, 0x1

    sparse-switch p1, :sswitch_data_b6

    :cond_41
    goto :goto_73

    :sswitch_42
    const-string p1, "/math/katex.min.css"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_41

    move v1, p2

    goto :goto_73

    :sswitch_4c
    const-string p1, "/math/katex.min.js"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_41

    const/4 v1, 0x3

    goto :goto_73

    :sswitch_56
    const-string p1, "/math/reader.css"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_41

    const/4 v1, 0x0

    goto :goto_73

    :sswitch_60
    const-string p1, "/brief-kai.ttf"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_41

    const/4 v1, 0x4

    goto :goto_73

    :sswitch_6a
    const-string p1, "/math/reader.js"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_41

    const/4 v1, 0x2

    :goto_73
    const/4 p1, 0x0

    packed-switch v1, :pswitch_data_cc

    .line 209
    sget-object v1, Lcom/chatgpt/dailybrief/MathArticleView;->FONT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_8f

    const-string v1, "font/woff2"

    goto :goto_90

    .line 208
    :pswitch_86
    const-string v1, "font/ttf"

    goto :goto_90

    .line 207
    :pswitch_89
    const-string v1, "application/javascript"

    goto :goto_90

    .line 206
    :pswitch_8c
    const-string v1, "text/css"

    goto :goto_90

    .line 209
    :cond_8f
    move-object v1, p1

    .line 211
    :goto_90
    if-eqz v1, :cond_b0

    .line 212
    :try_start_92
    new-instance v2, Landroid/webkit/WebResourceResponse;

    const-string v3, "font"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9d

    goto :goto_9f

    :cond_9d
    const-string p1, "UTF-8"

    .line 213
    :goto_9f
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    invoke-virtual {v0, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    invoke-direct {v2, v1, p1, p0}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/InputStream;)V
    :try_end_ae
    .catch Ljava/io/IOException; {:try_start_92 .. :try_end_ae} :catch_af

    .line 212
    return-object v2

    .line 214
    :catch_af
    move-exception p0

    .line 216
    :cond_b0
    invoke-static {}, Lcom/chatgpt/dailybrief/MathArticleView;->rejected()Landroid/webkit/WebResourceResponse;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_b6
    .sparse-switch
        -0x64cad604 -> :sswitch_6a
        -0x3cc4a2d7 -> :sswitch_60
        -0x34900450 -> :sswitch_56
        -0xff574c6 -> :sswitch_4c
        0x1146c232 -> :sswitch_42
    .end sparse-switch

    :pswitch_data_cc
    .packed-switch 0x0
        :pswitch_8c
        :pswitch_8c
        :pswitch_89
        :pswitch_89
        :pswitch_86
    .end packed-switch
.end method

.method private measure(Landroid/view/View;)V
    .registers 4

    .line 182
    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    .line 183
    iget-boolean v1, p0, Lcom/chatgpt/dailybrief/MathArticleView;->disposed:Z

    if-nez v1, :cond_1a

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Landroid/webkit/WebView;->getWidth()I

    move-result v1

    if-gtz v1, :cond_f

    goto :goto_1a

    .line 184
    :cond_f
    new-instance v1, Lcom/chatgpt/dailybrief/MathArticleView$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, v0, p1}, Lcom/chatgpt/dailybrief/MathArticleView$$ExternalSyntheticLambda1;-><init>(Lcom/chatgpt/dailybrief/MathArticleView;Landroid/webkit/WebView;Landroid/view/View;)V

    const-string p1, "window.briefMeasured ? window.briefMeasured() : 0"

    invoke-virtual {v0, p1, v1}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 199
    return-void

    .line 183
    :cond_1a
    :goto_1a
    return-void
.end method

.method static needed(Lorg/json/JSONObject;)Z
    .registers 6

    .line 96
    const-string v0, "body"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chatgpt/dailybrief/MathArticleView;->hasMath(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_56

    const-string v0, "detail"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/chatgpt/dailybrief/MathArticleView;->hasMath(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_56

    .line 97
    :cond_1a
    const-string v0, "sections"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 98
    const/4 v0, 0x0

    if-eqz p0, :cond_55

    move v2, v0

    :goto_24
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x6

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v2, v3, :cond_55

    .line 99
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 100
    if-eqz v3, :cond_52

    const-string v4, "formula"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_51

    const-string v4, "text"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/chatgpt/dailybrief/MathArticleView;->hasMath(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_52

    :cond_51
    return v1

    .line 98
    :cond_52
    add-int/lit8 v2, v2, 0x1

    goto :goto_24

    .line 102
    :cond_55
    return v0

    .line 96
    :cond_56
    :goto_56
    return v1
.end method

.method private static rejected()Landroid/webkit/WebResourceResponse;
    .registers 8

    .line 219
    new-instance v7, Landroid/webkit/WebResourceResponse;

    .line 220
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v5

    new-instance v6, Ljava/io/ByteArrayInputStream;

    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-direct {v6, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v1, "text/plain"

    const-string v2, "UTF-8"

    const/16 v3, 0x194

    const-string v4, "Not Found"

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    .line 219
    return-object v7
.end method


# virtual methods
.method close()V
    .registers 3

    .line 224
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/MathArticleView;->disposed:Z

    .line 225
    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    if-eqz v0, :cond_15

    .line 226
    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    .line 227
    invoke-virtual {p0, v0}, Lcom/chatgpt/dailybrief/MathArticleView;->removeView(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 229
    :cond_15
    return-void
.end method

.method synthetic lambda$measure$1$com-chatgpt-dailybrief-MathArticleView(Landroid/webkit/WebView;Landroid/view/View;Ljava/lang/String;)V
    .registers 7

    .line 185
    iget-boolean v0, p0, Lcom/chatgpt/dailybrief/MathArticleView;->disposed:Z

    if-nez v0, :cond_4c

    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;

    if-ne v0, p1, :cond_4c

    if-nez p3, :cond_b

    goto :goto_4c

    .line 187
    :cond_b
    :try_start_b
    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p3

    .line 188
    const/4 v0, 0x3

    if-lt p3, v0, :cond_48

    const/16 v0, 0x7530

    if-le p3, v0, :cond_17

    goto :goto_48

    .line 189
    :cond_17
    int-to-float p3, p3

    iget v0, p0, Lcom/chatgpt/dailybrief/MathArticleView;->density:F

    mul-float/2addr p3, v0

    float-to-double v0, p3

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p3, v0

    const/4 v0, 0x1

    invoke-static {v0, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 190
    invoke-virtual {p1}, Landroid/webkit/WebView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 191
    iget v2, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-eq v2, p3, :cond_33

    iput p3, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1, v1}, Landroid/webkit/WebView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    :cond_33
    iget-boolean p3, p0, Lcom/chatgpt/dailybrief/MathArticleView;->shown:Z

    if-nez p3, :cond_4a

    .line 193
    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/MathArticleView;->shown:Z

    const/16 p3, 0x8

    invoke-virtual {p2, p3}, Landroid/view/View;->setVisibility(I)V

    .line 194
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setAlpha(F)V

    .line 195
    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/webkit/WebView;->setImportantForAccessibility(I)V
    :try_end_47
    .catch Ljava/lang/NumberFormatException; {:try_start_b .. :try_end_47} :catch_49

    goto :goto_4a

    .line 188
    :cond_48
    :goto_48
    return-void

    .line 197
    :catch_49
    move-exception p1

    :cond_4a
    :goto_4a
    nop

    .line 198
    return-void

    .line 185
    :cond_4c
    :goto_4c
    return-void
.end method

.method synthetic lambda$new$0$com-chatgpt-dailybrief-MathArticleView(Landroid/view/View;Landroid/view/View;IIIIIIII)V
    .registers 11

    .line 173
    iget-boolean p2, p0, Lcom/chatgpt/dailybrief/MathArticleView;->started:Z

    if-eqz p2, :cond_b

    sub-int/2addr p5, p3

    sub-int/2addr p9, p7

    if-eq p5, p9, :cond_b

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/MathArticleView;->measure(Landroid/view/View;)V

    .line 174
    :cond_b
    return-void
.end method

.method quoteWebView()Landroid/webkit/WebView;
    .registers 2
    iget-object v0, p0, Lcom/chatgpt/dailybrief/MathArticleView;->view:Landroid/webkit/WebView;
    return-object v0
.end method
