.class public interface abstract Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;
.super Ljava/lang/Object;
.source "ControlInterface.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;
.implements Lnet/kdt/pojavlaunch/GrabListener;


# virtual methods
.method public abstract applySize(Ljava/lang/String;Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Ljava/lang/String;
.end method

.method public abstract canSnap(Lnet/kdt/pojavlaunch/customcontrols/buttons/ControlInterface;)Z
.end method

.method public abstract cloneButton()V
.end method

.method public abstract computeCornerRadius(F)F
.end method

.method public abstract generateDynamicX(F)Ljava/lang/String;
.end method

.method public abstract generateDynamicY(F)Ljava/lang/String;
.end method

.method public abstract getControlLayoutParent()Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;
.end method

.method public abstract getControlView()Landroid/view/View;
.end method

.method public abstract getProperties()Lnet/kdt/pojavlaunch/customcontrols/ControlData;
.end method

.method public abstract injectBehaviors()V
.end method

.method public abstract injectGrabListenerBehavior()V
.end method

.method public abstract injectLayoutParamBehavior()V
.end method

.method public abstract injectProperties()V
.end method

.method public abstract injectTouchEventBehavior()V
.end method

.method public abstract loadEditValues(Lnet/kdt/pojavlaunch/customcontrols/handleview/EditControlSideDialog;)V
.end method

.method public abstract onGrabState(Z)V
.end method

.method public abstract onLongClick(Landroid/view/View;)Z
.end method

.method public abstract preProcessProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Lnet/kdt/pojavlaunch/customcontrols/ControlLayout;)Lnet/kdt/pojavlaunch/customcontrols/ControlData;
.end method

.method public abstract regenerateDynamicCoordinates()V
.end method

.method public abstract removeButton()V
.end method

.method public abstract sendKeyPresses(Z)V
.end method

.method public abstract setBackground()V
.end method

.method public abstract setDynamicX(Ljava/lang/String;)V
.end method

.method public abstract setDynamicY(Ljava/lang/String;)V
.end method

.method public abstract setProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;)V
.end method

.method public abstract setProperties(Lnet/kdt/pojavlaunch/customcontrols/ControlData;Z)V
.end method

.method public abstract setVisible(Z)V
.end method

.method public abstract snapAndAlign(FF)V
.end method

.method public abstract updateProperties()V
.end method
