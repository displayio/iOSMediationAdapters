//
//  DisplayIOMediationAdapter.m
//  AppLovinMediation
//
//  Created by Ro Do on 04.04.2022.
//

#import "DisplayIOMediationAdapter.h"
#import <DIOSDK/DIOController.h>
#import <DIOSDK/DIOPlacement.h>
#import <DIOSDK/DIOInterstitialPlacement.h>
#import <DIOSDK/DIOBannerPlacement.h>
#import <DIOSDK/DIOInFeedPlacement.h>
#import <DIOSDK/DIOInterscrollerPlacement.h>
#import <DIOSDK/DIOInterswipePlacement.h>
#import <DIOSDK/DIOInlinePlacement.h>


@implementation DisplayIOMediationAdapter {
    DIOAd *dioInterstitialAd;
    DIOAd *dioRevardedAd;
    DIOAd *dioInlineAd;
}

- (void)initializeWithParameters:(id<MAAdapterInitializationParameters>)parameters completionHandler:(void (^)(MAAdapterInitializationStatus, NSString * _Nullable))completionHandler
{
    if ( [[DIOController sharedInstance] initialized]) {
        completionHandler(MAAdapterInitializationStatusInitializedSuccess, nil);
        [self log: @"DIO SDK Initialized"];
        return;
    }
    NSString* appID =  parameters.serverParameters[@"app_id"];
    [self log: @"Initializing DIO SDK adapter... "];
    completionHandler(MAAdapterInitializationStatusInitializing, nil);
    
    [[DIOController sharedInstance] initializeWithAppId:appID completionHandler:^{
        completionHandler(MAAdapterInitializationStatusInitializedSuccess, nil);
        [self log: @"DIO SDK Initialized"];
    } errorHandler:^(NSError *error) {
        completionHandler(MAAdapterInitializationStatusInitializedFailure, nil);
        [self log: @"DIO SDK Initialization Fail"];
    }];
}

- (NSString *)SDKVersion
{
    return [DIOController sharedInstance].getSDKVersion;
}

- (NSString *)adapterVersion
{
    return [DIOController sharedInstance].getSDKVersion;
}

- (BOOL)isAdViewPlacement:(DIOPlacement *)placement
{
    if ([placement isKindOfClass:[DIOInterswipePlacement class]]) {
        return NO;
    }
    return [placement isKindOfClass:[DIOBannerPlacement class]]
        || [placement isKindOfClass:[DIOInFeedPlacement class]]
        || [placement isKindOfClass:[DIOInterscrollerPlacement class]]
        || [placement isKindOfClass:[DIOInlinePlacement class]];
}

- (void)destroy
{
    if (dioInterstitialAd != nil && dioInterstitialAd.impressed) {
        [dioInterstitialAd finish];
        dioInterstitialAd = nil;
    }
    if (dioRevardedAd != nil && dioRevardedAd.impressed) {
        [dioRevardedAd finish];
        dioRevardedAd = nil;
    }
    if (dioInlineAd != nil) {
        [dioInlineAd finish];
        dioInlineAd = nil;
    }
}

- (void)loadInterstitialAdForParameters:(nonnull id<MAAdapterResponseParameters>)parameters andNotify:(nonnull id<MAInterstitialAdapterDelegate>)delegate {
    NSString *placementId = parameters.thirdPartyAdPlacementIdentifier;
    
    DIOPlacement *placement = [[DIOController sharedInstance] placementWithId:placementId];
    if (![placement isKindOfClass:[DIOInterstitialPlacement class]]) {
        [self log: @"Placement %@ is not an interstitial placement", placementId];
        [delegate didFailToLoadInterstitialAdWithError:MAAdapterError.invalidConfiguration];
        return;
    }
    DIOAdRequest *adRequest = [parameters localExtraParameters][DIO_AD_REQUEST];
    if (adRequest != nil) {
        [placement addAdRequest: adRequest];
    } else {
        adRequest = [placement newAdRequest];
    }
    
    [adRequest requestAdWithAdReceivedHandler:^(DIOAd *ad) {
        [self log: @"AD LOADED"];
        self->dioInterstitialAd = ad;
        [delegate didLoadInterstitialAd];
    } noAdHandler:^(NSError *error){
        [self log: @"NO AD: %@", error.localizedDescription];
        [delegate didFailToLoadInterstitialAdWithError:MAAdapterError.noFill];
    }];
}

