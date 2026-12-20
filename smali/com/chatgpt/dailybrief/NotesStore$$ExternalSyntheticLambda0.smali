.class public final synthetic Lcom/chatgpt/dailybrief/NotesStore$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lcom/chatgpt/dailybrief/NotesStore;


# direct methods
.method public synthetic constructor <init>(Lcom/chatgpt/dailybrief/NotesStore;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/chatgpt/dailybrief/NotesStore$$ExternalSyntheticLambda0;->f$0:Lcom/chatgpt/dailybrief/NotesStore;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/chatgpt/dailybrief/NotesStore$$ExternalSyntheticLambda0;->f$0:Lcom/chatgpt/dailybrief/NotesStore;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Lcom/chatgpt/dailybrief/NotesStore;->lambda$keys$0$com-chatgpt-dailybrief-NotesStore(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method
