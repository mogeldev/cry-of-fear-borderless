// Borderless fullscreen for Cry of Fear. Miles Sound System loads every *.asi in the game folder.
#include <windows.h>

static HWND find_game_window(void)
{
    HWND w = NULL;
    while ((w = FindWindowExA(NULL, w, "Valve001", NULL)) != NULL) {
        DWORD pid;
        GetWindowThreadProcessId(w, &pid);
        if (pid == GetCurrentProcessId() && IsWindowVisible(w)) return w;
    }
    return NULL;
}

static DWORD WINAPI keep_borderless(LPVOID unused)
{
    (void)unused;
    // Polls because the engine can recreate or restyle its window at any time.
    for (;; Sleep(250)) {
        HWND w = find_game_window();
        LONG style = w ? GetWindowLongA(w, GWL_STYLE) : 0;
        // Exclusive fullscreen has no caption, so it is left alone.
        if ((style & WS_CAPTION) != WS_CAPTION || IsIconic(w)) continue;

        MONITORINFO m = { sizeof m };
        if (!GetMonitorInfoA(MonitorFromWindow(w, MONITOR_DEFAULTTONEAREST), &m)) continue;
        SetWindowLongA(w, GWL_STYLE, (style & ~WS_OVERLAPPEDWINDOW) | WS_POPUP);
        // One extra row above the screen: at the exact monitor size the driver bypasses the desktop and the picture froze.
        SetWindowPos(w, HWND_TOP, m.rcMonitor.left, m.rcMonitor.top - 1,
                     m.rcMonitor.right - m.rcMonitor.left, m.rcMonitor.bottom - m.rcMonitor.top + 1,
                     SWP_FRAMECHANGED | SWP_NOACTIVATE);
    }
}

BOOL WINAPI DllMain(HINSTANCE dll, DWORD reason, LPVOID reserved)
{
    (void)reserved;
    if (reason == DLL_PROCESS_ATTACH) {
        HMODULE self;
        // Miles unloads files that are not real codecs; pin so the thread's code stays mapped.
        if (!GetModuleHandleExA(GET_MODULE_HANDLE_EX_FLAG_PIN | GET_MODULE_HANDLE_EX_FLAG_FROM_ADDRESS,
                                (LPCSTR)dll, &self)) return FALSE;
        DisableThreadLibraryCalls(dll);
        HANDLE t = CreateThread(NULL, 0, keep_borderless, NULL, 0, NULL);
        if (t) CloseHandle(t);
    }
    return TRUE;
}
