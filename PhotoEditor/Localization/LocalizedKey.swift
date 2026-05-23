//// Copyright (c) 2026 Joynal Abedin. All rights reserved.

// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:

// The above copyright notice and this permission notice shall be included in
// all copies or substantial portions of the Software.

// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
// THE SOFTWARE.
//  LocalizedKey.swift
//  PhotoEditor
//
//  All user-facing string keys live here. Keys are grouped by feature so they
//  match the project's folder structure (Settings/, Home/, Onboard/, ...).
//
//  To add a new string:
//   1. Add a case below using the `<feature>.<name>` convention.
//   2. Add the matching key + translation to every `Localizable.strings` file
//      under `Localization/Resources/<lang>.lproj/`.
//   3. Use it from code as `.commonOk.localized` or `String.localized(.commonOk)`.
//

import Foundation

enum LocalizedKey: String, CaseIterable {

    // MARK: - Common (shared across screens)

    case commonOk                       = "common.ok"
    case commonCancel                   = "common.cancel"
    case commonDone                     = "common.done"
    case commonSave                     = "common.save"
    case commonShare                    = "common.share"
    case commonDownload                 = "common.download"
    case commonTryAgain                 = "common.try_again"
    case commonRetry                    = "common.retry"
    case commonNext                     = "common.next"
    case commonSuccess                  = "common.success"
    case commonSettings                 = "common.settings"
    case commonPermissionRequired       = "common.permission_required"
    case commonPhotoPermissionMessage   = "common.photo_permission_message"
    case commonGenerateCoinMessage      = "common.generate_coin_message"
    case commonNoInternet               = "common.no_internet"
    case commonNoInternetTitle          = "common.no_internet_title"
    case commonDataNotAvailable         = "common.data_not_available"
    case commonComingSoon               = "common.coming_soon"
    case commonQuality                  = "common.quality"
    case commonChooseImageSize          = "common.choose_image_size"
    case commonOriginalPhoto            = "common.original_photo"
    case commonGeneratedPhoto           = "common.generated_photo"
    case commonPrompt                   = "common.prompt"
    case commonChooseArtStyle           = "common.choose_art_style"
    case commonStyle                    = "common.style"

    // MARK: - Tab Bar

    case tabBarHome                     = "tab_bar.home"
    case tabBarDiscover                 = "tab_bar.discover"
    case tabBarCommunity                = "tab_bar.community"
    case tabBarSettings                 = "tab_bar.settings"

    // MARK: - Settings

    case settingsTitle                  = "settings.title"
    case settingsGeneral                = "settings.general"
    case settingsApplications           = "settings.applications"
    case settingsTellAFriend            = "settings.tell_a_friend"
    case settingsRateUs                 = "settings.rate_us"
    case settingsContactUs              = "settings.contact_us"
    case settingsTerms                  = "settings.terms"
    case settingsPrivacy                = "settings.privacy"
    case settingsBePremium              = "settings.be_premium"
    case settingsBePremiumDescription   = "settings.be_premium_description"
    case settingsUnlockAll              = "settings.unlock_all"
    case settingsMailNotFoundTitle      = "settings.mail_not_found_title"
    case settingsMailNotFoundMessage    = "settings.mail_not_found_message"
    case settingsLanguage               = "settings.language"
    case settingsLanguageSystem         = "settings.language_system"

    // MARK: - Home

    case homePhotoEdit                  = "home.photo_edit"
    case homeCropPhoto                  = "home.crop_photo"
    case homeCollagePhoto               = "home.collage_photo"
    case homeAIGen                      = "home.ai_gen"
    case homeTry                        = "home.try"
    case homeCoinFormat                 = "home.coin_format"
    case homeTrending                   = "home.trending"
    case homeSeeAll                     = "home.see_all"

    // MARK: - Onboarding

    case onboardSlide1Title             = "onboard.slide1_title"
    case onboardSlide1Description       = "onboard.slide1_description"
    case onboardSlide2Title             = "onboard.slide2_title"
    case onboardSlide2Description       = "onboard.slide2_description"
    case onboardSlide3Title             = "onboard.slide3_title"
    case onboardSlide3Description       = "onboard.slide3_description"
    case onboardSlide4Title             = "onboard.slide4_title"
    case onboardSlide4Description       = "onboard.slide4_description"
    case onboardSlide5Title             = "onboard.slide5_title"
    case onboardSlide5Description       = "onboard.slide5_description"
    case onboardNext                    = "onboard.next"
    case onboardGetStarted              = "onboard.get_started"
    case onboardTermsAgreement          = "onboard.terms_agreement"

    // MARK: - Discover

    case discoverExploreTools           = "discover.explore_tools"
    case discoverHeaderPart1            = "discover.header_part1"
    case discoverHeaderPart2            = "discover.header_part2"
    case discoverHeaderPart3            = "discover.header_part3"
    case discoverSearchPlaceholder      = "discover.search_placeholder"

    // MARK: - Discover Tool Cells

