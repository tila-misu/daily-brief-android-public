.class public final Lcom/chatgpt/dailybrief/ReaderActivity;
.super Landroid/app/Activity;
.source "ReaderActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/chatgpt/dailybrief/ReaderActivity$Receive;
    }
.end annotation


# static fields
.field private static final INK:I = -0xe7e7e7

.field private static final LOAD:I = 0x29

.field private static final MUTED:I = -0xa6a6a2

.field private static final PRIORITIES:[Ljava/lang/String;

.field private static final QUANTITIES:[Ljava/lang/String;

.field private static final START:Ljava/time/LocalDate;

.field private static final SURFACE:I = -0xb0b0b

.field private static final ZONE:Ljava/time/ZoneId;


# instance fields
.field private active:Z

.field private archiveEpoch:J

.field private bar:Landroid/widget/LinearLayout;

.field private calendarOnBack:Z

.field private calendarSelection:Ljava/time/LocalDate;

.field private category:Ljava/lang/String;

.field private changing:Z

.field private final current:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private date:Ljava/time/LocalDate;

.field private imageScreen:I

.field private images:Lcom/chatgpt/dailybrief/ArticleImages;

.field private index:I

.field private final issues:Ljava/util/TreeMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/TreeMap<",
            "Ljava/time/LocalDate;",
            "Lorg/json/JSONArray;",
            ">;"
        }
    .end annotation
.end field

.field private kai:Landroid/graphics/Typeface;

.field private kaiBold:Landroid/graphics/Typeface;

.field private final knownDays:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/time/YearMonth;",
            "Ljava/util/HashSet<",
            "Ljava/time/LocalDate;",
            ">;>;"
        }
    .end annotation
.end field

.field private main:Landroid/widget/LinearLayout;

.field private mathArticle:Lcom/chatgpt/dailybrief/MathArticleView;

.field private final network:Ljava/util/concurrent/ExecutorService;

.field private final noteBusy:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final noteTick:Ljava/lang/Runnable;

.field private notes:Lcom/chatgpt/dailybrief/NotesStore;

.field private final pendingImages:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/concurrent/Future<",
            "*>;>;"
        }
    .end annotation
.end field

.field private pollingReplies:Z

.field private replyUi:Lcom/chatgpt/dailybrief/ReplyCenter;

.field private prefs:Landroid/content/SharedPreferences;

.field private proof:Ljava/lang/String;

.field private final pulse:Landroid/os/Handler;

.field private revision:J

.field private screenScroll:Landroid/widget/ScrollView;

.field private showingTopicEditor:Z

.field private showingTopics:Z

.field private sync:Lcom/chatgpt/dailybrief/PrivateSync;

.field private syncStatus:Ljava/lang/String;

.field private final syncTick:Ljava/lang/Runnable;

.field private syncing:Z

.field private top:Landroid/widget/LinearLayout;

.field private topicDescriptions:Lorg/json/JSONObject;

.field private topicPolicies:Lorg/json/JSONObject;

.field private topics:Lorg/json/JSONArray;

.field private view:Ljava/lang/String;


