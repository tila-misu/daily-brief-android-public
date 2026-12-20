.class final Lcom/chatgpt/dailybrief/ArticleImages;
.super Ljava/lang/Object;
.source "ArticleImages.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chatgpt/dailybrief/ArticleImages$Ready;
    }
.end annotation


# static fields
.field private static final MAX_BYTES:I = 0x800000

.field private static final MAX_SOURCES:I = 0x3

.field private static final TOTAL_TIMEOUT_MS:J = 0x4650L


# instance fields
.field private final cache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final tasks:Ljava/util/concurrent/ThreadPoolExecutor;


# direct methods
.method constructor <init>()V
    .registers 10

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    new-instance v0, Lcom/chatgpt/dailybrief/ArticleImages$1;

    const/high16 v1, 0x1000000

    invoke-direct {v0, p0, v1}, Lcom/chatgpt/dailybrief/ArticleImages$1;-><init>(Lcom/chatgpt/dailybrief/ArticleImages;I)V

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ArticleImages;->cache:Landroid/util/LruCache;

    .line 30
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v7, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v8, Ljava/util/concurrent/ArrayBlockingQueue;

    const/4 v1, 0x4

    invoke-direct {v8, v1}, Ljava/util/concurrent/ArrayBlockingQueue;-><init>(I)V

    const/4 v3, 0x2

    const/4 v4, 0x2

    const-wide/16 v5, 0x0

    move-object v2, v0

    invoke-direct/range {v2 .. v8}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;)V

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ArticleImages;->tasks:Ljava/util/concurrent/ThreadPoolExecutor;

    return-void
.end method

.method private static checkTime(J)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 106
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->isInterrupted()Z

    move-result v0

    if-nez v0, :cond_16

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    sub-long/2addr v0, p0

    const-wide/16 p0, 0x4650

    cmp-long p0, v0, p0

    if-gtz p0, :cond_16

    .line 108
    return-void

    .line 107
    :cond_16
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Image request canceled or slow"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static decode([BI)Landroid/graphics/Bitmap;
    .registers 7

    .line 111
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 112
    array-length v2, p0

    const/4 v3, 0x0

    invoke-static {p0, v3, v2, v0}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 113
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v2, :cond_56

    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v2, :cond_56

    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    const v4, 0x8000

    if-gt v2, v4, :cond_56

    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-le v2, v4, :cond_21

    goto :goto_56

    .line 114
    :cond_21
    const/16 v2, 0x640

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v2, 0x140

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 115
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput v1, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 116
    :goto_34
    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    div-int/2addr v1, v4

    if-gt v1, p1, :cond_4f

    iget v1, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    iget v4, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    div-int/2addr v1, v4

    const/16 v4, 0x898

    if-le v1, v4, :cond_45

    goto :goto_4f

    .line 118
    :cond_45
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object p1, v2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 119
    array-length p1, p0

    invoke-static {p0, v3, p1, v2}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    .line 117
    :cond_4f
    :goto_4f
    iget v1, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    mul-int/lit8 v1, v1, 0x2

    iput v1, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    goto :goto_34

    .line 113
    :cond_56
    :goto_56
    const/4 p0, 0x0

    return-object p0
.end method

