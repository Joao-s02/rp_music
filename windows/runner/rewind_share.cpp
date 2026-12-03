#include "rewind_share.h"

#include <shlwapi.h>
#include <shcore.h>
#include <shobjidl.h>
#include <winrt/Windows.Foundation.h>
#include <winrt/Windows.ApplicationModel.DataTransfer.h>
#include <winrt/Windows.Storage.Streams.h>
#include <shobjidl_core.h>

using namespace winrt;
using namespace Windows::ApplicationModel::DataTransfer;
using namespace Windows::Storage::Streams;

bool ShareRewind(HWND window, const std::vector<uint8_t>& png) {
  try {
    com_ptr<IStream> memory;
    memory.attach(SHCreateMemStream(png.data(), static_cast<UINT>(png.size())));
    if (!memory) return false;
    IRandomAccessStream stream{nullptr};
    check_hresult(CreateRandomAccessStreamOverStream(memory.get(), BSOS_DEFAULT,
        guid_of<IRandomAccessStream>(), put_abi(stream)));
    auto bitmap = RandomAccessStreamReference::CreateFromStream(stream);
    auto interop = get_activation_factory<DataTransferManager, IDataTransferManagerInterop>();
    DataTransferManager manager{nullptr};
    check_hresult(interop->GetForWindow(window, guid_of<DataTransferManager>(), put_abi(manager)));
    static event_token previous{};
    if (previous.value) manager.DataRequested(previous);
    previous = manager.DataRequested([bitmap](const DataTransferManager&, const DataRequestedEventArgs& args) {
      auto data = args.Request().Data();
      data.Properties().Title(L"RP Rewind");
      data.SetBitmap(bitmap);
    });
    check_hresult(interop->ShowShareUIForWindow(window));
    return true;
  } catch (const hresult_error&) {
    return false;
  }
}