    case discoverToolAIImageEditorTitle         = "discover.tool.ai_image_editor.title"
    case discoverToolAIImageEditorSubtitle      = "discover.tool.ai_image_editor.subtitle"
    case discoverToolAIImageGeneratorTitle      = "discover.tool.ai_image_generator.title"
    case discoverToolAIImageGeneratorSubtitle   = "discover.tool.ai_image_generator.subtitle"
    case discoverToolAIPhotoStyleTitle          = "discover.tool.ai_photo_style.title"
    case discoverToolAIPhotoStyleSubtitle       = "discover.tool.ai_photo_style.subtitle"
    case discoverToolAIMockupGeneratorTitle     = "discover.tool.ai_mockup_generator.title"
    case discoverToolAIMockupGeneratorSubtitle  = "discover.tool.ai_mockup_generator.subtitle"
    case discoverToolImageUpscalerTitle         = "discover.tool.image_upscaler.title"
    case discoverToolImageUpscalerSubtitle      = "discover.tool.image_upscaler.subtitle"
    case discoverToolBackgroundRemoverTitle     = "discover.tool.background_remover.title"
    case discoverToolBackgroundRemoverSubtitle  = "discover.tool.background_remover.subtitle"
    case discoverToolAILogoCreatorTitle         = "discover.tool.ai_logo_creator.title"
    case discoverToolAILogoCreatorSubtitle      = "discover.tool.ai_logo_creator.subtitle"

    // MARK: - Tool Actions (shared across Discover tools)

    case toolActionGenerate             = "tool.action.generate"
    case toolActionGenerating           = "tool.action.generating"
    case toolActionTryIt                = "tool.action.try_it"
    case toolActionReset                = "tool.action.reset"
    case toolActionUpload               = "tool.action.upload"
    case toolActionChangePhoto          = "tool.action.change_photo"

    // MARK: - Art Style

    case toolArtStyleRealistic          = "tool.art_style.realistic"
    case toolArtStyleIllustration       = "tool.art_style.illustration"
    case toolArtStyle3DRender           = "tool.art_style.3d_render"
    case toolArtStyleAnime              = "tool.art_style.anime"
    case toolArtStyleAbstract           = "tool.art_style.abstract"

    // MARK: - Image Size

    case toolImageSizeSquare            = "tool.image_size.square"
    case toolImageSizeLandscape         = "tool.image_size.landscape"
    case toolImageSizePortrait          = "tool.image_size.portrait"
    case toolImageSizeSquare2K          = "tool.image_size.square_2k"
    case toolImageSizeLandscape2K       = "tool.image_size.landscape_2k"
    case toolImageSizeLandscape4K       = "tool.image_size.landscape_4k"
    case toolImageSizePortrait4K        = "tool.image_size.portrait_4k"

    // MARK: - Image Quality

    case toolQualityLow                 = "tool.quality.low"
    case toolQualityMedium              = "tool.quality.medium"
    case toolQualityHigh                = "tool.quality.high"

    // MARK: - Option Row Labels (Object / Background / Lighting / Focus)

    case toolOptionObject               = "tool.option.object"
    case toolOptionBackground           = "tool.option.background"
    case toolOptionLighting             = "tool.option.lighting"
    case toolOptionFocus                = "tool.option.focus"

    // MARK: - Object Choice

    case toolObjectDefault              = "tool.object.default"
    case toolObjectPeople               = "tool.object.people"
    case toolObjectAnimal               = "tool.object.animal"
    case toolObjectNatureScenery        = "tool.object.nature_scenery"
    case toolObjectObject               = "tool.object.object"
    case toolObjectArchitecture         = "tool.object.architecture"

    // MARK: - Background Choice

    case toolBackgroundDefault          = "tool.background.default"
    case toolBackgroundPlain            = "tool.background.plain"
    case toolBackgroundAnimal           = "tool.background.animal"
    case toolBackgroundNatureScenery    = "tool.background.nature_scenery"
    case toolBackgroundObject           = "tool.background.object"
    case toolBackgroundArchitecture     = "tool.background.architecture"

    // MARK: - Lighting Choice

    case toolLightingDefault            = "tool.lighting.default"
    case toolLightingWarmTones          = "tool.lighting.warm_tones"
    case toolLightingCoolTones          = "tool.lighting.cool_tones"
    case toolLightingMonochrome         = "tool.lighting.monochrome"
    case toolLightingNatural            = "tool.lighting.natural"

    // MARK: - Focus Choice

    case toolFocusDefault               = "tool.focus.default"
    case toolFocusBlurredBackground     = "tool.focus.blurred_background"
    case toolFocusHighlyDetailed        = "tool.focus.highly_detailed"

    // MARK: - Logo Style

    case toolLogoStyleAbstract          = "tool.logo_style.abstract"
    case toolLogoStyleFlashy            = "tool.logo_style.flashy"
    case toolLogoStyleMinimal           = "tool.logo_style.minimal"
    case toolLogoStyleModern            = "tool.logo_style.modern"
    case toolLogoStylePlayful           = "tool.logo_style.playful"
    case toolLogoStyleTech              = "tool.logo_style.tech"

    // MARK: - Color Labels

