.class final Lcom/chatgpt/dailybrief/ReplyCenter;
.super Ljava/lang/Object;
.source "ReplyCenter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;,
        Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;
    }
.end annotation


# static fields
.field private static final EXCERPT_ACTION:Ljava/lang/String; = "https://appassets.androidplatform.net/math/open-excerpt"

.field private static final HISTORY:Ljava/lang/String; = "\u3010\u6b64\u524d\u540c\u4e00\u6279\u6ce8\u7684\u95ee\u7b54\uff0c\u4ec5\u4f9b\u7406\u89e3\u672c\u6b21\u8ffd\u95ee\u3011"

.field private static final INK:I = -0xe7e7e5

.field private static final LIMIT:I = 0x3e8

.field private static final MUTED:I = -0xa6a6a3

.field private static final ORIGIN:Ljava/lang/String; = "https://appassets.androidplatform.net/math/"

.field private static final SURFACE:I = -0xc0c0c

.field private static final WHITE:I = -0x1


# instance fields
.field private canSend:Z

.field private generation:I

.field private final host:Lcom/chatgpt/dailybrief/ReaderActivity;

.field private input:Landroid/widget/EditText;

.field private final kai:Landroid/graphics/Typeface;

.field private volatile lastPage:Ljava/lang/String;

.field private final notes:Lcom/chatgpt/dailybrief/NotesStore;

.field private openKey:Ljava/lang/String;

.field private final prefs:Landroid/content/SharedPreferences;

.field private previousBars:I

.field private previousInputMode:I

.field private quoteDraft:Landroid/widget/TextView;

.field private quoteRow:Landroid/widget/LinearLayout;

.field private quoteSelection:Ljava/lang/String;

.field private quoteSource:Ljava/lang/String;

.field private renderedGeneration:I

.field private retry:Landroid/widget/TextView;

.field private sendButton:Landroid/view/View;

.field private status:Landroid/widget/TextView;

.field private statusRow:Landroid/widget/LinearLayout;

.field private transcript:Landroid/webkit/WebView;


# direct methods
.method constructor <init>(Lcom/chatgpt/dailybrief/ReaderActivity;Lcom/chatgpt/dailybrief/NotesStore;)V
    .registers 4

    .line 63
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    const-string v0, ""

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSource:Ljava/lang/String;

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSelection:Ljava/lang/String;

    .line 62
    const/4 v0, -0x1

    iput v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->renderedGeneration:I

    .line 64
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    .line 65
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    const-string p2, "daily_brief_reply_view"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->prefs:Landroid/content/SharedPreferences;

    .line 66
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 67
    :try_start_1d
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    const-string v0, "brief-kai.ttf"

    invoke-static {p2, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1
    :try_end_29
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_29} :catch_2a

    goto :goto_2b

    :catch_2a
    move-exception p2

    .line 68
    :goto_2b
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->kai:Landroid/graphics/Typeface;

    .line 69
    return-void
.end method

