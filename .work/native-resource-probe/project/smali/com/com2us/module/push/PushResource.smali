.class Lcom/com2us/module/push/PushResource;
.super Ljava/lang/Object;
.source "PushResourceHandler.java"

# interfaces
.implements Ljava/io/Serializable;


# static fields
.field private static final serialVersionUID:J = 0x91d178e86988105L


# instance fields
.field active:Ljava/lang/String;

.field broadcastAction:Ljava/lang/String;

.field elapsedRealtime:J

.field icon:Ljava/lang/String;

.field msg:Ljava/lang/String;

.field noticeID:Ljava/lang/String;

.field packageName:Ljava/lang/String;

.field pushID:Ljava/lang/String;

.field savedCurrentTime:J

.field sound:Ljava/lang/String;

.field ticker:Ljava/lang/String;

.field title:Ljava/lang/String;

.field triggerAtTime:J

.field type:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JJJLjava/lang/String;)V
    .locals 4
    .param p1, "pushID"    # Ljava/lang/String;
    .param p2, "title"    # Ljava/lang/String;
    .param p3, "msg"    # Ljava/lang/String;
    .param p4, "ticker"    # Ljava/lang/String;
    .param p5, "noticeID"    # Ljava/lang/String;
    .param p6, "type"    # Ljava/lang/String;
    .param p7, "icon"    # Ljava/lang/String;
    .param p8, "sound"    # Ljava/lang/String;
    .param p9, "active"    # Ljava/lang/String;
    .param p10, "packageName"    # Ljava/lang/String;
    .param p11, "elapsedRealtime"    # J
    .param p13, "savedCurrentTime"    # J
    .param p15, "triggerAtTime"    # J
    .param p17, "broadcastAction"    # Ljava/lang/String;

    .prologue
    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "[PushResource]"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/module/push/PushConfig;->LogI(Ljava/lang/String;)V

    .line 107
    iput-object p1, p0, Lcom/com2us/module/push/PushResource;->pushID:Ljava/lang/String;

    .line 109
    iput-object p2, p0, Lcom/com2us/module/push/PushResource;->title:Ljava/lang/String;

    .line 110
    iput-object p3, p0, Lcom/com2us/module/push/PushResource;->msg:Ljava/lang/String;

    .line 111
    iput-object p4, p0, Lcom/com2us/module/push/PushResource;->ticker:Ljava/lang/String;

    .line 112
    iput-object p5, p0, Lcom/com2us/module/push/PushResource;->noticeID:Ljava/lang/String;

    .line 113
    iput-object p6, p0, Lcom/com2us/module/push/PushResource;->type:Ljava/lang/String;

    .line 114
    iput-object p7, p0, Lcom/com2us/module/push/PushResource;->icon:Ljava/lang/String;

    .line 115
    iput-object p8, p0, Lcom/com2us/module/push/PushResource;->sound:Ljava/lang/String;

    .line 116
    iput-object p9, p0, Lcom/com2us/module/push/PushResource;->active:Ljava/lang/String;

    .line 117
    iput-object p10, p0, Lcom/com2us/module/push/PushResource;->packageName:Ljava/lang/String;

    .line 118
    iput-wide p11, p0, Lcom/com2us/module/push/PushResource;->elapsedRealtime:J

    .line 119
    move-wide/from16 v0, p13

    iput-wide v0, p0, Lcom/com2us/module/push/PushResource;->savedCurrentTime:J

    .line 120
    move-wide/from16 v0, p15

    iput-wide v0, p0, Lcom/com2us/module/push/PushResource;->triggerAtTime:J

    .line 121
    move-object/from16 v0, p17

    iput-object v0, p0, Lcom/com2us/module/push/PushResource;->broadcastAction:Ljava/lang/String;

    .line 122
    return-void
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 4

    .prologue
    .line 125
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    .line 127
    .local v0, "sb":Ljava/lang/StringBuffer;
    const-string v1, "[pushID="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/push/PushResource;->pushID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 128
    const-string v2, ",title="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/push/PushResource;->title:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 129
    const-string v2, ",msg="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/push/PushResource;->msg:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 130
    const-string v2, ",ticker="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/push/PushResource;->ticker:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 131
    const-string v2, ",noticeID="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/push/PushResource;->noticeID:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 132
    const-string v2, ",type="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/push/PushResource;->type:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 133
    const-string v2, ",icon="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/push/PushResource;->icon:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 134
    const-string v2, ",sound="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/push/PushResource;->sound:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 135
    const-string v2, ",active="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/push/PushResource;->active:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 136
    const-string v2, ",packageName="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/push/PushResource;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 137
    const-string v2, ",elapsedRealtime="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-wide v2, p0, Lcom/com2us/module/push/PushResource;->elapsedRealtime:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 138
    const-string v2, ",savedCurrentTime="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-wide v2, p0, Lcom/com2us/module/push/PushResource;->savedCurrentTime:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 139
    const-string v2, ",triggerAtTime="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-wide v2, p0, Lcom/com2us/module/push/PushResource;->triggerAtTime:J

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuffer;->append(J)Ljava/lang/StringBuffer;

    move-result-object v1

    .line 140
    const-string v2, ",broadcastAction="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/module/push/PushResource;->broadcastAction:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    .line 142
    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method
