#import <UIKit/UIKit.h>

#define RGB(r,g,b) [UIColor colorWithRed:r/255.0 green:g/255.0 blue:b/255.0 alpha:1]

// iOS 12 uyumlu, bağımsız oyun menüsü. Kullanım:
// window.rootViewController = [MenuViewController new];
@interface MenuViewController : UIViewController
@end

@implementation MenuViewController

- (UIStatusBarStyle)preferredStatusBarStyle { return UIStatusBarStyleLightContent; }

- (UILabel *)label:(NSString *)text size:(CGFloat)size weight:(UIFontWeight)weight {
    UILabel *l = [UILabel new];
    l.text = text;
    l.textColor = UIColor.whiteColor;
    l.font = [UIFont systemFontOfSize:size weight:weight];
    return l;
}

- (UIView *)card:(NSString *)name color:(UIColor *)color {
    UIView *card = [UIView new];
    card.backgroundColor = color;
    card.layer.cornerRadius = 18;
    [card.heightAnchor constraintEqualToConstant:130].active = YES;

    UILabel *title = [self label:name size:17 weight:UIFontWeightBold];
    title.translatesAutoresizingMaskIntoConstraints = NO;
    [card addSubview:title];
    [title.leadingAnchor constraintEqualToAnchor:card.leadingAnchor constant:14].active = YES;
    [title.bottomAnchor constraintEqualToAnchor:card.bottomAnchor constant:-12].active = YES;
    return card;
}

- (UIStackView *)stack:(NSArray *)views axis:(UILayoutConstraintAxis)axis {
    UIStackView *s = [[UIStackView alloc] initWithArrangedSubviews:views];
    s.axis = axis;
    s.spacing = 12;
    if (axis == UILayoutConstraintAxisHorizontal) s.distribution = UIStackViewDistributionFillEqually;
    return s;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = RGB(22, 24, 38);

    UIStackView *content = [self stack:@[
        [self label:@"Keşfet" size:34 weight:UIFontWeightHeavy],
        [self stack:@[[self card:@"Ada Kaçışı" color:RGB(38,132,120)],
                      [self card:@"Gece Yarışı" color:RGB(112,82,190)]] axis:UILayoutConstraintAxisHorizontal],
        [self stack:@[[self card:@"Blok Şehir" color:RGB(196,98,62)],
                      [self card:@"Uzay Üssü" color:RGB(54,104,190)]] axis:UILayoutConstraintAxisHorizontal]
    ] axis:UILayoutConstraintAxisVertical];

    UIStackView *tabs = [self stack:@[
        [self label:@"Ana Sayfa" size:13 weight:UIFontWeightBold],
        [self label:@"Arkadaşlar" size:13 weight:UIFontWeightRegular],
        [self label:@"Profil" size:13 weight:UIFontWeightRegular]
    ] axis:UILayoutConstraintAxisHorizontal];
    for (UILabel *l in tabs.arrangedSubviews) l.textAlignment = NSTextAlignmentCenter;

    UILayoutGuide *safe = self.view.safeAreaLayoutGuide;
    for (UIView *v in @[content, tabs]) {
        v.translatesAutoresizingMaskIntoConstraints = NO;
        [self.view addSubview:v];
        [v.leadingAnchor constraintEqualToAnchor:safe.leadingAnchor constant:16].active = YES;
        [v.trailingAnchor constraintEqualToAnchor:safe.trailingAnchor constant:-16].active = YES;
    }
    [content.topAnchor constraintEqualToAnchor:safe.topAnchor constant:20].active = YES;
    [tabs.bottomAnchor constraintEqualToAnchor:safe.bottomAnchor constant:-14].active = YES;
}

@end