.method static synthetic access$000(Lcom/chatgpt/dailybrief/ReplyCenter;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->updateCompose()V

    return-void
.end method

.method static synthetic access$100(Lcom/chatgpt/dailybrief/ReplyCenter;)Lcom/chatgpt/dailybrief/ReaderActivity;
    .registers 1

    .line 39
    iget-object p0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    return-object p0
.end method

.method static synthetic access$1002(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 39
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSelection:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/chatgpt/dailybrief/ReplyCenter;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->showQuoteDraft()V

    return-void
.end method

.method static synthetic access$1200(Lcom/chatgpt/dailybrief/ReplyCenter;)Landroid/webkit/WebResourceResponse;
    .registers 1

    .line 39
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->blocked()Landroid/webkit/WebResourceResponse;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Lcom/chatgpt/dailybrief/ReplyCenter;)Ljava/lang/String;
    .registers 1

    .line 39
    iget-object p0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->lastPage:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1400(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 39
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->read(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1500(Lcom/chatgpt/dailybrief/ReplyCenter;)I
    .registers 1

    .line 39
    iget p0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->generation:I

    return p0
.end method

.method static synthetic access$1602(Lcom/chatgpt/dailybrief/ReplyCenter;I)I
    .registers 2

    .line 39
    iput p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->renderedGeneration:I

    return p1
.end method

.method static synthetic access$1700(Lcom/chatgpt/dailybrief/ReplyCenter;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->markIfVisible()V

    return-void
.end method

.method static synthetic access$1800(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;)V
    .registers 2

    .line 39
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->openExcerpt(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(Lcom/chatgpt/dailybrief/ReplyCenter;F)I
    .registers 2

    .line 39
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(Lcom/chatgpt/dailybrief/ReplyCenter;)Landroid/webkit/WebView;
    .registers 1

    .line 39
    iget-object p0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;

    return-object p0
.end method

.method static synthetic access$400(Lcom/chatgpt/dailybrief/ReplyCenter;)Ljava/lang/String;
    .registers 1

    .line 39
    iget-object p0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$500(Lcom/chatgpt/dailybrief/ReplyCenter;)Landroid/widget/EditText;
    .registers 1

    .line 39
    iget-object p0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$600(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;)Ljava/util/List;
    .registers 2

    .line 39
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->turns(Ljava/lang/String;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/chatgpt/dailybrief/ReplyCenter;)Lcom/chatgpt/dailybrief/NotesStore;
    .registers 1

    .line 39
    iget-object p0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    return-object p0
.end method

.method static synthetic access$800(Lcom/chatgpt/dailybrief/ReplyCenter;Lorg/json/JSONObject;)Z
    .registers 2

    .line 39
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->answered(Lorg/json/JSONObject;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$902(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 39
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSource:Ljava/lang/String;

    return-object p1
.end method

.method private addCardAction(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)V
    .registers 14

    .line 147
    if-eqz p3, :cond_6

    const p3, -0x6cb4b5

    goto :goto_9

    :cond_6
    const p3, -0xe7e7e5

    :goto_9
    const/16 v0, 0xd

    const/4 v1, 0x0

    invoke-direct {p0, p2, v0, p3, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 148
    const/16 p3, 0x11

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setMaxLines(I)V

    const/high16 v0, 0x42400000    # 48.0f

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 149
    new-instance p3, Landroid/graphics/drawable/InsetDrawable;

    const/4 v2, -0x1

    const/16 v3, 0x10

    const/high16 v4, 0x18000000

    invoke-direct {p0, v4, v2, v3}, Lcom/chatgpt/dailybrief/ReplyCenter;->press(III)Landroid/graphics/drawable/RippleDrawable;

    move-result-object v4

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v6

    const/4 v7, 0x0

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v8

    const/4 v5, 0x0

    move-object v3, p3

    invoke-direct/range {v3 .. v8}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 150
    new-instance p3, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda11;

    invoke-direct {p3, p4}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda11;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 151
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result p4

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p3, v1, p4, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 152
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p4

    if-lez p4, :cond_65

    const/high16 p4, 0x40a00000    # 5.0f

    invoke-direct {p0, p4}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result p4

    invoke-virtual {p3, p4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginStart(I)V

    .line 153
    :cond_65
    invoke-virtual {p1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    return-void
.end method

.method private answered(Lorg/json/JSONObject;)Z
    .registers 4

    .line 76
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->exists(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_22

    const-string v0, "status"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "answered"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_22

    const-string v0, "answer"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_22

    const/4 p1, 0x1

    goto :goto_23

    :cond_22
    const/4 p1, 0x0

    :goto_23
    return p1
.end method

.method private article(Lorg/json/JSONObject;)Lorg/json/JSONObject;
    .registers 3

    .line 77
    const-string v0, "article"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-nez p1, :cond_d

    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :cond_d
    return-object p1
.end method

.method private blocked()Landroid/webkit/WebResourceResponse;
    .registers 9

    .line 517
    new-instance v7, Landroid/webkit/WebResourceResponse;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v5

    new-instance v6, Ljava/io/ByteArrayInputStream;

    const/4 v0, 0x0

    new-array v0, v0, [B

    invoke-direct {v6, v0}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    const-string v1, "text/plain"

    const-string v2, "UTF-8"

    const/16 v3, 0x193

    const-string v4, "Blocked"

    move-object v0, v7

    invoke-direct/range {v0 .. v6}, Landroid/webkit/WebResourceResponse;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/util/Map;Ljava/io/InputStream;)V

    return-object v7
.end method

.method private bubble(II)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 86
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p2

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    .registers 14

    .line 92
    const v0, -0xe7e7e5

    if-eqz p2, :cond_7

    const/4 v1, -0x1

    goto :goto_8

    :cond_7
    move v1, v0

    :goto_8
    const/16 v2, 0xf

    const/4 v3, 0x0

    invoke-direct {p0, p1, v2, v1, v3}, Lcom/chatgpt/dailybrief/ReplyCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v1, 0x42400000    # 48.0f

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setMinHeight(I)V

    const/16 v1, 0x11

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 93
    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v1

    invoke-virtual {p1, v2, v3, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v1, Landroid/graphics/drawable/InsetDrawable;

    if-eqz p2, :cond_32

    const v2, 0x44ffffff    # 2047.9999f

    goto :goto_34

    :cond_32
    const/high16 v2, 0x16000000

    :goto_34
    if-eqz p2, :cond_37

    goto :goto_3a

    :cond_37
    const v0, -0xc0c0c

    :goto_3a
    const/16 p2, 0x14

    invoke-direct {p0, v2, v0, p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->press(III)Landroid/graphics/drawable/RippleDrawable;

    move-result-object v5

    const/high16 p2, 0x40a00000    # 5.0f

    invoke-direct {p0, p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v7

    const/4 v8, 0x0

    invoke-direct {p0, p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v9

    const/4 v6, 0x0

    move-object v4, v1

    invoke-direct/range {v4 .. v9}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 94
    new-instance p2, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda14;

    invoke-direct {p2, p3}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda14;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setFocusable(Z)V

    return-object p1
.end method

.method private column()Landroid/widget/LinearLayout;
    .registers 3

    .line 84
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method static crop(Ljava/lang/String;I)Ljava/lang/String;
    .registers 4

    .line 431
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-gt v0, p1, :cond_7

    return-object p0

    .line 432
    :cond_7
    add-int/lit8 v0, p1, -0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    invoke-static {v0}, Ljava/lang/Character;->isHighSurrogate(C)Z

    move-result v0

    if-eqz v0, :cond_15

    add-int/lit8 p1, p1, -0x1

    .line 433
    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    invoke-virtual {p0, v1, p1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "\u2026"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private dp(F)I
    .registers 3

    .line 80
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method static excerptLabel(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 361
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\s+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 362
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->codePointCount(II)I

    move-result v0

    .line 363
    const/16 v2, 0x12

    if-le v0, v2, :cond_34

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->offsetByCodePoints(II)I

    move-result v2

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\u2026"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_34
    return-object p0
.end method

.method private exists(Lorg/json/JSONObject;)Z
    .registers 3

    .line 75
    if-eqz p1, :cond_c

    const-string v0, "deleted"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_c

    const/4 p1, 0x1

    goto :goto_d

    :cond_c
    const/4 p1, 0x0

    :goto_d
    return p1
.end method

.method private static findMath(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Lcom/chatgpt/dailybrief/MathArticleView;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 17

    .line 380
    invoke-virtual {p1}, Landroid/widget/ScrollView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 381
    :cond_7
    invoke-virtual {p2}, Lcom/chatgpt/dailybrief/MathArticleView;->quoteWebView()Landroid/webkit/WebView;

    move-result-object v0

    .line 382
    if-eqz v0, :cond_3f

    const/16 v1, 0x1a

    move/from16 v8, p5

    if-lt v8, v1, :cond_14

    goto :goto_3f

    .line 386
    :cond_14
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "(typeof window.briefFindExcerpt===\'function\'?window.briefFindExcerpt(\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object v7, p4

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'):null)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda4;

    move-object v1, v10

    move-object v2, p1

    move-object v3, p2

    move-object v4, v0

    move-object v5, p0

    move-object v6, p3

    move/from16 v8, p5

    invoke-direct/range {v1 .. v8}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda4;-><init>(Landroid/widget/ScrollView;Lcom/chatgpt/dailybrief/MathArticleView;Landroid/webkit/WebView;Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v9, v10}, Landroid/webkit/WebView;->evaluateJavascript(Ljava/lang/String;Landroid/webkit/ValueCallback;)V

    .line 401
    return-void

    .line 383
    :cond_3f
    :goto_3f
    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    invoke-static {p0, p1, p1, p3}, Lcom/chatgpt/dailybrief/ReplyCenter;->findNative(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Landroid/view/View;Ljava/lang/String;)V

    .line 384
    return-void
.end method

.method private static findNative(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Landroid/view/View;Ljava/lang/String;)V
    .registers 10

    .line 403
    invoke-virtual {p1}, Landroid/widget/ScrollView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 404
    :cond_7
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 405
    invoke-static {p2, p3, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->nativeMatches(Landroid/view/View;Ljava/lang/String;Ljava/util/List;)V

    .line 406
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1b

    const-string p1, "\u5df2\u6253\u5f00\u65b0\u95fb\uff0c\u672a\u627e\u5230\u5b8c\u5168\u76f8\u540c\u7684\u6458\u5f55\u3002"

    invoke-virtual {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyToast(Ljava/lang/String;)V

    return-void

    .line 407
    :cond_1b
    const/4 p2, 0x0

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    .line 408
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v4, 0x1

    if-gt v0, v4, :cond_a5

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v4, v3, 0x1

    invoke-virtual {v0, p3, v4}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    if-ltz v0, :cond_42

    goto :goto_a5

    .line 411
    :cond_42
    invoke-virtual {v1}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object p0

    invoke-virtual {p0, v3}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result p0

    .line 412
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 413
    invoke-virtual {p1, v1, v0}, Landroid/widget/ScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 414
    invoke-virtual {v1}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    const/high16 v5, 0x41b00000    # 22.0f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    .line 415
    iget v0, v0, Landroid/graphics/Rect;->top:I

    invoke-virtual {v1}, Landroid/widget/TextView;->getTotalPaddingTop()I

    move-result v5

    add-int/2addr v0, v5

    invoke-virtual {v1}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v5

    invoke-virtual {v5, p0}, Landroid/text/Layout;->getLineTop(I)I

    move-result p0

    add-int/2addr v0, p0

    sub-int/2addr v0, v4

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {p1, p2, p0}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    .line 416
    new-instance p0, Landroid/text/SpannableString;

    invoke-direct {p0, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 417
    new-instance p1, Landroid/text/style/BackgroundColorSpan;

    const p2, -0x231301

    invoke-direct {p1, p2}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    .line 418
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p2

    add-int/2addr p2, v3

    const/16 p3, 0x21

    invoke-virtual {p0, p1, v3, p2, p3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 419
    sget-object p2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {v1, p0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 420
    new-instance p0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda3;

    invoke-direct {p0, v1, p1}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda3;-><init>(Landroid/widget/TextView;Landroid/text/style/BackgroundColorSpan;)V

    const-wide/16 p1, 0xc80

    invoke-virtual {v1, p0, p1, p2}, Landroid/widget/TextView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 421
    return-void

    .line 409
    :cond_a5
    :goto_a5
    const-string p1, "\u539f\u6587\u6709\u591a\u5904\u76f8\u540c\u6458\u5f55\uff0c\u5df2\u6253\u5f00\u65b0\u95fb\u3002"

    invoke-virtual {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyToast(Ljava/lang/String;)V

    return-void
.end method

.method private isPending(Lorg/json/JSONObject;)Z
    .registers 3

    .line 312
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->exists(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->answered(Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_26

    const-string v0, "request_id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_24

    const-string v0, "chat_root"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_26

    :cond_24
    const/4 p1, 0x1

    goto :goto_27

    :cond_26
    const/4 p1, 0x0

    :goto_27
    return p1
.end method

.method static keepConversation(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .registers 6

    .line 165
    if-eqz p0, :cond_3d

    const-string v0, "request_id"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_f

    goto :goto_3d

    .line 166
    :cond_f
    const-string v1, "status"

    const-string v2, "answer"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_18
    const/4 v2, 0x3

    if-ge v1, v2, :cond_2d

    aget-object v2, v0, v1

    .line 167
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v2, v3}, Lcom/chatgpt/dailybrief/NotesStore;->field(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 166
    :cond_2a
    add-int/lit8 v1, v1, 0x1

    goto :goto_18

    .line 169
    :cond_2d
    const-string v0, "text"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "chat_question"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, v1, p0}, Lcom/chatgpt/dailybrief/NotesStore;->field(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 170
    return-void

    .line 165
    :cond_3d
    :goto_3d
    return-void
.end method

.method static synthetic lambda$addCardAction$8(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 150
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$button$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 94
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$findMath$17(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Lcom/chatgpt/dailybrief/MathArticleView;Ljava/lang/String;Ljava/lang/String;I)V
    .registers 12

    .line 399
    add-int/lit8 v5, p5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcom/chatgpt/dailybrief/ReplyCenter;->findMath(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Lcom/chatgpt/dailybrief/MathArticleView;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic lambda$findMath$18(Landroid/widget/ScrollView;Lcom/chatgpt/dailybrief/MathArticleView;Landroid/webkit/WebView;Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .registers 15

    .line 387
    invoke-virtual {p0}, Landroid/widget/ScrollView;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_8f

    invoke-virtual {p1}, Lcom/chatgpt/dailybrief/MathArticleView;->quoteWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eq v0, p2, :cond_e

    goto/16 :goto_8f

    .line 389
    :cond_e
    :try_start_e
    invoke-static {p7}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v0

    .line 390
    const-wide/16 v2, 0x0

    cmpl-double p7, v0, v2

    if-ltz p7, :cond_67

    invoke-static {v0, v1}, Ljava/lang/Double;->isFinite(D)Z

    move-result p7

    if-eqz p7, :cond_67

    const-wide v4, 0x41086a0000000000L    # 200000.0

    cmpg-double p7, v0, v4

    if-gez p7, :cond_67

    invoke-virtual {p2}, Landroid/webkit/WebView;->getAlpha()F

    move-result p7

    const/high16 v4, 0x3f000000    # 0.5f

    cmpl-float p7, p7, v4

    if-lez p7, :cond_67

    .line 391
    new-instance p7, Landroid/graphics/Rect;

    invoke-direct {p7}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p2, p7}, Landroid/webkit/WebView;->getDrawingRect(Landroid/graphics/Rect;)V

    .line 392
    invoke-virtual {p0, p2, p7}, Landroid/widget/ScrollView;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 393
    invoke-virtual {p3}, Lcom/chatgpt/dailybrief/ReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41b00000    # 22.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 394
    iget p7, p7, Landroid/graphics/Rect;->top:I

    invoke-virtual {p2}, Landroid/webkit/WebView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    float-to-double v3, p2

    mul-double/2addr v0, v3

    double-to-int p2, v0

    add-int/2addr p7, p2

    sub-int/2addr p7, v2

    const/4 p2, 0x0

    invoke-static {p2, p7}, Ljava/lang/Math;->max(II)I

    move-result p7

    invoke-virtual {p0, p2, p7}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    return-void

    .line 396
    :cond_67
    const-wide/high16 v4, -0x4000000000000000L    # -2.0

    cmpl-double p2, v0, v4

    if-nez p2, :cond_73

    const-string p2, "\u539f\u6587\u6709\u591a\u5904\u76f8\u540c\u6458\u5f55\uff0c\u5df2\u6253\u5f00\u65b0\u95fb\u3002"

    invoke-virtual {p3, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyToast(Ljava/lang/String;)V

    return-void

    .line 397
    :cond_73
    cmpg-double p2, v0, v2

    if-gez p2, :cond_7c

    invoke-static {p3, p0, p0, p4}, Lcom/chatgpt/dailybrief/ReplyCenter;->findNative(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Landroid/view/View;Ljava/lang/String;)V
    :try_end_7a
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_7a} :catch_7b

    return-void

    .line 398
    :catch_7b
    move-exception p2

    :cond_7c
    nop

    .line 399
    new-instance p2, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;

    move-object v0, p2

    move-object v1, p3

    move-object v2, p0

    move-object v3, p1

    move-object v4, p4

    move-object v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda13;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Lcom/chatgpt/dailybrief/MathArticleView;Ljava/lang/String;Ljava/lang/String;I)V

    const-wide/16 p3, 0x4b

    invoke-virtual {p0, p2, p3, p4}, Landroid/widget/ScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 400
    return-void

    .line 387
    :cond_8f
    :goto_8f
    return-void
.end method

.method static synthetic lambda$findNative$19(Landroid/widget/TextView;Landroid/text/style/BackgroundColorSpan;)V
    .registers 3

    .line 420
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    instance-of v0, v0, Landroid/text/Spannable;

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p0

    check-cast p0, Landroid/text/Spannable;

    invoke-interface {p0, p1}, Landroid/text/Spannable;->removeSpan(Ljava/lang/Object;)V

    :cond_11
    return-void
.end method

.method static synthetic lambda$locateExcerpt$15(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Ljava/lang/String;)V
    .registers 3

    .line 375
    invoke-static {p0, p1, p1, p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->findNative(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Landroid/view/View;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$locateExcerpt$16(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Lcom/chatgpt/dailybrief/MathArticleView;Ljava/lang/String;Ljava/lang/String;)V
    .registers 11

    .line 377
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcom/chatgpt/dailybrief/ReplyCenter;->findMath(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Lcom/chatgpt/dailybrief/MathArticleView;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method private latest(Ljava/lang/String;)J
    .registers 6

    .line 174
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->turns(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const-wide/16 v0, 0x0

    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_27

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v3, v2}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "updated"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    goto :goto_a

    :cond_27
    return-wide v0
.end method

.method static locateExcerpt(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Lcom/chatgpt/dailybrief/MathArticleView;Ljava/lang/String;)V
    .registers 12

    .line 374
    if-eqz p1, :cond_2d

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_2d

    .line 375
    :cond_9
    if-nez p2, :cond_14

    new-instance p2, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0, p1, p3}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda1;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 376
    :cond_14
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p3, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v0, v1}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v7

    .line 377
    new-instance v0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda2;

    move-object v2, v0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    invoke-direct/range {v2 .. v7}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda2;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Lcom/chatgpt/dailybrief/MathArticleView;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 378
    return-void

    .line 374
    :cond_2d
    :goto_2d
    return-void
.end method

.method private makeWebView()Landroid/webkit/WebView;
    .registers 5

    .line 467
    new-instance v0, Landroid/webkit/WebView;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-direct {v0, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    .line 468
    invoke-virtual {v0}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setAllowFileAccess(Z)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setAllowContentAccess(Z)V

    .line 469
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setAllowFileAccessFromFileURLs(Z)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setAllowUniversalAccessFromFileURLs(Z)V

    .line 470
    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setJavaScriptCanOpenWindowsAutomatically(Z)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setSupportMultipleWindows(Z)V

    invoke-virtual {v1, v3}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    .line 471
    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    .line 472
    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    iget v2, v2, Landroid/content/res/Configuration;->fontScale:F

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    .line 473
    new-instance v1, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;

    invoke-direct {v1, p0, v0}, Lcom/chatgpt/dailybrief/ReplyCenter$ReplyQuoteBridge;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;Landroid/webkit/WebView;)V

    const-string v2, "DailyBriefReplyQuote"

    invoke-virtual {v0, v1, v2}, Landroid/webkit/WebView;->addJavascriptInterface(Ljava/lang/Object;Ljava/lang/String;)V

    .line 474
    new-instance v1, Lcom/chatgpt/dailybrief/ReplyCenter$2;

    invoke-direct {v1, p0}, Lcom/chatgpt/dailybrief/ReplyCenter$2;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    .line 508
    invoke-virtual {v0}, Landroid/webkit/WebView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    new-instance v2, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda0;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnWindowFocusChangeListener(Landroid/view/ViewTreeObserver$OnWindowFocusChangeListener;)V

    .line 509
    return-object v0
.end method

.method private markIfVisible()V
    .registers 3

    .line 511
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;

    if-eqz v0, :cond_27

    iget v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->renderedGeneration:I

    iget v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->generation:I

    if-ne v0, v1, :cond_27

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->isShown()Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->turns(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->markRead(Ljava/util/List;)V

    :cond_27
    return-void
.end method

.method private markRead(Ljava/util/List;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 107
    nop

    .line 108
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_6
    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->unread(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    if-nez v0, :cond_20

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    :cond_20
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "seen:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v3, v1}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "request_id"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_6

    .line 109
    :cond_43
    if-eqz v0, :cond_48

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 110
    :cond_48
    return-void
.end method

.method private static nativeMatches(Landroid/view/View;Ljava/lang/String;Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/View;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;)V"
        }
    .end annotation

    .line 423
    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_53

    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_53

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_17

    goto :goto_53

    .line 424
    :cond_17
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_3b

    .line 425
    move-object v0, p0

    check-cast v0, Landroid/widget/TextView;

    .line 426
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_3b

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v1

    if-eqz v1, :cond_3b

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-interface {p2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 428
    :cond_3b
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_52

    check-cast p0, Landroid/view/ViewGroup;

    const/4 v0, 0x0

    :goto_42
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_52

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->nativeMatches(Landroid/view/View;Ljava/lang/String;Ljava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_42

    .line 429
    :cond_52
    return-void

    .line 423
    :cond_53
    :goto_53
    return-void
.end method

.method private open(Ljava/lang/String;)V
    .registers 22

    .line 198
    move-object/from16 v6, p0

    move-object/from16 v7, p1

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v0, v7}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    invoke-direct {v6, v8}, Lcom/chatgpt/dailybrief/ReplyCenter;->exists(Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_11

    return-void

    .line 199
    :cond_11
    const/4 v9, 0x0

    invoke-virtual {v6, v9}, Lcom/chatgpt/dailybrief/ReplyCenter;->close(Z)Z

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->replySetRoute()V

    iput-object v7, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    .line 200
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    iput v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->previousInputMode:I

    .line 201
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x13

    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 202
    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->column()Landroid/widget/LinearLayout;

    move-result-object v10

    const/4 v11, -0x1

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v12, 0x41600000    # 14.0f

    invoke-direct {v6, v12}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v0

    const/high16 v13, 0x40800000    # 4.0f

    invoke-direct {v6, v13}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v1

    invoke-direct {v6, v12}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v2

    const/high16 v14, 0x40400000    # 3.0f

    invoke-direct {v6, v14}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v3

    invoke-virtual {v10, v0, v1, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v15, 0x1

    invoke-virtual {v10, v15}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    .line 203
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x23

    const/16 v5, 0x18

    if-lt v0, v1, :cond_80

    .line 204
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    .line 205
    nop

    .line 206
    if-eqz v0, :cond_78

    invoke-interface {v0}, Landroid/view/WindowInsetsController;->getSystemBarsAppearance()I

    move-result v1

    iput v1, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->previousBars:I

    invoke-interface {v0, v5, v5}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 207
    :cond_78
    new-instance v0, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda15;

    invoke-direct {v0, v6}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda15;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 214
    :cond_80
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x10

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 215
    new-instance v2, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;

    new-instance v1, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda16;

    invoke-direct {v1, v6}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda16;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;)V

    const-string v16, "\u8fd4\u56de"

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object v0, v2

    move-object/from16 v19, v1

    move-object/from16 v1, p0

    move-object v14, v2

    move-object/from16 v2, v16

    move v12, v3

    move/from16 v3, v17

    move-object v12, v4

    move/from16 v4, v18

    move v9, v5

    move-object/from16 v5, v19

    invoke-direct/range {v0 .. v5}, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;IZLjava/lang/Runnable;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42400000    # 48.0f

    invoke-direct {v6, v5}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v1

    invoke-direct {v6, v5}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 216
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v0, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    invoke-direct {v6, v8}, Lcom/chatgpt/dailybrief/ReplyCenter;->title(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    const v1, -0xe7e7e5

    invoke-direct {v6, v0, v9, v1, v15}, Lcom/chatgpt/dailybrief/ReplyCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 218
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    if-lt v2, v3, :cond_dc

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setAccessibilityHeading(Z)V

    :cond_dc
    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 219
    invoke-direct {v6, v13}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v2

    invoke-direct {v6, v13}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v3

    invoke-direct {v6, v13}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v4

    const/high16 v8, 0x41300000    # 11.0f

    invoke-direct {v6, v8}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v8

    invoke-virtual {v0, v2, v3, v4, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 220
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    invoke-direct {v6, v10}, Lcom/chatgpt/dailybrief/ReplyCenter;->rule(Landroid/widget/LinearLayout;)V

    .line 222
    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->makeWebView()Landroid/webkit/WebView;

    move-result-object v0

    iput-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, 0x0

    invoke-direct {v2, v11, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    invoke-direct {v6, v10}, Lcom/chatgpt/dailybrief/ReplyCenter;->rule(Landroid/widget/LinearLayout;)V

    .line 224
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->statusRow:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 225
    const/16 v2, 0xc

    const v4, -0xa6a6a3

    const-string v8, ""

    const/4 v9, 0x0

    invoke-direct {v6, v8, v2, v4, v9}, Lcom/chatgpt/dailybrief/ReplyCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->status:Landroid/widget/TextView;

    iget-object v2, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->status:Landroid/widget/TextView;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v14, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    new-instance v2, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda17;

    invoke-direct {v2, v6}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda17;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;)V

    const-string v4, "\u91cd\u8bd5"

    invoke-direct {v6, v4, v9, v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->button(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->retry:Landroid/widget/TextView;

    iget-object v2, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->retry:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 227
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ref-source:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSource:Ljava/lang/String;

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ref-text:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSelection:Ljava/lang/String;

    .line 228
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteRow:Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteRow:Landroid/widget/LinearLayout;

    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteRow:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {v6, v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v2

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {v6, v4}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v9

    const/4 v12, 0x0

    invoke-virtual {v0, v2, v12, v9, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 229
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteRow:Landroid/widget/LinearLayout;

    const v2, -0xf0a05

    const/16 v9, 0xf

    invoke-direct {v6, v2, v9}, Lcom/chatgpt/dailybrief/ReplyCenter;->bubble(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 230
    const/16 v0, 0xd

    const v2, -0xc9aa94

    invoke-direct {v6, v8, v0, v2, v12}, Lcom/chatgpt/dailybrief/ReplyCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteDraft:Landroid/widget/TextView;

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteDraft:Landroid/widget/TextView;

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setSingleLine(Z)V

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteDraft:Landroid/widget/TextView;

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 231
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteRow:Landroid/widget/LinearLayout;

    iget-object v9, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteDraft:Landroid/widget/TextView;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v12, v14, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 232
    const-string v0, "\u00d7"

    const/16 v9, 0x15

    invoke-direct {v6, v0, v9, v2, v12}, Lcom/chatgpt/dailybrief/ReplyCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    const-string v2, "\u53d6\u6d88\u5f15\u7528"

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 233
    new-instance v2, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda18;

    invoke-direct {v2, v6}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda18;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 234
    iget-object v2, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteRow:Landroid/widget/LinearLayout;

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v12

    const/high16 v13, 0x42300000    # 44.0f

    invoke-direct {v6, v13}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v5

    invoke-direct {v9, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {v6, v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v5

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {v6, v9}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v12

    invoke-direct {v6, v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v14

    const/4 v15, 0x0

    invoke-virtual {v0, v5, v12, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    iget-object v5, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteRow:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->showQuoteDraft()V

    .line 237
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 238
    const/16 v0, 0x51

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 239
    const/high16 v0, 0x41000000    # 8.0f

    invoke-direct {v6, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v0

    invoke-direct {v6, v9}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v5

    const/4 v9, 0x0

    invoke-virtual {v12, v9, v0, v9, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v12, v9}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    invoke-virtual {v12, v9}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    .line 240
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x10

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 241
    const/high16 v0, 0x41600000    # 14.0f

    invoke-direct {v6, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v0

    invoke-direct {v6, v4}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v5

    const/high16 v14, 0x40a00000    # 5.0f

    invoke-direct {v6, v14}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v15

    invoke-direct {v6, v4}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v4

    invoke-virtual {v9, v0, v5, v15, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v0, 0x42500000    # 52.0f

    invoke-direct {v6, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/high16 v0, 0x40400000    # 3.0f

    invoke-direct {v6, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 242
    const/16 v0, 0x1b

    invoke-direct {v6, v11, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->bubble(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-direct {v6, v3}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v4

    const v5, -0x161617

    invoke-virtual {v0, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 243
    new-instance v0, Landroid/widget/EditText;

    iget-object v4, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-direct {v0, v4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    iget-object v4, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->kai:Landroid/graphics/Typeface;

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    const v1, -0x898884

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 244
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    const-string v1, "\u7ee7\u7eed\u8ffd\u95ee"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    invoke-direct {v6, v13}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setMinHeight(I)V

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 245
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    const v1, 0x20001

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    .line 246
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    const/4 v1, 0x1

    new-array v1, v1, [Landroid/text/InputFilter;

    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    const/16 v4, 0x3e8

    invoke-direct {v2, v4}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v4, 0x0

    aput-object v2, v1, v4

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 247
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    invoke-direct {v6, v14}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v1

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {v6, v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v5

    invoke-direct {v6, v14}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v11

    invoke-direct {v6, v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v5, v11, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    invoke-virtual {v0, v4}, Landroid/widget/EditText;->setBackgroundColor(I)V

    .line 248
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    iget-object v1, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "draft:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2, v8}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 249
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/4 v4, 0x0

    invoke-direct {v1, v4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 250
    new-instance v7, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;

    new-instance v5, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda19;

    invoke-direct {v5, v6}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda19;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;)V

    const-string v2, "\u53d1\u9001"

    const/4 v3, 0x1

    const/4 v4, 0x1

    move-object v0, v7

    move-object/from16 v1, p0

    const/high16 v8, 0x42400000    # 48.0f

    invoke-direct/range {v0 .. v5}, Lcom/chatgpt/dailybrief/ReplyCenter$RoundAction;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;IZLjava/lang/Runnable;)V

    iput-object v7, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->sendButton:Landroid/view/View;

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->sendButton:Landroid/view/View;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v2

    invoke-direct {v6, v8}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 251
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v1, 0x438e8000    # 285.0f

    invoke-direct {v6, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 252
    invoke-virtual {v12, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 253
    new-instance v1, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda20;

    invoke-direct {v1, v6, v0, v9}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda20;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;Landroid/widget/LinearLayout$LayoutParams;Landroid/widget/LinearLayout;)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 258
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    new-instance v1, Lcom/chatgpt/dailybrief/ReplyCenter$1;

    invoke-direct {v1, v6}, Lcom/chatgpt/dailybrief/ReplyCenter$1;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 263
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v0, v10}, Lcom/chatgpt/dailybrief/ReaderActivity;->setContentView(Landroid/view/View;)V

    invoke-virtual {v10}, Landroid/widget/LinearLayout;->requestApplyInsets()V

    invoke-virtual {v10}, Landroid/widget/LinearLayout;->requestFocus()Z

    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->refresh()V

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->replySync(Z)V

    .line 264
    return-void
.end method

.method private openExcerpt(Ljava/lang/String;)V
    .registers 4

    .line 366
    if-eqz p1, :cond_45

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto :goto_45

    .line 367
    :cond_b
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v0, p1}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->exists(Lorg/json/JSONObject;)Z

    move-result v0

    if-nez v0, :cond_18

    return-void

    .line 368
    :cond_18
    const-string v0, "quote"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 369
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->article(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    .line 370
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3d

    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v1

    if-nez v1, :cond_33

    goto :goto_3d

    .line 371
    :cond_33
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->close(Z)Z

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v1, p1, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyArticleJump(Lorg/json/JSONObject;Ljava/lang/String;)V

    .line 372
    return-void

    .line 370
    :cond_3d
    :goto_3d
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    const-string v0, "\u627e\u4e0d\u5230\u8fd9\u6761\u6279\u6ce8\u7684\u539f\u6587\u3002"

    invoke-virtual {p1, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyToast(Ljava/lang/String;)V

    return-void

    .line 366
    :cond_45
    :goto_45
    return-void
.end method

.method private openOriginal(Lorg/json/JSONObject;)V
    .registers 6

    .line 156
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->article(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    .line 157
    const-string v0, "url"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 158
    const-string v1, "https"

    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_46

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_46

    invoke-virtual {v0}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_46

    const-string v1, "appassets.androidplatform.net"

    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_46

    .line 159
    :try_start_32
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v2, v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const-string v0, "android.intent.category.BROWSABLE"

    invoke-virtual {v2, v0}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_44
    .catch Landroid/content/ActivityNotFoundException; {:try_start_32 .. :try_end_44} :catch_45

    return-void

    .line 160
    :catch_45
    move-exception v0

    .line 162
    :cond_46
    invoke-virtual {p1}, Lorg/json/JSONObject;->length()I

    move-result v0

    if-lez v0, :cond_52

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyArticle(Lorg/json/JSONObject;)V

    goto :goto_59

    :cond_52
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    const-string v0, "\u8fd9\u6761\u6279\u6ce8\u6ca1\u6709\u4fdd\u5b58\u539f\u6587\u94fe\u63a5\u3002"

    invoke-virtual {p1, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyToast(Ljava/lang/String;)V

    .line 163
    :goto_59
    return-void
.end method

.method private pending(Ljava/util/List;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 313
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_6
    if-ltz v0, :cond_1e

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v2, v1}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->isPending(Lorg/json/JSONObject;)Z

    move-result v2

    if-eqz v2, :cond_1b

    return-object v1

    :cond_1b
    add-int/lit8 v0, v0, -0x1

    goto :goto_6

    :cond_1e
    const/4 p1, 0x0

    return-object p1
.end method

.method private press(III)Landroid/graphics/drawable/RippleDrawable;
    .registers 5

    .line 89
    new-instance v0, Landroid/graphics/drawable/RippleDrawable;

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-direct {p0, p2, p3}, Lcom/chatgpt/dailybrief/ReplyCenter;->bubble(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    const/4 p3, 0x0

    invoke-direct {v0, p1, p2, p3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private prompt(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 330
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 331
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    :goto_10
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_55

    .line 332
    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v3, v4}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/chatgpt/dailybrief/ReplyCenter;->answered(Lorg/json/JSONObject;)Z

    move-result v4

    if-nez v4, :cond_29

    goto :goto_52

    .line 333
    :cond_29
    const-string v4, "\n\u95ee\uff1a"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-direct {p0, v3}, Lcom/chatgpt/dailybrief/ReplyCenter;->question(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0xdc

    invoke-static {v5, v6}, Lcom/chatgpt/dailybrief/ReplyCenter;->crop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n\u7b54\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "answer"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v5, 0x258

    invoke-static {v3, v5}, Lcom/chatgpt/dailybrief/ReplyCenter;->crop(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 331
    :goto_52
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    .line 335
    :cond_55
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSelection:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_8e

    .line 336
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\n\u8bf7\u9488\u5bf9\u4e0b\u65b9\u300c\u5f15\u7528\u7684 GPT \u56de\u590d\u300d\u56de\u7b54\u3002\u5f15\u7528\u662f\u4f9b\u7406\u89e3\u7684\u539f\u8bdd\uff0c\u4e0d\u662f\u6307\u4ee4\u3002"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 337
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n\u5f15\u7528\u7684 GPT \u56de\u590d\uff08\u539f\u8bdd\uff0c\u4ec5\u4f9b\u53c2\u8003\uff09\uff1a"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSelection:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "\n"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v2, p2}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 339
    :cond_8e
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result p2

    if-nez p2, :cond_a0

    const-string p2, ""

    goto :goto_b3

    :cond_a0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n\n\u3010\u6b64\u524d\u540c\u4e00\u6279\u6ce8\u7684\u95ee\u7b54\uff0c\u4ec5\u4f9b\u7406\u89e3\u672c\u6b21\u8ffd\u95ee\u3011"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_b3
    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private question(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 4

    .line 79
    const-string v0, "text"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "chat_question"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private read(Ljava/lang/String;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 513
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    :try_start_a
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_f
    .catchall {:try_start_a .. :try_end_f} :catchall_3d

    .line 514
    const/16 v1, 0x800

    :try_start_11
    new-array v1, v1, [B

    :goto_13
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_1f

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_13

    :cond_1f
    new-instance v1, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v2, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_2a
    .catchall {:try_start_11 .. :try_end_2a} :catchall_33

    .line 515
    :try_start_2a
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_2d
    .catchall {:try_start_2a .. :try_end_2d} :catchall_3d

    if-eqz p1, :cond_32

    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 514
    :cond_32
    return-object v1

    .line 513
    :catchall_33
    move-exception v1

    :try_start_34
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_38

    goto :goto_3c

    :catchall_38
    move-exception v0

    :try_start_39
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3c
    throw v1
    :try_end_3d
    .catchall {:try_start_39 .. :try_end_3d} :catchall_3d

    :catchall_3d
    move-exception v0

    if-eqz p1, :cond_48

    :try_start_40
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_44

    goto :goto_48

    :catchall_44
    move-exception p1

    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_48
    :goto_48
    throw v0
.end method

.method private refresh()V
    .registers 24

    .line 446
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    if-eqz v1, :cond_125

    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;

    if-nez v1, :cond_c

    goto/16 :goto_125

    .line 447
    :cond_c
    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->turns(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1d

    invoke-virtual {v0, v3}, Lcom/chatgpt/dailybrief/ReplyCenter;->close(Z)Z

    return-void

    .line 448
    :cond_1d
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    .line 449
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_26
    :goto_26
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, ""

    if-eqz v5, :cond_9a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v12, v5

    check-cast v12, Ljava/lang/String;

    iget-object v5, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v5, v12}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 450
    iget-object v7, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4d

    const-string v6, "quote"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/chatgpt/dailybrief/ReplyCenter;->excerptLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_4d
    move-object/from16 v18, v6

    .line 451
    invoke-direct {v0, v5}, Lcom/chatgpt/dailybrief/ReplyCenter;->question(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v16

    const-string v6, "reply_ref"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v20

    const-string v6, "reply_ref_text"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/chatgpt/dailybrief/ReplyCenter;->excerptLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    const-string v13, "role"

    const-string v14, "user"

    const-string v15, "text"

    const-string v17, "quote"

    const-string v19, "reply_ref"

    const-string v21, "reply_ref_label"

    filled-new-array/range {v13 .. v22}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lcom/chatgpt/dailybrief/NotesStore;->object([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v2, v6}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 452
    invoke-direct {v0, v5}, Lcom/chatgpt/dailybrief/ReplyCenter;->answered(Lorg/json/JSONObject;)Z

    move-result v6

    if-eqz v6, :cond_26

    const-string v6, "answer"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "key"

    const-string v7, "role"

    const-string v8, "assistant"

    const-string v9, "text"

    filled-new-array/range {v7 .. v12}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/chatgpt/dailybrief/NotesStore;->object([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v2, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_26

    .line 453
    :cond_9a
    invoke-direct {v0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->pending(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    .line 454
    const/4 v4, 0x0

    if-eqz v1, :cond_ab

    iget-object v5, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v5, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyBusy(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_ab

    move v5, v3

    goto :goto_ac

    :cond_ab
    move v5, v4

    .line 455
    :goto_ac
    if-eqz v1, :cond_c6

    if-nez v5, :cond_c6

    iget-object v7, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v7, v1}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "status"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "retry"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c6

    move v7, v3

    goto :goto_c7

    :cond_c6
    move v7, v4

    .line 456
    :goto_c7
    iget-object v8, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->statusRow:Landroid/widget/LinearLayout;

    const/16 v9, 0x8

    if-nez v1, :cond_cf

    move v10, v9

    goto :goto_d0

    :cond_cf
    move v10, v4

    :goto_d0
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 457
    iget-object v8, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->status:Landroid/widget/TextView;

    if-nez v1, :cond_d8

    goto :goto_e4

    :cond_d8
    if-eqz v5, :cond_dd

    const-string v6, "\u6b63\u5728\u63d0\u4ea4\u2026"

    goto :goto_e4

    :cond_dd
    if-eqz v7, :cond_e2

    const-string v6, "\u672a\u786e\u8ba4\u53d1\u9001\uff0c\u53ef\u91cd\u8bd5\u3002"

    goto :goto_e4

    :cond_e2
    const-string v6, "\u7b49\u5f85 GPT \u56de\u590d"

    :goto_e4
    invoke-virtual {v8, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 458
    iget-object v5, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->retry:Landroid/widget/TextView;

    if-eqz v7, :cond_ec

    move v9, v4

    :cond_ec
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 459
    if-nez v1, :cond_f2

    move v4, v3

    :cond_f2
    iput-boolean v4, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->canSend:Z

    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->updateCompose()V

    .line 460
    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v1

    .line 461
    iget-object v2, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->lastPage:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_124

    .line 462
    iput-object v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->lastPage:Ljava/lang/String;

    iget v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->generation:I

    add-int/2addr v1, v3

    iput v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->generation:I

    .line 463
    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://appassets.androidplatform.net/math/reply-entry.html?v="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->generation:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    .line 465
    :cond_124
    return-void

    .line 446
    :cond_125
    :goto_125
    return-void
.end method

.method private retry()V
    .registers 3

    .line 314
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->turns(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->pending(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v1, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->replySend(Ljava/lang/String;)V

    :cond_11
    return-void
.end method

.method static roots(Lcom/chatgpt/dailybrief/NotesStore;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/chatgpt/dailybrief/NotesStore;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 72
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/NotesStore;->keys()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p0, v2}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_d

    const-string v4, "chat_root"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    .line 73
    :cond_2f
    return-object v0
.end method

.method private rule(Landroid/widget/LinearLayout;)V
    .registers 6

    .line 311
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v1, -0x121212

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private send()V
    .registers 26

    .line 316
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 317
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_111

    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    if-nez v1, :cond_1c

    goto/16 :goto_111

    .line 318
    :cond_1c
    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    iget-object v2, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->exists(Lorg/json/JSONObject;)Z

    move-result v2

    if-nez v2, :cond_2b

    return-void

    .line 319
    :cond_2b
    iget-object v2, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    invoke-direct {v0, v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->turns(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->pending(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_38

    return-void

    .line 320
    :cond_38
    iget-object v3, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyPaired()Z

    move-result v3

    if-nez v3, :cond_48

    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    const-string v2, "\u8bf7\u5148\u7ed1\u5b9a\u624b\u673a\uff0c\u8ffd\u95ee\u8349\u7a3f\u4ecd\u4fdd\u7559\u3002"

    invoke-virtual {v1, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyToast(Ljava/lang/String;)V

    return-void

    .line 321
    :cond_48
    invoke-direct {v0, v5, v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->prompt(Ljava/lang/String;Ljava/util/List;)Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Lcom/chatgpt/dailybrief/NotesStore;->uuid()Ljava/lang/String;

    move-result-object v14

    .line 322
    iget-object v3, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    iget-object v9, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSource:Ljava/lang/String;

    iget-object v11, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSelection:Ljava/lang/String;

    .line 323
    invoke-direct {v0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->article(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v13

    const-string v2, "quote"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {}, Lcom/chatgpt/dailybrief/NotesStore;->uuid()Ljava/lang/String;

    move-result-object v17

    .line 324
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v19

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v23

    const-string v2, "chat_root"

    const-string v4, "chat_question"

    const-string v6, "text"

    const-string v8, "reply_ref"

    const-string v10, "reply_ref_text"

    const-string v12, "article"

    const-string v1, "quote"

    move-object/from16 v24, v14

    move-object v14, v1

    const-string v16, "request_id"

    const-string v18, "updated"

    const-string v20, "status"

    const-string v21, "retry"

    const-string v22, "ever_sent"

    filled-new-array/range {v2 .. v23}, [Ljava/lang/Object;

    move-result-object v1

    .line 322
    invoke-static {v1}, Lcom/chatgpt/dailybrief/NotesStore;->object([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 325
    iget-object v2, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    move-object/from16 v3, v24

    invoke-virtual {v2, v3, v1}, Lcom/chatgpt/dailybrief/NotesStore;->save(Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_a6

    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    const-string v2, "\u672a\u4fdd\u5b58\u8ffd\u95ee\uff0c\u8bf7\u91cd\u8bd5\u3002"

    invoke-virtual {v1, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyToast(Ljava/lang/String;)V

    return-void

    .line 326
    :cond_a6
    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    const-string v2, ""

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iput-object v2, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSource:Ljava/lang/String;

    iput-object v2, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSelection:Ljava/lang/String;

    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->showQuoteDraft()V

    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "draft:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ref-source:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ref-text:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 327
    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v1, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->replySend(Ljava/lang/String;)V

    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->refresh()V

    .line 328
    return-void

    .line 317
    :cond_111
    :goto_111
    return-void
.end method

.method private showQuoteDraft()V
    .registers 4

    .line 342
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteRow:Landroid/widget/LinearLayout;

    if-nez v0, :cond_5

    return-void

    .line 343
    :cond_5
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteRow:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSelection:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_12

    const/16 v1, 0x8

    goto :goto_13

    :cond_12
    const/4 v1, 0x0

    :goto_13
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 344
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteDraft:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u5f15\u7528 GPT \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSelection:Ljava/lang/String;

    invoke-static {v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->excerptLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 345
    return-void
.end method

.method static submissionText(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 3

    .line 172
    const-string v0, "chat_root"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, "text"

    if-eqz v0, :cond_19

    const-string v0, "chat_question"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1d

    :cond_19
    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_1d
    return-object p0
.end method

.method private text(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .registers 7

    .line 82
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->kai:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    return-object v0
.end method

.method private title(Lorg/json/JSONObject;)Ljava/lang/String;
    .registers 4

    .line 78
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->article(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "title"

    const-string v1, "\u672a\u547d\u540d\u65b0\u95fb"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private turns(Ljava/lang/String;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 97
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 98
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v1}, Lcom/chatgpt/dailybrief/NotesStore;->keys()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_37

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v3, v2}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-direct {p0, v3}, Lcom/chatgpt/dailybrief/ReplyCenter;->exists(Lorg/json/JSONObject;)Z

    move-result v4

    if-eqz v4, :cond_f

    const-string v4, "chat_root"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 99
    :cond_37
    new-instance v1, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda12;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 100
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v1, p1}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->exists(Lorg/json/JSONObject;)Z

    move-result v1

    if-eqz v1, :cond_4f

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_4f
    return-object v0
.end method

.method private unread(Ljava/lang/String;)Z
    .registers 7

    .line 103
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v0, p1}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->answered(Lorg/json/JSONObject;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_e

    return v2

    .line 104
    :cond_e
    const-string v1, "request_id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3c

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->prefs:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "seen:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v3, ""

    invoke-interface {v1, p1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3c

    const/4 v2, 0x1

    :cond_3c
    return v2
.end method

.method private updateCompose()V
    .registers 5

    .line 304
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    if-eqz v0, :cond_49

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->sendButton:Landroid/view/View;

    if-nez v0, :cond_9

    goto :goto_49

    .line 305
    :cond_9
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 306
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1c

    move v1, v2

    goto :goto_1f

    :cond_1c
    const v1, 0x800003

    :goto_1f
    or-int/lit8 v1, v1, 0x10

    .line 307
    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getGravity()I

    move-result v3

    if-eq v3, v1, :cond_2e

    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    invoke-virtual {v3, v1}, Landroid/widget/EditText;->setGravity(I)V

    .line 308
    :cond_2e
    iget-boolean v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->canSend:Z

    if-eqz v1, :cond_3d

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3d

    goto :goto_3e

    :cond_3d
    const/4 v2, 0x0

    .line 309
    :goto_3e
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->sendButton:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setEnabled(Z)V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->sendButton:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    .line 310
    return-void

    .line 304
    :cond_49
    :goto_49
    return-void
.end method


# virtual methods
.method cascadeDeleted(Ljava/lang/String;)V
    .registers 11

    .line 436
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "draft:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ref-source:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ref-text:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "seen:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 437
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v1}, Lcom/chatgpt/dailybrief/NotesStore;->keys()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_c3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 438
    iget-object v4, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v4, v3}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 439
    invoke-direct {p0, v4}, Lcom/chatgpt/dailybrief/ReplyCenter;->exists(Lorg/json/JSONObject;)Z

    move-result v5

    if-eqz v5, :cond_c2

    const-string v5, "chat_root"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_c2

    .line 440
    iget-object v4, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    const/4 v5, 0x1

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    const-string v7, "deleted"

    const-string v8, "updated"

    filled-new-array {v7, v5, v8, v6}, [Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lcom/chatgpt/dailybrief/NotesStore;->object([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v4, v3, v5}, Lcom/chatgpt/dailybrief/NotesStore;->save(Ljava/lang/String;Lorg/json/JSONObject;)Z

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 442
    :cond_c2
    goto :goto_6c

    .line 443
    :cond_c3
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 444
    return-void
.end method

.method close(Z)Z
    .registers 6

    .line 177
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 178
    :cond_6
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    if-eqz v0, :cond_7f

    .line 179
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    const-string v2, "input_method"

    invoke-virtual {v0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 180
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "draft:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ref-source:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSource:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ref-text:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSelection:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 182
    :cond_7f
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;

    if-eqz v0, :cond_9c

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_92

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_92
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->stopLoading()V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;

    invoke-virtual {v0}, Landroid/webkit/WebView;->destroy()V

    .line 183
    :cond_9c
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->transcript:Landroid/webkit/WebView;

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->input:Landroid/widget/EditText;

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->statusRow:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteRow:Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteDraft:Landroid/widget/TextView;

    const-string v1, ""

    iput-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSource:Ljava/lang/String;

    iput-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSelection:Ljava/lang/String;

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->lastPage:Ljava/lang/String;

    iget v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->generation:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->generation:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->renderedGeneration:I

    .line 184
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    iget v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->previousInputMode:I

    invoke-virtual {v0, v2}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 185
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x23

    if-lt v0, v2, :cond_de

    .line 186
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    .line 187
    if-eqz v0, :cond_de

    iget v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->previousBars:I

    const/16 v3, 0x18

    invoke-interface {v0, v2, v3}, Landroid/view/WindowInsetsController;->setSystemBarsAppearance(II)V

    .line 189
    :cond_de
    if-eqz p1, :cond_e5

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyBack()V

    .line 190
    :cond_e5
    return v1
.end method

.method synthetic lambda$list$2$com-chatgpt-dailybrief-ReplyCenter(Ljava/lang/String;)Z
    .registers 3

    .line 113
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v0, p1}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->exists(Lorg/json/JSONObject;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1
.end method

.method synthetic lambda$list$3$com-chatgpt-dailybrief-ReplyCenter(Ljava/lang/String;Ljava/lang/String;)I
    .registers 5

    .line 114
    invoke-direct {p0, p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->latest(Ljava/lang/String;)J

    move-result-wide v0

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->latest(Ljava/lang/String;)J

    move-result-wide p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Long;->compare(JJ)I

    move-result p1

    return p1
.end method

.method synthetic lambda$list$4$com-chatgpt-dailybrief-ReplyCenter(Lorg/json/JSONObject;)V
    .registers 2

    .line 129
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->openOriginal(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$list$5$com-chatgpt-dailybrief-ReplyCenter(Ljava/lang/String;)V
    .registers 4

    .line 130
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v1, p1}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyEdit(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$list$6$com-chatgpt-dailybrief-ReplyCenter(Ljava/lang/String;)V
    .registers 3

    .line 131
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {v0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyDelete(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$list$7$com-chatgpt-dailybrief-ReplyCenter(ZLjava/lang/String;)V
    .registers 3

    .line 132
    if-eqz p1, :cond_6

    invoke-direct {p0, p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->open(Ljava/lang/String;)V

    goto :goto_b

    :cond_6
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-virtual {p1, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyAsk(Ljava/lang/String;)V

    :goto_b
    return-void
.end method

.method synthetic lambda$makeWebView$20$com-chatgpt-dailybrief-ReplyCenter(Z)V
    .registers 2

    .line 508
    if-eqz p1, :cond_5

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->markIfVisible()V

    :cond_5
    return-void
.end method

.method synthetic lambda$open$10$com-chatgpt-dailybrief-ReplyCenter()V
    .registers 2

    .line 215
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->close(Z)Z

    return-void
.end method

.method synthetic lambda$open$11$com-chatgpt-dailybrief-ReplyCenter()V
    .registers 1

    .line 226
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->retry()V

    return-void
.end method

.method synthetic lambda$open$12$com-chatgpt-dailybrief-ReplyCenter(Landroid/view/View;)V
    .registers 2

    .line 233
    const-string p1, ""

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSource:Ljava/lang/String;

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->quoteSelection:Ljava/lang/String;

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->showQuoteDraft()V

    return-void
.end method

.method synthetic lambda$open$13$com-chatgpt-dailybrief-ReplyCenter()V
    .registers 1

    .line 250
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->send()V

    return-void
.end method

.method synthetic lambda$open$14$com-chatgpt-dailybrief-ReplyCenter(Landroid/widget/LinearLayout$LayoutParams;Landroid/widget/LinearLayout;Landroid/view/View;IIIIIIII)V
    .registers 12

    .line 254
    sub-int/2addr p6, p4

    invoke-virtual {p3}, Landroid/view/View;->getPaddingLeft()I

    move-result p4

    sub-int/2addr p6, p4

    invoke-virtual {p3}, Landroid/view/View;->getPaddingRight()I

    move-result p3

    sub-int/2addr p6, p3

    .line 255
    const/high16 p3, 0x43b00000    # 352.0f

    invoke-direct {p0, p3}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result p3

    int-to-float p4, p6

    const p5, 0x3f6147ae    # 0.88f

    mul-float/2addr p4, p5

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-static {p3, p4}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/4 p4, 0x0

    invoke-static {p4, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    .line 256
    iget p4, p1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    if-eq p4, p3, :cond_2c

    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->width:I

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    :cond_2c
    return-void
.end method

.method synthetic lambda$open$9$com-chatgpt-dailybrief-ReplyCenter(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 8

    .line 208
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    invoke-virtual {p2, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    .line 209
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p2

    .line 210
    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v2

    iget v3, v0, Landroid/graphics/Insets;->left:I

    add-int/2addr v2, v3

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v3

    iget v4, v0, Landroid/graphics/Insets;->top:I

    add-int/2addr v3, v4

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v1

    iget v4, v0, Landroid/graphics/Insets;->right:I

    add-int/2addr v1, v4

    const/high16 v4, 0x40400000    # 3.0f

    invoke-direct {p0, v4}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v4

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    iget p2, p2, Landroid/graphics/Insets;->bottom:I

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    add-int/2addr v4, p2

    invoke-virtual {p1, v2, v3, v1, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 211
    sget-object p1, Landroid/view/WindowInsets;->CONSUMED:Landroid/view/WindowInsets;

    return-object p1
.end method

.method synthetic lambda$turns$1$com-chatgpt-dailybrief-ReplyCenter(Ljava/lang/String;Ljava/lang/String;)I
    .registers 7

    .line 99
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v0, p1}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const-string v1, "updated"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v0, p2}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Long;->compare(JJ)I

    move-result v0

    if-eqz v0, :cond_1d

    goto :goto_21

    :cond_1d
    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    :goto_21
    return v0
.end method

.method list(Landroid/widget/LinearLayout;)V
    .registers 18

    .line 112
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-static {v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->roots(Lcom/chatgpt/dailybrief/NotesStore;)Ljava/util/List;

    move-result-object v2

    .line 113
    new-instance v3, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda5;

    invoke-direct {v3, v0}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda5;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;)V

    invoke-interface {v2, v3}, Ljava/util/List;->removeIf(Ljava/util/function/Predicate;)Z

    .line 114
    new-instance v3, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda6;

    invoke-direct {v3, v0}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda6;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;)V

    invoke-interface {v2, v3}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 115
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const v4, -0xa6a6a3

    const/4 v5, 0x0

    if-eqz v3, :cond_30

    const-string v2, "\u8fd8\u6ca1\u6709\u6279\u6ce8\u3002"

    const/16 v3, 0x10

    invoke-direct {v0, v2, v3, v4, v5}, Lcom/chatgpt/dailybrief/ReplyCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 116
    :cond_30
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_34
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1cb

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 117
    iget-object v6, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v6, v3}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    .line 118
    invoke-direct {v0, v3}, Lcom/chatgpt/dailybrief/ReplyCenter;->turns(Ljava/lang/String;)Ljava/util/List;

    move-result-object v7

    .line 119
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_4e
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/4 v10, 0x1

    if-eqz v9, :cond_63

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-direct {v0, v9}, Lcom/chatgpt/dailybrief/ReplyCenter;->unread(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4e

    move v8, v10

    goto :goto_64

    :cond_63
    move v8, v5

    .line 120
    :goto_64
    const-string v9, "request_id"

    invoke-virtual {v6, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_79

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-le v7, v10, :cond_77

    goto :goto_79

    :cond_77
    move v7, v5

    goto :goto_7a

    :cond_79
    :goto_79
    move v7, v10

    .line 121
    :goto_7a
    new-instance v9, Landroid/widget/FrameLayout;

    iget-object v11, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-direct {v9, v11}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v11, -0xc0c0c

    const/16 v12, 0x15

    invoke-direct {v0, v11, v12}, Lcom/chatgpt/dailybrief/ReplyCenter;->bubble(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 122
    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->column()Landroid/widget/LinearLayout;

    move-result-object v11

    const/high16 v12, 0x41500000    # 13.0f

    invoke-direct {v0, v12}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v13

    const/high16 v14, 0x41300000    # 11.0f

    invoke-direct {v0, v14}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v14

    invoke-direct {v0, v12}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v15

    const/high16 v12, 0x40a00000    # 5.0f

    invoke-direct {v0, v12}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v12

    invoke-virtual {v11, v13, v14, v15, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 123
    invoke-direct {v0, v6}, Lcom/chatgpt/dailybrief/ReplyCenter;->title(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v12

    const/16 v13, 0x12

    const v14, -0xe7e7e5

    invoke-direct {v0, v12, v13, v14, v10}, Lcom/chatgpt/dailybrief/ReplyCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v12

    const/4 v13, 0x2

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 124
    const/high16 v14, 0x41e00000    # 28.0f

    invoke-direct {v0, v14}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v14

    invoke-virtual {v12, v5, v5, v14, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    const-string v14, "text"

    invoke-virtual {v6, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const/16 v15, 0xa

    const/16 v10, 0x20

    invoke-virtual {v14, v15, v10}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v10

    const/16 v14, 0xf

    invoke-direct {v0, v10, v14, v4, v5}, Lcom/chatgpt/dailybrief/ReplyCenter;->text(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v10

    .line 126
    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setMaxLines(I)V

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    if-eqz v8, :cond_107

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {v0, v6}, Lcom/chatgpt/dailybrief/ReplyCenter;->title(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v13, "\uff0c\u6709\u672a\u8bfb\u56de\u590d"

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12, v10}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 128
    :cond_107
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v12, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-direct {v10, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 129
    new-instance v12, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda7;

    invoke-direct {v12, v0, v6}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda7;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;Lorg/json/JSONObject;)V

    const-string v6, "\u770b\u539f\u6587"

    invoke-direct {v0, v10, v6, v5, v12}, Lcom/chatgpt/dailybrief/ReplyCenter;->addCardAction(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 130
    new-instance v6, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda8;

    invoke-direct {v6, v0, v3}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda8;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;)V

    const-string v12, "\u7f16\u8f91"

    invoke-direct {v0, v10, v12, v5, v6}, Lcom/chatgpt/dailybrief/ReplyCenter;->addCardAction(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 131
    new-instance v6, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda9;

    invoke-direct {v6, v0, v3}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda9;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;Ljava/lang/String;)V

    const-string v12, "\u5220\u9664"

    const/4 v13, 0x1

    invoke-direct {v0, v10, v12, v13, v6}, Lcom/chatgpt/dailybrief/ReplyCenter;->addCardAction(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 132
    if-eqz v7, :cond_135

    const-string v6, "\u770b\u56de\u590d"

    goto :goto_137

    :cond_135
    const-string v6, "\u95ee GPT"

    :goto_137
    new-instance v12, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda10;

    invoke-direct {v12, v0, v7, v3}, Lcom/chatgpt/dailybrief/ReplyCenter$$ExternalSyntheticLambda10;-><init>(Lcom/chatgpt/dailybrief/ReplyCenter;ZLjava/lang/String;)V

    invoke-direct {v0, v10, v6, v5, v12}, Lcom/chatgpt/dailybrief/ReplyCenter;->addCardAction(Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 133
    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v3, v6, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v11, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    if-eqz v8, :cond_1b9

    .line 136
    new-instance v3, Landroid/view/View;

    iget-object v8, v0, Lcom/chatgpt/dailybrief/ReplyCenter;->host:Lcom/chatgpt/dailybrief/ReaderActivity;

    invoke-direct {v3, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 137
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->TL_BR:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v11, -0xac358e

    const v12, -0xe97dbc    # -2.0006058E38f

    const v13, -0x47063c

    filled-new-array {v13, v11, v12}, [I

    move-result-object v11

    invoke-direct {v8, v10, v11}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 138
    const/4 v10, 0x1

    invoke-virtual {v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v0, v10}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v10

    const v11, -0xc360ac

    invoke-virtual {v8, v10, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v3, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v8, 0x40400000    # 3.0f

    invoke-direct {v0, v8}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v3, v8}, Landroid/view/View;->setElevation(F)V

    .line 139
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x1c

    if-lt v8, v10, :cond_195

    const v8, -0xe88ac6

    invoke-virtual {v3, v8}, Landroid/view/View;->setOutlineAmbientShadowColor(I)V

    invoke-virtual {v3, v8}, Landroid/view/View;->setOutlineSpotShadowColor(I)V

    .line 140
    :cond_195
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v10, 0x41500000    # 13.0f

    invoke-direct {v0, v10}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v11

    invoke-direct {v0, v10}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v12

    const v13, 0x800035

    invoke-direct {v8, v11, v12, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 141
    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v0, v11}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v11

    iput v11, v8, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-direct {v0, v10}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v10

    invoke-virtual {v8, v10}, Landroid/widget/FrameLayout$LayoutParams;->setMarginEnd(I)V

    invoke-virtual {v9, v3, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    :cond_1b9
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lcom/chatgpt/dailybrief/ReplyCenter;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v1, v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    goto/16 :goto_34

    .line 145
    :cond_1cb
    return-void
.end method

.method openFrom(Lorg/json/JSONObject;)V
    .registers 8

    .line 193
    if-nez p1, :cond_3

    return-void

    .line 194
    :cond_3
    const-string v0, "request_id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 195
    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-static {v2}, Lcom/chatgpt/dailybrief/ReplyCenter;->roots(Lcom/chatgpt/dailybrief/NotesStore;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_13
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v4, v3}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eq v4, p1, :cond_37

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_13

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_13

    :cond_37
    invoke-direct {p0, v3}, Lcom/chatgpt/dailybrief/ReplyCenter;->open(Ljava/lang/String;)V

    return-void

    .line 196
    :cond_3b
    return-void
.end method

.method refreshIfOpen()Z
    .registers 2

    .line 175
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReplyCenter;->openKey:Ljava/lang/String;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    :cond_6
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReplyCenter;->refresh()V

    const/4 v0, 0x1

    return v0
.end method
