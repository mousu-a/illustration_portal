require "test_helper"

class WelcomeTest < ActionDispatch::IntegrationTest
  test "未ログインの場合はウェルカムページを表示する" do
    get root_path

    assert_response :success
    assert_select "h1", "Welcome!"
  end

  test "見出しは横並び(説明と画像)より前に置く" do
    get root_path

    assert_select ".welcome-hero > h1.welcome-hero__title + .welcome-hero__row"
  end

  test "見出しの字体(Fredoka)をGoogle Fontsから読み込む" do
    get root_path

    assert_select "head link[rel=stylesheet][href*='fonts.googleapis.com'][href*='Fredoka']", 1
  end

  test "ヒーローに特徴を3項目のリストで表示する" do
    get root_path

    assert_select ".welcome-hero ul.welcome-hero__features li", 3
    assert_select ".welcome-hero__features li", "自分のブックマークは他のユーザーには表示されず、プライバシーの問題はありません"
    assert_select ".welcome-hero__features li", "参考になる資料のURLを(ブックマークとして)かんたん保存、かんたん検索"
    assert_select ".welcome-hero__features li", "保存したブックマークはカード形式で表示され、目的の資料を見つけやすく"
  end

  test "ヒーローにリンクカードについての注意書きを表示する" do
    get root_path

    assert_select ".welcome-hero .welcome-note", /リンクカード/
  end

  test "リンクカードの注意書きはキャプチャ枠と同じまとまりの中で、キャプチャの下に表示する" do
    get root_path

    assert_select ".welcome-hero__media > .welcome-hero__image + .welcome-note"
    assert_select ".welcome-hero__text .welcome-note", 0
  end

  test "使い方の紹介セクション（3つの手順）を表示する" do
    get root_path

    assert_select ".usage-guide h2", "使い方はとてもシンプル"
    assert_select ".usage-guide .usage-guide-item", 3
    assert_select ".usage-guide-title", "URLをコピペしてタグを入力"
    assert_select ".usage-guide-title", "保存する"
    assert_select ".usage-guide-title", "タグで参考資料を探す"
  end

  test "使い方セクションの中にGoogleログインボタンを1つだけ表示する" do
    get root_path

    assert_select ".usage-guide-cta button", 1
    assert_select ".usage-guide-cta button", "Googleでログイン"
  end

  test "ヒーローと使い方の画像を拡大できるボタンで表示する" do
    get root_path

    assert_select ".welcome-hero__image button.image-zoom-button img", 1
    assert_select ".usage-guide-image button.image-zoom-button img", 3
    assert_select "dialog.image-zoom-dialog", 1
  end

  test "ログイン中の場合はブックマーク一覧へリダイレクトする" do
    login(users(:tanaka))

    get root_path

    assert_redirected_to reference_archives_path
  end
end
