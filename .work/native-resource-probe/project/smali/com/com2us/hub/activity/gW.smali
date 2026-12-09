.class Lcom/com2us/hub/activity/gW;
.super Lcom/com2us/hub/activity/FriendRequestListViewAdapter;


# static fields
.field private static a:I


# instance fields
.field private a:Lorg/json/JSONArray;

.field private a:[I

.field private a:[Lcom/com2us/hub/api/resource/User;

.field private b:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xf

    sput v0, Lcom/com2us/hub/activity/gW;->a:I

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;II)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;-><init>(Landroid/app/Activity;II)V

    iput-object v0, p0, Lcom/com2us/hub/activity/gW;->a:Lorg/json/JSONArray;

    iput-object v0, p0, Lcom/com2us/hub/activity/gW;->a:[I

    iput-object v0, p0, Lcom/com2us/hub/activity/gW;->a:[Lcom/com2us/hub/api/resource/User;

    const/4 v0, 0x0

    iput v0, p0, Lcom/com2us/hub/activity/gW;->b:I

    return-void
.end method

.method public constructor <init>(Landroid/app/Activity;IILorg/json/JSONArray;[I[Lcom/com2us/hub/api/resource/User;)V
    .locals 6

    const/4 v5, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, p3}, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;-><init>(Landroid/app/Activity;II)V

    iput-object p4, p0, Lcom/com2us/hub/activity/gW;->a:Lorg/json/JSONArray;

    move v0, v1

    move v2, v1

    :goto_0
    array-length v3, p5

    if-lt v2, v3, :cond_0

    if-lez v0, :cond_6

    new-array v2, v0, [I

    iput-object v2, p0, Lcom/com2us/hub/activity/gW;->a:[I

    if-eqz p6, :cond_2

    new-array v0, v0, [Lcom/com2us/hub/api/resource/User;

    iput-object v0, p0, Lcom/com2us/hub/activity/gW;->a:[Lcom/com2us/hub/api/resource/User;

    :goto_1
    move v0, v1

    move v2, v1

    :goto_2
    array-length v3, p5

    if-lt v2, v3, :cond_3

    :goto_3
    iput v1, p0, Lcom/com2us/hub/activity/gW;->b:I

    return-void

    :cond_0
    aget v3, p5, v2

    if-ltz v3, :cond_1

    aget v3, p5, v2

    iget-object v4, p0, Lcom/com2us/hub/activity/gW;->a:Lorg/json/JSONArray;

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_1

    add-int/lit8 v0, v0, 0x1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    iput-object v5, p0, Lcom/com2us/hub/activity/gW;->a:[Lcom/com2us/hub/api/resource/User;

    goto :goto_1

    :cond_3
    aget v3, p5, v2

    if-ltz v3, :cond_5

    aget v3, p5, v2

    iget-object v4, p0, Lcom/com2us/hub/activity/gW;->a:Lorg/json/JSONArray;

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_5

    iget-object v3, p0, Lcom/com2us/hub/activity/gW;->a:[I

    aget v4, p5, v2

    aput v4, v3, v0

    if-eqz p6, :cond_4

    iget-object v3, p0, Lcom/com2us/hub/activity/gW;->a:[Lcom/com2us/hub/api/resource/User;

    aget-object v4, p6, v2

    aput-object v4, v3, v0

    :cond_4
    add-int/lit8 v0, v0, 0x1

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_6
    iput-object v5, p0, Lcom/com2us/hub/activity/gW;->a:[I

    iput-object v5, p0, Lcom/com2us/hub/activity/gW;->a:[Lcom/com2us/hub/api/resource/User;

    goto :goto_3
.end method


# virtual methods
.method public a(I)Lcom/com2us/hub/api/resource/User;
    .locals 2

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/com2us/hub/activity/gW;->a:[Lcom/com2us/hub/api/resource/User;

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    if-ltz p1, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/activity/gW;->a:[Lcom/com2us/hub/api/resource/User;

    array-length v1, v1

    if-ge p1, v1, :cond_0

    iget-object v0, p0, Lcom/com2us/hub/activity/gW;->a:[Lcom/com2us/hub/api/resource/User;

    aget-object v0, v0, p1

    goto :goto_0
.end method

.method public a(I)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-ltz p1, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/activity/gW;->a:[I

    array-length v1, v1

    if-lt p1, v1, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    :try_start_0
    iget-object v1, p0, Lcom/com2us/hub/activity/gW;->a:Lorg/json/JSONArray;

    iget-object v2, p0, Lcom/com2us/hub/activity/gW;->a:[I

    aget v2, v2, p1

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "uid"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public a()V
    .locals 5

    invoke-virtual {p0}, Lcom/com2us/hub/activity/gW;->a()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/com2us/hub/activity/gW;->a:[I

    array-length v0, v0

    iget v1, p0, Lcom/com2us/hub/activity/gW;->b:I

    sget v2, Lcom/com2us/hub/activity/gW;->a:I

    add-int/2addr v1, v2

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lcom/com2us/hub/activity/gW;->a:[I

    array-length v0, v0

    :goto_1
    iget v1, p0, Lcom/com2us/hub/activity/gW;->b:I

    :goto_2
    if-lt v1, v0, :cond_2

    iput v0, p0, Lcom/com2us/hub/activity/gW;->b:I

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/com2us/hub/activity/gW;->b:I

    sget v1, Lcom/com2us/hub/activity/gW;->a:I

    add-int/2addr v0, v1

    goto :goto_1

    :cond_2
    :try_start_0
    iget-object v2, p0, Lcom/com2us/hub/activity/gW;->a:Lorg/json/JSONArray;

    iget-object v3, p0, Lcom/com2us/hub/activity/gW;->a:[I

    aget v3, v3, v1

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v3, p0, Lcom/com2us/hub/activity/gW;->a:[Lcom/com2us/hub/api/resource/User;

    if-eqz v3, :cond_7

    iget-object v3, p0, Lcom/com2us/hub/activity/gW;->a:[Lcom/com2us/hub/api/resource/User;

    aget-object v3, v3, v1

    if-eqz v3, :cond_7

    iget-object v2, p0, Lcom/com2us/hub/activity/gW;->a:[Lcom/com2us/hub/api/resource/User;

    aget-object v2, v2, v1

    iget-object v3, v2, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v4, "none"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    sget v3, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_REQUEST:I

    invoke-virtual {p0, v2, v3}, Lcom/com2us/hub/activity/gW;->add(Lcom/com2us/hub/api/resource/User;I)V

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    iget-object v3, v2, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v4, "added"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    sget v3, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_ADDED:I

    invoke-virtual {p0, v2, v3}, Lcom/com2us/hub/activity/gW;->add(Lcom/com2us/hub/api/resource/User;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    iput v1, p0, Lcom/com2us/hub/activity/gW;->b:I

    goto :goto_0

    :cond_4
    :try_start_1
    iget-object v3, v2, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v4, "request"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    sget v3, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_CANCEL:I

    invoke-virtual {p0, v2, v3}, Lcom/com2us/hub/activity/gW;->add(Lcom/com2us/hub/api/resource/User;I)V

    goto :goto_3

    :cond_5
    iget-object v3, v2, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    const-string v4, "requested"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    sget v3, Lcom/com2us/hub/activity/FriendRequestListViewAdapter;->STATE_DENY_ACCEPT:I

    invoke-virtual {p0, v2, v3}, Lcom/com2us/hub/activity/gW;->add(Lcom/com2us/hub/api/resource/User;I)V

    goto :goto_3

    :cond_6
    invoke-virtual {p0, v2}, Lcom/com2us/hub/activity/gW;->add(Lcom/com2us/hub/api/resource/User;)V

    goto :goto_3

    :cond_7
    new-instance v3, Lcom/com2us/hub/api/resource/User;

    invoke-direct {v3}, Lcom/com2us/hub/api/resource/User;-><init>()V

    const-string v4, "name"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lcom/com2us/hub/api/resource/User;->nickname:Ljava/lang/String;

    const-string v4, "pic_square"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Lcom/com2us/hub/api/resource/User;->pubavatar:Ljava/lang/String;

    const-string v2, "none"

    iput-object v2, v3, Lcom/com2us/hub/api/resource/User;->status:Ljava/lang/String;

    invoke-virtual {p0, v3}, Lcom/com2us/hub/activity/gW;->add(Lcom/com2us/hub/api/resource/User;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3
.end method

.method public a()Z
    .locals 3

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/com2us/hub/activity/gW;->a:Lorg/json/JSONArray;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/com2us/hub/activity/gW;->a:[I

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v1, p0, Lcom/com2us/hub/activity/gW;->b:I

    iget-object v2, p0, Lcom/com2us/hub/activity/gW;->a:[I

    array-length v2, v2

    if-ge v1, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method
