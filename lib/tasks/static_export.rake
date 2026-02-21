# 名前空間。taskを子要素とすると親要素にあたる。
namespace :static do
  # タスクstaticでは何をするのかを説明。"rake -T"コマンド実行時に表示される。
  desc "Export ERB pages as static HTML"
  # タスク名を宣言: :実行環境を宣言。
  task export: :environment do
    # Unix/Linuxコマンドをrubyから使えるようにするためにfileutilsを呼び出す。
    require "fileutils"

    # 変数outputにstaticディレクトリのファイルパスを設定。
    output = Rails.root.join("static")
    # 変数assetsにassetsディレクトリのファイルパスを設定。
    assets = Rails.root.join("public/assets")

    # staticディレクトリを新しく作り直す。
    # 現状、存在するstaticディレクトリを削除する。
    FileUtils.rm_rf(output)
    # もしstaticディレクトリが存在しなければ作成する。
    FileUtils.mkdir_p(output)
    # asstesディレクトリをstaticディレクトリの配下へコピーする。
    FileUtils.cp_r(assets, output)

    # railsのviewファイルを変数pagesに配列で関連付けする。
    pages = {
      # index.html(キー)にindex(値=ルートパス)を入れる。
      "index.html" => "homes/index",
      "about.html" => "homes/about",
      "access.html" => "homes/access",
      "accident_repair_reception.html" => "homes/accident_repair_reception",
      "privacy_policy.html" => "homes/privacy_policy",
      "repair_reception.html" => "homes/repair_reception",
      "inspection.html" => "homes/inspection"
    }

    # 変数pagesの配列データを処理する。(file=キー、template=ルートパス)
    pages.each do |file, template|
      html = ApplicationController.render(
        template: template,
        layout: "application"
      )
      # staticディレクトリにViewファイルを配置する。
      File.write(output.join(file), html)
      puts "generated: #{file}"
    end
  end
end
