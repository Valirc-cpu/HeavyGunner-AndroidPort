.class public Lcom/com2us/hub/rosemary/RosemaryWSNews$RSSItem;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/com2us/hub/rosemary/RosemaryWSNews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "RSSItem"
.end annotation


# instance fields
.field final synthetic a:Lcom/com2us/hub/rosemary/RosemaryWSNews;

.field public link:Ljava/lang/String;

.field public title:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/com2us/hub/rosemary/RosemaryWSNews;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/rosemary/RosemaryWSNews$RSSItem;->a:Lcom/com2us/hub/rosemary/RosemaryWSNews;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor <init>(Lcom/com2us/hub/rosemary/RosemaryWSNews;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/com2us/hub/rosemary/RosemaryWSNews$RSSItem;->a:Lcom/com2us/hub/rosemary/RosemaryWSNews;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/com2us/hub/rosemary/RosemaryWSNews$RSSItem;->title:Ljava/lang/String;

    iput-object p3, p0, Lcom/com2us/hub/rosemary/RosemaryWSNews$RSSItem;->link:Ljava/lang/String;

    return-void
.end method
