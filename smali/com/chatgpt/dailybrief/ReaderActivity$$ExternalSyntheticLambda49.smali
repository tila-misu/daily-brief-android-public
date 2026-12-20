.class public final synthetic Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Landroid/widget/EditText;

.field public final synthetic f$4:Landroid/widget/Spinner;

.field public final synthetic f$5:Landroid/widget/Spinner;

.field public final synthetic f$6:J


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/ReaderActivity;Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Spinner;Landroid/widget/Spinner;J)V
    .registers 9

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iput-object p2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;->f$3:Landroid/widget/EditText;

    iput-object p5, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;->f$4:Landroid/widget/Spinner;

    iput-object p6, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;->f$5:Landroid/widget/Spinner;

    iput-wide p7, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;->f$6:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;->f$0:Lcom/chatgpt/dailybrief/ReaderActivity;

    iget-object v1, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;->f$3:Landroid/widget/EditText;

    iget-object v4, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;->f$4:Landroid/widget/Spinner;

    iget-object v5, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;->f$5:Landroid/widget/Spinner;

    iget-wide v6, p0, Lcom/chatgpt/dailybrief/ReaderActivity$$ExternalSyntheticLambda49;->f$6:J

    invoke-virtual/range {v0 .. v7}, Lcom/chatgpt/dailybrief/ReaderActivity;->lambda$showTopicEditor$57$com-chatgpt-dailybrief-ReaderActivity(Ljava/lang/String;Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/Spinner;Landroid/widget/Spinner;J)V

    return-void
.end method
