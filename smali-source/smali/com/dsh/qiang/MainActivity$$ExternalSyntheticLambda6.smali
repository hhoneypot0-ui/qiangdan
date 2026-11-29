.class public final synthetic Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;

# instance fields
.field public final synthetic f$0:Lcom/dsh/qiang/MainActivity;


# direct methods
.method public synthetic constructor <init>(Lcom/dsh/qiang/MainActivity;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v0, p1

    iput-object v0, p0, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda6;->f$0:Lcom/dsh/qiang/MainActivity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/dsh/qiang/MainActivity$$ExternalSyntheticLambda6;->f$0:Lcom/dsh/qiang/MainActivity;

    iget-object v0, v0, Lcom/dsh/qiang/MainActivity;->advBox:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
