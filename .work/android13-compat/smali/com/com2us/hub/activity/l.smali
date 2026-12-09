.class Lcom/com2us/hub/activity/l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:Landroid/widget/GridView;

.field private final synthetic a:Landroid/widget/LinearLayout;

.field private final synthetic a:Landroid/widget/TextView;

.field final synthetic a:Lcom/com2us/hub/activity/j;

.field private final synthetic a:Ljava/lang/String;

.field private final synthetic a:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/com2us/hub/activity/j;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/LinearLayout;Ljava/util/ArrayList;Landroid/widget/GridView;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/activity/l;->a:Lcom/com2us/hub/activity/j;

    iput-object p2, p0, Lcom/com2us/hub/activity/l;->a:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/com2us/hub/activity/l;->a:Ljava/lang/String;

    iput-object p4, p0, Lcom/com2us/hub/activity/l;->a:Landroid/widget/LinearLayout;

    iput-object p5, p0, Lcom/com2us/hub/activity/l;->a:Ljava/util/ArrayList;

    iput-object p6, p0, Lcom/com2us/hub/activity/l;->a:Landroid/widget/GridView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/com2us/hub/activity/l;)Lcom/com2us/hub/activity/j;
    .locals 1

    iget-object v0, p0, Lcom/com2us/hub/activity/l;->a:Lcom/com2us/hub/activity/j;

    return-object v0
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/com2us/hub/activity/l;->a:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/com2us/hub/activity/l;->a:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/l;->a:Lcom/com2us/hub/activity/j;

    invoke-static {v0}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v0

    invoke-static {v0}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a(Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;)Landroid/widget/LinearLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/com2us/hub/activity/l;->a:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;

    iget-object v1, p0, Lcom/com2us/hub/activity/l;->a:Lcom/com2us/hub/activity/j;

    invoke-static {v1}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v1

    invoke-static {v1}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/l;->a:Lcom/com2us/hub/activity/j;

    invoke-static {v2}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a(Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;)Lcom/com2us/hub/httpclient/ImageLoader;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;-><init>(Landroid/app/Activity;Lcom/com2us/hub/httpclient/ImageLoader;)V

    iget-object v1, p0, Lcom/com2us/hub/activity/l;->a:Ljava/util/ArrayList;

    iput-object v1, v0, Lcom/com2us/hub/activity/PubavatarGridViewAdapter;->listData:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/com2us/hub/activity/l;->a:Landroid/widget/GridView;

    invoke-virtual {v1, v0}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/l;->a:Landroid/widget/GridView;

    new-instance v1, Lcom/com2us/hub/activity/m;

    invoke-direct {v1, p0}, Lcom/com2us/hub/activity/m;-><init>(Lcom/com2us/hub/activity/l;)V

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v0, p0, Lcom/com2us/hub/activity/l;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    div-int/lit8 v0, v0, 0x5

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/com2us/hub/activity/l;->a:Landroid/widget/GridView;

    invoke-virtual {v1}, Landroid/widget/GridView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget-object v2, p0, Lcom/com2us/hub/activity/l;->a:Lcom/com2us/hub/activity/j;

    invoke-static {v2}, Lcom/com2us/hub/activity/j;->a(Lcom/com2us/hub/activity/j;)Lcom/com2us/hub/activity/i;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/i;->a(Lcom/com2us/hub/activity/i;)Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;

    move-result-object v2

    invoke-static {v2}, Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;->a(Lcom/com2us/hub/activity/ActivityAccountEditPubavatar;)I

    move-result v2

    mul-int/2addr v0, v2

    iput v0, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    return-void
.end method
