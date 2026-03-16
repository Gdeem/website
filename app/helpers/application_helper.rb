module ApplicationHelper
  def default_meta_tags
    {
      site: "GDEEM MOTOR CYCLES | 川崎市多摩区生田のバイクショップ",
      description: "国家資格を有する整備士のみで編成された川崎市多摩区にあるヤマハエリアサービスショップです。車両の購入・日頃のメンテナンス・車検・点検など、バイクに関することなら何でもご相談ください！",
      keywords: "バイク,二輪,ヤマハ,認証工場,整備士,車検,点検,12ヶ月点検,カスタム,カスタマイズ,技術,丁寧,新車,中古,販売,オークション,注文,予約,川崎,多摩区,生田,スクータ,原付,50cc,125cc,motor,cycle,",
      separator: "&mdash;".html_safe,
      canonical: request.original_url,
      icon: [
        { href: image_url('icon.png') },
        { href: image_url('icon.svg'), rel: 'icon', type: 'image/svg+xml' },
        { href: image_url('icon.png'), rel: 'apple-touch-icon', sizes: '180x180', type: 'image/png' },
      ],
      og: {
        site_name: :site,
        title: :title,
        description: :description,
        type: 'website',
        url: request.original_url,
        image: image_url('icon.png'),
        local: 'ja-JP',
      }
    }
  end
end
