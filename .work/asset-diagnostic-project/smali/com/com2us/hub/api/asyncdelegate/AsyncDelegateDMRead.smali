.class public interface abstract Lcom/com2us/hub/api/asyncdelegate/AsyncDelegateDMRead;
.super Ljava/lang/Object;


# virtual methods
.method public abstract onFail(Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract onSuccess(Ljava/lang/Object;Ljava/util/ArrayList;Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/User;",
            ">;",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/dm/MessageViaInfo;",
            ">;",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/com2us/hub/api/resource/dm/DirectMessage;",
            ">;)V"
        }
    .end annotation
.end method
