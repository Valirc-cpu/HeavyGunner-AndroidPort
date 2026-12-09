.class Lcom/com2us/hub/activity/fe;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/widget/AdapterView$OnItemClickListener;"
    }
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/activity/ActivitySearchFriends;

.field private final synthetic a:[Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/ActivitySearchFriends;[Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/fe;->a:Lcom/com2us/hub/activity/ActivitySearchFriends;

    iput-object p2, p0, Lcom/com2us/hub/activity/fe;->a:[Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/com2us/hub/activity/fe;->a:[Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;

    aget-object v0, v0, p3

    invoke-interface {v0}, Lcom/com2us/hub/activity/ActivitySearchFriends$Entry;->run()V

    return-void
.end method