- (void)showInterstitialAdForParameters:(nonnull id<MAAdapterResponseParameters>)parameters andNotify:(nonnull id<MAInterstitialAdapterDelegate>)delegate {
    if (dioInterstitialAd != nil) {
        UIViewController *presentingViewController;
        if ( ALSdk.versionCode >= 11020199 ) {
            presentingViewController = parameters.presentingViewController ?: [ALUtils topViewControllerFromKeyWindow];
        } else {
            presentingViewController = [ALUtils topViewControllerFromKeyWindow];
        }
        
        [dioInterstitialAd showAdFromViewController:presentingViewController eventHandler:^(DIOAdEvent event){
            switch (event) {
                case DIOAdEventOnShown:{
                    [delegate didDisplayInterstitialAd];
                    break;
                }
                case DIOAdEventOnFailedToShow:{
                    [delegate didFailToDisplayInterstitialAdWithError: MAAdapterError.adDisplayFailedError];
                    break;
                }
                case DIOAdEventOnClicked:{
                    [delegate didClickInterstitialAd];
                    break;
                }
                case DIOAdEventOnClosed:{
                    [delegate didHideInterstitialAd];
                    break;
                }
                case DIOAdEventOnAdStarted:
                case DIOAdEventOnAdCompleted:
                case DIOAdEventOnSwipedOut:
                case DIOAdEventOnSnapped:
                case DIOAdEventOnMuted:
                case DIOAdEventOnUnmuted:
                    break;
            }
        }];
        
    } else {
        [delegate didFailToDisplayInterstitialAdWithError:MAAdapterError.internalError];
    }
}


- (void)loadRewardedAdForParameters:(nonnull id<MAAdapterResponseParameters>)parameters andNotify:(nonnull id<MARewardedAdapterDelegate>)delegate {
    NSString *placementId = parameters.thirdPartyAdPlacementIdentifier;
    
    DIOPlacement *placement = [[DIOController sharedInstance] placementWithId:placementId];
    if (![placement isKindOfClass:[DIOInterstitialPlacement class]]) {
        [self log: @"Placement %@ is not an interstitial placement", placementId];
        [delegate didFailToLoadRewardedAdWithError:MAAdapterError.invalidConfiguration];
        return;
    }
    DIOAdRequest *adRequest = [parameters localExtraParameters][DIO_AD_REQUEST];
    if (adRequest != nil) {
        [placement addAdRequest: adRequest];
    } else {
        adRequest = [placement newAdRequest];
    }
    
    [adRequest requestAdWithAdReceivedHandler:^(DIOAd *ad) {
        [self log: @"AD LOADED"];
        self->dioRevardedAd = ad;
        [delegate didLoadRewardedAd];
        [self configureRewardForParameters:parameters];
    } noAdHandler:^(NSError *error){
        [self log: @"NO AD: %@", error.localizedDescription];
        [delegate didFailToLoadRewardedAdWithError:MAAdapterError.noFill];
    }];
}

