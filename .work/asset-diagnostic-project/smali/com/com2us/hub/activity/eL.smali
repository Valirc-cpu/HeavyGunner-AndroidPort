.class Lcom/com2us/hub/activity/eL;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/eJ;

.field private final synthetic a:Lcom/com2us/hub/api/resource/GameItem;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/eJ;Lcom/com2us/hub/api/resource/GameItem;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/eL;->a:Lcom/com2us/hub/activity/eJ;

    iput-object p2, p0, Lcom/com2us/hub/activity/eL;->a:Lcom/com2us/hub/api/resource/GameItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/eL;->a:Lcom/com2us/hub/activity/eJ;

    invoke-static {v0}, Lcom/com2us/hub/activity/eJ;->a(Lcom/com2us/hub/activity/eJ;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v0

    iget-object v0, v0, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->listData:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/com2us/hub/activity/eL;->a:Lcom/com2us/hub/api/resource/GameItem;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