.method private static download(Ljava/lang/String;)[B
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 65
    invoke-static {}, Ljava/net/CookieHandler;->getDefault()Ljava/net/CookieHandler;

    move-result-object v0

    if-nez v0, :cond_10a

    .line 66
    nop

    .line 67
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 68
    const/4 v2, 0x0

    move v3, v2

    :goto_d
    const/4 v4, 0x4

    if-gt v3, v4, :cond_102

    .line 69
    invoke-static {p0}, Lcom/chatgpt/dailybrief/ArticleImages;->validHttps(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_fa

    .line 70
    invoke-static {v0, v1}, Lcom/chatgpt/dailybrief/ArticleImages;->checkTime(J)V

    .line 71
    new-instance v4, Ljava/net/URL;

    invoke-direct {v4, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 72
    invoke-virtual {v4}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljavax/net/ssl/HttpsURLConnection;

    .line 74
    :try_start_24
    invoke-virtual {p0, v2}, Ljavax/net/ssl/HttpsURLConnection;->setInstanceFollowRedirects(Z)V

    .line 75
    const/16 v5, 0x1194

    invoke-virtual {p0, v5}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    const/16 v5, 0x1770

    invoke-virtual {p0, v5}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    .line 76
    invoke-virtual {p0, v2}, Ljavax/net/ssl/HttpsURLConnection;->setUseCaches(Z)V

    .line 77
    const-string v5, "Accept"

    const-string v6, "image/avif,image/webp,image/png,image/jpeg,image/gif"

    invoke-virtual {p0, v5, v6}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v5

    .line 79
    const/16 v6, 0x12d

    if-eq v5, v6, :cond_d3

    const/16 v6, 0x12e

    if-eq v5, v6, :cond_d3

    const/16 v6, 0x12f

    if-eq v5, v6, :cond_d3

    const/16 v6, 0x133

    if-eq v5, v6, :cond_d3

    const/16 v6, 0x134

    if-ne v5, v6, :cond_55

    goto/16 :goto_d3

    .line 85
    :cond_55
    const/16 v3, 0xc8

    if-ne v5, v3, :cond_cb

    .line 86
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getContentType()Ljava/lang/String;

    move-result-object v3

    .line 87
    if-eqz v3, :cond_c3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "image/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c3

    .line 89
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getContentLengthLong()J

    move-result-wide v3
    :try_end_71
    .catchall {:try_start_24 .. :try_end_71} :catchall_f5

    const-wide/32 v5, 0x800000

    cmp-long v3, v3, v5

    const-string v4, "Image too large"

    if-gtz v3, :cond_bd

    .line 90
    :try_start_7a
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v3
    :try_end_7e
    .catchall {:try_start_7a .. :try_end_7e} :catchall_f5

    .line 91
    :try_start_7e
    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v5}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 92
    const/16 v6, 0x2000

    new-array v6, v6, [B

    .line 93
    :goto_87
    invoke-virtual {v3, v6}, Ljava/io/InputStream;->read([B)I

    move-result v7

    const/4 v8, -0x1

    if-eq v7, v8, :cond_a4

    .line 94
    invoke-static {v0, v1}, Lcom/chatgpt/dailybrief/ArticleImages;->checkTime(J)V

    .line 95
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v8

    const/high16 v9, 0x800000

    sub-int/2addr v9, v7

    if-gt v8, v9, :cond_9e

    .line 96
    invoke-virtual {v5, v6, v2, v7}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_87

    .line 95
    :cond_9e
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 98
    :cond_a4
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_a8
    .catchall {:try_start_7e .. :try_end_a8} :catchall_b1

    .line 99
    if-eqz v3, :cond_ad

    :try_start_aa
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_ad
    .catchall {:try_start_aa .. :try_end_ad} :catchall_f5

    .line 100
    :cond_ad
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 98
    return-object v0

    .line 90
    :catchall_b1
    move-exception v0

    if-eqz v3, :cond_bc

    :try_start_b4
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_b7
    .catchall {:try_start_b4 .. :try_end_b7} :catchall_b8

    goto :goto_bc

    :catchall_b8
    move-exception v1

    :try_start_b9
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_bc
    :goto_bc
    throw v0

    .line 89
    :cond_bd
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v4}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 88
    :cond_c3
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Not an image"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 85
    :cond_cb
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Image unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 80
    :cond_d3
    :goto_d3
    const-string v5, "Location"

    invoke-virtual {p0, v5}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 81
    if-eqz v5, :cond_ed

    .line 82
    new-instance v6, Ljava/net/URL;

    invoke-direct {v6, v4, v5}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/net/URL;->toExternalForm()Ljava/lang/String;

    move-result-object v4
    :try_end_e4
    .catchall {:try_start_b9 .. :try_end_e4} :catchall_f5

    .line 100
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 83
    nop

    .line 68
    add-int/lit8 v3, v3, 0x1

    move-object p0, v4

    goto/16 :goto_d

    .line 81
    :cond_ed
    :try_start_ed
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Missing image redirect"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_f5
    .catchall {:try_start_ed .. :try_end_f5} :catchall_f5

    .line 100
    :catchall_f5
    move-exception v0

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    throw v0

    .line 69
    :cond_fa
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Invalid image URL"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 102
    :cond_102
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Too many image redirects"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 65
    :cond_10a
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Global cookies enabled"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method static validHttps(Ljava/lang/String;)Z
    .registers 5

    .line 34
    const/4 v0, 0x0

    if-eqz p0, :cond_7d

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x1000

    if-le v1, v2, :cond_d

    goto/16 :goto_7d

    .line 36
    :cond_d
    :try_start_d
    new-instance v1, Ljava/net/URI;

    invoke-direct {v1, p0}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    .line 37
    invoke-virtual {v1}, Ljava/net/URI;->getHost()Ljava/lang/String;

    move-result-object p0

    .line 38
    const-string v2, "https"

    invoke-virtual {v1}, Ljava/net/URI;->getScheme()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7a

    invoke-virtual {v1}, Ljava/net/URI;->getRawUserInfo()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_7a

    if-eqz p0, :cond_7a

    .line 39
    invoke-virtual {v1}, Ljava/net/URI;->getRawFragment()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_7a

    invoke-virtual {v1}, Ljava/net/URI;->getPort()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_40

    invoke-virtual {v1}, Ljava/net/URI;->getPort()I

    move-result v1

    const/16 v2, 0x1bb

    if-eq v1, v2, :cond_40

    goto :goto_7a

    .line 40
    :cond_40
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 41
    const/16 v1, 0x2e

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-lez v1, :cond_78

    const-string v1, ".local"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_78

    const-string v1, ".localhost"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_78

    const-string v1, "[0-9.]+"

    .line 42
    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_78

    const-string v1, ":"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_78

    const-string v1, "."

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0
    :try_end_74
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_74} :catch_7b

    if-nez p0, :cond_78

    const/4 v0, 0x1

    goto :goto_79

    :cond_78
    nop

    .line 41
    :goto_79
    return v0

    .line 39
    :cond_7a
    :goto_7a
    return v0

    .line 43
    :catch_7b
    move-exception p0

    return v0

    .line 34
    :cond_7d
    :goto_7d
    return v0
.end method


# virtual methods
.method cached(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 3

    .line 45
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ArticleImages;->cache:Landroid/util/LruCache;

    invoke-virtual {v0, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1
.end method

.method close()V
    .registers 2

    .line 60
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ArticleImages;->tasks:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->shutdownNow()Ljava/util/List;

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ArticleImages;->cache:Landroid/util/LruCache;

    invoke-virtual {v0}, Landroid/util/LruCache;->evictAll()V

    return-void
.end method

.method dropCanceled()V
    .registers 2

    .line 59
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ArticleImages;->tasks:Ljava/util/concurrent/ThreadPoolExecutor;

    invoke-virtual {v0}, Ljava/util/concurrent/ThreadPoolExecutor;->purge()V

    return-void
.end method

.method synthetic lambda$submit$0$com-chatgpt-dailybrief-ArticleImages(Ljava/lang/String;ILcom/chatgpt/dailybrief/ArticleImages$Ready;)V
    .registers 6

    .line 48
    nop

    .line 50
    const/4 v0, 0x0

    :try_start_2
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ArticleImages;->cache:Landroid/util/LruCache;

    invoke-virtual {v1, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_a} :catch_2b

    .line 51
    if-nez v1, :cond_2a

    .line 52
    :try_start_c
    invoke-static {p1}, Lcom/chatgpt/dailybrief/ArticleImages;->download(Ljava/lang/String;)[B

    move-result-object v0

    invoke-static {v0, p2}, Lcom/chatgpt/dailybrief/ArticleImages;->decode([BI)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_14} :catch_27

    .line 53
    if-eqz v0, :cond_25

    :try_start_16
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Thread;->isInterrupted()Z

    move-result p2

    if-nez p2, :cond_25

    iget-object p2, p0, Lcom/chatgpt/dailybrief/ArticleImages;->cache:Landroid/util/LruCache;

    invoke-virtual {p2, p1, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_25
    .catch Ljava/lang/Exception; {:try_start_16 .. :try_end_25} :catch_2b

    .line 55
    :cond_25
    move-object v1, v0

    goto :goto_2a

    :catch_27
    move-exception p1

    move-object v0, v1

    goto :goto_2c

    :cond_2a
    :goto_2a
    goto :goto_2d

    :catch_2b
    move-exception p1

    :goto_2c
    move-object v1, v0

    .line 56
    :goto_2d
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Thread;->isInterrupted()Z

    move-result p1

    if-nez p1, :cond_3a

    invoke-interface {p3, v1}, Lcom/chatgpt/dailybrief/ArticleImages$Ready;->apply(Landroid/graphics/Bitmap;)V

    .line 57
    :cond_3a
    return-void
.end method

.method submit(Ljava/lang/String;ILcom/chatgpt/dailybrief/ArticleImages$Ready;)Ljava/util/concurrent/Future;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "I",
            "Lcom/chatgpt/dailybrief/ArticleImages$Ready;",
            ")",
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation

    .line 47
    :try_start_0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ArticleImages;->tasks:Ljava/util/concurrent/ThreadPoolExecutor;

    new-instance v1, Lcom/chatgpt/dailybrief/ArticleImages$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/chatgpt/dailybrief/ArticleImages$$ExternalSyntheticLambda0;-><init>(Lcom/chatgpt/dailybrief/ArticleImages;Ljava/lang/String;ILcom/chatgpt/dailybrief/ArticleImages$Ready;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    move-result-object p1
    :try_end_b
    .catch Ljava/util/concurrent/RejectedExecutionException; {:try_start_0 .. :try_end_b} :catch_c

    return-object p1

    .line 57
    :catch_c
    move-exception p1

    const/4 p1, 0x0

    return-object p1
.end method