    case toolColorPrimary               = "tool.color.primary"
    case toolColorBackground            = "tool.color.background"

    // MARK: - AI Logo Creator

    case aiLogoTitle                    = "ai_logo.title"
    case aiLogoPlaceholder              = "ai_logo.placeholder"
    case aiLogoPromptOptional           = "ai_logo.prompt_optional"
    case aiLogoPromptHint               = "ai_logo.prompt_hint"

    // MARK: - AI Photo Style

    case aiPhotoStyleTitle              = "ai_photo_style.title"
    case aiPhotoStyleEmptyTitle         = "ai_photo_style.empty_title"
    case aiPhotoStyleEmptyHint          = "ai_photo_style.empty_hint"

    // MARK: - AI Image Generator (text to image)

    case aiImageGenTitle                = "ai_image_gen.title"
    case aiImageGenInfoFormat           = "ai_image_gen.info_format"
    case aiImageGenExplainPhoto         = "ai_image_gen.explain_photo"

    // MARK: - AI Mockup Generator

    case aiMockupTitle                  = "ai_mockup.title"
    case aiMockupEmptyTitle             = "ai_mockup.empty_title"
    case aiMockupEmptyHint              = "ai_mockup.empty_hint"

    // MARK: - Image Upscaler

    case imageUpscalerTitle             = "image_upscaler.title"
    case imageUpscalerEmptyTitle        = "image_upscaler.empty_title"
    case imageUpscalerEmptyHint         = "image_upscaler.empty_hint"

    // MARK: - Background Remover

    case bgRemoverTitle                 = "bg_remover.title"
    case bgRemoverEmptyTitle            = "bg_remover.empty_title"
    case bgRemoverEmptyHint             = "bg_remover.empty_hint"

    // MARK: - AI Image Editor

    case aiImageEditorTitle             = "ai_image_editor.title"
    case aiImageEditorEmptyTitle        = "ai_image_editor.empty_title"
    case aiImageEditorEmptyHint         = "ai_image_editor.empty_hint"
    case aiImageEditorExplainEdit       = "ai_image_editor.explain_edit"
    case aiImageEditorEditHint          = "ai_image_editor.edit_hint"

    // MARK: - Inspire

    case inspireVideoUnavailable        = "inspire.video_unavailable"

    // MARK: - Spotlight

    case spotlightTryStyle              = "spotlight.try_style"

    // MARK: - Community

    case communityActiveNowFormat       = "community.active_now_format"
    case communityCopy                  = "community.copy"
    case communityRemix                 = "community.remix"
    case communityReTry                 = "community.retry"
    case communityPrompt                = "community.prompt"

    // MARK: - Post

    case postNewPost                    = "post.new_post"
    case postShare                      = "post.share"
    case postPromptPlaceholder          = "post.prompt_placeholder"
    case postUploadGallery              = "post.upload_gallery"
    case postUploadHint                 = "post.upload_hint"
    case postReplace                    = "post.replace"
    case postTagsPlaceholder            = "post.tags_placeholder"
    case postSelectTags                 = "post.select_tags"

    // MARK: - Coin

    case coinBuyCoins                   = "coin.buy_coins"
    case coinCurrentBalance             = "coin.current_balance"
    case coinAmountFormat               = "coin.amount_format"
    case coinPowerUpWith                = "coin.power_up_with"
    case coinCoins                      = "coin.coins"
    case coinUseCoinsDescription        = "coin.use_coins_description"
    case coinExpiryNote                 = "coin.expiry_note"

    // MARK: - Quick Access — Filters

    case quickFiltersTitle              = "quick_filters.title"
    case quickFiltersStrength           = "quick_filters.strength"

    // MARK: - Quick Access — Tune

    case quickTuneTitle                 = "quick_tune.title"
    case quickTuneResetAll              = "quick_tune.reset_all"

    // MARK: - Editor

    case editorTitle                    = "editor.title"
    case editorImageSavedMessage        = "editor.image_saved_message"

    // MARK: - Editor Toolbar Tools

    case editorToolFilters              = "editor.tool.filters"
    case editorToolCrop                 = "editor.tool.crop"
    case editorToolText                 = "editor.tool.text"
    case editorToolContrast             = "editor.tool.contrast"
    case editorToolBlurPixel            = "editor.tool.blur_pixel"
    case editorToolStickers             = "editor.tool.stickers"
    case editorToolReplace              = "editor.tool.replace"
    case editorToolRotate               = "editor.tool.rotate"
    case editorToolFlip                 = "editor.tool.flip"
    case editorToolMirror               = "editor.tool.mirror"

    // MARK: - Tune Adjustments

    case tuneBrightness                 = "tune.brightness"
    case tuneSaturation                 = "tune.saturation"
    case tuneContrast                   = "tune.contrast"

    // MARK: - Retry

    case retryTitle                     = "retry.title"
    case retryGeneratedPlaceholder      = "retry.generated_placeholder"

    // MARK: - Try Style

    case tryStyleTitle                  = "try_style.title"
    case tryStyleEmptyTitle             = "try_style.empty_title"
    case tryStyleEmptyHint              = "try_style.empty_hint"
}
