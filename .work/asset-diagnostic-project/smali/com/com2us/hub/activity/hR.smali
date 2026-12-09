.class Lcom/com2us/hub/activity/hR;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private final synthetic a:I

.field private final synthetic b:I


# direct methods
.method constructor <init>(II)V
    .locals 0

    iput p1, p0, Lcom/com2us/hub/activity/hR;->a:I

    iput p2, p0, Lcom/com2us/hub/activity/hR;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    iget v0, p0, Lcom/com2us/hub/activity/hR;->a:I

    iget v1, p0, Lcom/com2us/hub/activity/hR;->b:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/com2us/hub/activity/HubConstant;->a(II[Ljava/lang/String;I)V

    return-void
.end method
