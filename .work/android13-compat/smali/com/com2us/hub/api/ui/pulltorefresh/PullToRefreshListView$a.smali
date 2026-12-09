.class Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "a"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;


# direct methods
.method private constructor <init>(Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$a;->a:Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$a;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$a;-><init>(Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$a;->a:Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;

    invoke-static {v0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->a(Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;)I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$a;->a:Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;

    invoke-virtual {v0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->prepareForRefresh()V

    iget-object v0, p0, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView$a;->a:Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;

    invoke-virtual {v0}, Lcom/com2us/hub/api/ui/pulltorefresh/PullToRefreshListView;->onRefresh()V

    :cond_0
    return-void
.end method
