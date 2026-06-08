import { webview } from '@kit.ArkWeb';

export const WEB_SHELL_ENTRY_URL: string = 'resource://rawfile/www/index.html';

@Entry
@Component
struct Index {
  private controller: webview.WebviewController = new webview.WebviewController();

  build() {
    Column() {
      Web({
        src: WEB_SHELL_ENTRY_URL,
        controller: this.controller
      })
        .javaScriptAccess(true)
        .domStorageAccess(true)
        .width('100%')
        .height('100%')
    }
      .height('100%')
      .width('100%')
  }
}