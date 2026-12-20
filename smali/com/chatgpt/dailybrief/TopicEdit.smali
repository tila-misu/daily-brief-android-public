.class final Lcom/chatgpt/dailybrief/TopicEdit;
.super Ljava/lang/Object;
.source "TopicEdit.java"


# instance fields
.field final name:Ljava/lang/String;

.field final topics:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>(Ljava/lang/String;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput-object p1, p0, Lcom/chatgpt/dailybrief/TopicEdit;->name:Ljava/lang/String;

    .line 12
    iput-object p2, p0, Lcom/chatgpt/dailybrief/TopicEdit;->topics:Ljava/util/List;

    .line 13
    return-void
.end method

.method static synthetic lambda$plan$0(I)Z
    .registers 2

    .line 17
    const/16 v0, 0x20

    if-lt p0, v0, :cond_b

    const/16 v0, 0x7f

    if-ne p0, v0, :cond_9

    goto :goto_b

    :cond_9
    const/4 p0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 p0, 0x1

    :goto_c
    return p0
.end method

.method static plan(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Lcom/chatgpt/dailybrief/TopicEdit;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")",
            "Lcom/chatgpt/dailybrief/TopicEdit;"
        }
    .end annotation

    .line 15
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/text/Normalizer$Form;->NFC:Ljava/text/Normalizer$Form;

    invoke-static {p2, v0}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object p2

    .line 16
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_95

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x20

    if-gt v0, v1, :cond_95

    const/16 v0, 0x203a

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_95

    .line 17
    invoke-virtual {p2}, Ljava/lang/String;->chars()Ljava/util/stream/IntStream;

    move-result-object v0

    new-instance v1, Lcom/chatgpt/dailybrief/TopicEdit$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lcom/chatgpt/dailybrief/TopicEdit$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/stream/IntStream;->anyMatch(Ljava/util/function/IntPredicate;)Z

    move-result v0

    if-nez v0, :cond_95

    .line 20
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez p1, :cond_3b

    move v4, v2

    goto :goto_3c

    :cond_3b
    move v4, v3

    :goto_3c
    add-int/2addr v1, v4

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 21
    nop

    .line 22
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_45
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 23
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5d

    .line 24
    nop

    .line 25
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v3, v2

    goto :goto_66

    .line 27
    :cond_5d
    invoke-virtual {p2, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_67

    .line 28
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 30
    :goto_66
    goto :goto_45

    .line 27
    :cond_67
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u8fd9\u4e2a\u4e3b\u9898\u5df2\u8ba2\u9605\u3002"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 31
    :cond_6f
    if-nez p1, :cond_85

    .line 32
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    const/16 p1, 0x30

    if-ge p0, p1, :cond_7d

    .line 33
    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_87

    .line 32
    :cond_7d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u6700\u591a\u8ba2\u9605 48 \u4e2a\u4e3b\u9898\u3002"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 34
    :cond_85
    if-eqz v3, :cond_8d

    .line 37
    :goto_87
    new-instance p0, Lcom/chatgpt/dailybrief/TopicEdit;

    invoke-direct {p0, p2, v0}, Lcom/chatgpt/dailybrief/TopicEdit;-><init>(Ljava/lang/String;Ljava/util/List;)V

    return-object p0

    .line 35
    :cond_8d
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u8fd9\u4e2a\u4e3b\u9898\u5df2\u88ab\u5220\u9664\uff0c\u8bf7\u8fd4\u56de\u5217\u8868\u3002"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 18
    :cond_95
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "\u8bf7\u8f93\u5165 1\u201332 \u5b57\u7684\u5355\u5c42\u4e3b\u9898\u540d\u79f0\u3002"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
