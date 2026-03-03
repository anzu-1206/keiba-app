// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
// ImportmapがjQueryを読み込んでくれます
import "@hotwired/turbo-rails"
import "controllers"
import "jquery"

// 画面が表示されたら動く
$(document).on('turbo:load', function() {
    
    // 計算ロジックなどはここに書く
    console.log("jQuery動いたよ！"); // 確認用

    $('.horse-btn').on('click', function() {
        $(this).toggleClass('active');
        // ここに計算処理...
        alert("ボタンが押されました！");
    });

});