# direct methods
.method public static synthetic $r8$lambda$0ZxyYKdATR4fuNms-NQGu-cq44s(Lcom/chatgpt/dailybrief/ReaderActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->showImportError()V

    return-void
.end method

.method public static synthetic $r8$lambda$3cvn_5AVZZFI-zjIdjdachwherI(Lcom/chatgpt/dailybrief/ReaderActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->menu()V

    return-void
.end method

.method public static synthetic $r8$lambda$sOfgNqcTGw5-wU0LFUrX9tSMQ4k(Lcom/chatgpt/dailybrief/ReaderActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->pairPhone()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 13

    .line 60
    const/16 v0, 0xc

    const/16 v1, 0x14

    const/16 v2, 0x7ea

    invoke-static {v2, v0, v1}, Ljava/time/LocalDate;->of(III)Ljava/time/LocalDate;

    move-result-object v0

    sput-object v0, Lcom/chatgpt/dailybrief/ReaderActivity;->START:Ljava/time/LocalDate;

    .line 61
    const-string v0, "Asia/Shanghai"

    invoke-static {v0}, Ljava/time/ZoneId;->of(Ljava/lang/String;)Ljava/time/ZoneId;

    move-result-object v0

    sput-object v0, Lcom/chatgpt/dailybrief/ReaderActivity;->ZONE:Ljava/time/ZoneId;

    .line 837
    const-string v0, "\u666e\u901a"

    const-string v1, "\u9ad8"

    const-string v2, "\u4f4e"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chatgpt/dailybrief/ReaderActivity;->PRIORITIES:[Ljava/lang/String;

    .line 838
    const-string v11, "9 \u6761"

    const-string v12, "10 \u6761"

    const-string v1, "\u81ea\u52a8\u5206\u914d"

    const-string v2, "0 \u6761\uff08\u6682\u505c\uff09"

    const-string v3, "1 \u6761"

    const-string v4, "2 \u6761"

    const-string v5, "3 \u6761"

    const-string v6, "4 \u6761"

    const-string v7, "5 \u6761"

    const-string v8, "6 \u6761"

    const-string v9, "7 \u6761"

    const-string v10, "8 \u6761"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/chatgpt/dailybrief/ReaderActivity;->QUANTITIES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    .line 57
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 62
    new-instance v0, Ljava/util/TreeMap;

    invoke-direct {v0}, Ljava/util/TreeMap;-><init>()V

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->issues:Ljava/util/TreeMap;

    .line 63
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    .line 65
    const-string v0, "today"

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->category:Ljava/lang/String;

    .line 66
    const/4 v0, -0x1

    iput v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    .line 67
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->calendarOnBack:Z

    .line 75
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->noteBusy:Ljava/util/HashSet;

    .line 80
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pendingImages:Ljava/util/ArrayList;

    .line 83
    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->revision:J

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->archiveEpoch:J

    .line 84
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    iput-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topics:Lorg/json/JSONArray;

    .line 85
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iput-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topicDescriptions:Lorg/json/JSONObject;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    iput-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topicPolicies:Lorg/json/JSONObject;

    .line 86
    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopics:Z

    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopicEditor:Z

    .line 87
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->knownDays:Ljava/util/HashMap;

    .line 88
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->network:Ljava/util/concurrent/ExecutorService;

    .line 89
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pulse:Landroid/os/Handler;

    .line 91
    const-string v0, "\u5c1a\u672a\u914d\u5bf9"

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncStatus:Ljava/lang/String;

    .line 92
    new-instance v0, Lcom/chatgpt/dailybrief/ReaderActivity$1;

    invoke-direct {v0, p0}, Lcom/chatgpt/dailybrief/ReaderActivity$1;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->noteTick:Ljava/lang/Runnable;

    .line 95
    new-instance v0, Lcom/chatgpt/dailybrief/ReaderActivity$2;

    invoke-direct {v0, p0}, Lcom/chatgpt/dailybrief/ReaderActivity$2;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncTick:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/chatgpt/dailybrief/ReaderActivity;)Z
    .registers 1

    .line 57
    iget-boolean p0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->active:Z

    return p0
.end method

.method static synthetic access$100(Lcom/chatgpt/dailybrief/ReaderActivity;Z)V
    .registers 2

    .line 57
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->syncNotes(Z)V

    return-void
.end method

.method static synthetic access$200(Lcom/chatgpt/dailybrief/ReaderActivity;)Landroid/os/Handler;
    .registers 1

    .line 57
    iget-object p0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pulse:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$300(Lcom/chatgpt/dailybrief/ReaderActivity;Z)V
    .registers 2

    .line 57
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->refresh(Z)V

    return-void
.end method

.method static synthetic access$400(Lcom/chatgpt/dailybrief/ReaderActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .registers 4

    .line 57
    invoke-direct {p0, p1, p2, p3}, Lcom/chatgpt/dailybrief/ReaderActivity;->editNote(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .registers 5

    .line 57
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$600(Lcom/chatgpt/dailybrief/ReaderActivity;F)I
    .registers 2

    .line 57
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result p0

    return p0
.end method

.method private action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;
    .registers 10

    .line 157
    const/4 v0, -0x1

    const v1, -0xe7e7e7

    if-eqz p2, :cond_8

    move v2, v0

    goto :goto_9

    :cond_8
    move v2, v1

    :goto_9
    const/4 v3, 0x0

    const/16 v4, 0xf

    invoke-direct {p0, p1, v4, v2, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 158
    const/16 v2, 0x11

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v2, 0x42280000    # 42.0f

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 159
    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-direct {p0, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v4

    invoke-virtual {p1, v3, v5, v2, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 160
    new-instance v2, Landroid/graphics/drawable/RippleDrawable;

    const v3, 0x20808080

    invoke-static {v3}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v3

    .line 161
    if-eqz p2, :cond_41

    goto :goto_44

    :cond_41
    const v1, -0xb0b0b

    :goto_44
    const/16 p2, 0x17

    invoke-direct {p0, v1, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-direct {p0, v0, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-direct {v2, v3, v1, p2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 160
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 162
    new-instance p2, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda66;

    invoke-direct {p2, p3}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda66;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 163
    return-object p1
.end method

.method private applyEpoch(J)Z
    .registers 5

    .line 750
    iget-wide v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->archiveEpoch:J

    cmp-long v0, p1, v0

    if-gez v0, :cond_8

    const/4 p1, 0x0

    return p1

    .line 751
    :cond_8
    iget-wide v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->archiveEpoch:J

    cmp-long v0, p1, v0

    if-lez v0, :cond_34

    .line 752
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->preserveCollections()V

    iput-wide p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->archiveEpoch:J

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->issues:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->clear()V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->knownDays:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 753
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "archiveEpoch"

    invoke-interface {v0, v1, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "issues"

    const-string v0, "[]"

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 755
    :cond_34
    const/4 p1, 0x1

    return p1
.end method

.method private cancelImageWork()V
    .registers 4

    .line 129
    iget v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->imageScreen:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->imageScreen:I

    .line 130
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pendingImages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/concurrent/Future;

    invoke-interface {v2, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    goto :goto_c

    .line 131
    :cond_1c
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pendingImages:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 132
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->images:Lcom/chatgpt/dailybrief/ArticleImages;

    if-eqz v0, :cond_2a

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->images:Lcom/chatgpt/dailybrief/ArticleImages;

    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/ArticleImages;->dropCanceled()V

    .line 133
    :cond_2a
    return-void
.end method

.method private cell(Landroid/widget/GridLayout;Landroid/widget/TextView;)V
    .registers 9

    .line 703
    new-instance v0, Landroid/widget/GridLayout$LayoutParams;

    const/high16 v1, -0x80000000

    invoke-static {v1}, Landroid/widget/GridLayout;->spec(I)Landroid/widget/GridLayout$Spec;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v1, v3}, Landroid/widget/GridLayout;->spec(IF)Landroid/widget/GridLayout$Spec;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/widget/GridLayout$LayoutParams;-><init>(Landroid/widget/GridLayout$Spec;Landroid/widget/GridLayout$Spec;)V

    .line 704
    const/4 v1, 0x0

    iput v1, v0, Landroid/widget/GridLayout$LayoutParams;->width:I

    const/high16 v2, 0x421c0000    # 39.0f

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v2

    iput v2, v0, Landroid/widget/GridLayout$LayoutParams;->height:I

    invoke-direct {p0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v5

    invoke-direct {p0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v5, v3}, Landroid/widget/GridLayout$LayoutParams;->setMargins(IIII)V

    .line 705
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setMinHeight(I)V

    const/16 v1, 0x11

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 706
    return-void
.end method

.method private changeFavorite(Lorg/json/JSONObject;)Z
    .registers 6

    .line 410
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "saved"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "id"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 411
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "savedItem:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 412
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->isFavorite(Lorg/json/JSONObject;)Z

    move-result v2

    .line 413
    xor-int/lit8 v2, v2, 0x1

    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v0, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 414
    if-eqz v2, :cond_4a

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_4d

    :cond_4a
    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 415
    :goto_4d
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v2
.end method

.method private clearArchive()V
    .registers 5

    .line 973
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    if-nez v0, :cond_a

    const-string v0, "\u8bf7\u5148\u914d\u5bf9\u3002"

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 974
    :cond_a
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kai:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    const-string v1, "\u8f93\u5165\u300c\u6e05\u7a7a\u65e5\u62a5\u300d"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 975
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u6e05\u7a7a\u6b63\u5f0f\u65e5\u62a5"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u8fd9\u4f1a\u6c38\u4e45\u5220\u9664\u6240\u6709\u4e91\u7aef\u6b63\u5f0f\u65e5\u62a5\u3002\u6536\u85cf\u548c\u6279\u6ce8\u4f1a\u4fdd\u7559\u3002"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 976
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u53d6\u6d88"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u786e\u8ba4\u6e05\u7a7a"

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 977
    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->showKaiDialog(Landroid/app/AlertDialog;)V

    .line 978
    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v2

    new-instance v3, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda21;

    invoke-direct {v3, p0, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda21;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/EditText;Landroid/app/AlertDialog;)V

    invoke-virtual {v2, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 990
    return-void
.end method

.method private closeMath()V
    .registers 2

    .line 174
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->mathArticle:Lcom/chatgpt/dailybrief/MathArticleView;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->mathArticle:Lcom/chatgpt/dailybrief/MathArticleView;

    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/MathArticleView;->close()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->mathArticle:Lcom/chatgpt/dailybrief/MathArticleView;

    .line 175
    :cond_c
    return-void
.end method

.method private column()Landroid/widget/LinearLayout;
    .registers 3

    .line 142
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 143
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private confirmDeleteNote(Ljava/lang/String;)V
    .registers 5

    .line 618
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u5220\u9664\u8fd9\u6761\u6279\u6ce8\uff1f"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 619
    const-string v1, "\u540c\u65f6\u79fb\u9664\u8fd9\u6761\u6279\u6ce8\u7684\u63d0\u95ee\u548c GPT \u56de\u590d\uff1b\u4e0d\u4f1a\u5220\u9664\u65b0\u95fb\u6216\u5176\u4ed6\u6279\u6ce8\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 620
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda50;

    invoke-direct {v1, p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda50;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;)V

    const-string p1, "\u5220\u9664"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 621
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->showKaiDialog(Landroid/app/AlertDialog;)V

    .line 622
    return-void
.end method

.method private confirmSubmit(Ljava/lang/String;)V
    .registers 5

    .line 579
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v0, p1}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 580
    if-eqz v0, :cond_4e

    const-string v1, "deleted"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4e

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->noteBusy:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    goto :goto_4e

    .line 581
    :cond_19
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    if-nez v0, :cond_23

    const-string p1, "\u8bf7\u5148\u7ed1\u5b9a\u624b\u673a\u3002\u6279\u6ce8\u4ecd\u4fdd\u5b58\u5728\u672c\u673a\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 582
    :cond_23
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u7ed9 GPT \u63d0\u95ee"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 583
    const-string v1, "\u53ea\u53d1\u9001\u8fd9\u4e00\u6761\u6279\u6ce8\u548c\u8fd9\u7bc7\u65b0\u95fb\u7684\u6807\u9898\u3001\u6765\u6e90\u94fe\u63a5\uff0c\u4ee5\u53ca\u6240\u9009\u6587\u5b57\uff08\u672a\u9009\u53d6\u65f6\u7528\u7b80\u77ed\u6458\u8981\uff09\u3002\u4e0d\u53d1\u9001\u5176\u4ed6\u6279\u6ce8\u3002"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 584
    const-string v1, "\u53d6\u6d88"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda20;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;)V

    const-string p1, "\u53d1\u9001"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 585
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->showKaiDialog(Landroid/app/AlertDialog;)V

    .line 586
    return-void

    .line 580
    :cond_4e
    :goto_4e
    return-void
.end method

.method private deleteNote(Ljava/lang/String;)V
    .registers 8

    .line 624
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v0, p1}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_9

    return-void

    .line 625
    :cond_9
    const-string v1, "ever_sent"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 626
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    if-eqz v0, :cond_2d

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v4, "deleted"

    const-string v5, "updated"

    filled-new-array {v4, v2, v5, v3}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lcom/chatgpt/dailybrief/NotesStore;->object([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    goto :goto_2e

    :cond_2d
    const/4 v2, 0x0

    :goto_2e
    move-object v5, p1
    invoke-virtual {v1, p1, v2}, Lcom/chatgpt/dailybrief/NotesStore;->save(Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result p1

    if-nez p1, :cond_3a

    .line 627
    const-string p1, "\u672a\u80fd\u5220\u9664\u6279\u6ce8\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 629
    :cond_3a
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyCenter()Lcom/chatgpt/dailybrief/ReplyCenter;
    move-result-object v1
    invoke-virtual {v1, v5}, Lcom/chatgpt/dailybrief/ReplyCenter;->cascadeDeleted(Ljava/lang/String;)V
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->redrawNotes()V

    if-eqz v0, :cond_43

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->syncNotes(Z)V

    .line 630
    :cond_43
    return-void
.end method

.method private detail()V
    .registers 17

    .line 275
    move-object/from16 v6, p0

    iget v0, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    if-ltz v0, :cond_1ed

    iget v0, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    iget-object v1, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_12

    goto/16 :goto_1ed

    .line 276
    :cond_12
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    iget v1, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v7, v0

    check-cast v7, Lorg/json/JSONObject;

    .line 277
    const-string v0, "\u9605\u8bfb"

    const-string v1, "\u8fd4\u56de"

    invoke-direct {v6, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->screen(Ljava/lang/String;Ljava/lang/String;)V

    .line 278
    invoke-direct {v6, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->isFavorite(Lorg/json/JSONObject;)Z

    move-result v0

    if-eqz v0, :cond_2d

    const-string v0, "\u53d6\u6d88\u6536\u85cf"

    goto :goto_2f

    :cond_2d
    const-string v0, "\u6536\u85cf"

    :goto_2f
    invoke-direct {v6, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->isFavorite(Lorg/json/JSONObject;)Z

    move-result v1

    new-instance v2, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda31;

    invoke-direct {v2}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda31;-><init>()V

    invoke-direct {v6, v0, v1, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    .line 279
    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda32;

    invoke-direct {v1, v6, v7, v0}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda32;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Lorg/json/JSONObject;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 285
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {v6, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 286
    iget-object v2, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->top:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 287
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const-string v1, "topic"

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v8, 0xe

    const v9, -0xa6a6a2

    const/4 v10, 0x0

    invoke-direct {v6, v1, v8, v9, v10}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x4

    invoke-direct {v6, v0, v1, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 288
    iget-object v11, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const-string v12, "title"

    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v4, -0xe7e7e7

    const/4 v5, 0x1

    const/16 v3, 0x19

    move-object/from16 v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->selectable(Lorg/json/JSONObject;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/4 v13, 0x5

    invoke-direct {v6, v11, v0, v13}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 289
    invoke-static {v7}, Lcom/chatgpt/dailybrief/MathArticleView;->needed(Lorg/json/JSONObject;)Z

    move-result v11

    .line 290
    const/16 v14, 0xf

    const-string v0, "body"

    if-eqz v11, :cond_bf

    .line 291
    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v15

    .line 292
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v4, -0xe7e7e7

    const/4 v5, 0x0

    const/16 v3, 0x11

    move-object/from16 v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->selectable(Lorg/json/JSONObject;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-direct {v6, v15, v0, v10}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 293
    invoke-direct {v6, v15, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->proseSections(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    .line 294
    new-instance v0, Lcom/chatgpt/dailybrief/MathArticleView;

    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda33;

    invoke-direct {v1, v6, v7}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda33;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Lorg/json/JSONObject;)V

    invoke-direct {v0, v6, v7, v15, v1}, Lcom/chatgpt/dailybrief/MathArticleView;-><init>(Landroid/content/Context;Lorg/json/JSONObject;Landroid/view/View;Lcom/chatgpt/dailybrief/MathArticleView$QuoteReceiver;)V

    iput-object v0, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->mathArticle:Lcom/chatgpt/dailybrief/MathArticleView;

    .line 295
    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    iget-object v1, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->mathArticle:Lcom/chatgpt/dailybrief/MathArticleView;

    invoke-direct {v6, v0, v1, v14}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 296
    goto :goto_d5

    :cond_bf
    iget-object v15, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v4, -0xe7e7e7

    const/4 v5, 0x0

    const/16 v3, 0x11

    move-object/from16 v0, p0

    move-object v1, v7

    invoke-direct/range {v0 .. v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->selectable(Lorg/json/JSONObject;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-direct {v6, v15, v0, v14}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 297
    :goto_d5
    const-string v0, "figure"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 298
    const/4 v1, 0x1

    if-eqz v0, :cond_159

    .line 299
    iget-object v2, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x12

    const v5, -0xe7e7e7

    invoke-direct {v6, v3, v4, v5, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x10

    invoke-direct {v6, v2, v3, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 300
    const-string v2, "kind"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "line"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/16 v3, 0x8

    if-eqz v2, :cond_10e

    iget-object v2, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    new-instance v12, Lcom/chatgpt/dailybrief/SeriesChart;

    iget-object v14, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->kai:Landroid/graphics/Typeface;

    invoke-direct {v12, v6, v0, v14}, Lcom/chatgpt/dailybrief/SeriesChart;-><init>(Landroid/content/Context;Lorg/json/JSONObject;Landroid/graphics/Typeface;)V

    invoke-direct {v6, v2, v12, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 301
    :cond_10e
    const-string v2, "steps"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    .line 302
    if-eqz v2, :cond_148

    move v12, v10

    :goto_117
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v12, v14, :cond_148

    iget-object v14, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v1, v12, 0x1

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v15

    const-string v3, "  "

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2, v12}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3, v4, v5, v10}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-direct {v6, v14, v3, v13}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    move v12, v1

    const/4 v1, 0x1

    const/16 v3, 0x8

    goto :goto_117

    .line 303
    :cond_148
    iget-object v1, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const-string v2, "caption"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v6, v0, v8, v9, v10}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0x8

    invoke-direct {v6, v1, v0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 305
    :cond_159
    if-nez v11, :cond_160

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    invoke-direct {v6, v0, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->proseSections(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    .line 306
    :cond_160
    const-string v0, "images"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->showArticleImages(Lorg/json/JSONArray;)V

    .line 307
    const-string v0, "source"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 308
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_183

    iget-object v1, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    new-instance v2, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda34;

    invoke-direct {v2, v6, v7}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda34;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Lorg/json/JSONObject;)V

    invoke-direct {v6, v0, v10, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    invoke-direct {v6, v1, v0, v8}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 309
    :cond_183
    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 310
    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda35;

    invoke-direct {v1, v6, v7}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda35;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Lorg/json/JSONObject;)V

    const-string v2, "\u5199\u6279\u6ce8"

    invoke-direct {v6, v2, v10, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {v6, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->nav(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 311
    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda36;

    invoke-direct {v1, v6}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda36;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    const-string v2, "\u67e5\u770b\u6279\u6ce8"

    invoke-direct {v6, v2, v10, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {v6, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->nav(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 312
    iget-object v1, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const-string v2, "\u957f\u6309\u6b63\u6587\uff0c\u9009\u4e2d\u6587\u5b57\u540e\u53ef\u76f4\u63a5\u5199\u6279\u6ce8\u3002"

    const/16 v3, 0xd

    invoke-direct {v6, v2, v3, v9, v10}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0xa

    invoke-direct {v6, v1, v2, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 313
    iget-object v1, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const/16 v2, 0xc

    invoke-direct {v6, v1, v0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 314
    invoke-direct {v6, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->showArticleNotes(Lorg/json/JSONObject;)V

    .line 315
    iget v0, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    if-lez v0, :cond_1d0

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->bar:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda37;

    invoke-direct {v1, v6}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda37;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    const-string v2, "\u4e0a\u4e00\u7bc7"

    invoke-direct {v6, v2, v10, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {v6, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->nav(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 316
    :cond_1d0
    iget v0, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget-object v1, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1ec

    iget-object v0, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->bar:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda38;

    invoke-direct {v1, v6}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda38;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    const-string v2, "\u4e0b\u4e00\u7bc7"

    invoke-direct {v6, v2, v10, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {v6, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->nav(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 317
    :cond_1ec
    return-void

    .line 275
    :cond_1ed
    :goto_1ed
    const/4 v0, -0x1

    iput v0, v6, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->draw()V

    return-void
.end method

.method private dp(F)I
    .registers 3

    .line 136
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private draw()V
    .registers 17

    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyRefresh()Z
    move-result v0
    if-eqz v0, :reply_continue
    return-void
    :reply_continue

    .line 204
    move-object/from16 v1, p0

    iget v0, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    if-ltz v0, :cond_a

    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->detail()V

    return-void

    .line 205
    :cond_a
    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->isNotesView()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->drawNotes()V

    return-void

    .line 206
    :cond_14
    iget-object v0, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    const-string v2, "saved"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_21

    const-string v0, "\u6536\u85cf"

    goto :goto_23

    :cond_21
    const-string v0, "\u6bcf\u65e5\u7b80\u62a5"

    :goto_23
    const-string v2, "\u8fd4\u56de\u65e5\u5386"

    invoke-direct {v1, v0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->screen(Ljava/lang/String;Ljava/lang/String;)V

    .line 207
    iget-object v0, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    const-string v2, "today"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "archive"

    const/4 v4, 0x0

    if-nez v0, :cond_40

    iget-object v0, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3e

    goto :goto_40

    :cond_3e
    move v5, v4

    goto :goto_41

    :cond_40
    :goto_40
    const/4 v5, 0x1

    .line 208
    :goto_41
    const/16 v6, 0xf

    const v7, -0xa6a6a2

    if-eqz v5, :cond_92

    iget-object v0, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v9, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->date:Ljava/time/LocalDate;

    invoke-virtual {v9}, Ljava/time/LocalDate;->getYear()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u5e74 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->date:Ljava/time/LocalDate;

    invoke-virtual {v9}, Ljava/time/LocalDate;->getMonthValue()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u6708 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->date:Ljava/time/LocalDate;

    invoke-virtual {v9}, Ljava/time/LocalDate;->getDayOfMonth()I

    move-result v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " \u65e5  \u00b7  "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    iget-object v9, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->syncStatus:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v1, v8, v6, v7, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v8

    const/16 v9, 0x8

    invoke-direct {v1, v0, v8, v9}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 209
    :cond_92
    iget-object v0, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 210
    if-eqz v5, :cond_a4

    iget-object v0, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->issues:Ljava/util/TreeMap;

    iget-object v8, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->date:Ljava/time/LocalDate;

    invoke-virtual {v0, v8}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONArray;

    goto :goto_a5

    :cond_a4
    const/4 v0, 0x0

    :goto_a5
    move-object v8, v0

    .line 211
    if-eqz v5, :cond_bf

    if-eqz v8, :cond_bf

    move v0, v4

    :goto_ab
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v0, v9, :cond_bf

    .line 212
    invoke-virtual {v8, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-eqz v9, :cond_bc

    iget-object v10, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 211
    :cond_bc
    add-int/lit8 v0, v0, 0x1

    goto :goto_ab

    .line 214
    :cond_bf
    const-string v9, ""

    if-nez v5, :cond_19c

    .line 215
    new-instance v10, Ljava/util/LinkedHashSet;

    invoke-direct {v10}, Ljava/util/LinkedHashSet;-><init>()V

    .line 216
    iget-object v0, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->issues:Ljava/util/TreeMap;

    invoke-virtual {v0}, Ljava/util/TreeMap;->descendingMap()Ljava/util/NavigableMap;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/NavigableMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const-string v12, "id"

    if-eqz v11, :cond_12a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/json/JSONArray;

    move v13, v4

    :goto_e5
    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v14

    if-ge v13, v14, :cond_124

    .line 217
    invoke-virtual {v11, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    if-nez v14, :cond_f2

    goto :goto_11c

    :cond_f2
    invoke-virtual {v14, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 218
    iget-object v6, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v7, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v6, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_11c

    invoke-virtual {v10, v15}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11c

    iget-object v3, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    invoke-virtual {v3, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 216
    :cond_11c
    :goto_11c
    add-int/lit8 v13, v13, 0x1

    const/16 v6, 0xf

    const v7, -0xa6a6a2

    goto :goto_e5

    :cond_124
    const/16 v6, 0xf

    const v7, -0xa6a6a2

    goto :goto_d6

    .line 220
    :cond_12a
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "Item:"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 221
    iget-object v0, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_14d
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_19c

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_19b

    .line 222
    :try_start_15f
    new-instance v7, Lorg/json/JSONObject;

    iget-object v11, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v11, v0, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v7, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 223
    iget-object v0, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v13, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v0, v11, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_19a

    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19a

    iget-object v0, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_198
    .catch Ljava/lang/Exception; {:try_start_15f .. :try_end_198} :catch_199

    goto :goto_19a

    .line 224
    :catch_199
    move-exception v0

    :cond_19a
    :goto_19a
    nop

    .line 221
    :cond_19b
    goto :goto_14d

    .line 226
    :cond_19c
    iget-object v0, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1f6

    .line 227
    if-eqz v5, :cond_1ae

    if-nez v8, :cond_1ab

    const-string v0, "\u8fd8\u6ca1\u6709\u8fd9\u4e00\u5929\u7684\u6b63\u5f0f\u65e5\u62a5\u3002\u8fde\u63a5\u540c\u6b65\u540e\uff0c\u65e5\u62a5\u4f1a\u663e\u793a\u5728\u8fd9\u91cc\u3002"

    goto :goto_1b0

    :cond_1ab
    const-string v0, "\u8fd9\u4e00\u5929\u6ca1\u6709\u503c\u5f97\u62a5\u9053\u7684\u65b0\u6d88\u606f\u3002"

    goto :goto_1b0

    .line 228
    :cond_1ae
    const-string v0, "\u8fd8\u6ca1\u6709\u6536\u85cf\u3002"

    .line 229
    :goto_1b0
    if-eqz v5, :cond_1cf

    if-nez v8, :cond_1cf

    .line 230
    iget-object v3, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    if-nez v3, :cond_1bb

    const-string v0, "\u7ed1\u5b9a\u624b\u673a\u540e\uff0c\u5373\u53ef\u6536\u5230\u6b63\u5f0f\u65e5\u62a5\u3002"

    goto :goto_1cf

    .line 231
    :cond_1bb
    iget-object v3, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1cf

    iget-object v2, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->syncStatus:Ljava/lang/String;

    const-string v3, "\u5df2\u540c\u6b65"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1cf

    const-string v0, "\u8fd9\u4e00\u5929\u6ca1\u6709\u5f52\u6863\u7684\u6b63\u5f0f\u65e5\u62a5\u3002"

    .line 233
    :cond_1cf
    :goto_1cf
    iget-object v2, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    const v6, -0xa6a6a2

    invoke-direct {v1, v0, v3, v6, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v6, 0x1e

    invoke-direct {v1, v2, v0, v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 234
    if-eqz v5, :cond_1f5

    iget-object v0, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    if-nez v0, :cond_1f5

    iget-object v0, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    new-instance v2, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda51;

    invoke-direct {v2, v1}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda51;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    const-string v5, "\u7ed1\u5b9a\u624b\u673a"

    invoke-direct {v1, v5, v4, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {v1, v0, v2, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 235
    :cond_1f5
    return-void

    .line 237
    :cond_1f6
    const/4 v0, -0x2

    const-string v2, "topic"

    if-eqz v5, :cond_271

    .line 238
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    .line 239
    const-string v5, "\u5168\u90e8"

    invoke-virtual {v3, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    iget-object v6, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_20b
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_221

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lorg/json/JSONObject;

    const-string v8, "\u672a\u5206\u7c7b"

    invoke-virtual {v7, v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_20b

    .line 240
    :cond_221
    new-instance v6, Landroid/widget/HorizontalScrollView;

    invoke-direct {v6, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v4}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 241
    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 242
    invoke-virtual {v3}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_234
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_26a

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 243
    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_248

    move-object v10, v9

    goto :goto_249

    :cond_248
    move-object v10, v8

    .line 244
    :goto_249
    iget-object v11, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->category:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    new-instance v12, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda52;

    invoke-direct {v12, v1, v10}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda52;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;)V

    invoke-direct {v1, v8, v11, v12}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v8

    .line 245
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 246
    const/high16 v11, 0x40e00000    # 7.0f

    invoke-direct {v1, v11}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v11

    invoke-virtual {v10, v4, v4, v11, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v7, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 247
    goto :goto_234

    .line 248
    :cond_26a
    iget-object v3, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const/16 v5, 0xc

    invoke-direct {v1, v3, v6, v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 250
    :cond_271
    move v3, v4

    :goto_272
    iget-object v5, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v3, v5, :cond_359

    .line 251
    iget-object v5, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    iget-object v6, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->category:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_29e

    iget-object v6, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->category:Ljava/lang/String;

    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_29e

    const/4 v5, 0x1

    const/16 v7, 0xf

    const v8, -0xa6a6a2

    goto/16 :goto_355

    .line 252
    :cond_29e
    nop

    .line 253
    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    const/16 v9, 0xd
    const v10, -0xa6a6a2
    invoke-direct {v1, v6, v9, v10, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    move-result-object v6

    const-string v7, "title"
    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v7
    const/16 v8, 0x12
    const v9, -0xe7e7e7
    const/4 v10, 0x1
    invoke-direct {v1, v7, v8, v9, v10}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    move-result-object v7

    const-string v8, "summary"
    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v8
    const/16 v9, 0xf
    const v10, -0xa6a6a2
    invoke-direct {v1, v8, v9, v10, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    move-result-object v8

    new-instance v9, Lcom/chatgpt/dailybrief/FavoriteStar;
    invoke-direct {v9, v1}, Lcom/chatgpt/dailybrief/FavoriteStar;-><init>(Landroid/content/Context;)V
    invoke-direct {v1, v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->isFavorite(Lorg/json/JSONObject;)Z
    move-result v10
    invoke-virtual {v9, v10}, Lcom/chatgpt/dailybrief/FavoriteStar;->mark(Z)V
    new-instance v10, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda53;
    invoke-direct {v10, v1, v5, v9}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda53;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Lorg/json/JSONObject;Lcom/chatgpt/dailybrief/FavoriteStar;)V
    invoke-virtual {v9, v10}, Lcom/chatgpt/dailybrief/FavoriteStar;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v1, v6, v7, v8, v9}, Lcom/chatgpt/dailybrief/CompactCard;->create(Landroid/content/Context;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;)Landroid/widget/FrameLayout;
    move-result-object v6

    new-instance v7, Landroid/graphics/drawable/RippleDrawable;
    const v8, 0x20808080
    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;
    move-result-object v8
    const v9, -0xb0b0b
    const/16 v10, 0x14
    invoke-direct {v1, v9, v10}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v9
    const/4 v11, -0x1
    invoke-direct {v1, v11, v10}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;
    move-result-object v10
    invoke-direct {v7, v8, v9, v10}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v6, v7}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 270
    new-instance v5, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda54;

    invoke-direct {v5, v1, v3}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda54;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;I)V

    invoke-virtual {v6, v5}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v5, 0x1

    invoke-virtual {v6, v5}, Landroid/widget/FrameLayout;->setFocusable(Z)V

    .line 271
    iget-object v9, v1, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const/4 v10, 0x7

    invoke-direct {v1, v9, v6, v10}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    const/16 v7, 0xf
    const v8, -0xa6a6a2

    .line 250
    :goto_355
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_272

    .line 273
    :cond_359
    return-void
.end method

.method private drawNotes()V
    .registers 4
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;
    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V
    const-string v0, "GPT \u56de\u590d"
    const-string v1, "\u8fd4\u56de"
    invoke-direct {p0, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->screen(Ljava/lang/String;Ljava/lang/String;)V
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyCenter()Lcom/chatgpt/dailybrief/ReplyCenter;
    move-result-object v0
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;
    invoke-virtual {v0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->list(Landroid/widget/LinearLayout;)V
    return-void
.end method

.method private editNote(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 4

    .line 545
    const-string v0, ""

    invoke-direct {p0, p1, p2, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->editNote(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private editNote(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .registers 15

    .line 547
    const/4 v0, 0x0

    if-nez p2, :cond_5

    move-object v1, v0

    goto :goto_b

    :cond_5
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v1, p2}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 548
    :goto_b
    new-instance v9, Landroid/widget/EditText;

    invoke-direct {v9, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kai:Landroid/graphics/Typeface;

    invoke-virtual {v9, v2}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    const-string v2, "\u5199\u4e0b\u4f60\u7684\u7591\u95ee\u6216\u60f3\u6cd5"

    invoke-virtual {v9, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 549
    const-string v2, ""

    if-nez v1, :cond_20

    move-object v3, v2

    goto :goto_26

    :cond_20
    const-string v3, "text"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_26
    invoke-virtual {v9, v3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v3, 0x3

    invoke-virtual {v9, v3}, Landroid/widget/EditText;->setMinLines(I)V

    const/16 v3, 0x8

    invoke-virtual {v9, v3}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 550
    const v3, 0x800033

    invoke-virtual {v9, v3}, Landroid/widget/EditText;->setGravity(I)V

    .line 551
    const v3, 0x20001

    invoke-virtual {v9, v3}, Landroid/widget/EditText;->setInputType(I)V

    .line 552
    const/4 v3, 0x1

    new-array v3, v3, [Landroid/text/InputFilter;

    new-instance v4, Landroid/text/InputFilter$LengthFilter;

    const/16 v5, 0xbb8

    invoke-direct {v4, v5}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v9, v3}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 553
    if-nez v1, :cond_51

    goto :goto_57

    :cond_51
    const-string p3, "quote"

    invoke-virtual {v1, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    :goto_57
    const/16 v3, 0x640

    invoke-static {p3, v3}, Lcom/chatgpt/dailybrief/NotesStore;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object p3

    .line 554
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    if-nez v1, :cond_67

    const-string v1, "\u5199\u6279\u6ce8"

    goto :goto_69

    :cond_67
    const-string v1, "\u7f16\u8f91\u6279\u6ce8"

    :goto_69
    invoke-virtual {v3, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 555
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_76

    const-string v2, "\u4fdd\u5b58\u53ea\u5199\u5165\u672c\u673a\uff0c\u4e0d\u4f1a\u53d1\u9001\u7ed9 GPT\u3002"

    goto :goto_a1

    .line 556
    :cond_76
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u6240\u9009\u6587\u5b57\uff1a\u300c"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v4, 0xdc

    invoke-static {p3, v4}, Lcom/chatgpt/dailybrief/NotesStore;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v5

    if-le v5, v4, :cond_93

    const-string v2, "\u2026"

    :cond_93
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\u300d\n\u4fdd\u5b58\u53ea\u5199\u5165\u672c\u673a\u3002"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 555
    :goto_a1
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 556
    invoke-virtual {v1, v9}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 557
    const-string v2, "\u53d6\u6d88"

    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u4fdd\u5b58"

    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 558
    const-string v2, "\u4fdd\u5b58\u5e76\u67e5\u770b"

    invoke-virtual {v1, v2, v0}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 559
    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->showKaiDialog(Landroid/app/AlertDialog;)V

    .line 560
    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    new-instance v10, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;

    move-object v2, v10

    move-object v3, p0

    move-object v4, v0

    move-object v5, v9

    move-object v6, p1

    move-object v7, p2

    move-object v8, p3

    invoke-direct/range {v2 .. v8}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda5;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/app/AlertDialog;Landroid/widget/EditText;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 561
    const/4 v1, -0x3

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v1

    new-instance v10, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda6;

    move-object v2, v10

    invoke-direct/range {v2 .. v8}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda6;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/app/AlertDialog;Landroid/widget/EditText;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 562
    return-void
.end method

.method private static findInIssue(Lorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 5

    .line 814
    if-eqz p0, :cond_1f

    const/4 v0, 0x0

    :goto_3
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_1f

    .line 815
    invoke-virtual {p0, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    .line 816
    if-eqz v1, :cond_1c

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    return-object v1

    .line 814
    :cond_1c
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    .line 818
    :cond_1f
    const/4 p0, 0x0

    return-object p0
.end method

.method private fontForDialog(Landroid/view/View;)V
    .registers 4

    .line 418
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_1f

    .line 419
    move-object v0, p1

    check-cast v0, Landroid/widget/TextView;

    .line 420
    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    if-eqz v1, :cond_1a

    invoke-virtual {v0}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Typeface;->isBold()Z

    move-result v1

    if-eqz v1, :cond_1a

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kaiBold:Landroid/graphics/Typeface;

    goto :goto_1c

    :cond_1a
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kai:Landroid/graphics/Typeface;

    :goto_1c
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 422
    :cond_1f
    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_36

    .line 423
    check-cast p1, Landroid/view/ViewGroup;

    .line 424
    const/4 v0, 0x0

    :goto_26
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_36

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->fontForDialog(Landroid/view/View;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_26

    .line 426
    :cond_36
    return-void
.end method

.method private isFavorite(Lorg/json/JSONObject;)Z
    .registers 5

    .line 408
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "saved"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    return p1
.end method

.method private isNotesView()Z
    .registers 3

    .line 431
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    const-string v1, "notes"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    const-string v1, "replies"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    goto :goto_18

    :cond_17
    :goto_17
    const/4 v0, 0x1

    :goto_18
    return v0
.end method

.method private label(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .registers 6

    .line 151
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 152
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 153
    if-eqz p4, :cond_14

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kaiBold:Landroid/graphics/Typeface;

    goto :goto_16

    :cond_14
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kai:Landroid/graphics/Typeface;

    :goto_16
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 154
    const/high16 p1, 0x40400000    # 3.0f

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    const p2, 0x3f8ccccd    # 1.1f

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-object v0
.end method

.method static synthetic lambda$action$1(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 162
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$detail$10()V
    .registers 0

    .line 278
    return-void
.end method

.method static synthetic lambda$draw$7(Landroid/widget/ScrollView;I)V
    .registers 3

    .line 264
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method static synthetic lambda$drawNotes$29()V
    .registers 0

    .line 489
    return-void
.end method

.method static synthetic lambda$noteBubble$33(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 532
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$redrawNotes$22(Landroid/widget/ScrollView;I)V
    .registers 3

    .line 449
    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method static synthetic lambda$topicButton$53(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 871
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private launch(Ljava/lang/String;)V
    .registers 4

    .line 1056
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 1057
    const-string v0, "https"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-virtual {p1}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2a

    invoke-virtual {p1}, Landroid/net/Uri;->getUserInfo()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1d

    goto :goto_2a

    .line 1058
    :cond_1d
    :try_start_1d
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_27
    .catch Landroid/content/ActivityNotFoundException; {:try_start_1d .. :try_end_27} :catch_28

    goto :goto_29

    :catch_28
    move-exception p1

    .line 1059
    :goto_29
    return-void

    .line 1057
    :cond_2a
    :goto_2a
    return-void
.end method

.method private marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V
    .registers 7

    .line 166
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 167
    int-to-float p3, p3

    invoke-direct {p0, p3}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result p3

    iput p3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 168
    return-void
.end method

.method private menu()V
    .registers 9

    .line 992
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    const-string v1, "\u5173\u95ed"

    const-string v2, "\u5bfc\u5165\u6b63\u5f0f\u65e5\u62a5"

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v0, :cond_17

    new-array v0, v3, [Ljava/lang/String;

    const-string v3, "\u7ed1\u5b9a\u624b\u673a"

    aput-object v3, v0, v6

    aput-object v2, v0, v5

    aput-object v1, v0, v4

    goto :goto_35

    .line 993
    :cond_17
    const/4 v0, 0x7

    new-array v0, v0, [Ljava/lang/String;

    const-string v7, "\u68c0\u67e5\u914d\u5bf9\uff0f\u7acb\u5373\u540c\u6b65"

    aput-object v7, v0, v6

    const-string v6, "\u8ba2\u9605\u4e3b\u9898"

    aput-object v6, v0, v5

    const-string v5, "\u7ba1\u7406\u6388\u6743\u8bbe\u5907"

    aput-object v5, v0, v4

    const-string v4, "\u91cd\u65b0\u7ed1\u5b9a\u624b\u673a"

    aput-object v4, v0, v3

    const/4 v3, 0x4

    aput-object v2, v0, v3

    const/4 v2, 0x5

    const-string v3, "\u6e05\u7a7a\u65e5\u62a5"

    aput-object v3, v0, v2

    const/4 v2, 0x6

    aput-object v1, v0, v2

    .line 994
    :goto_35
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u6bcf\u65e5\u7b80\u62a5 2.8.1"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda17;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;[Ljava/lang/String;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1006
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 1007
    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->showKaiDialog(Landroid/app/AlertDialog;)V

    .line 1008
    return-void
.end method

.method private migrateNotes()V
    .registers 8

    .line 434
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 435
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->issues:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const-string v3, "id"

    if-eqz v2, :cond_34

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONArray;

    const/4 v4, 0x0

    :goto_1e
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_f

    .line 436
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 437
    if-eqz v5, :cond_31

    invoke-virtual {v5, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 435
    :cond_31
    add-int/lit8 v4, v4, 0x1

    goto :goto_1e

    .line 439
    :cond_34
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_42
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_76

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const-string v4, "savedItem:"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_5e

    const-string v4, "todoItem:"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_75

    .line 440
    :cond_5e
    :try_start_5e
    new-instance v4, Lorg/json/JSONObject;

    iget-object v5, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v6, ""

    invoke-interface {v5, v2, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 441
    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v4}, Ljava/util/HashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_5e .. :try_end_72} :catch_73

    goto :goto_74

    .line 442
    :catch_73
    move-exception v2

    :goto_74
    nop

    .line 439
    :cond_75
    goto :goto_42

    .line 443
    :cond_76
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v1, v0}, Lcom/chatgpt/dailybrief/NotesStore;->migrate(Ljava/util/Map;)V

    .line 444
    return-void
.end method

.method private nav(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V
    .registers 7

    .line 170
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, 0x0

    invoke-direct {v0, v3, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 171
    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v1, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    return-void
.end method

.method private noteBubble(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;ZZLjava/lang/Runnable;)V
    .registers 14

    .line 509
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 510
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x0

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setAllCaps(Z)V

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kai:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    .line 511
    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setGravity(I)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setSingleLine(Z)V

    .line 512
    const/16 v2, 0xe

    const/4 v3, 0x2

    const/16 v4, 0xa

    invoke-virtual {v0, v4, v2, v1, v3}, Landroid/widget/Button;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 513
    invoke-virtual {v0, p2}, Landroid/widget/Button;->setMinimumWidth(I)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setMinWidth(I)V

    const/high16 v1, 0x42300000    # 44.0f

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinimumHeight(I)V

    .line 514
    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v3, p2, v2, p2}, Landroid/widget/Button;->setPadding(IIII)V

    invoke-virtual {v0, p3}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p5}, Landroid/widget/Button;->setEnabled(Z)V

    .line 516
    new-instance p3, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    .line 517
    const p5, -0x101009e

    filled-new-array {p5}, [I

    move-result-object v2

    const v3, -0x111010

    const v4, -0x1d1d1b

    invoke-direct {p0, v3, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->noteBubbleShape(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {p3, v2, v3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 518
    const v2, 0x10100a7

    filled-new-array {v2}, [I

    move-result-object v3

    .line 519
    const v4, -0xececec

    if-eqz p4, :cond_77

    move v5, v4

    goto :goto_7a

    :cond_77
    const v5, -0x1a1a18

    :goto_7a
    if-eqz p4, :cond_7d

    goto :goto_80

    :cond_7d
    const v4, -0x363632

    .line 518
    :goto_80
    invoke-direct {p0, v5, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->noteBubbleShape(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {p3, v3, v4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 520
    const v3, 0x101009c

    filled-new-array {v3}, [I

    move-result-object v3

    .line 521
    const/4 v4, -0x1

    if-eqz p4, :cond_95

    const v5, -0xd8d8d6

    goto :goto_96

    :cond_95
    move v5, v4

    .line 520
    :goto_96
    const v6, -0x898982

    invoke-direct {p0, v5, v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->noteBubbleShape(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {p3, v3, v5}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 522
    new-array v3, p2, [I

    const v5, -0xd4d4d3

    if-eqz p4, :cond_a9

    move v6, v5

    goto :goto_aa

    :cond_a9
    move v6, v4

    .line 523
    :goto_aa
    if-eqz p4, :cond_ad

    goto :goto_b0

    :cond_ad
    const v5, -0x21211e

    .line 522
    :goto_b0
    invoke-direct {p0, v6, v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->noteBubbleShape(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {p3, v3, v5}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 524
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setBackgroundTintList(Landroid/content/res/ColorStateList;)V

    invoke-virtual {v0, p3}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 525
    new-instance p3, Landroid/content/res/ColorStateList;

    filled-new-array {p5}, [I

    move-result-object p5

    new-array v3, p2, [I

    filled-new-array {p5, v3}, [[I

    move-result-object p5

    .line 526
    if-eqz p4, :cond_cd

    goto :goto_d0

    :cond_cd
    const v4, -0xe7e7e7

    :goto_d0
    const p4, -0x8f8f8c

    filled-new-array {p4, v4}, [I

    move-result-object p4

    invoke-direct {p3, p5, p4}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    .line 525
    invoke-virtual {v0, p3}, Landroid/widget/Button;->setTextColor(Landroid/content/res/ColorStateList;)V

    .line 528
    new-instance p3, Landroid/animation/StateListAnimator;

    invoke-direct {p3}, Landroid/animation/StateListAnimator;-><init>()V

    .line 529
    const p4, 0x101009e

    filled-new-array {p4, v2}, [I

    move-result-object p4

    const p5, 0x3f75c28f    # 0.96f

    const-wide/16 v2, 0x4b

    invoke-direct {p0, v0, p5, v2, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->noteScale(Landroid/view/View;FJ)Landroid/animation/AnimatorSet;

    move-result-object p5

    invoke-virtual {p3, p4, p5}, Landroid/animation/StateListAnimator;->addState([ILandroid/animation/Animator;)V

    .line 530
    new-array p4, p2, [I

    const-wide/16 v2, 0x78

    const/high16 p5, 0x3f800000    # 1.0f

    invoke-direct {p0, v0, p5, v2, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->noteScale(Landroid/view/View;FJ)Landroid/animation/AnimatorSet;

    move-result-object v2

    invoke-virtual {p3, p4, v2}, Landroid/animation/StateListAnimator;->addState([ILandroid/animation/Animator;)V

    .line 531
    invoke-virtual {v0, p3}, Landroid/widget/Button;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    .line 532
    new-instance p3, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda8;

    invoke-direct {p3, p6}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 533
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result p4

    invoke-direct {p3, p2, p4, p5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 534
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    if-lez p2, :cond_124

    const/high16 p2, 0x40c00000    # 6.0f

    invoke-direct {p0, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result p2

    iput p2, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 535
    :cond_124
    invoke-virtual {p1, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 536
    return-void
.end method

.method private noteBubbleShape(II)Landroid/graphics/drawable/GradientDrawable;
    .registers 5

    .line 504
    const/16 v0, 0x16

    invoke-direct {p0, p1, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    .line 505
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1, v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 506
    return-object p1
.end method

.method private noteScale(Landroid/view/View;FJ)Landroid/animation/AnimatorSet;
    .registers 11

    .line 538
    new-instance v0, Landroid/animation/AnimatorSet;

    invoke-direct {v0}, Landroid/animation/AnimatorSet;-><init>()V

    .line 539
    const/4 v1, 0x2

    new-array v1, v1, [Landroid/animation/Animator;

    sget-object v2, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    const/4 v3, 0x1

    new-array v4, v3, [F

    const/4 v5, 0x0

    aput p2, v4, v5

    invoke-static {p1, v2, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    aput-object v2, v1, v5

    sget-object v2, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    new-array v4, v3, [F

    aput p2, v4, v5

    invoke-static {p1, v2, v4}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    aput-object p1, v1, v3

    invoke-virtual {v0, v1}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 540
    invoke-virtual {v0, p3, p4}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    return-object v0
.end method

.method private openCalendar(Ljava/time/YearMonth;Z)V
    .registers 20

    .line 666
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v5

    invoke-direct {v0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v3

    invoke-virtual {v2, v4, v5, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 667
    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 668
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v5, "\u65e5\u62a5\u65e5\u5386"

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    const-string v5, "\u5173\u95ed"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    .line 669
    new-instance v5, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda13;

    invoke-direct {v5, v0, v4, v1}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda13;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/app/AlertDialog;Ljava/time/YearMonth;)V

    const-string v6, "\u4e0a\u6708"

    const/4 v7, 0x0

    invoke-direct {v0, v6, v7, v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    invoke-direct {v0, v3, v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->nav(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 670
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual/range {p1 .. p1}, Ljava/time/YearMonth;->getYear()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u5e74 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual/range {p1 .. p1}, Ljava/time/YearMonth;->getMonthValue()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " \u6708"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x10

    const v8, -0xe7e7e7

    const/4 v9, 0x1

    invoke-direct {v0, v5, v6, v8, v9}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 671
    const/16 v6, 0x11

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setGravity(I)V

    invoke-direct {v0, v3, v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->nav(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 672
    new-instance v5, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda14;

    invoke-direct {v5, v0, v4, v1}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda14;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/app/AlertDialog;Ljava/time/YearMonth;)V

    const-string v6, "\u4e0b\u6708"

    invoke-direct {v0, v6, v7, v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    .line 673
    invoke-static {}, Lcom/chatgpt/dailybrief/ReaderActivity;->today()Ljava/time/LocalDate;

    move-result-object v6

    invoke-static {v6}, Ljava/time/YearMonth;->from(Ljava/time/temporal/TemporalAccessor;)Ljava/time/YearMonth;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/time/YearMonth;->isBefore(Ljava/time/YearMonth;)Z

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEnabled(Z)V

    if-nez v6, :cond_a6

    const v6, 0x3ecccccd    # 0.4f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setAlpha(F)V

    .line 674
    :cond_a6
    invoke-direct {v0, v3, v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->nav(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 675
    new-instance v3, Landroid/widget/GridLayout;

    invoke-direct {v3, v0}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x7

    invoke-virtual {v3, v5}, Landroid/widget/GridLayout;->setColumnCount(I)V

    .line 676
    const/16 v6, 0x8

    invoke-direct {v0, v2, v3, v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 677
    const-string v15, "\u516d"

    const-string v16, "\u65e5"

    const-string v10, "\u4e00"

    const-string v11, "\u4e8c"

    const-string v12, "\u4e09"

    const-string v13, "\u56db"

    const-string v14, "\u4e94"

    filled-new-array/range {v10 .. v16}, [Ljava/lang/String;

    move-result-object v2

    move v6, v7

    :goto_ca
    const v8, -0xa6a6a2

    const/16 v10, 0xe

    if-ge v6, v5, :cond_dd

    aget-object v11, v2, v6

    invoke-direct {v0, v11, v10, v8, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-direct {v0, v3, v8}, Lcom/chatgpt/dailybrief/ReaderActivity;->cell(Landroid/widget/GridLayout;Landroid/widget/TextView;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_ca

    .line 678
    :cond_dd
    move v2, v9

    :goto_de
    invoke-virtual {v1, v9}, Ljava/time/YearMonth;->atDay(I)Ljava/time/LocalDate;

    move-result-object v5

    invoke-virtual {v5}, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;

    move-result-object v5

    invoke-virtual {v5}, Ljava/time/DayOfWeek;->getValue()I

    move-result v5

    const-string v6, ""

    if-ge v2, v5, :cond_f8

    invoke-direct {v0, v6, v10, v8, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-direct {v0, v3, v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->cell(Landroid/widget/GridLayout;Landroid/widget/TextView;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_de

    .line 679
    :cond_f8
    move v2, v9

    :goto_f9
    invoke-virtual/range {p1 .. p1}, Ljava/time/YearMonth;->lengthOfMonth()I

    move-result v5

    if-gt v2, v5, :cond_192

    .line 680
    invoke-virtual {v1, v2}, Ljava/time/YearMonth;->atDay(I)Ljava/time/LocalDate;

    move-result-object v5

    invoke-static {}, Lcom/chatgpt/dailybrief/ReaderActivity;->today()Ljava/time/LocalDate;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z

    move-result v8

    xor-int/2addr v8, v9

    iget-object v10, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->issues:Ljava/util/TreeMap;

    invoke-virtual {v10, v5}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_12d

    iget-object v10, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->knownDays:Ljava/util/HashMap;

    invoke-virtual {v10, v1}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_12b

    iget-object v10, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->knownDays:Ljava/util/HashMap;

    invoke-virtual {v10, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/HashSet;

    invoke-virtual {v10, v5}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_12b

    goto :goto_12d

    :cond_12b
    move v10, v7

    goto :goto_12e

    :cond_12d
    :goto_12d
    move v10, v9

    .line 681
    :goto_12e
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    if-eqz v10, :cond_140

    const-string v12, "\u00b7"

    goto :goto_141

    :cond_140
    move-object v12, v6

    :goto_141
    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    iget-object v12, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->calendarSelection:Ljava/time/LocalDate;

    if-nez v12, :cond_150

    iget-object v12, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->date:Ljava/time/LocalDate;

    goto :goto_152

    :cond_150
    iget-object v12, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->calendarSelection:Ljava/time/LocalDate;

    :goto_152
    invoke-virtual {v5, v12}, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z

    move-result v12

    new-instance v13, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda15;

    invoke-direct {v13, v0, v5, v4}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda15;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/time/LocalDate;Landroid/app/AlertDialog;)V

    invoke-direct {v0, v11, v12, v13}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v11

    .line 684
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5}, Ljava/time/LocalDate;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    if-eqz v10, :cond_171

    const-string v10, "\uff0c\u6709\u65e5\u62a5"

    goto :goto_172

    :cond_171
    move-object v10, v6

    :goto_172
    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 685
    invoke-virtual {v11, v7, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v11, v8}, Landroid/widget/TextView;->setEnabled(Z)V

    if-nez v8, :cond_18b

    const v5, 0x3ea3d70a    # 0.32f

    invoke-virtual {v11, v5}, Landroid/widget/TextView;->setAlpha(F)V

    :cond_18b
    invoke-direct {v0, v3, v11}, Lcom/chatgpt/dailybrief/ReaderActivity;->cell(Landroid/widget/GridLayout;Landroid/widget/TextView;)V

    .line 679
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_f9

    .line 687
    :cond_192
    invoke-direct {v0, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->showKaiDialog(Landroid/app/AlertDialog;)V

    .line 688
    if-eqz p2, :cond_1b6

    iget-object v2, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    if-eqz v2, :cond_1b6

    .line 689
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/v1/archive?month="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda16;

    invoke-direct {v3, v0, v1, v4}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda16;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/time/YearMonth;Landroid/app/AlertDialog;)V

    invoke-direct {v0, v2, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->pull(Ljava/lang/String;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;)V

    .line 701
    :cond_1b6
    return-void
.end method

.method private openNoteArticle(Lorg/json/JSONObject;)V
    .registers 3

    .line 543
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x0

    iput p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->detail()V

    .line 544
    return-void
.end method

.method private pairPhone()V
    .registers 3

    .line 721
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncing:Z

    .line 722
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->network:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda3;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 736
    return-void
.end method

.method private preserveCollections()V
    .registers 13

    .line 739
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->migrateNotes()V

    .line 740
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 741
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->issues:Ljava/util/TreeMap;

    invoke-virtual {v1}, Ljava/util/TreeMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_13
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONArray;

    const/4 v3, 0x0

    move v4, v3

    :goto_21
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_13

    .line 742
    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-nez v5, :cond_2e

    goto :goto_7a

    .line 743
    :cond_2e
    const-string v6, "id"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 744
    const-string v7, "saved"

    filled-new-array {v7}, [Ljava/lang/String;

    move-result-object v7

    move v8, v3

    :goto_3b
    const/4 v9, 0x1

    if-ge v8, v9, :cond_7a

    aget-object v9, v7, v8

    .line 745
    iget-object v10, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v10, v11, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v10

    if-eqz v10, :cond_77

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "Item:"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v0, v9, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 744
    :cond_77
    add-int/lit8 v8, v8, 0x1

    goto :goto_3b

    .line 741
    :cond_7a
    :goto_7a
    add-int/lit8 v4, v4, 0x1

    goto :goto_21

    .line 747
    :cond_7d
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 748
    return-void
.end method

.method private proseSections(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
    .registers 13

    .line 354
    const-string v0, "sections"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 355
    if-eqz v0, :cond_5d

    const/4 v1, 0x0

    :goto_9
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_5d

    .line 356
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_16

    goto :goto_5a

    .line 357
    :cond_16
    const-string v3, "heading"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const v8, -0xe7e7e7

    const/4 v9, 0x1

    const/16 v7, 0x13

    move-object v4, p0

    move-object v5, p2

    invoke-direct/range {v4 .. v9}, Lcom/chatgpt/dailybrief/ReaderActivity;->selectable(Lorg/json/JSONObject;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0xe

    invoke-direct {p0, p1, v3, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 358
    const-string v3, "text"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x0

    const/16 v7, 0x11

    move-object v4, p0

    invoke-direct/range {v4 .. v9}, Lcom/chatgpt/dailybrief/ReaderActivity;->selectable(Lorg/json/JSONObject;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x5

    invoke-direct {p0, p1, v3, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 359
    const-string v3, "formula"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_5a

    .line 360
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const v3, -0xe7e7e7

    invoke-static {p0, v2, v3}, Lcom/chatgpt/dailybrief/CanvasFormula;->block(Landroid/content/Context;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v2

    const/4 v3, 0x7

    invoke-direct {p0, p1, v2, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 355
    :cond_5a
    :goto_5a
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 362
    :cond_5d
    const-string v0, "detail"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7e

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v6, -0xe7e7e7

    const/4 v7, 0x0

    const/16 v5, 0x11

    move-object v2, p0

    move-object v3, p2

    invoke-direct/range {v2 .. v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->selectable(Lorg/json/JSONObject;Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    const/16 v0, 0xc

    invoke-direct {p0, p1, p2, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 363
    :cond_7e
    return-void
.end method

.method private pull(Ljava/lang/String;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;)V
    .registers 4

    .line 708
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->request(Ljava/lang/String;Lorg/json/JSONObject;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;)V

    return-void
.end method

.method private readDate(Ljava/time/LocalDate;)V
    .registers 4

    .line 787
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    if-nez v0, :cond_5

    return-void

    .line 788
    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/v1/archive?day="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda22;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/time/LocalDate;)V

    invoke-direct {p0, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->pull(Ljava/lang/String;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;)V

    .line 798
    return-void
.end method

.method private redrawNotes()V
    .registers 4

    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyRefresh()Z
    move-result v0
    if-eqz v0, :reply_continue
    return-void
    :reply_continue

    .line 446
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->visibleNotes()Z

    move-result v0

    if-nez v0, :cond_7

    return-void

    .line 447
    :cond_7
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->screenScroll:Landroid/widget/ScrollView;

    if-nez v0, :cond_d

    const/4 v0, 0x0

    goto :goto_13

    :cond_d
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->screenScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v0

    .line 448
    :goto_13
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->drawNotes()V

    .line 449
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->screenScroll:Landroid/widget/ScrollView;

    new-instance v2, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda40;

    invoke-direct {v2, v1, v0}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda40;-><init>(Landroid/widget/ScrollView;I)V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 450
    return-void
.end method

.method private refresh(Z)V
    .registers 3

    .line 770
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    if-nez v0, :cond_a

    if-eqz p1, :cond_9

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->pairPhone()V

    :cond_9
    return-void

    .line 771
    :cond_a
    iget-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncing:Z

    if-eqz v0, :cond_f

    return-void

    .line 772
    :cond_f
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncing:Z

    .line 773
    new-instance v0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda19;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Z)V

    const-string p1, "/v1/feed"

    invoke-direct {p0, p1, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->pull(Ljava/lang/String;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;)V

    .line 785
    return-void
.end method

.method private refreshOpenArticle()V
    .registers 6

    .line 800
    iget v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    if-ltz v0, :cond_82

    iget v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lt v0, v1, :cond_10

    goto/16 :goto_82

    .line 801
    :cond_10
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    iget v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    .line 802
    const-string v1, "id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 803
    nop

    .line 804
    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    const-string v3, "today"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_59

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    const-string v3, "archive"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_36

    goto :goto_59

    .line 805
    :cond_36
    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->issues:Ljava/util/TreeMap;

    invoke-virtual {v2}, Ljava/util/TreeMap;->descendingMap()Ljava/util/NavigableMap;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/NavigableMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_45
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_67

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONArray;

    .line 806
    invoke-static {v3, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->findInIssue(Lorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_58

    goto :goto_67

    .line 807
    :cond_58
    goto :goto_45

    .line 804
    :cond_59
    :goto_59
    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->issues:Ljava/util/TreeMap;

    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->date:Ljava/time/LocalDate;

    invoke-virtual {v2, v3}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONArray;

    invoke-static {v2, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->findInIssue(Lorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 808
    :cond_67
    :goto_67
    if-eqz v3, :cond_81

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_81

    .line 809
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->current:Ljava/util/ArrayList;

    iget v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    invoke-virtual {v0, v1, v3}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 810
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->detail()V

    .line 812
    :cond_81
    return-void

    .line 800
    :cond_82
    :goto_82
    return-void
.end method

.method private request(Ljava/lang/String;Lorg/json/JSONObject;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;)V
    .registers 12

    .line 710
    iget-object v4, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    .line 711
    if-eqz v4, :cond_1d

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->network:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v0

    if-eqz v0, :cond_d

    goto :goto_1d

    .line 712
    :cond_d
    iget-object v6, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->network:Ljava/util/concurrent/ExecutorService;

    new-instance v7, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda11;

    move-object v0, v7

    move-object v1, p0

    move-object v2, p2

    move-object v3, p1

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda11;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;)V

    invoke-interface {v6, v7}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 719
    return-void

    .line 711
    :cond_1d
    :goto_1d
    new-instance p1, Lcom/chatgpt/dailybrief/PrivateSync$Result;

    const/16 p2, 0x191

    const/4 v0, 0x0

    invoke-direct {p1, p2, v0}, Lcom/chatgpt/dailybrief/PrivateSync$Result;-><init>(ILorg/json/JSONObject;)V

    invoke-interface {p3, p1}, Lcom/chatgpt/dailybrief/ReaderActivity$Receive;->apply(Lcom/chatgpt/dailybrief/PrivateSync$Result;)V

    return-void
.end method

.method private round(II)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 138
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 139
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p2

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private row()Landroid/widget/LinearLayout;
    .registers 3

    .line 146
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 147
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 148
    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method private saveNoteDialog(Landroid/app/AlertDialog;Landroid/widget/EditText;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 16

    .line 564
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 565
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_18

    const-string p1, "\u8bf7\u586b\u5199\u6279\u6ce8\u3002"

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 566
    :cond_18
    if-nez p4, :cond_1f

    invoke-static {}, Lcom/chatgpt/dailybrief/NotesStore;->uuid()Ljava/lang/String;

    move-result-object p2

    goto :goto_20

    :cond_1f
    move-object p2, p4

    .line 567
    :goto_20
    if-nez p4, :cond_24

    const/4 v0, 0x0

    goto :goto_2a

    :cond_24
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v0, p4}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 568
    :goto_2a
    if-eqz p4, :cond_3f

    if-eqz v0, :cond_36

    const-string p4, "deleted"

    invoke-virtual {v0, p4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_3f

    :cond_36
    const-string p2, "\u8fd9\u6761\u6279\u6ce8\u5df2\u7ecf\u5220\u9664\u3002"

    invoke-direct {p0, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    return-void

    .line 569
    :cond_3f
    if-eqz v0, :cond_4d

    const-string p4, "text"

    invoke-virtual {v0, p4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v4, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_87

    .line 570
    :cond_4d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    const-string v1, "article"

    const-string v3, "text"

    const-string v5, "quote"

    const-string v7, "updated"

    move-object v2, p3

    move-object v6, p5

    filled-new-array/range {v1 .. v8}, [Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3}, Lcom/chatgpt/dailybrief/NotesStore;->object([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    .line 571
    if-eqz v0, :cond_79

    const-string p4, "ever_sent"

    invoke-virtual {v0, p4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p5

    if-eqz p5, :cond_79

    const/4 p5, 0x1

    invoke-static {p5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p5

    invoke-static {p3, p4, p5}, Lcom/chatgpt/dailybrief/NotesStore;->field(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 572
    :cond_79
    invoke-static {v0, p3}, Lcom/chatgpt/dailybrief/ReplyCenter;->keepConversation(Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    iget-object p4, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {p4, p2, p3}, Lcom/chatgpt/dailybrief/NotesStore;->save(Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result p2

    if-nez p2, :cond_87

    const-string p1, "\u672a\u80fd\u4fdd\u5b58\u6279\u6ce8\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 574
    :cond_87
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    .line 575
    if-eqz p6, :cond_92

    const-string p1, "notes"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->switchTo(Ljava/lang/String;)V

    goto :goto_a3

    :cond_92
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->visibleNotes()Z

    move-result p1

    if-eqz p1, :cond_9c

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->redrawNotes()V

    goto :goto_a3

    :cond_9c
    iget p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    if-ltz p1, :cond_a3

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->detail()V

    .line 576
    :cond_a3
    :goto_a3
    const-string p1, "\u6279\u6ce8\u5df2\u4fdd\u5b58\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 577
    return-void
.end method

.method private saveTopics(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;IIJLjava/lang/String;)V
    .registers 16

    .line 943
    const-string v0, "name"

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicSaveInProgress()Z

    move-result v1

    if-eqz v1, :cond_9

    return-void

    .line 945
    :cond_9
    :try_start_9
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "topics"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "rev"

    invoke-virtual {p1, v1, p6, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object p1

    .line 946
    if-eqz p2, :cond_53

    .line 947
    const-string p6, "topic_description"

    new-instance p7, Lorg/json/JSONObject;

    invoke-direct {p7}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p7, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p7

    const-string v1, "text"

    invoke-virtual {p7, v1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p7

    invoke-virtual {p1, p6, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 948
    const-string p6, "topic_policy"

    new-instance p7, Lorg/json/JSONObject;

    invoke-direct {p7}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {p7, v0, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p7

    const-string v0, "priority"

    invoke-virtual {p7, v0, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p7

    const-string v0, "max_items"

    .line 949
    if-gez p5, :cond_48

    sget-object v1, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    goto :goto_4c

    :cond_48
    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    :goto_4c
    invoke-virtual {p7, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p7

    .line 948
    invoke-virtual {p1, p6, p7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 951
    :cond_53
    const/4 p6, 0x1

    iput-boolean p6, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->changing:Z

    const-string p6, "/v1/topics"

    new-instance p7, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;

    move-object v0, p7

    move-object v1, p0

    move-object v2, p2

    move-object v3, p8

    move-object v4, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda4;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    invoke-direct {p0, p6, p1, p7}, Lcom/chatgpt/dailybrief/ReaderActivity;->request(Ljava/lang/String;Lorg/json/JSONObject;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;)V
    :try_end_67
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_67} :catch_68

    .line 970
    goto :goto_71

    :catch_68
    move-exception p1

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->changing:Z

    const-string p1, "\u672a\u80fd\u4fdd\u5b58\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 971
    :goto_71
    return-void
.end method

.method private screen(Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    .line 177
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->cancelImageWork()V

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->closeMath()V

    .line 178
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->top:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->top:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41980000    # 19.0f

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-direct {p0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {p0, v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41100000    # 9.0f

    invoke-direct {p0, v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v6

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 179
    const/16 v0, 0x17

    const v2, -0xe7e7e7

    const/4 v4, 0x1

    invoke-direct {p0, p1, v0, v2, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 180
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->top:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, 0x0

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v2, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    iget-boolean p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopics:Z

    const-string v0, "archive"

    if-nez p1, :cond_65

    iget p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    if-gez p1, :cond_65

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_54

    goto :goto_65

    .line 183
    :cond_54
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->top:Landroid/widget/LinearLayout;

    new-instance p2, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda42;

    invoke-direct {p2, p0}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda42;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    const-string v2, "\u83dc\u5355"

    invoke-direct {p0, v2, v5, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_73

    .line 182
    :cond_65
    :goto_65
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->top:Landroid/widget/LinearLayout;

    new-instance v2, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda41;

    invoke-direct {v2, p0}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda41;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    invoke-direct {p0, p2, v5, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 184
    :goto_73
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->column()Landroid/widget/LinearLayout;

    move-result-object p1

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 185
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setFitsSystemWindows(Z)V

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->top:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 186
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->screenScroll:Landroid/widget/ScrollView;

    .line 187
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v4

    iput-object v4, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v1

    const/high16 v8, 0x41900000    # 18.0f

    invoke-direct {p0, v8}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v8

    invoke-virtual {v4, v6, v3, v1, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 188
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, p2, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->row()Landroid/widget/LinearLayout;

    move-result-object p2

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->bar:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->bar:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v1

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v4

    invoke-virtual {p2, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->bar:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 190
    iget-boolean p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopics:Z

    if-nez p2, :cond_13e

    iget p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    if-gez p2, :cond_13e

    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_13e

    .line 191
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->bar:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    const-string v1, "today"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda43;

    invoke-direct {v1, p0}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda43;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    const-string v2, "\u4eca\u65e5"

    invoke-direct {p0, v2, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->nav(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 192
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->bar:Landroid/widget/LinearLayout;

    new-instance v0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda44;

    invoke-direct {v0, p0}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda44;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    const-string v1, "\u65e5\u5386"

    invoke-direct {p0, v1, v5, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->nav(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 193
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->bar:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    const-string v1, "saved"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda45;

    invoke-direct {v1, p0}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda45;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    const-string v2, "\u6536\u85cf"

    invoke-direct {p0, v2, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->nav(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 194
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->bar:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->isNotesView()Z

    move-result v0

    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda46;

    invoke-direct {v1, p0}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda46;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    const-string v2, "\u6279\u6ce8"

    invoke-direct {p0, v2, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v0

    invoke-direct {p0, p2, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->nav(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 196
    :cond_13e
    invoke-virtual {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->setContentView(Landroid/view/View;)V

    .line 197
    return-void
.end method

.method private selectable(Lorg/json/JSONObject;Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .registers 6

    .line 319
    invoke-direct {p0, p2, p3, p4, p5}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 320
    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 321
    sget-object p3, Landroid/view/textclassifier/TextClassifier;->NO_OP:Landroid/view/textclassifier/TextClassifier;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextClassifier(Landroid/view/textclassifier/TextClassifier;)V

    .line 322
    new-instance p3, Lcom/chatgpt/dailybrief/ReaderActivity$3;

    invoke-direct {p3, p0, p2, p1}, Lcom/chatgpt/dailybrief/ReaderActivity$3;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/TextView;Lorg/json/JSONObject;)V

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setCustomSelectionActionModeCallback(Landroid/view/ActionMode$Callback;)V

    .line 337
    return-object p2
.end method

.method private showArticleImages(Lorg/json/JSONArray;)V
    .registers 18

    .line 365
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-nez v1, :cond_7

    return-void

    .line 366
    :cond_7
    iget v2, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->imageScreen:I

    .line 367
    invoke-virtual/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v4, 0x42180000    # 38.0f

    invoke-direct {v0, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v4

    sub-int/2addr v3, v4

    const/16 v4, 0x640

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/16 v4, 0x140

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 368
    nop

    .line 369
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_29
    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v5, v7, :cond_176

    const/4 v7, 0x3

    if-ge v6, v7, :cond_176

    .line 370
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 371
    if-nez v8, :cond_39

    goto :goto_47

    .line 372
    :cond_39
    const-string v9, "url"

    const-string v10, ""

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 373
    invoke-static {v9}, Lcom/chatgpt/dailybrief/ArticleImages;->validHttps(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_4a

    .line 369
    :goto_47
    const/4 v1, 0x0

    goto/16 :goto_170

    .line 374
    :cond_4a
    const-string v11, "caption"

    invoke-virtual {v8, v11, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 375
    const-string v12, "source"

    invoke-virtual {v8, v12, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 376
    const-string v13, "source_url"

    invoke-virtual {v8, v13, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 377
    add-int/lit8 v10, v6, 0x1

    const v13, -0xe7e7e7

    const/4 v14, 0x1

    if-nez v6, :cond_73

    iget-object v6, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const-string v15, "\u914d\u56fe"

    const/16 v7, 0x12

    invoke-direct {v0, v15, v7, v13, v14}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v7

    const/16 v15, 0x10

    invoke-direct {v0, v6, v7, v15}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 378
    :cond_73
    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 379
    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {v0, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v15

    invoke-direct {v0, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v13

    invoke-direct {v0, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v7

    invoke-virtual {v6, v15, v13, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 380
    const/16 v4, 0x13

    const v7, -0xb0b0b

    invoke-direct {v0, v7, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 381
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 382
    invoke-virtual {v4, v14}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 383
    const/high16 v13, 0x43d70000    # 430.0f

    invoke-direct {v0, v13}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v13

    invoke-virtual {v4, v13}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 384
    sget-object v13, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v13}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 385
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-eqz v13, :cond_b7

    const-string v13, "\u65b0\u95fb\u914d\u56fe"

    goto :goto_b8

    :cond_b7
    move-object v13, v11

    :goto_b8
    invoke-virtual {v4, v13}, Landroid/widget/ImageView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 386
    const/16 v13, 0xc

    invoke-direct {v0, v7, v13}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v4, v14}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 387
    const/16 v7, 0x8

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 388
    const/4 v13, 0x0

    invoke-direct {v0, v6, v4, v13}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 389
    const-string v14, "\u6b63\u5728\u52a0\u8f7d\u914d\u56fe\u2026"

    const/16 v15, 0xe

    const v7, -0xa6a6a2

    invoke-direct {v0, v14, v15, v7, v13}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v14

    .line 390
    const/16 v7, 0x11

    invoke-virtual {v14, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 391
    const/high16 v7, 0x42280000    # 42.0f

    invoke-direct {v0, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v7

    invoke-virtual {v14, v7}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-direct {v0, v6, v14, v13}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 392
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    const/4 v13, 0x5

    if-nez v7, :cond_fe

    const/4 v1, 0x0

    const v7, -0xe7e7e7

    invoke-direct {v0, v11, v15, v7, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-direct {v0, v6, v7, v13}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 393
    :cond_fe
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_125

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u56fe\u7247\u6765\u6e90\uff1a"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v7, 0xd

    const v11, -0xa6a6a2

    const/4 v12, 0x0

    invoke-direct {v0, v1, v7, v11, v12}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v7, 0x3

    invoke-direct {v0, v6, v1, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 394
    :cond_125
    invoke-static {v8}, Lcom/chatgpt/dailybrief/ArticleImages;->validHttps(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13a

    .line 395
    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda28;

    invoke-direct {v1, v0, v8}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda28;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;)V

    const-string v7, "\u67e5\u770b\u56fe\u7247\u51fa\u5904"

    const/4 v8, 0x0

    invoke-direct {v0, v7, v8, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {v0, v6, v1, v13}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 396
    :cond_13a
    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const/16 v7, 0xa

    invoke-direct {v0, v1, v6, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 397
    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->images:Lcom/chatgpt/dailybrief/ArticleImages;

    invoke-virtual {v1, v9}, Lcom/chatgpt/dailybrief/ArticleImages;->cached(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 398
    if-eqz v1, :cond_156

    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/4 v1, 0x0

    invoke-virtual {v4, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    const/16 v4, 0x8

    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_16f

    .line 399
    :cond_156
    const/4 v1, 0x0

    iget-object v6, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->images:Lcom/chatgpt/dailybrief/ArticleImages;

    new-instance v7, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda29;

    invoke-direct {v7, v0, v2, v4, v14}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda29;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;ILandroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-virtual {v6, v9, v3, v7}, Lcom/chatgpt/dailybrief/ArticleImages;->submit(Ljava/lang/String;ILcom/chatgpt/dailybrief/ArticleImages$Ready;)Ljava/util/concurrent/Future;

    move-result-object v4

    .line 404
    if-eqz v4, :cond_16a

    iget-object v6, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->pendingImages:Ljava/util/ArrayList;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_16f

    .line 405
    :cond_16a
    const-string v4, "\u56fe\u7247\u6682\u4e0d\u53ef\u7528\uff0c\u6b63\u6587\u4ecd\u53ef\u9605\u8bfb\u3002"

    invoke-virtual {v14, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 369
    :goto_16f
    move v6, v10

    :goto_170
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v1, p1

    goto/16 :goto_29

    .line 407
    :cond_176
    return-void
.end method

.method private showArticleNotes(Lorg/json/JSONObject;)V
    .registers 14

    .line 340
    nop

    .line 341
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-static {v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->roots(Lcom/chatgpt/dailybrief/NotesStore;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x1

    move v2, v1

    :cond_d
    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_d6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 342
    iget-object v4, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v4, v3}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "article"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 343
    const-string v6, "deleted"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_d

    if-eqz v5, :cond_d

    const-string v6, "id"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_40

    goto :goto_d

    .line 344
    :cond_40
    const v5, -0xe7e7e7

    const/4 v6, 0x0

    if-eqz v2, :cond_54

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const-string v7, "\u672c\u7bc7\u6279\u6ce8"

    const/16 v8, 0x11

    invoke-direct {p0, v7, v8, v5, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-direct {p0, v2, v7, v8}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    move v2, v6

    .line 345
    :cond_54
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v7

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {p0, v8}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {p0, v10}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v10

    invoke-direct {p0, v8}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v8

    const/high16 v11, 0x41100000    # 9.0f

    invoke-direct {p0, v11}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v11

    invoke-virtual {v7, v9, v10, v8, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v8, -0xb0b0b

    const/16 v9, 0x12

    invoke-direct {p0, v8, v9}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 346
    const-string v8, "quote"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 347
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_ae

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u6458\u5f55\uff1a\u300c"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "\u300d"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/16 v9, 0xe

    const v10, -0xa6a6a2

    invoke-direct {p0, v8, v9, v10, v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-direct {p0, v7, v8, v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 348
    :cond_ae
    const-string v8, "text"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v8, 0x10

    invoke-direct {p0, v4, v8, v5, v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    const/4 v5, 0x4

    invoke-direct {p0, v7, v4, v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 349
    new-instance v4, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda47;

    invoke-direct {v4, p0, p1, v3}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda47;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    const-string v3, "\u7f16\u8f91\u8fd9\u6761\u6279\u6ce8"

    invoke-direct {p0, v3, v6, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->action(Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x5

    invoke-direct {p0, v7, v3, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 350
    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const/16 v4, 0x8

    invoke-direct {p0, v3, v7, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 351
    goto/16 :goto_d

    .line 352
    :cond_d6
    return-void
.end method

.method private showCalendar(Ljava/time/YearMonth;)V
    .registers 3

    .line 664
    const/4 v0, 0x1

    invoke-direct {p0, p1, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->openCalendar(Ljava/time/YearMonth;Z)V

    return-void
.end method

.method private showImportError()V
    .registers 3

    .line 1031
    const-string v0, "\u65e0\u6cd5\u8bfb\u53d6\u8fd9\u4efd\u65e5\u62a5\u6587\u4ef6\u3002"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private showKaiDialog(Landroid/app/AlertDialog;)V
    .registers 4

    invoke-virtual {p1}, Landroid/app/AlertDialog;->show()V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kai:Landroid/graphics/Typeface;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kaiBold:Landroid/graphics/Typeface;

    invoke-static {p1, v0, v1}, Lcom/chatgpt/dailybrief/DialogStyle;->apply(Landroid/app/AlertDialog;Landroid/graphics/Typeface;Landroid/graphics/Typeface;)V

    return-void
.end method

.method private showSubscriptionList()V
    .registers 15

    .line 879
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopics:Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopicEditor:Z

    .line 880
    const-string v2, "\u8ba2\u9605\u4e3b\u9898"

    const-string v3, "\u8fd4\u56de"

    invoke-direct {p0, v2, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->screen(Ljava/lang/String;Ljava/lang/String;)V

    .line 881
    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    new-instance v3, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda23;

    invoke-direct {v3, p0}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda23;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    const-string v4, "\u65b0\u589e\u4e3b\u9898"

    invoke-direct {p0, v4, v4, v0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicButton(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v3

    const/4 v4, 0x4

    invoke-direct {p0, v2, v3, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 884
    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const-string v3, "\u5df2\u8ba2\u9605"

    const/16 v5, 0x11

    const v6, -0xe7e7e7

    invoke-direct {p0, v3, v5, v6, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v7, 0x12

    invoke-direct {p0, v2, v3, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 885
    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topics:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    const v3, -0xa6a6a2

    if-nez v2, :cond_48

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const-string v7, "\u8fd8\u6ca1\u6709\u8ba2\u9605\u4e3b\u9898\u3002"

    const/16 v8, 0xf

    invoke-direct {p0, v7, v8, v3, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-direct {p0, v2, v7, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 886
    :cond_48
    move v2, v1

    :goto_49
    iget-object v7, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topics:Lorg/json/JSONArray;

    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v2, v7, :cond_141

    .line 887
    iget-object v7, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topics:Lorg/json/JSONArray;

    invoke-virtual {v7, v2}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v7

    .line 888
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v8

    const/high16 v9, 0x41400000    # 12.0f

    invoke-direct {p0, v9}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v10

    const/high16 v11, 0x41000000    # 8.0f

    invoke-direct {p0, v11}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v12

    invoke-direct {p0, v9}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v9

    invoke-direct {p0, v11}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v13

    invoke-virtual {v8, v10, v12, v9, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v9, -0xb0b0b

    const/16 v10, 0x13

    invoke-direct {p0, v9, v10}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 889
    invoke-direct {p0, v7, v5, v6, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v9

    invoke-direct {p0, v8, v9, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 890
    invoke-direct {p0, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicMax(Ljava/lang/String;)I

    move-result v9

    .line 891
    if-nez v9, :cond_8e

    const-string v9, "\u6682\u505c\u63a8\u9001"

    goto :goto_be

    :cond_8e
    if-gez v9, :cond_a5

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v10, Lcom/chatgpt/dailybrief/ReaderActivity;->PRIORITIES:[Ljava/lang/String;

    invoke-direct {p0, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicPriority(Ljava/lang/String;)I

    move-result v12

    sub-int/2addr v12, v0

    aget-object v10, v10, v12

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\u4f18\u5148\u7ea7 \u00b7 \u81ea\u52a8\u5206\u914d"

    goto :goto_b6

    :cond_a5
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u6bcf\u5929\u56fa\u5b9a "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " \u6761"

    :goto_b6
    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 892
    :goto_be
    const/16 v10, 0xd

    invoke-direct {p0, v9, v10, v3, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v9

    const/4 v10, 0x2

    invoke-direct {p0, v8, v9, v10}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 893
    iget-object v9, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topicDescriptions:Lorg/json/JSONObject;

    const-string v10, ""

    invoke-virtual {v9, v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 894
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_df

    const/16 v10, 0xe

    invoke-direct {p0, v9, v10, v3, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v9

    invoke-direct {p0, v8, v9, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 895
    :cond_df
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v9

    .line 896
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v10, v1, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {p0, v11}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 897
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u7f16\u8f91\u4e3b\u9898 "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda24;

    invoke-direct {v12, p0, v7}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda24;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;)V

    const-string v13, "\u7f16\u8f91"

    invoke-direct {p0, v13, v11, v1, v12}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicButton(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v11

    invoke-virtual {v9, v11, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 900
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u5220\u9664\u4e3b\u9898 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda25;

    invoke-direct {v11, p0, v7}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda25;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;)V

    const-string v7, "\u5220\u9664"

    invoke-direct {p0, v7, v10, v1, v11}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicButton(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v7

    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 905
    const/16 v7, 0x8

    invoke-direct {p0, v8, v9, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v9, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    invoke-direct {p0, v9, v8, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 886
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_49

    .line 907
    :cond_141
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 908
    return-void
.end method

.method private showTopicEditor(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .registers 22

    .line 910
    move-object/from16 v9, p0

    move-object/from16 v2, p1

    const/4 v10, 0x1

    iput-boolean v10, v9, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopics:Z

    iput-boolean v10, v9, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopicEditor:Z

    .line 911
    if-nez v2, :cond_e

    const-string v0, "\u65b0\u589e\u4e3b\u9898"

    goto :goto_10

    :cond_e
    const-string v0, "\u7f16\u8f91\u4e3b\u9898"

    :goto_10
    const-string v1, "\u8fd4\u56de\u8ba2\u9605"

    invoke-direct {v9, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->screen(Ljava/lang/String;Ljava/lang/String;)V

    .line 912
    const/16 v0, 0x20

    const-string v1, "\u4f8b\u5982\uff1a\u6570\u5b66\u4e0e\u79d1\u7814"

    const/4 v3, 0x0

    invoke-direct {v9, v3, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicField(ZILjava/lang/String;)Landroid/widget/EditText;

    move-result-object v4

    .line 913
    const/16 v0, 0x1f4

    const-string v1, "\u4f8b\u5982\uff1a\u53ea\u770b\u504f\u5fae\u5206\u65b9\u7a0b\u4e0e\u8c31\u7406\u8bba\u7684\u65b0\u8bba\u6587\uff0c\u4e0d\u770b\u4f1a\u8bae\u901a\u77e5\u3002"

    invoke-direct {v9, v10, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicField(ZILjava/lang/String;)Landroid/widget/EditText;

    move-result-object v5

    .line 914
    move-object/from16 v0, p2

    invoke-virtual {v4, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    move-object/from16 v0, p3

    invoke-virtual {v5, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 915
    const v0, -0xa6a6a2

    if-eqz v2, :cond_54

    iget-object v1, v9, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u6b63\u5728\u7f16\u8f91\uff1a"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xe

    invoke-direct {v9, v6, v7, v0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    const/4 v7, 0x5

    invoke-direct {v9, v1, v6, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 916
    :cond_54
    iget-object v1, v9, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const-string v6, "\u4e3b\u9898\u540d\u79f0"

    const/16 v7, 0xf

    const v8, -0xe7e7e7

    invoke-direct {v9, v6, v7, v8, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v6

    const/16 v11, 0xc

    invoke-direct {v9, v1, v6, v11}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v1, v9, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const/4 v6, 0x4

    invoke-direct {v9, v1, v4, v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 917
    iget-object v1, v9, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const-string v11, "\u4e3b\u9898\u63cf\u8ff0\uff08\u53ef\u9009\uff09"

    invoke-direct {v9, v11, v7, v8, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v11

    const/16 v12, 0xa

    invoke-direct {v9, v1, v11, v12}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    iget-object v1, v9, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    invoke-direct {v9, v1, v5, v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 918
    iget-object v1, v9, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const-string v11, "\u63cf\u8ff0\u60f3\u770b\u548c\u60f3\u6392\u9664\u7684\u5185\u5bb9\uff1b\u7559\u7a7a\u6309\u540d\u79f0\u9009\u7a3f\u3002"

    const/16 v13, 0xd

    invoke-direct {v9, v11, v13, v0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v11

    const/4 v14, 0x3

    invoke-direct {v9, v1, v11, v14}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 919
    sget-object v1, Lcom/chatgpt/dailybrief/ReaderActivity;->PRIORITIES:[Ljava/lang/String;

    add-int/lit8 v11, p4, -0x1

    const-string v14, "\u4f18\u5148\u7ea7"

    invoke-direct {v9, v14, v1, v11}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicChoice(Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    move-result-object v11

    .line 920
    sget-object v1, Lcom/chatgpt/dailybrief/ReaderActivity;->QUANTITIES:[Ljava/lang/String;

    add-int/lit8 v15, p5, 0x1

    const-string v10, "\u6bcf\u65e5\u56fa\u5b9a\u6761\u6570"

    invoke-direct {v9, v10, v1, v15}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicChoice(Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;

    move-result-object v15

    .line 921
    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v0, 0x30

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 922
    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->column()Landroid/widget/LinearLayout;

    move-result-object v13

    .line 923
    invoke-direct {v9, v14, v7, v8, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v14

    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {v9, v0, v11, v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 924
    invoke-direct {v9, v10, v7, v8, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {v9, v13, v15, v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 925
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v6, v3, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v7, 0x41100000    # 9.0f

    invoke-direct {v9, v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 926
    invoke-virtual {v1, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3f99999a    # 1.2f

    invoke-direct {v0, v3, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 927
    iget-object v0, v9, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    invoke-direct {v9, v0, v1, v12}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 928
    iget-object v0, v9, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    const-string v1, "1\u201310 \u6761\u662f\u6bcf\u65e5\u76ee\u6807\uff1b\u5408\u683c\u65b0\u95fb\u4e0d\u8db3\u65f6\u4e0d\u51d1\u6570\u3002\u4f18\u5148\u7ea7\u7528\u4e8e\u81ea\u52a8\u5206\u914d\u3002"

    const/16 v6, 0xd

    const v7, -0xa6a6a2

    invoke-direct {v9, v1, v6, v7, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v3, 0x7

    invoke-direct {v9, v0, v1, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V

    .line 929
    iget-wide v7, v9, Lcom/chatgpt/dailybrief/ReaderActivity;->revision:J

    .line 930
    iget-object v10, v9, Lcom/chatgpt/dailybrief/ReaderActivity;->bar:Landroid/widget/LinearLayout;

    if-nez v2, :cond_102

    const-string v0, "\u6dfb\u52a0\u4e3b\u9898"

    goto :goto_104

    :cond_102
    const-string v0, "\u4fdd\u5b58\u8bbe\u7f6e"

    :goto_104
    move-object v12, v0

    new-instance v13, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;

    move-object v0, v13

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v3, v4

    move-object v4, v5

    move-object v5, v11

    move-object v6, v15

    invoke-direct/range {v0 .. v8}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Spinner;Landroid/widget/Spinner;J)V

    const-string v0, "\u4fdd\u5b58\u4e3b\u9898\u8bbe\u7f6e"

    const/4 v1, 0x1

    invoke-direct {v9, v12, v0, v1, v13}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicButton(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/Button;

    move-result-object v0

    invoke-direct {v9, v10, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->nav(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    .line 940
    iget-object v0, v9, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    iget-object v0, v9, Lcom/chatgpt/dailybrief/ReaderActivity;->main:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->requestFocus()Z

    .line 941
    return-void
.end method

.method private store(Lorg/json/JSONArray;Z)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 1033
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/16 v1, 0x190

    if-gt v0, v1, :cond_ec

    .line 1034
    new-instance v0, Ljava/util/TreeMap;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->issues:Ljava/util/TreeMap;

    invoke-direct {v0, v2}, Ljava/util/TreeMap;-><init>(Ljava/util/SortedMap;)V

    .line 1035
    const/4 v2, 0x0

    move v3, v2

    :goto_11
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    const-string v5, "articles"

    const-string v6, "day"

    if-ge v3, v4, :cond_7f

    .line 1036
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 1037
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;

    move-result-object v6

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    .line 1038
    sget-object v5, Lcom/chatgpt/dailybrief/ReaderActivity;->START:Ljava/time/LocalDate;

    invoke-virtual {v6, v5}, Ljava/time/LocalDate;->isBefore(Ljava/time/chrono/ChronoLocalDate;)Z

    move-result v5

    if-nez v5, :cond_7c

    invoke-static {}, Lcom/chatgpt/dailybrief/ReaderActivity;->today()Ljava/time/LocalDate;

    move-result-object v5

    invoke-virtual {v6, v5}, Ljava/time/LocalDate;->isAfter(Ljava/time/chrono/ChronoLocalDate;)Z

    move-result v5

    if-eqz v5, :cond_3e

    goto :goto_7c

    .line 1039
    :cond_3e
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/16 v7, 0x1e0

    if-gt v5, v7, :cond_76

    .line 1040
    move v5, v2

    :goto_47
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v5, v7, :cond_72

    .line 1041
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 1042
    const-string v8, "id"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6c

    const-string v8, "title"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6c

    .line 1040
    add-int/lit8 v5, v5, 0x1

    goto :goto_47

    .line 1042
    :cond_6c
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 1044
    :cond_72
    invoke-virtual {v0, v6, v4}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7c

    .line 1039
    :cond_76
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1

    .line 1035
    :cond_7c
    :goto_7c
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    .line 1046
    :cond_7f
    if-eqz p2, :cond_da

    .line 1047
    :goto_81
    invoke-virtual {v0}, Ljava/util/TreeMap;->size()I

    move-result p1

    if-le p1, v1, :cond_8b

    invoke-virtual {v0}, Ljava/util/TreeMap;->pollFirstEntry()Ljava/util/Map$Entry;

    goto :goto_81

    .line 1048
    :cond_8b
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    .line 1049
    invoke-virtual {v0}, Ljava/util/TreeMap;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_98
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_bd

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/time/LocalDate;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1}, Ljava/time/LocalDate;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v6, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v0, v1}, Ljava/util/TreeMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v2, v5, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_98

    .line 1050
    :cond_bd
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v1, "issues"

    invoke-virtual {p1}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p1

    if-eqz p1, :cond_d4

    goto :goto_da

    :cond_d4
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    .line 1052
    :cond_da
    :goto_da
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->issues:Ljava/util/TreeMap;

    invoke-virtual {p1}, Ljava/util/TreeMap;->clear()V

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->issues:Ljava/util/TreeMap;

    invoke-virtual {p1, v0}, Ljava/util/TreeMap;->putAll(Ljava/util/Map;)V

    .line 1053
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    if-eqz p1, :cond_eb

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->migrateNotes()V

    .line 1054
    :cond_eb
    return-void

    .line 1033
    :cond_ec
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method private submitNote(Ljava/lang/String;)V
    .registers 20

    .line 588
    move-object/from16 v0, p0

    move-object/from16 v15, p1

    iget-object v1, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v1, v15}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 589
    if-eqz v1, :cond_e7

    const-string v2, "deleted"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_e7

    iget-object v2, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    if-eqz v2, :cond_e7

    iget-object v2, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->noteBusy:Ljava/util/HashSet;

    invoke-virtual {v2, v15}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_22

    goto/16 :goto_e7

    .line 590
    :cond_22
    invoke-static {v1}, Lcom/chatgpt/dailybrief/NotesStore;->copy(Lorg/json/JSONObject;)Lorg/json/JSONObject;

    move-result-object v1

    .line 591
    const-string v2, "article"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_2f

    return-void

    .line 592
    :cond_2f
    const-string v3, "request_id"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_40

    invoke-static {}, Lcom/chatgpt/dailybrief/NotesStore;->uuid()Ljava/lang/String;

    move-result-object v4

    goto :goto_44

    :cond_40
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_44
    move-object v14, v4

    .line 593
    invoke-static {v1, v3, v14}, Lcom/chatgpt/dailybrief/NotesStore;->field(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    const-string v3, "status"

    const-string v4, "retry"

    invoke-static {v1, v3, v4}, Lcom/chatgpt/dailybrief/NotesStore;->field(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 594
    const/4 v3, 0x1

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    const-string v4, "ever_sent"

    invoke-static {v1, v4, v3}, Lcom/chatgpt/dailybrief/NotesStore;->field(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/Object;)V

    .line 595
    iget-object v3, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v3, v15, v1}, Lcom/chatgpt/dailybrief/NotesStore;->save(Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result v3

    if-nez v3, :cond_67

    const-string v1, "\u672a\u80fd\u4fdd\u5b58\u53d1\u9001\u72b6\u6001\uff0c\u95ee\u9898\u6ca1\u6709\u53d1\u9001\u3002"

    invoke-direct {v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 596
    :cond_67
    nop

    .line 597
    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x384

    invoke-static {v3, v4}, Lcom/chatgpt/dailybrief/NotesStore;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v6

    .line 598
    const-string v3, "title"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x8c

    invoke-static {v3, v4}, Lcom/chatgpt/dailybrief/NotesStore;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v8

    .line 599
    const-string v3, "url"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v4, 0x400

    invoke-static {v3, v4}, Lcom/chatgpt/dailybrief/NotesStore;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v10

    .line 600
    const-string v3, "quote"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_9f

    const-string v3, "summary"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_a3

    :cond_9f
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_a3
    const/16 v3, 0x640

    invoke-static {v2, v3}, Lcom/chatgpt/dailybrief/NotesStore;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    .line 601
    invoke-static {v1}, Lcom/chatgpt/dailybrief/ReplyCenter;->submissionText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xbb8

    invoke-static {v1, v2}, Lcom/chatgpt/dailybrief/NotesStore;->limit(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v16

    const-string v1, "note_id"

    const-string v3, "request_id"

    const-string v5, "article_id"

    const-string v7, "title"

    const-string v9, "url"

    const-string v11, "excerpt"

    const-string v13, "note"

    move-object/from16 v2, p1

    move-object v4, v14

    move-object/from16 v17, v14

    move-object/from16 v14, v16

    filled-new-array/range {v1 .. v14}, [Ljava/lang/Object;

    move-result-object v1

    .line 596
    invoke-static {v1}, Lcom/chatgpt/dailybrief/NotesStore;->object([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    .line 602
    iget-object v2, v0, Lcom/chatgpt/dailybrief/ReaderActivity;->noteBusy:Ljava/util/HashSet;

    invoke-virtual {v2, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-direct/range {p0 .. p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->redrawNotes()V

    .line 603
    new-instance v2, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda39;

    move-object/from16 v4, v17

    invoke-direct {v2, v0, v15, v4}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda39;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-string v3, "/v1/notes/submit"

    invoke-direct {v0, v3, v1, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->request(Ljava/lang/String;Lorg/json/JSONObject;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;)V

    .line 616
    return-void

    .line 589
    :cond_e7
    :goto_e7
    return-void
.end method

.method private subscriptionDialog()V
    .registers 5

    .line 834
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    if-eqz v0, :cond_11

    iget-wide v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->revision:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_d

    goto :goto_11

    .line 835
    :cond_d
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->showSubscriptionList()V

    .line 836
    return-void

    .line 834
    :cond_11
    :goto_11
    const-string v0, "\u8bf7\u5148\u7ed1\u5b9a\u624b\u673a\u5e76\u5b8c\u6210\u4e00\u6b21\u540c\u6b65\u3002"

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private switchTo(Ljava/lang/String;)V
    .registers 3

    .line 199
    const-string v0, "today"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-static {}, Lcom/chatgpt/dailybrief/ReaderActivity;->today()Ljava/time/LocalDate;

    move-result-object v0

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->date:Ljava/time/LocalDate;

    .line 200
    :cond_e
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    const-string p1, ""

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->category:Ljava/lang/String;

    const/4 p1, -0x1

    iput p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->calendarOnBack:Z

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->draw()V

    .line 201
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->isNotesView()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->syncNotes(Z)V

    .line 202
    :cond_26
    return-void
.end method

.method private syncNotes(Z)V
    .registers 8

    .line 632
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    if-nez v0, :cond_c

    if-eqz p1, :cond_b

    const-string p1, "\u8bf7\u5148\u7ed1\u5b9a\u624b\u673a\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    :cond_b
    return-void

    .line 633
    :cond_c
    nop

    .line 634
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/NotesStore;->keys()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_6d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 635
    iget-object v4, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v4, v2}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 636
    const-string v5, "deleted"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_51

    .line 637
    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->noteBusy:Ljava/util/HashSet;

    invoke-virtual {v3, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3c

    goto :goto_18

    .line 638
    :cond_3c
    const-string v3, "note_id"

    filled-new-array {v3, v2}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lcom/chatgpt/dailybrief/NotesStore;->object([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    new-instance v4, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda9;

    invoke-direct {v4, p0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda9;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;)V

    const-string v2, "/v1/notes/delete"

    invoke-direct {p0, v2, v3, v4}, Lcom/chatgpt/dailybrief/ReaderActivity;->request(Ljava/lang/String;Lorg/json/JSONObject;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;)V

    goto :goto_6c

    .line 642
    :cond_51
    const-string v2, "request_id"

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6c

    const-string v2, "status"

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "answered"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6c

    .line 643
    move v1, v3

    .line 645
    :cond_6c
    :goto_6c
    goto :goto_18

    .line 646
    :cond_6d
    if-nez p1, :cond_77

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->visibleNotes()Z

    move-result v0

    if-eqz v0, :cond_7b

    if-eqz v1, :cond_7b

    :cond_77
    iget-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pollingReplies:Z

    if-eqz v0, :cond_7c

    :cond_7b
    return-void

    .line 647
    :cond_7c
    iput-boolean v3, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pollingReplies:Z

    .line 648
    new-instance v0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda10;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Z)V

    const-string p1, "/v1/notes/replies"

    invoke-direct {p0, p1, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->pull(Ljava/lang/String;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;)V

    .line 662
    return-void
.end method

.method private toast(Ljava/lang/String;)V
    .registers 3

    .line 737
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static today()Ljava/time/LocalDate;
    .registers 1

    .line 135
    sget-object v0, Lcom/chatgpt/dailybrief/ReaderActivity;->ZONE:Ljava/time/ZoneId;

    invoke-static {v0}, Ljava/time/LocalDate;->now(Ljava/time/ZoneId;)Ljava/time/LocalDate;

    move-result-object v0

    return-object v0
.end method

.method private topicButton(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/Runnable;)Landroid/widget/Button;
    .registers 10

    .line 863
    new-instance v0, Landroid/widget/Button;

    invoke-direct {v0, p0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 864
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Landroid/widget/Button;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 865
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kai:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setTextSize(F)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    .line 866
    const/4 p2, -0x1

    const v1, -0xe7e7e7

    if-eqz p3, :cond_21

    move v2, p2

    goto :goto_22

    :cond_21
    move v2, v1

    :goto_22
    invoke-virtual {v0, v2}, Landroid/widget/Button;->setTextColor(I)V

    .line 867
    const/high16 v2, 0x42400000    # 48.0f

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setMinHeight(I)V

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setMinimumHeight(I)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinWidth(I)V

    .line 868
    const/high16 p1, 0x41400000    # 12.0f

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v2

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result p1

    invoke-direct {p0, v3}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, p1, v3}, Landroid/widget/Button;->setPadding(IIII)V

    .line 869
    new-instance p1, Landroid/graphics/drawable/RippleDrawable;

    const v2, 0x20808080

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    .line 870
    if-eqz p3, :cond_5b

    goto :goto_5e

    :cond_5b
    const v1, -0x161613

    :goto_5e
    const/16 p3, 0x18

    invoke-direct {p0, v1, p3}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-direct {p0, p2, p3}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-direct {p1, v2, v1, p2}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 869
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 871
    new-instance p1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda12;

    invoke-direct {p1, p4}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda12;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 872
    return-object v0
.end method

.method private topicChoice(Ljava/lang/String;[Ljava/lang/String;I)Landroid/widget/Spinner;
    .registers 12

    .line 848
    new-instance v0, Landroid/widget/Spinner;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Landroid/widget/Spinner;-><init>(Landroid/content/Context;I)V

    .line 849
    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$4;

    const v5, 0x1090008

    move-object v2, v1

    move-object v3, p0

    move-object v4, p0

    move-object v6, p2

    move-object v7, p2

    invoke-direct/range {v2 .. v7}, Lcom/chatgpt/dailybrief/ReaderActivity$4;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/content/Context;I[Ljava/lang/String;[Ljava/lang/String;)V

    .line 859
    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    const p2, -0xb0b0b

    const/16 v1, 0x16

    invoke-direct {p0, p2, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/Spinner;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 860
    invoke-virtual {v0, p1}, Landroid/widget/Spinner;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p3}, Landroid/widget/Spinner;->setSelection(I)V

    return-object v0
.end method

.method private topicField(ZILjava/lang/String;)Landroid/widget/EditText;
    .registers 8

    .line 821
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 822
    const/4 v1, 0x1

    if-eqz p1, :cond_1d

    .line 823
    const p1, 0x20001

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setInputType(I)V

    .line 824
    const/4 p1, 0x3

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setMinLines(I)V

    const/4 p1, 0x6

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setMaxLines(I)V

    const p1, 0x800033

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setGravity(I)V

    goto :goto_20

    .line 825
    :cond_1d
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 826
    :goto_20
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kai:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41800000    # 16.0f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    const p1, -0xe7e7e7

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 827
    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const p1, -0xa6a6a2

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 828
    const/high16 p1, 0x41500000    # 13.0f

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result p3

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, p3, v3, p1, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 829
    const p1, -0xb0b0b

    const/16 p3, 0x12

    invoke-direct {p0, p1, p3}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 830
    new-array p1, v1, [Landroid/text/InputFilter;

    new-instance p3, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {p3, p2}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 p2, 0x0

    aput-object p3, p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 831
    return-object v0
.end method

.method private topicMax(Ljava/lang/String;)I
    .registers 5

    .line 844
    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_a

    :cond_4
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topicPolicies:Lorg/json/JSONObject;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 845
    :goto_a
    const/4 v0, -0x1

    if-eqz p1, :cond_24

    const-string v1, "max_items"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_16

    goto :goto_24

    :cond_16
    const/16 v2, 0xa

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    :cond_24
    :goto_24
    return v0
.end method

.method private topicPriority(Ljava/lang/String;)I
    .registers 4

    .line 840
    if-nez p1, :cond_4

    const/4 p1, 0x0

    goto :goto_a

    :cond_4
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topicPolicies:Lorg/json/JSONObject;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 841
    :goto_a
    const/4 v0, 0x2

    if-nez p1, :cond_e

    goto :goto_14

    :cond_e
    const-string v1, "priority"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    :goto_14
    const/4 p1, 0x3

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method private topicSaveInProgress()Z
    .registers 2

    .line 875
    iget-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->changing:Z

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    .line 876
    :cond_6
    const-string v0, "\u6b63\u5728\u4fdd\u5b58\uff0c\u8bf7\u7a0d\u7b49\u3002"

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    const/4 v0, 0x1

    return v0
.end method

.method private ui(Ljava/lang/Runnable;)V
    .registers 3

    .line 134
    new-instance v0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda65;

    invoke-direct {v0, p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda65;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private updateTopics(Lorg/json/JSONObject;)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 758
    const-string v0, "rev"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    .line 759
    iget-wide v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->revision:J

    cmp-long v2, v0, v2

    if-ltz v2, :cond_67

    .line 760
    const-string v2, "topics"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    iput-object v3, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topics:Lorg/json/JSONArray;

    iput-wide v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->revision:J

    .line 761
    const-string v3, "topic_descriptions"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 762
    if-eqz v3, :cond_1f

    goto :goto_24

    :cond_1f
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    :goto_24
    iput-object v3, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topicDescriptions:Lorg/json/JSONObject;

    .line 763
    const-string v3, "topic_policies"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 764
    if-eqz p1, :cond_2f

    goto :goto_34

    :cond_2f
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1}, Lorg/json/JSONObject;-><init>()V

    :goto_34
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topicPolicies:Lorg/json/JSONObject;

    .line 765
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v3, "topicRevision"

    invoke-interface {p1, v3, v0, v1}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topics:Lorg/json/JSONArray;

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topicDescriptions:Lorg/json/JSONObject;

    .line 766
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "topicDescriptions"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topicPolicies:Lorg/json/JSONObject;

    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "topicPolicies"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 768
    :cond_67
    return-void
.end method

.method private visibleNotes()Z
    .registers 2

    .line 432
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->isNotesView()Z

    move-result v0

    if-eqz v0, :cond_10

    iget v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    if-gez v0, :cond_10

    iget-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopics:Z

    if-nez v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    return v0
.end method


# virtual methods
.method synthetic lambda$clearArchive$59$com-chatgpt-dailybrief-ReaderActivity(Landroid/app/AlertDialog;Lcom/chatgpt/dailybrief/PrivateSync$Result;)V
    .registers 5

    .line 984
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->changing:Z

    .line 985
    iget v0, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->code:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_25

    iget-object v0, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    if-eqz v0, :cond_25

    :try_start_d
    iget-object p2, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    const-string v0, "epoch"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->applyEpoch(J)Z

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->draw()V

    const-string p1, "\u6b63\u5f0f\u65e5\u62a5\u5df2\u6e05\u7a7a\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_23} :catch_24

    return-void

    :catch_24
    move-exception p1

    .line 986
    :cond_25
    const-string p1, "\u672a\u80fd\u786e\u8ba4\u662f\u5426\u6e05\u7a7a\uff0c\u8bf7\u5148\u8054\u7f51\u6838\u5bf9\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 987
    return-void
.end method

.method synthetic lambda$clearArchive$60$com-chatgpt-dailybrief-ReaderActivity(Landroid/widget/EditText;Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 6

    .line 979
    iget-boolean p3, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->changing:Z

    if-eqz p3, :cond_5

    return-void

    .line 980
    :cond_5
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    const-string v0, "\u6e05\u7a7a\u65e5\u62a5"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_1f

    const-string p2, "\u8bf7\u5148\u8f93\u5165\u6e05\u7a7a\u65e5\u62a5"

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    return-void

    .line 982
    :cond_1f
    const/4 p1, 0x1

    :try_start_20
    iput-boolean p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->changing:Z

    .line 983
    const-string p1, "/v1/archive/clear"

    new-instance p3, Lorg/json/JSONObject;

    invoke-direct {p3}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "confirm"

    invoke-virtual {p3, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    new-instance v0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p2}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda7;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/app/AlertDialog;)V

    invoke-direct {p0, p1, p3, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->request(Ljava/lang/String;Lorg/json/JSONObject;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;)V
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_37} :catch_38

    .line 988
    goto :goto_41

    :catch_38
    move-exception p1

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->changing:Z

    const-string p1, "\u672a\u80fd\u6e05\u7a7a\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 989
    :goto_41
    return-void
.end method

.method synthetic lambda$confirmDeleteNote$38$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 620
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->deleteNote(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$confirmSubmit$36$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 584
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->submitNote(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$detail$11$com-chatgpt-dailybrief-ReaderActivity(Lorg/json/JSONObject;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 7

    .line 280
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->changeFavorite(Lorg/json/JSONObject;)Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p3, "\u53d6\u6d88\u6536\u85cf"

    goto :goto_b

    :cond_9
    const-string p3, "\u6536\u85cf"

    :goto_b
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 281
    const/4 p3, -0x1

    const v0, -0xe7e7e7

    if-eqz p1, :cond_16

    move v1, p3

    goto :goto_17

    :cond_16
    move v1, v0

    :goto_17
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 282
    new-instance v1, Landroid/graphics/drawable/RippleDrawable;

    const v2, 0x20808080

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    .line 283
    if-eqz p1, :cond_26

    goto :goto_29

    :cond_26
    const v0, -0xb0b0b

    :goto_29
    const/16 p1, 0x17

    invoke-direct {p0, v0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-direct {p0, p3, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->round(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-direct {v1, v2, v0, p1}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 282
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 284
    return-void
.end method

.method synthetic lambda$detail$12$com-chatgpt-dailybrief-ReaderActivity(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 4

    .line 294
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->editNote(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$detail$13$com-chatgpt-dailybrief-ReaderActivity(Lorg/json/JSONObject;)V
    .registers 3

    .line 308
    const-string v0, "url"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->launch(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$detail$14$com-chatgpt-dailybrief-ReaderActivity(Lorg/json/JSONObject;)V
    .registers 3

    .line 310
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->editNote(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$detail$15$com-chatgpt-dailybrief-ReaderActivity()V
    .registers 2

    .line 311
    const-string v0, "notes"

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->switchTo(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$detail$16$com-chatgpt-dailybrief-ReaderActivity()V
    .registers 2

    .line 315
    iget v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->detail()V

    return-void
.end method

.method synthetic lambda$detail$17$com-chatgpt-dailybrief-ReaderActivity()V
    .registers 2

    .line 316
    iget v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->detail()V

    return-void
.end method

.method synthetic lambda$draw$6$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;)V
    .registers 2

    .line 244
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->category:Ljava/lang/String;

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->draw()V

    return-void
.end method

.method synthetic lambda$draw$8$com-chatgpt-dailybrief-ReaderActivity(Lorg/json/JSONObject;Lcom/chatgpt/dailybrief/FavoriteStar;Landroid/view/View;)V
    .registers 4

    .line 260
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->changeFavorite(Lorg/json/JSONObject;)Z

    move-result p1

    .line 261
    invoke-virtual {p2, p1}, Lcom/chatgpt/dailybrief/FavoriteStar;->mark(Z)V

    .line 262
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    const-string p3, "saved"

    invoke-virtual {p2, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_26

    if-nez p1, :cond_26

    .line 263
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->screenScroll:Landroid/widget/ScrollView;

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result p1

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->draw()V

    .line 264
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->screenScroll:Landroid/widget/ScrollView;

    new-instance p3, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda18;

    invoke-direct {p3, p2, p1}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda18;-><init>(Landroid/widget/ScrollView;I)V

    invoke-virtual {p2, p3}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 266
    :cond_26
    return-void
.end method

.method synthetic lambda$draw$9$com-chatgpt-dailybrief-ReaderActivity(ILandroid/view/View;)V
    .registers 3

    .line 270
    iput p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->detail()V

    return-void
.end method

.method synthetic lambda$drawNotes$23$com-chatgpt-dailybrief-ReaderActivity()V
    .registers 2

    .line 456
    const-string v0, "notes"

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->switchTo(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$drawNotes$24$com-chatgpt-dailybrief-ReaderActivity()V
    .registers 2

    .line 457
    const-string v0, "replies"

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->switchTo(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$drawNotes$25$com-chatgpt-dailybrief-ReaderActivity()V
    .registers 2

    .line 461
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->syncNotes(Z)V

    return-void
.end method

.method synthetic lambda$drawNotes$26$com-chatgpt-dailybrief-ReaderActivity(Lorg/json/JSONObject;)V
    .registers 2

    .line 486
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->openNoteArticle(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$drawNotes$27$com-chatgpt-dailybrief-ReaderActivity(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 3

    .line 487
    invoke-direct {p0, p1, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->editNote(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$drawNotes$28$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;)V
    .registers 2

    .line 488
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->confirmDeleteNote(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$drawNotes$30$com-chatgpt-dailybrief-ReaderActivity(Lorg/json/JSONObject;)V
    .registers 3
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyCenter()Lcom/chatgpt/dailybrief/ReplyCenter;
    move-result-object v0
    invoke-virtual {v0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->openFrom(Lorg/json/JSONObject;)V
    return-void
.end method

.method synthetic lambda$drawNotes$31$com-chatgpt-dailybrief-ReaderActivity()V
    .registers 2

    .line 495
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->syncNotes(Z)V

    return-void
.end method

.method synthetic lambda$drawNotes$32$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;)V
    .registers 2

    .line 497
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->confirmSubmit(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$editNote$34$com-chatgpt-dailybrief-ReaderActivity(Landroid/app/AlertDialog;Landroid/widget/EditText;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .registers 14

    .line 560
    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->saveNoteDialog(Landroid/app/AlertDialog;Landroid/widget/EditText;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$editNote$35$com-chatgpt-dailybrief-ReaderActivity(Landroid/app/AlertDialog;Landroid/widget/EditText;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .registers 14

    .line 561
    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->saveNoteDialog(Landroid/app/AlertDialog;Landroid/widget/EditText;Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$menu$61$com-chatgpt-dailybrief-ReaderActivity([Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 995
    aget-object p1, p1, p3

    .line 996
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const/4 p3, 0x1

    sparse-switch p2, :sswitch_data_8c

    :cond_a
    goto :goto_51

    :sswitch_b
    const-string p2, "\u8ba2\u9605\u4e3b\u9898"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 p1, 0x3

    goto :goto_52

    :sswitch_15
    const-string p2, "\u7ed1\u5b9a\u624b\u673a"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 p1, 0x0

    goto :goto_52

    :sswitch_1f
    const-string p2, "\u6e05\u7a7a\u65e5\u62a5"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 p1, 0x5

    goto :goto_52

    :sswitch_29
    const-string p2, "\u68c0\u67e5\u914d\u5bf9\uff0f\u7acb\u5373\u540c\u6b65"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 p1, 0x2

    goto :goto_52

    :sswitch_33
    const-string p2, "\u5bfc\u5165\u6b63\u5f0f\u65e5\u62a5"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 p1, 0x6

    goto :goto_52

    :sswitch_3d
    const-string p2, "\u91cd\u65b0\u7ed1\u5b9a\u624b\u673a"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    move p1, p3

    goto :goto_52

    :sswitch_47
    const-string p2, "\u7ba1\u7406\u6388\u6743\u8bbe\u5907"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    const/4 p1, 0x4

    goto :goto_52

    :goto_51
    const/4 p1, -0x1

    :goto_52
    packed-switch p1, :pswitch_data_aa

    goto :goto_8a

    .line 1003
    :pswitch_56
    new-instance p1, Landroid/content/Intent;

    const-string p2, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {p1, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string p2, "android.intent.category.OPENABLE"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 1004
    const-string p2, "application/json"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/16 p2, 0x29

    invoke-virtual {p0, p1, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_8a

    .line 1001
    :pswitch_6d
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->clearArchive()V

    goto :goto_8a

    .line 1000
    :pswitch_71
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->sync:Lcom/chatgpt/dailybrief/PrivateSync;

    invoke-virtual {p1}, Lcom/chatgpt/dailybrief/PrivateSync;->devicesUrl()Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->launch(Ljava/lang/String;)V

    goto :goto_8a

    .line 999
    :pswitch_7f
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->subscriptionDialog()V

    goto :goto_8a

    .line 998
    :pswitch_83
    invoke-direct {p0, p3}, Lcom/chatgpt/dailybrief/ReaderActivity;->refresh(Z)V

    goto :goto_8a

    .line 997
    :pswitch_87
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->pairPhone()V

    .line 1006
    :goto_8a
    return-void

    nop

    :sswitch_data_8c
    .sparse-switch
        -0x7760e6f7 -> :sswitch_47
        -0x5f7c7d05 -> :sswitch_3d
        -0x5bb8e12b -> :sswitch_33
        0xbefa8df -> :sswitch_29
        0x33db9535 -> :sswitch_1f
        0x3b09eef8 -> :sswitch_15
        0x41b673a0 -> :sswitch_b
    .end sparse-switch

    :pswitch_data_aa
    .packed-switch 0x0
        :pswitch_87
        :pswitch_87
        :pswitch_83
        :pswitch_7f
        :pswitch_71
        :pswitch_6d
        :pswitch_56
    .end packed-switch
.end method

.method synthetic lambda$onActivityResult$62$com-chatgpt-dailybrief-ReaderActivity(Lorg/json/JSONArray;)V
    .registers 3

    .line 1025
    const/4 v0, 0x1

    :try_start_1
    invoke-direct {p0, p1, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->store(Lorg/json/JSONArray;Z)V

    const-string p1, "today"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->switchTo(Ljava/lang/String;)V

    const-string p1, "\u6b63\u5f0f\u65e5\u62a5\u5df2\u5bfc\u5165"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_13} :catch_14

    .line 1026
    goto :goto_18

    :catch_14
    move-exception p1

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->showImportError()V

    .line 1027
    :goto_18
    return-void
.end method

.method synthetic lambda$onActivityResult$63$com-chatgpt-dailybrief-ReaderActivity(Landroid/net/Uri;)V
    .registers 7

    .line 1014
    :try_start_0
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_8} :catch_66

    .line 1015
    if-eqz p1, :cond_55

    .line 1016
    :try_start_a
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 1017
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 1018
    :goto_13
    invoke-virtual {p1, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_2f

    .line 1019
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    const v4, 0x1e8480

    if-gt v3, v4, :cond_29

    .line 1020
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_13

    .line 1019
    :cond_29
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0

    .line 1022
    :cond_2f
    new-instance v1, Lorg/json/JSONObject;

    new-instance v2, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1023
    const-string v0, "editions"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 1024
    new-instance v1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda26;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Lorg/json/JSONArray;)V

    invoke-virtual {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_4d
    .catchall {:try_start_a .. :try_end_4d} :catchall_53

    .line 1028
    if-eqz p1, :cond_6f

    :try_start_4f
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_4f .. :try_end_52} :catch_66

    goto :goto_6f

    .line 1014
    :catchall_53
    move-exception v0

    goto :goto_5b

    .line 1015
    :cond_55
    :try_start_55
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
    :try_end_5b
    .catchall {:try_start_55 .. :try_end_5b} :catchall_53

    .line 1014
    :goto_5b
    if-eqz p1, :cond_65

    :try_start_5d
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_60
    .catchall {:try_start_5d .. :try_end_60} :catchall_61

    goto :goto_65

    :catchall_61
    move-exception p1

    :try_start_62
    invoke-virtual {v0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_65
    :goto_65
    throw v0
    :try_end_66
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_66} :catch_66

    .line 1028
    :catch_66
    move-exception p1

    new-instance p1, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda27;

    invoke-direct {p1, p0}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda27;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    invoke-virtual {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1029
    :cond_6f
    :goto_6f
    return-void
.end method

.method synthetic lambda$openCalendar$41$com-chatgpt-dailybrief-ReaderActivity(Landroid/app/AlertDialog;Ljava/time/YearMonth;)V
    .registers 5

    .line 669
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    const-wide/16 v0, 0x1

    invoke-virtual {p2, v0, v1}, Ljava/time/YearMonth;->minusMonths(J)Ljava/time/YearMonth;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->showCalendar(Ljava/time/YearMonth;)V

    return-void
.end method

.method synthetic lambda$openCalendar$42$com-chatgpt-dailybrief-ReaderActivity(Landroid/app/AlertDialog;Ljava/time/YearMonth;)V
    .registers 5

    .line 672
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    const-wide/16 v0, 0x1

    invoke-virtual {p2, v0, v1}, Ljava/time/YearMonth;->plusMonths(J)Ljava/time/YearMonth;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->showCalendar(Ljava/time/YearMonth;)V

    return-void
.end method

.method synthetic lambda$openCalendar$43$com-chatgpt-dailybrief-ReaderActivity(Ljava/time/LocalDate;Landroid/app/AlertDialog;)V
    .registers 4

    .line 682
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->date:Ljava/time/LocalDate;

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->calendarSelection:Ljava/time/LocalDate;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->calendarOnBack:Z

    const-string v0, "archive"

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    const-string v0, ""

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->category:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->draw()V

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->readDate(Ljava/time/LocalDate;)V

    .line 683
    return-void
.end method

.method synthetic lambda$openCalendar$44$com-chatgpt-dailybrief-ReaderActivity(Ljava/time/YearMonth;Landroid/app/AlertDialog;Lcom/chatgpt/dailybrief/PrivateSync$Result;)V
    .registers 8

    .line 690
    iget v0, p3, Lcom/chatgpt/dailybrief/PrivateSync$Result;->code:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_5b

    iget-object v0, p3, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    if-nez v0, :cond_b

    goto :goto_5b

    .line 692
    :cond_b
    :try_start_b
    iget-object v0, p3, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    const-string v1, "epoch"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->applyEpoch(J)Z

    move-result v0

    if-nez v0, :cond_1a

    return-void

    .line 693
    :cond_1a
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 694
    iget-object p3, p3, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    const-string v1, "days"

    invoke-virtual {p3, v1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p3

    .line 695
    const/4 v1, 0x0

    move v2, v1

    :goto_29
    invoke-virtual {p3}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3d

    invoke-virtual {p3, v2}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    .line 696
    :cond_3d
    iget-object p3, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->knownDays:Ljava/util/HashMap;

    invoke-virtual {p3, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/HashSet;

    .line 697
    invoke-virtual {p2}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v2

    if-eqz v2, :cond_59

    invoke-virtual {v0, p3}, Ljava/util/HashSet;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_59

    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    invoke-direct {p0, p1, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->openCalendar(Ljava/time/YearMonth;Z)V
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_57} :catch_58

    goto :goto_59

    .line 698
    :catch_58
    move-exception p1

    :cond_59
    :goto_59
    nop

    .line 699
    return-void

    .line 690
    :cond_5b
    :goto_5b
    return-void
.end method

.method synthetic lambda$pairPhone$47$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 731
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->sync:Lcom/chatgpt/dailybrief/PrivateSync;

    invoke-virtual {p2, p1}, Lcom/chatgpt/dailybrief/PrivateSync;->pairUrl(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {p1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->launch(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$pairPhone$48$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;Ljava/lang/String;)V
    .registers 6

    .line 727
    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->noteBusy:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->clear()V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pollingReplies:Z

    const-string v0, "\u7b49\u5f85\u786e\u8ba4"

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncStatus:Ljava/lang/String;

    iget v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    if-gez v0, :cond_15

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->draw()V

    .line 728
    :cond_15
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x4

    invoke-virtual {p2, p1, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v0, 0x8

    invoke-virtual {p2, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 729
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u7ed1\u5b9a\u624b\u673a"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u914d\u5bf9\u8bc6\u522b\u7801\uff1a"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\u3002\u8bf7\u5728\u6253\u5f00\u7684\u9875\u9762\u767b\u5f55 ChatGPT\uff0c\u6838\u5bf9\u8bc6\u522b\u7801\u5e76\u5141\u8bb8\u540c\u6b65\uff0c\u7136\u540e\u56de\u5230 App\u3002"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 730
    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 731
    const-string v0, "\u53d6\u6d88"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda30;

    invoke-direct {v0, p0, p2}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda30;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;)V

    const-string p2, "\u524d\u5f80\u786e\u8ba4"

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object p1

    .line 732
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->showKaiDialog(Landroid/app/AlertDialog;)V

    .line 733
    return-void
.end method

.method synthetic lambda$pairPhone$49$com-chatgpt-dailybrief-ReaderActivity()V
    .registers 2

    .line 734
    const-string v0, "\u65e0\u6cd5\u751f\u6210\u914d\u5bf9\u8bf7\u6c42\uff0c\u8bf7\u91cd\u8bd5\u3002"

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$pairPhone$50$com-chatgpt-dailybrief-ReaderActivity()V
    .registers 4

    .line 725
    :try_start_0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->sync:Lcom/chatgpt/dailybrief/PrivateSync;

    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/PrivateSync;->newProof()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->sync:Lcom/chatgpt/dailybrief/PrivateSync;

    invoke-virtual {v1, v0}, Lcom/chatgpt/dailybrief/PrivateSync;->hash(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 726
    new-instance v2, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda1;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->ui(Ljava/lang/Runnable;)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_14} :catch_15

    .line 734
    goto :goto_1e

    :catch_15
    move-exception v0

    new-instance v0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda2;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;)V

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->ui(Ljava/lang/Runnable;)V

    .line 735
    :goto_1e
    return-void
.end method

.method synthetic lambda$readDate$52$com-chatgpt-dailybrief-ReaderActivity(Ljava/time/LocalDate;Lcom/chatgpt/dailybrief/PrivateSync$Result;)V
    .registers 5

    .line 789
    iget v0, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->code:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_56

    iget-object v0, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    if-nez v0, :cond_b

    goto :goto_56

    .line 791
    :cond_b
    :try_start_b
    iget-object v0, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    const-string v1, "epoch"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->applyEpoch(J)Z

    move-result v0

    if-nez v0, :cond_1a

    return-void

    .line 792
    :cond_1a
    iget-object p2, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    const-string v0, "edition"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    .line 793
    if-eqz p2, :cond_31

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v0, p2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    move-result-object p2

    const/4 v0, 0x1

    invoke-direct {p0, p2, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->store(Lorg/json/JSONArray;Z)V

    .line 794
    :cond_31
    const-string p2, "\u5df2\u540c\u6b65"

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncStatus:Ljava/lang/String;

    .line 795
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    const-string v0, "archive"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_54

    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->date:Ljava/time/LocalDate;

    invoke-virtual {p1, p2}, Ljava/time/LocalDate;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_54

    iget p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    if-gez p1, :cond_4f

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->draw()V

    goto :goto_54

    :cond_4f
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->refreshOpenArticle()V
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_52} :catch_53

    goto :goto_54

    .line 796
    :catch_53
    move-exception p1

    :cond_54
    :goto_54
    nop

    .line 797
    return-void

    .line 789
    :cond_56
    :goto_56
    return-void
.end method

.method synthetic lambda$refresh$51$com-chatgpt-dailybrief-ReaderActivity(ZLcom/chatgpt/dailybrief/PrivateSync$Result;)V
    .registers 5

    .line 774
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncing:Z

    .line 775
    iget v0, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->code:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_38

    iget-object v0, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    if-eqz v0, :cond_38

    .line 777
    :try_start_d
    iget-object v0, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    const-string v1, "archive_epoch"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-direct {p0, v0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->applyEpoch(J)Z

    move-result v0

    if-nez v0, :cond_1c

    return-void

    .line 778
    :cond_1c
    iget-object v0, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->updateTopics(Lorg/json/JSONObject;)V

    iget-object p2, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    const-string v0, "editions"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    const/4 v0, 0x1

    invoke-direct {p0, p2, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->store(Lorg/json/JSONArray;Z)V

    .line 779
    const-string p2, "\u5df2\u540c\u6b65"

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncStatus:Ljava/lang/String;
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_31} :catch_32

    .line 780
    goto :goto_45

    :catch_32
    move-exception p2

    const-string p2, "\u540c\u6b65\u672a\u5b8c\u6210"

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncStatus:Ljava/lang/String;

    goto :goto_45

    .line 781
    :cond_38
    iget p2, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->code:I

    const/16 v0, 0x191

    if-ne p2, v0, :cond_41

    const-string p2, "\u672a\u914d\u5bf9\u6216\u5df2\u64a4\u9500"

    goto :goto_43

    :cond_41
    const-string p2, "\u79bb\u7ebf \u00b7 \u4fdd\u7559\u672c\u5730\u65e5\u62a5"

    :goto_43
    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncStatus:Ljava/lang/String;

    .line 782
    :goto_45
    iget-boolean p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopics:Z

    if-nez p2, :cond_54

    iget p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    if-gez p2, :cond_51

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->draw()V

    goto :goto_54

    :cond_51
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->refreshOpenArticle()V

    .line 783
    :cond_54
    :goto_54
    if-eqz p1, :cond_5b

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncStatus:Ljava/lang/String;

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 784
    :cond_5b
    return-void
.end method

.method synthetic lambda$request$45$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;Lcom/chatgpt/dailybrief/PrivateSync$Result;)V
    .registers 5

    .line 717
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-interface {p2, p3}, Lcom/chatgpt/dailybrief/ReaderActivity$Receive;->apply(Lcom/chatgpt/dailybrief/PrivateSync$Result;)V

    :cond_b
    return-void
.end method

.method synthetic lambda$request$46$com-chatgpt-dailybrief-ReaderActivity(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;)V
    .registers 6

    .line 714
    if-nez p1, :cond_9

    :try_start_2
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->sync:Lcom/chatgpt/dailybrief/PrivateSync;

    invoke-virtual {p1, p2, p3}, Lcom/chatgpt/dailybrief/PrivateSync;->get(Ljava/lang/String;Ljava/lang/String;)Lcom/chatgpt/dailybrief/PrivateSync$Result;

    move-result-object p1

    goto :goto_f

    :cond_9
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->sync:Lcom/chatgpt/dailybrief/PrivateSync;

    invoke-virtual {v0, p2, p3, p1}, Lcom/chatgpt/dailybrief/PrivateSync;->post(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)Lcom/chatgpt/dailybrief/PrivateSync$Result;

    move-result-object p1
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_f} :catch_10

    .line 715
    :goto_f
    goto :goto_19

    :catch_10
    move-exception p1

    new-instance p1, Lcom/chatgpt/dailybrief/PrivateSync$Result;

    const/16 p2, 0x1f7

    const/4 v0, 0x0

    invoke-direct {p1, p2, v0}, Lcom/chatgpt/dailybrief/PrivateSync$Result;-><init>(ILorg/json/JSONObject;)V

    .line 716
    :goto_19
    nop

    .line 717
    new-instance p2, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda48;

    invoke-direct {p2, p0, p3, p4, p1}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda48;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;Lcom/chatgpt/dailybrief/ReaderActivity$Receive;Lcom/chatgpt/dailybrief/PrivateSync$Result;)V

    invoke-direct {p0, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->ui(Ljava/lang/Runnable;)V

    .line 718
    return-void
.end method

.method synthetic lambda$saveTopics$58$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IILcom/chatgpt/dailybrief/PrivateSync$Result;)V
    .registers 13

    .line 952
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->changing:Z

    .line 953
    iget v1, p6, Lcom/chatgpt/dailybrief/PrivateSync$Result;->code:I

    const/16 v2, 0xc8

    const/16 v3, 0x199

    if-eq v1, v2, :cond_f

    iget v1, p6, Lcom/chatgpt/dailybrief/PrivateSync$Result;->code:I

    if-ne v1, v3, :cond_83

    :cond_f
    iget-object v1, p6, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    if-eqz v1, :cond_83

    .line 955
    :try_start_13
    iget-object v1, p6, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->updateTopics(Lorg/json/JSONObject;)V

    .line 956
    iget p6, p6, Lcom/chatgpt/dailybrief/PrivateSync$Result;->code:I

    if-ne p6, v3, :cond_31

    .line 957
    iget-boolean p6, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopicEditor:Z

    if-eqz p6, :cond_2b

    if-eqz p1, :cond_2b

    move-object v0, p0

    move-object v1, p2

    move-object v2, p1

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/chatgpt/dailybrief/ReaderActivity;->showTopicEditor(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 958
    :cond_2b
    const-string p1, "\u8ba2\u9605\u5df2\u5728\u522b\u5904\u66f4\u65b0\uff0c\u8349\u7a3f\u5df2\u4fdd\u7559\u3002\u8bf7\u6838\u5bf9\u540e\u518d\u4fdd\u5b58\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 960
    :cond_31
    nop

    .line 961
    move p2, v0

    :goto_33
    iget-object p6, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topics:Lorg/json/JSONArray;

    invoke-virtual {p6}, Lorg/json/JSONArray;->length()I

    move-result p6

    if-ge v0, p6, :cond_4b

    iget-object p6, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topics:Lorg/json/JSONArray;

    invoke-virtual {p6, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object p6

    invoke-virtual {p6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p6

    if-eqz p6, :cond_48

    const/4 p2, 0x1

    :cond_48
    add-int/lit8 v0, v0, 0x1

    goto :goto_33

    .line 962
    :cond_4b
    if-eqz p1, :cond_6f

    if-eqz p2, :cond_69

    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topicDescriptions:Lorg/json/JSONObject;

    const-string p6, ""

    invoke-virtual {p2, p1, p6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_69

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicPriority(Ljava/lang/String;)I

    move-result p2

    if-ne p2, p4, :cond_69

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicMax(Ljava/lang/String;)I

    move-result p1

    if-eq p1, p5, :cond_6f

    .line 963
    :cond_69
    const-string p1, "\u672a\u80fd\u786e\u8ba4\u8bbe\u7f6e\u5df2\u4fdd\u5b58\uff0c\u8bf7\u7a0d\u540e\u518d\u8bd5\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    return-void

    .line 965
    :cond_6f
    iget-boolean p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopics:Z

    if-eqz p1, :cond_76

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->showSubscriptionList()V

    .line 966
    :cond_76
    const-string p1, "\u5df2\u4fdd\u5b58\uff0c\u4e0b\u671f\u7b80\u62a5\u751f\u6548\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_13 .. :try_end_7b} :catch_7c

    .line 967
    goto :goto_91

    :catch_7c
    move-exception p1

    const-string p1, "\u672a\u80fd\u786e\u8ba4\u662f\u5426\u5df2\u4fdd\u5b58\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    goto :goto_91

    .line 968
    :cond_83
    iget p1, p6, Lcom/chatgpt/dailybrief/PrivateSync$Result;->code:I

    const/16 p2, 0x191

    if-ne p1, p2, :cond_8c

    const-string p1, "\u8bf7\u5148\u914d\u5bf9\u3002"

    goto :goto_8e

    :cond_8c
    const-string p1, "\u672a\u80fd\u4fdd\u5b58\uff0c\u8bf7\u8054\u7f51\u540e\u518d\u8bd5\u3002"

    :goto_8e
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 969
    :goto_91
    return-void
.end method

.method synthetic lambda$screen$2$com-chatgpt-dailybrief-ReaderActivity()V
    .registers 2

    .line 191
    const-string v0, "today"

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->switchTo(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$screen$3$com-chatgpt-dailybrief-ReaderActivity()V
    .registers 2

    .line 192
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->date:Ljava/time/LocalDate;

    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->calendarSelection:Ljava/time/LocalDate;

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->date:Ljava/time/LocalDate;

    invoke-static {v0}, Ljava/time/YearMonth;->from(Ljava/time/temporal/TemporalAccessor;)Ljava/time/YearMonth;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->showCalendar(Ljava/time/YearMonth;)V

    return-void
.end method

.method synthetic lambda$screen$4$com-chatgpt-dailybrief-ReaderActivity()V
    .registers 2

    .line 193
    const-string v0, "saved"

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->switchTo(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$screen$5$com-chatgpt-dailybrief-ReaderActivity()V
    .registers 2

    .line 194
    const-string v0, "notes"

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->switchTo(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showArticleImages$19$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;)V
    .registers 2

    .line 395
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->launch(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showArticleImages$20$com-chatgpt-dailybrief-ReaderActivity(ILandroid/graphics/Bitmap;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .registers 6

    .line 400
    iget v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->imageScreen:I

    if-eq v0, p1, :cond_5

    return-void

    .line 401
    :cond_5
    if-eqz p2, :cond_14

    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const/4 p1, 0x0

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    const/16 p1, 0x8

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_19

    .line 402
    :cond_14
    const-string p1, "\u56fe\u7247\u6682\u4e0d\u53ef\u7528\uff0c\u6b63\u6587\u4ecd\u53ef\u9605\u8bfb\u3002"

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 403
    :goto_19
    return-void
.end method

.method synthetic lambda$showArticleImages$21$com-chatgpt-dailybrief-ReaderActivity(ILandroid/widget/ImageView;Landroid/widget/TextView;Landroid/graphics/Bitmap;)V
    .registers 12

    .line 399
    new-instance v6, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda67;

    move-object v0, v6

    move-object v1, p0

    move v2, p1

    move-object v3, p4

    move-object v4, p2

    move-object v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda67;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;ILandroid/graphics/Bitmap;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    invoke-direct {p0, v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->ui(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$showArticleNotes$18$com-chatgpt-dailybrief-ReaderActivity(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 3

    .line 349
    invoke-direct {p0, p1, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->editNote(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showSubscriptionList$54$com-chatgpt-dailybrief-ReaderActivity()V
    .registers 8

    .line 882
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicSaveInProgress()Z

    move-result v0

    if-nez v0, :cond_11

    const/4 v5, 0x2

    const/4 v6, -0x1

    const/4 v2, 0x0

    const-string v3, ""

    const-string v4, ""

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lcom/chatgpt/dailybrief/ReaderActivity;->showTopicEditor(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 883
    :cond_11
    return-void
.end method

.method synthetic lambda$showSubscriptionList$55$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;)V
    .registers 10

    .line 898
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicSaveInProgress()Z

    move-result v0

    if-nez v0, :cond_1c

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topicDescriptions:Lorg/json/JSONObject;

    const-string v1, ""

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicPriority(Ljava/lang/String;)I

    move-result v6

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicMax(Ljava/lang/String;)I

    move-result v7

    move-object v2, p0

    move-object v3, p1

    move-object v4, p1

    invoke-direct/range {v2 .. v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->showTopicEditor(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    .line 899
    :cond_1c
    return-void
.end method

.method synthetic lambda$showSubscriptionList$56$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;)V
    .registers 12

    .line 901
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicSaveInProgress()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 902
    :cond_7
    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    const/4 v0, 0x0

    :goto_d
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topics:Lorg/json/JSONArray;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_2d

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topics:Lorg/json/JSONArray;

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topics:Lorg/json/JSONArray;

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_2a
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    .line 903
    :cond_2d
    iget-wide v7, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->revision:J

    const/4 v9, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/4 v6, -0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v9}, Lcom/chatgpt/dailybrief/ReaderActivity;->saveTopics(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;IIJLjava/lang/String;)V

    .line 904
    return-void
.end method

.method synthetic lambda$showTopicEditor$57$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Spinner;Landroid/widget/Spinner;J)V
    .registers 19

    .line 931
    move-object v10, p0

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicSaveInProgress()Z

    move-result v0

    if-eqz v0, :cond_8

    return-void

    .line 932
    :cond_8
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 933
    const/4 v1, 0x0

    :goto_e
    iget-object v2, v10, Lcom/chatgpt/dailybrief/ReaderActivity;->topics:Lorg/json/JSONArray;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_22

    iget-object v2, v10, Lcom/chatgpt/dailybrief/ReaderActivity;->topics:Lorg/json/JSONArray;

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_e

    .line 935
    :cond_22
    :try_start_22
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    move-object v9, p1

    invoke-static {v0, p1, v1}, Lcom/chatgpt/dailybrief/TopicEdit;->plan(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)Lcom/chatgpt/dailybrief/TopicEdit;

    move-result-object v0
    :try_end_2f
    .catch Ljava/lang/IllegalArgumentException; {:try_start_22 .. :try_end_2f} :catch_59

    .line 936
    nop

    .line 937
    new-instance v2, Lorg/json/JSONArray;

    iget-object v1, v0, Lcom/chatgpt/dailybrief/TopicEdit;->topics:Ljava/util/List;

    invoke-direct {v2, v1}, Lorg/json/JSONArray;-><init>(Ljava/util/Collection;)V

    iget-object v3, v0, Lcom/chatgpt/dailybrief/TopicEdit;->name:Ljava/lang/String;

    invoke-virtual {p3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 938
    invoke-virtual {p4}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    add-int/lit8 v5, v0, 0x1

    invoke-virtual/range {p5 .. p5}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    add-int/lit8 v6, v0, -0x1

    .line 937
    move-object v1, p0

    move-wide/from16 v7, p6

    move-object v9, p1

    invoke-direct/range {v1 .. v9}, Lcom/chatgpt/dailybrief/ReaderActivity;->saveTopics(Lorg/json/JSONArray;Ljava/lang/String;Ljava/lang/String;IIJLjava/lang/String;)V

    .line 939
    return-void

    .line 936
    :catch_59
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->getMessage()Ljava/lang/String;

    move-result-object v0

    move-object v1, p2

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setError(Ljava/lang/CharSequence;)V

    invoke-virtual {p2}, Landroid/widget/EditText;->requestFocus()Z

    return-void
.end method

.method synthetic lambda$submitNote$37$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;Ljava/lang/String;Lcom/chatgpt/dailybrief/PrivateSync$Result;)V
    .registers 6

    .line 604
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->noteBusy:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 605
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v0, p1}, Lcom/chatgpt/dailybrief/NotesStore;->get(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 606
    if-eqz v0, :cond_5f

    const-string v1, "deleted"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5f

    const-string v1, "request_id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_22

    goto :goto_5f

    .line 607
    :cond_22
    iget p2, p3, Lcom/chatgpt/dailybrief/PrivateSync$Result;->code:I

    const/16 v1, 0xc8

    if-ne p2, v1, :cond_4d

    iget-object p2, p3, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    if-eqz p2, :cond_4d

    iget-object p2, p3, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    invoke-static {v0, p2}, Lcom/chatgpt/dailybrief/NotesStore;->matchesReply(Lorg/json/JSONObject;Lorg/json/JSONObject;)Z

    move-result p2

    if-eqz p2, :cond_4d

    .line 608
    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    iget-object p3, p3, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    invoke-virtual {p2, p1, p3}, Lcom/chatgpt/dailybrief/NotesStore;->applyReply(Ljava/lang/String;Lorg/json/JSONObject;)Z

    .line 609
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyRefresh()Z
    move-result p1
    if-eqz p1, :reply_normal_submit
    return-void
    :reply_normal_submit
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->visibleNotes()Z

    move-result p1

    if-eqz p1, :cond_47

    const-string p1, "replies"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->switchTo(Ljava/lang/String;)V

    goto :goto_5e

    .line 610
    :cond_47
    const-string p1, "\u5df2\u63d0\u4ea4\u3002\u53ef\u5728\u300c\u6279\u6ce8 \u2192 GPT \u56de\u590d\u300d\u67e5\u770b\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    goto :goto_5e

    .line 612
    :cond_4d
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->redrawNotes()V

    .line 613
    iget p1, p3, Lcom/chatgpt/dailybrief/PrivateSync$Result;->code:I

    const/16 p2, 0x191

    if-ne p1, p2, :cond_59

    const-string p1, "\u672a\u80fd\u63d0\u4ea4\u3002\u8bf7\u68c0\u67e5\u624b\u673a\u914d\u5bf9\u3002"

    goto :goto_5b

    :cond_59
    const-string p1, "\u672a\u80fd\u786e\u8ba4\u63d0\u4ea4\uff0c\u6279\u6ce8\u5df2\u4fdd\u7559\uff0c\u53ef\u4ee5\u91cd\u8bd5\u3002"

    :goto_5b
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 615
    :goto_5e
    return-void

    .line 606
    :cond_5f
    :goto_5f
    return-void
.end method

.method synthetic lambda$syncNotes$39$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;Lcom/chatgpt/dailybrief/PrivateSync$Result;)V
    .registers 5

    .line 639
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->noteBusy:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 640
    iget v0, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->code:I

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_1f

    iget-object v0, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    if-eqz v0, :cond_1f

    iget-object p2, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    const-string v0, "deleted"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_1f

    iget-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    const/4 v0, 0x0

    invoke-virtual {p2, p1, v0}, Lcom/chatgpt/dailybrief/NotesStore;->save(Ljava/lang/String;Lorg/json/JSONObject;)Z

    .line 641
    :cond_1f
    return-void
.end method

.method synthetic lambda$syncNotes$40$com-chatgpt-dailybrief-ReaderActivity(ZLcom/chatgpt/dailybrief/PrivateSync$Result;)V
    .registers 8

    .line 649
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pollingReplies:Z

    .line 650
    nop

    .line 651
    iget v1, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->code:I

    const/16 v2, 0xc8

    if-ne v1, v2, :cond_45

    iget-object v1, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    if-eqz v1, :cond_45

    .line 652
    iget-object p2, p2, Lcom/chatgpt/dailybrief/PrivateSync$Result;->data:Lorg/json/JSONObject;

    const-string v1, "replies"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 653
    if-eqz p2, :cond_3d

    move v1, v0

    :goto_19
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_3c

    .line 654
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_26

    goto :goto_39

    .line 655
    :cond_26
    const-string v3, "note_id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 656
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_39

    iget-object v4, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    invoke-virtual {v4, v3, v2}, Lcom/chatgpt/dailybrief/NotesStore;->applyReply(Ljava/lang/String;Lorg/json/JSONObject;)Z

    move-result v2

    or-int/2addr v1, v2

    .line 653
    :cond_39
    :goto_39
    add-int/lit8 v0, v0, 0x1

    goto :goto_19

    :cond_3c
    move v0, v1

    .line 658
    :cond_3d
    if-eqz p1, :cond_44

    const-string p1, "\u5df2\u68c0\u67e5 GPT \u56de\u590d\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 659
    :cond_44
    goto :goto_4c

    :cond_45
    if-eqz p1, :cond_44

    const-string p1, "\u672a\u80fd\u68c0\u67e5\u56de\u590d\uff0c\u8bf7\u8054\u7f51\u540e\u518d\u8bd5\u3002"

    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 660
    :goto_4c
    if-eqz v0, :cond_51

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->redrawNotes()V

    .line 661
    :cond_51
    return-void
.end method

.method synthetic lambda$ui$0$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/Runnable;)V
    .registers 3

    .line 134
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_f

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_f
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 5

    .line 1010
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    .line 1011
    const/16 v0, 0x29

    if-ne p1, v0, :cond_25

    const/4 p1, -0x1

    if-ne p2, p1, :cond_25

    if-eqz p3, :cond_25

    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-nez p1, :cond_13

    goto :goto_25

    .line 1012
    :cond_13
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 1013
    new-instance p2, Ljava/lang/Thread;

    new-instance p3, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda0;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/net/Uri;)V

    invoke-direct {p2, p3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1029
    invoke-virtual {p2}, Ljava/lang/Thread;->start()V

    .line 1030
    return-void

    .line 1011
    :cond_25
    :goto_25
    return-void
.end method

.method public onBackPressed()V
    .registers 3

    const/4 v0, 0x1
    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyClose(Z)Z
    move-result v0
    if-eqz v0, :reply_normal_back
    return-void
    :reply_normal_back

    .line 1061
    iget-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopicEditor:Z

    if-eqz v0, :cond_e

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->topicSaveInProgress()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->showSubscriptionList()V

    :cond_d
    return-void

    .line 1062
    :cond_e
    iget-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopics:Z

    if-eqz v0, :cond_19

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->showingTopics:Z

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->draw()V

    return-void

    .line 1063
    :cond_19
    iget v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    if-ltz v0, :cond_24

    const/4 v0, -0x1

    iput v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->draw()V

    goto :goto_50

    .line 1064
    :cond_24
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    const-string v1, "archive"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "today"

    if-eqz v0, :cond_41

    iget-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->calendarOnBack:Z

    if-eqz v0, :cond_41

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->date:Ljava/time/LocalDate;

    invoke-static {v0}, Ljava/time/YearMonth;->from(Ljava/time/temporal/TemporalAccessor;)Ljava/time/YearMonth;

    move-result-object v0

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->switchTo(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->showCalendar(Ljava/time/YearMonth;)V

    goto :goto_50

    .line 1065
    :cond_41
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4d

    invoke-direct {p0, v1}, Lcom/chatgpt/dailybrief/ReaderActivity;->switchTo(Ljava/lang/String;)V

    goto :goto_50

    .line 1066
    :cond_4d
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 1067
    :goto_50
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 7

    .line 100
    const-string v0, "{}"

    const-string v1, "[]"

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 101
    const-string p1, "daily_brief_release"

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    .line 102
    const-string p1, "serif"

    invoke-static {p1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kai:Landroid/graphics/Typeface;

    .line 103
    :try_start_18
    invoke-virtual {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    const-string v3, "brief-kai.ttf"

    invoke-static {p1, v3}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kai:Landroid/graphics/Typeface;
    :try_end_24
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_24} :catch_25

    goto :goto_26

    .line 104
    :catch_25
    move-exception p1

    :goto_26
    nop

    .line 105
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kai:Landroid/graphics/Typeface;

    const/4 v3, 0x1

    invoke-static {p1, v3}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;I)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->kaiBold:Landroid/graphics/Typeface;

    .line 106
    :try_start_30
    new-instance p1, Lorg/json/JSONArray;

    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "issues"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p1, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p1, v2}, Lcom/chatgpt/dailybrief/ReaderActivity;->store(Lorg/json/JSONArray;Z)V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_30 .. :try_end_40} :catch_41

    .line 107
    goto :goto_47

    :catch_41
    move-exception p1

    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->issues:Ljava/util/TreeMap;

    invoke-virtual {p1}, Ljava/util/TreeMap;->clear()V

    .line 108
    :goto_47
    new-instance p1, Lcom/chatgpt/dailybrief/NotesStore;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {p1, v2}, Lcom/chatgpt/dailybrief/NotesStore;-><init>(Landroid/content/SharedPreferences;)V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;

    .line 109
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->migrateNotes()V

    .line 110
    new-instance p1, Lcom/chatgpt/dailybrief/PrivateSync;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {p1, v2}, Lcom/chatgpt/dailybrief/PrivateSync;-><init>(Landroid/content/SharedPreferences;)V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->sync:Lcom/chatgpt/dailybrief/PrivateSync;

    .line 111
    new-instance p1, Lcom/chatgpt/dailybrief/ArticleImages;

    invoke-direct {p1}, Lcom/chatgpt/dailybrief/ArticleImages;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->images:Lcom/chatgpt/dailybrief/ArticleImages;

    .line 112
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->sync:Lcom/chatgpt/dailybrief/PrivateSync;

    invoke-virtual {p1}, Lcom/chatgpt/dailybrief/PrivateSync;->proof()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    .line 113
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "archiveEpoch"

    const-wide/16 v3, 0x0

    invoke-interface {p1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->archiveEpoch:J

    .line 114
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "topicRevision"

    const-wide/16 v3, -0x1

    invoke-interface {p1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->revision:J

    .line 115
    :try_start_83
    new-instance p1, Lorg/json/JSONArray;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "topics"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topics:Lorg/json/JSONArray;
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_83 .. :try_end_92} :catch_93

    goto :goto_94

    :catch_93
    move-exception p1

    .line 116
    :goto_94
    :try_start_94
    new-instance p1, Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "topicDescriptions"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p1, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topicDescriptions:Lorg/json/JSONObject;
    :try_end_a3
    .catch Ljava/lang/Exception; {:try_start_94 .. :try_end_a3} :catch_a4

    goto :goto_a5

    :catch_a4
    move-exception p1

    .line 117
    :goto_a5
    :try_start_a5
    new-instance p1, Lorg/json/JSONObject;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "topicPolicies"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->topicPolicies:Lorg/json/JSONObject;
    :try_end_b4
    .catch Ljava/lang/Exception; {:try_start_a5 .. :try_end_b4} :catch_b5

    goto :goto_b6

    :catch_b5
    move-exception p1

    .line 118
    :goto_b6
    iget-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;

    if-eqz p1, :cond_be

    const-string p1, "\u7b49\u5f85\u540c\u6b65"

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncStatus:Ljava/lang/String;

    .line 119
    :cond_be
    invoke-static {}, Lcom/chatgpt/dailybrief/ReaderActivity;->today()Ljava/time/LocalDate;

    move-result-object p1

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->date:Ljava/time/LocalDate;

    .line 120
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->draw()V

    .line 121
    return-void
.end method

.method protected onDestroy()V
    .registers 2

    const/4 v0, 0x0
    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->replyClose(Z)Z

    .line 126
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->cancelImageWork()V

    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->closeMath()V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->images:Lcom/chatgpt/dailybrief/ArticleImages;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->images:Lcom/chatgpt/dailybrief/ArticleImages;

    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/ArticleImages;->close()V

    :cond_f
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->network:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 127
    return-void
.end method

.method protected onPause()V
    .registers 3

    .line 124
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->active:Z

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pulse:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pulse:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->noteTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void
.end method

.method protected onResume()V
    .registers 3

    .line 123
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->active:Z

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pulse:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pulse:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->syncTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pulse:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->noteTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->pulse:Landroid/os/Handler;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->noteTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


.method private replyCenter()Lcom/chatgpt/dailybrief/ReplyCenter;
    .registers 3
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->replyUi:Lcom/chatgpt/dailybrief/ReplyCenter;
    if-nez v0, :ready
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->notes:Lcom/chatgpt/dailybrief/NotesStore;
    new-instance v0, Lcom/chatgpt/dailybrief/ReplyCenter;
    invoke-direct {v0, p0, v1}, Lcom/chatgpt/dailybrief/ReplyCenter;-><init>(Lcom/chatgpt/dailybrief/ReaderActivity;Lcom/chatgpt/dailybrief/NotesStore;)V
    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->replyUi:Lcom/chatgpt/dailybrief/ReplyCenter;
    :ready
    return-object v0
.end method

.method private replyRefresh()Z
    .registers 2
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->replyUi:Lcom/chatgpt/dailybrief/ReplyCenter;
    if-nez v0, :refresh
    const/4 v0, 0x0
    return v0
    :refresh
    invoke-virtual {v0}, Lcom/chatgpt/dailybrief/ReplyCenter;->refreshIfOpen()Z
    move-result v0
    return v0
.end method

.method private replyClose(Z)Z
    .registers 3
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->replyUi:Lcom/chatgpt/dailybrief/ReplyCenter;
    if-nez v0, :close
    const/4 v0, 0x0
    return v0
    :close
    invoke-virtual {v0, p1}, Lcom/chatgpt/dailybrief/ReplyCenter;->close(Z)Z
    move-result v0
    return v0
.end method

.method replySetRoute()V
    .registers 2
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->cancelImageWork()V
    invoke-direct {p0}, Lcom/chatgpt/dailybrief/ReaderActivity;->closeMath()V
    const-string v0, "replies"
    iput-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->view:Ljava/lang/String;
    const/4 v0, -0x1
    iput v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->index:I
    return-void
.end method

.method replyBack()V
    .registers 2
    const-string v0, "replies"
    invoke-direct {p0, v0}, Lcom/chatgpt/dailybrief/ReaderActivity;->switchTo(Ljava/lang/String;)V
    return-void
.end method

.method replySync(Z)V
    .registers 2
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->syncNotes(Z)V
    return-void
.end method

.method replySend(Ljava/lang/String;)V
    .registers 2
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->submitNote(Ljava/lang/String;)V
    return-void
.end method

.method replyToast(Ljava/lang/String;)V
    .registers 2
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->toast(Ljava/lang/String;)V
    return-void
.end method

.method replyPaired()Z
    .registers 2
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->proof:Ljava/lang/String;
    if-nez v0, :yes
    const/4 v0, 0x0
    return v0
    :yes
    const/4 v0, 0x1
    return v0
.end method

.method replyBusy(Ljava/lang/String;)Z
    .registers 3
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->noteBusy:Ljava/util/HashSet;
    invoke-virtual {v0, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method


.method replyEdit(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 3
    invoke-direct {p0, p1, p2}, Lcom/chatgpt/dailybrief/ReaderActivity;->editNote(Lorg/json/JSONObject;Ljava/lang/String;)V
    return-void
.end method

.method replyDelete(Ljava/lang/String;)V
    .registers 2
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->confirmDeleteNote(Ljava/lang/String;)V
    return-void
.end method

.method replyAsk(Ljava/lang/String;)V
    .registers 2
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->confirmSubmit(Ljava/lang/String;)V
    return-void
.end method

.method replyArticle(Lorg/json/JSONObject;)V
    .registers 2
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->openNoteArticle(Lorg/json/JSONObject;)V
    return-void
.end method

.method replyArticleJump(Lorg/json/JSONObject;Ljava/lang/String;)V
    .registers 5
    invoke-direct {p0, p1}, Lcom/chatgpt/dailybrief/ReaderActivity;->openNoteArticle(Lorg/json/JSONObject;)V
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->screenScroll:Landroid/widget/ScrollView;
    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity;->mathArticle:Lcom/chatgpt/dailybrief/MathArticleView;
    invoke-static {p0, v0, v1, p2}, Lcom/chatgpt/dailybrief/ReplyCenter;->locateExcerpt(Lcom/chatgpt/dailybrief/ReaderActivity;Landroid/widget/ScrollView;Lcom/chatgpt/dailybrief/MathArticleView;Ljava/lang/String;)V
    return-void
.end method