- (void)showRewardedAdForParameters:(nonnull id<MAAdapterResponseParameters>)parameters andNotify:(nonnull id<MARewardedAdapterDelegate>)delegate {
    if (dioRevardedAd != nil) {
        UIViewController *presentingViewController;
        if ( ALSdk.versionCode >= 11020199 ) {
            presentingViewController = parameters.presentingViewController ?: [ALUtils topViewControllerFromKeyWindow];
        } else {
            presentingViewController = [ALUtils topViewControllerFromKeyWindow];
        }
        
        [dioRevardedAd showAdFromViewController:presentingViewController eventHandler:^(DIOAdEvent event){
            switch (event) {
                case DIOAdEventOnShown:{
                    [delegate didDisplayRewardedAd];
                    break;
                }
                case DIOAdEventOnFailedToShow:{
                    [delegate didFailToDisplayRewardedAdWithError: MAAdapterError.adDisplayFailedError];
                    break;
                }
                case DIOAdEventOnClicked:{
                    [delegate didClickRewardedAd];
                    break;
                }
                case DIOAdEventOnClosed:
                    [delegate didHideRewardedAd];
                    break;
                case DIOAdEventOnAdCompleted:{
                    [delegate didRewardUserWithReward:[self reward]];
                    break;
                }
                case DIOAdEventOnAdStarted:
                case DIOAdEventOnSwipedOut:
                case DIOAdEventOnSnapped:
                case DIOAdEventOnMuted:
                case DIOAdEventOnUnmuted:
                    break;
            }
        }];
        
    } else {
        [delegate didFailToDisplayRewardedAdWithError:MAAdapterError.internalError];
    }
}

- (void)loadAdViewAdForParameters:(nonnull id<MAAdapterResponseParameters>)parameters adFormat:(nonnull MAAdFormat *)adFormat andNotify:(nonnull id<MAAdViewAdapterDelegate>)delegate {
    NSString *placementId = parameters.thirdPartyAdPlacementIdentifier;
    
    DIOPlacement *placement = [[DIOController sharedInstance] placementWithId:placementId];
    if (placement == nil) {
        [delegate didFailToLoadAdViewAdWithError:MAAdapterError.internalError];
        return;
    }
    if (![self isAdViewPlacement:placement]) {
        [self log: @"Placement %@ is not supported for ad view formats", placementId];
        [delegate didFailToLoadAdViewAdWithError:MAAdapterError.invalidConfiguration];
        return;
    }
    DIOAdRequest *adRequest = [parameters localExtraParameters][DIO_AD_REQUEST];

    if (adRequest == nil) {
        adRequest = [placement newAdRequest];
    } else {
        DIOAdRequest* existed = [placement adRequestById:adRequest.ID];
        if (existed) {
            adRequest = [placement newAdRequest];
        } else {
            [placement addAdRequest:adRequest];
        }
    }
    [adRequest requestAdWithAdReceivedHandler:^(DIOAd *ad) {
        [self log: @"AD LOADED"];
        self->dioInlineAd = ad;
        [self handleInlineAdEvents:ad andNotify:delegate];
        
        UIView *adView = [ad view];
        [delegate didLoadAdForAdView: adView];
    } noAdHandler:^(NSError *error){
        [self log: @"NO AD: %@", error.localizedDescription];
        [delegate didFailToLoadAdViewAdWithError:MAAdapterError.noFill];
    }];
}

- (void)handleInlineAdEvents:(DIOAd *)ad andNotify:(nonnull id<MAAdViewAdapterDelegate>)inlineDelegate{
    if(ad == nil || inlineDelegate == nil) {
        return;
    }
    [ad setEventHandler:^(DIOAdEvent event) {
        switch (event) {
            case DIOAdEventOnShown:
                [inlineDelegate didDisplayAdViewAd];
                break;
            case DIOAdEventOnFailedToShow:{
                [inlineDelegate didFailToDisplayAdViewAdWithError: MAAdapterError.adDisplayFailedError];
                break;
            }
            case DIOAdEventOnClicked:
                [inlineDelegate didClickAdViewAd];
                break;
            case DIOAdEventOnClosed:
                [inlineDelegate didHideAdViewAd];
                break;
            case DIOAdEventOnAdStarted:
            case DIOAdEventOnAdCompleted:
            case DIOAdEventOnSwipedOut:
            case DIOAdEventOnSnapped:
            case DIOAdEventOnMuted:
            case DIOAdEventOnUnmuted:
                break;
        }
    }];
}


@end
