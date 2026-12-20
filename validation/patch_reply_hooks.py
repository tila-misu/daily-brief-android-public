from pathlib import Path
p=Path(__file__).resolve().parents[1]/'smali/com/chatgpt/dailybrief/ReaderActivity.smali'
s=p.read_text()
def change(use, old, new):
 global s
 start=s.index('.method '+use)
 end=s.index('.end method',start)
 body=s[start:end]
 assert body.count(old)==1,(use,old)
 s=s[:start]+body.replace(old,new,1)+s[end:]
C='Lcom/chatgpt/dailybrief/ReaderActivity;'
H='Lcom/chatgpt/dailybrief/ReplyCenter;'
N='Lcom/chatgpt/dailybrief/NotesStore;'
s=s.replace('.field private pollingReplies:Z','.field private pollingReplies:Z\n\n.field private replyUi:'+H,1)
for m,params in [('private draw()V','17'),('private redrawNotes()V','4')]:
 a='    .registers '+params+'\n'
 change(m,a,a+f'\n    invoke-direct/range {{p0 .. p0}}, {C}->replyRefresh()Z\n    move-result v0\n    if-eqz v0, :reply_continue\n    return-void\n    :reply_continue\n')
old=f'    invoke-direct {{v7, v1, v0, v10}}, {C}->marginAdd(Landroid/widget/LinearLayout;Landroid/view/View;I)V'
change('private drawNotes()V',old,old+f'''

    if-eqz v8, :reply_normal_notes
    invoke-direct {{v7}}, {C}->replyCenter(){H}
    move-result-object v0
    iget-object v1, v7, {C}->main:Landroid/widget/LinearLayout;
    invoke-virtual {{v0, v1}}, {H}->list(Landroid/widget/LinearLayout;)V
    return-void
    :reply_normal_notes
''')
for name in ('private drawNotes()V','private showArticleNotes(Lorg/json/JSONObject;)V'):
 change(name,f'invoke-virtual {{v0}}, {N}->keys()Ljava/util/List;',f'invoke-static {{v0}}, {H}->roots({N})Ljava/util/List;')
start=s.index('.method synthetic lambda$drawNotes$30$com-chatgpt-dailybrief-ReaderActivity(')
end=s.index('.end method',start)
s=s[:start]+f'''.method synthetic lambda$drawNotes$30$com-chatgpt-dailybrief-ReaderActivity(Lorg/json/JSONObject;)V
    .registers 3
    invoke-direct {{p0}}, {C}->replyCenter(){H}
    move-result-object v0
    invoke-virtual {{v0, p1}}, {H}->openFrom(Lorg/json/JSONObject;)V
    return-void
'''+s[end:]
change('synthetic lambda$submitNote$37$com-chatgpt-dailybrief-ReaderActivity(',f'    .line 609\n    invoke-direct {{p0}}, {C}->visibleNotes()Z',f'''    .line 609
    invoke-direct {{p0}}, {C}->replyRefresh()Z
    move-result p1
    if-eqz p1, :reply_normal_submit
    return-void
    :reply_normal_submit
    invoke-direct {{p0}}, {C}->visibleNotes()Z''')
change('private deleteNote(Ljava/lang/String;)V',f'    :goto_2e\n    invoke-virtual {{v1, p1, v2}}, {N}->save',f'    :goto_2e\n    move-object v5, p1\n    invoke-virtual {{v1, p1, v2}}, {N}->save')
change('private deleteNote(Ljava/lang/String;)V','    :cond_3a\n',f'''    :cond_3a
    invoke-direct {{p0}}, {C}->replyCenter(){H}
    move-result-object v1
    invoke-virtual {{v1, v5}}, {H}->cascadeDeleted(Ljava/lang/String;)V
''')
change('public onBackPressed()V','    .registers 3\n',f'''    .registers 3

    const/4 v0, 0x1
    invoke-direct {{p0, v0}}, {C}->replyClose(Z)Z
    move-result v0
    if-eqz v0, :reply_normal_back
    return-void
    :reply_normal_back
''')
change('protected onDestroy()V','    .registers 2\n',f'''    .registers 2

    const/4 v0, 0x0
    invoke-direct {{p0, v0}}, {C}->replyClose(Z)Z
''')
s+=f'''

.method private replyCenter(){H}
    .registers 3
    iget-object v0, p0, {C}->replyUi:{H}
    if-nez v0, :ready
    iget-object v1, p0, {C}->notes:{N}
    new-instance v0, {H}
    invoke-direct {{v0, p0, v1}}, {H}-><init>({C}{N})V
    iput-object v0, p0, {C}->replyUi:{H}
    :ready
    return-object v0
.end method

.method private replyRefresh()Z
    .registers 2
    iget-object v0, p0, {C}->replyUi:{H}
    if-nez v0, :refresh
    const/4 v0, 0x0
    return v0
    :refresh
    invoke-virtual {{v0}}, {H}->refreshIfOpen()Z
    move-result v0
    return v0
.end method

.method private replyClose(Z)Z
    .registers 3
    iget-object v0, p0, {C}->replyUi:{H}
    if-nez v0, :close
    const/4 v0, 0x0
    return v0
    :close
    invoke-virtual {{v0, p1}}, {H}->close(Z)Z
    move-result v0
    return v0
.end method

.method replySetRoute()V
    .registers 2
    invoke-direct {{p0}}, {C}->cancelImageWork()V
    invoke-direct {{p0}}, {C}->closeMath()V
    const-string v0, "replies"
    iput-object v0, p0, {C}->view:Ljava/lang/String;
    const/4 v0, -0x1
    iput v0, p0, {C}->index:I
    return-void
.end method

.method replyBack()V
    .registers 2
    const-string v0, "replies"
    invoke-direct {{p0, v0}}, {C}->switchTo(Ljava/lang/String;)V
    return-void
.end method

.method replySync(Z)V
    .registers 2
    invoke-direct {{p0, p1}}, {C}->syncNotes(Z)V
    return-void
.end method

.method replySend(Ljava/lang/String;)V
    .registers 2
    invoke-direct {{p0, p1}}, {C}->submitNote(Ljava/lang/String;)V
    return-void
.end method

.method replyToast(Ljava/lang/String;)V
    .registers 2
    invoke-direct {{p0, p1}}, {C}->toast(Ljava/lang/String;)V
    return-void
.end method

.method replyPaired()Z
    .registers 2
    iget-object v0, p0, {C}->proof:Ljava/lang/String;
    if-nez v0, :yes
    const/4 v0, 0x0
    return v0
    :yes
    const/4 v0, 0x1
    return v0
.end method

.method replyBusy(Ljava/lang/String;)Z
    .registers 3
    iget-object v0, p0, {C}->noteBusy:Ljava/util/HashSet;
    invoke-virtual {{v0, p1}}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method
'''
p.write_text(s)
