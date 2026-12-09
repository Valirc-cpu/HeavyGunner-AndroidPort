.class Lcom/com2us/hub/activity/eN;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/eJ;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/eJ;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/eN;->a:Lcom/com2us/hub/activity/eJ;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    :try_start_0
    iget-object v0, p0, Lcom/com2us/hub/activity/eN;->a:Lcom/com2us/hub/activity/eJ;

    invoke-static {v0}, Lcom/com2us/hub/activity/eJ;->a(Lcom/com2us/hub/activity/eJ;)Lcom/com2us/hub/activity/ActivityMyInfoEx;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityMyInfoEx;->a(Lcom/com2us/hub/activity/ActivityMyInfoEx;)Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/com2us/hub/activity/ProfileGamesListViewAdapter;->notifyDataSetChanged()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
