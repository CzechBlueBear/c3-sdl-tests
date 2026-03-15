module sdl3;

// SDL_init.h ---------------------------------------------------------------

<* Flags to be used with sdl3::init(). *>
enum InitFlags : const uint {

        <* Init the audio subsystem, implies INIT_EVENTS. *>
        INIT_AUDIO = 0x00000010u,

        <* Init the video subsystem, implies INIT_EVENTS. *>
        INIT_VIDEO = 0x00000020u,

        <* Init the joystick subsystem, implies INIT_EVENTS. *>
        INIT_JOYSTICK = 0x00000200u,

        INIT_HAPTIC = 0x00001000u,

        <* Init the gamepad subsystem, implies INIT_JOYSTICK. *>
        INIT_GAMEPAD = 0x00002000u,
        INIT_EVENTS = 0x00004000u,

        <* Init the sensor subsystem, implies INIT_EVENTS. *>
        INIT_SENSOR = 0x00008000u,
        INIT_CAMERA = 0x00010000u 
}

<* Call before sdl3::init() to set basic app info that the OS may show somewhere. *>
extern fn bool set_app_metadata(char* appname, char* appversion, char* appidentifier) @cname("SDL_SetAppMetadata");

<* Initializes SDL3. Optional subsystems can be enabled using flags. *>
extern fn bool init(InitFlags flags) @cname("SDL_Init");

<* Deinitializes SDL3. *>
extern fn void quit() @cname("SDL_Quit");

// SDL_error.h --------------------------------------------------------------

<* Returns a textual error message for the latest SDL error. *>
extern fn char* get_error() @cname("SDL_GetError");

// SDL_video.h --------------------------------------------------------------

<* Pointer to an opaque structure that describes a window. *>
typedef Window = void*;

<* Identifier of a window. *>
typedef WindowID = uint;

<* Flags to be used with create_window(). *>
enum WindowFlags : const ulong {
        WINDOW_FULLSCREEN = 0x0000000000000001,
        WINDOW_OPENGL     = 0x0000000000000002,
        WINDOW_HIDDEN     = 0x0000000000000008,
        WINDOW_BORDERLESS = 0x0000000000000010,
        WINDOW_RESIZABLE  = 0x0000000000000020,
        WINDOW_HIGH_PIXEL_DENSITY = 0x0000000000002000,
        WINDOW_VULKAN     = 0x0000000010000000,
}

extern fn Window create_window(char* title, int w, int h, WindowFlags flags) @cname("SDL_CreateWindow");
extern fn void Window.destroy(Window w) @cname("SDL_DestroyWindow");
extern fn WindowID Window.get_id(Window w) @cname("SDL_GetWindowID");

// SDL_pixels.h -------------------------------------------------------------

<* A structure that represents a color as RGBA components. *>
struct Color
{
    char r;
    char g;
    char b;
    char a;
}

// SDL_rect.h ---------------------------------------------------------------

<* A rectangle, with the origin at the upper left (using integers). *>
struct Rect
{
    int x, y;
    int w, h;
}

<* A structure describing an axis-aligned rectangle by its top-left corner (x, y)
   and dimensions (w, h), all floats. *>
struct FRect {
    float x;
    float y;
    float w;
    float h;
}

// SDL_surface.h ------------------------------------------------------------

<* How an image should be flipped during blitting. *>
enum FlipMode : const uint {
    FLIP_NONE,
    FLIP_HORIZONTAL,
    FLIP_VERTICAL,
    FLIP_HORIZONTAL_AND_VERTICAL = (FlipMode.FLIP_HORIZONTAL | FlipMode.FLIP_VERTICAL)
}

<* How is the color information encoded in pixels. *>
enum PixelFormat : const uint {
    SDL_PIXELFORMAT_UNKNOWN = 0,
    SDL_PIXELFORMAT_INDEX1LSB = 0x11100100u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_INDEX1, SDL_BITMAPORDER_4321, 0, 1, 0), */
    SDL_PIXELFORMAT_INDEX1MSB = 0x11200100u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_INDEX1, SDL_BITMAPORDER_1234, 0, 1, 0), */
    SDL_PIXELFORMAT_INDEX2LSB = 0x1c100200u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_INDEX2, SDL_BITMAPORDER_4321, 0, 2, 0), */
    SDL_PIXELFORMAT_INDEX2MSB = 0x1c200200u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_INDEX2, SDL_BITMAPORDER_1234, 0, 2, 0), */
    SDL_PIXELFORMAT_INDEX4LSB = 0x12100400u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_INDEX4, SDL_BITMAPORDER_4321, 0, 4, 0), */
    SDL_PIXELFORMAT_INDEX4MSB = 0x12200400u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_INDEX4, SDL_BITMAPORDER_1234, 0, 4, 0), */
    SDL_PIXELFORMAT_INDEX8 = 0x13000801u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_INDEX8, 0, 0, 8, 1), */
    SDL_PIXELFORMAT_RGB332 = 0x14110801u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED8, SDL_PACKEDORDER_XRGB, SDL_PACKEDLAYOUT_332, 8, 1), */
    SDL_PIXELFORMAT_XRGB4444 = 0x15120c02u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED16, SDL_PACKEDORDER_XRGB, SDL_PACKEDLAYOUT_4444, 12, 2), */
    SDL_PIXELFORMAT_XBGR4444 = 0x15520c02u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED16, SDL_PACKEDORDER_XBGR, SDL_PACKEDLAYOUT_4444, 12, 2), */
    SDL_PIXELFORMAT_XRGB1555 = 0x15130f02u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED16, SDL_PACKEDORDER_XRGB, SDL_PACKEDLAYOUT_1555, 15, 2), */
    SDL_PIXELFORMAT_XBGR1555 = 0x15530f02u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED16, SDL_PACKEDORDER_XBGR, SDL_PACKEDLAYOUT_1555, 15, 2), */
    SDL_PIXELFORMAT_ARGB4444 = 0x15321002u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED16, SDL_PACKEDORDER_ARGB, SDL_PACKEDLAYOUT_4444, 16, 2), */
    SDL_PIXELFORMAT_RGBA4444 = 0x15421002u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED16, SDL_PACKEDORDER_RGBA, SDL_PACKEDLAYOUT_4444, 16, 2), */
    SDL_PIXELFORMAT_ABGR4444 = 0x15721002u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED16, SDL_PACKEDORDER_ABGR, SDL_PACKEDLAYOUT_4444, 16, 2), */
    SDL_PIXELFORMAT_BGRA4444 = 0x15821002u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED16, SDL_PACKEDORDER_BGRA, SDL_PACKEDLAYOUT_4444, 16, 2), */
    SDL_PIXELFORMAT_ARGB1555 = 0x15331002u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED16, SDL_PACKEDORDER_ARGB, SDL_PACKEDLAYOUT_1555, 16, 2), */
    SDL_PIXELFORMAT_RGBA5551 = 0x15441002u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED16, SDL_PACKEDORDER_RGBA, SDL_PACKEDLAYOUT_5551, 16, 2), */
    SDL_PIXELFORMAT_ABGR1555 = 0x15731002u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED16, SDL_PACKEDORDER_ABGR, SDL_PACKEDLAYOUT_1555, 16, 2), */
    SDL_PIXELFORMAT_BGRA5551 = 0x15841002u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED16, SDL_PACKEDORDER_BGRA, SDL_PACKEDLAYOUT_5551, 16, 2), */
    SDL_PIXELFORMAT_RGB565 = 0x15151002u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED16, SDL_PACKEDORDER_XRGB, SDL_PACKEDLAYOUT_565, 16, 2), */
    SDL_PIXELFORMAT_BGR565 = 0x15551002u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED16, SDL_PACKEDORDER_XBGR, SDL_PACKEDLAYOUT_565, 16, 2), */
    SDL_PIXELFORMAT_RGB24 = 0x17101803u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYU8, SDL_ARRAYORDER_RGB, 0, 24, 3), */
    SDL_PIXELFORMAT_BGR24 = 0x17401803u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYU8, SDL_ARRAYORDER_BGR, 0, 24, 3), */
    SDL_PIXELFORMAT_XRGB8888 = 0x16161804u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED32, SDL_PACKEDORDER_XRGB, SDL_PACKEDLAYOUT_8888, 24, 4), */
    SDL_PIXELFORMAT_RGBX8888 = 0x16261804u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED32, SDL_PACKEDORDER_RGBX, SDL_PACKEDLAYOUT_8888, 24, 4), */
    SDL_PIXELFORMAT_XBGR8888 = 0x16561804u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED32, SDL_PACKEDORDER_XBGR, SDL_PACKEDLAYOUT_8888, 24, 4), */
    SDL_PIXELFORMAT_BGRX8888 = 0x16661804u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED32, SDL_PACKEDORDER_BGRX, SDL_PACKEDLAYOUT_8888, 24, 4), */
    SDL_PIXELFORMAT_ARGB8888 = 0x16362004u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED32, SDL_PACKEDORDER_ARGB, SDL_PACKEDLAYOUT_8888, 32, 4), */
    SDL_PIXELFORMAT_RGBA8888 = 0x16462004u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED32, SDL_PACKEDORDER_RGBA, SDL_PACKEDLAYOUT_8888, 32, 4), */
    SDL_PIXELFORMAT_ABGR8888 = 0x16762004u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED32, SDL_PACKEDORDER_ABGR, SDL_PACKEDLAYOUT_8888, 32, 4), */
    SDL_PIXELFORMAT_BGRA8888 = 0x16862004u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED32, SDL_PACKEDORDER_BGRA, SDL_PACKEDLAYOUT_8888, 32, 4), */
    SDL_PIXELFORMAT_XRGB2101010 = 0x16172004u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED32, SDL_PACKEDORDER_XRGB, SDL_PACKEDLAYOUT_2101010, 32, 4), */
    SDL_PIXELFORMAT_XBGR2101010 = 0x16572004u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED32, SDL_PACKEDORDER_XBGR, SDL_PACKEDLAYOUT_2101010, 32, 4), */
    SDL_PIXELFORMAT_ARGB2101010 = 0x16372004u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED32, SDL_PACKEDORDER_ARGB, SDL_PACKEDLAYOUT_2101010, 32, 4), */
    SDL_PIXELFORMAT_ABGR2101010 = 0x16772004u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_PACKED32, SDL_PACKEDORDER_ABGR, SDL_PACKEDLAYOUT_2101010, 32, 4), */
    SDL_PIXELFORMAT_RGB48 = 0x18103006u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYU16, SDL_ARRAYORDER_RGB, 0, 48, 6), */
    SDL_PIXELFORMAT_BGR48 = 0x18403006u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYU16, SDL_ARRAYORDER_BGR, 0, 48, 6), */
    SDL_PIXELFORMAT_RGBA64 = 0x18204008u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYU16, SDL_ARRAYORDER_RGBA, 0, 64, 8), */
    SDL_PIXELFORMAT_ARGB64 = 0x18304008u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYU16, SDL_ARRAYORDER_ARGB, 0, 64, 8), */
    SDL_PIXELFORMAT_BGRA64 = 0x18504008u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYU16, SDL_ARRAYORDER_BGRA, 0, 64, 8), */
    SDL_PIXELFORMAT_ABGR64 = 0x18604008u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYU16, SDL_ARRAYORDER_ABGR, 0, 64, 8), */
    SDL_PIXELFORMAT_RGB48_FLOAT = 0x1a103006u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYF16, SDL_ARRAYORDER_RGB, 0, 48, 6), */
    SDL_PIXELFORMAT_BGR48_FLOAT = 0x1a403006u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYF16, SDL_ARRAYORDER_BGR, 0, 48, 6), */
    SDL_PIXELFORMAT_RGBA64_FLOAT = 0x1a204008u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYF16, SDL_ARRAYORDER_RGBA, 0, 64, 8), */
    SDL_PIXELFORMAT_ARGB64_FLOAT = 0x1a304008u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYF16, SDL_ARRAYORDER_ARGB, 0, 64, 8), */
    SDL_PIXELFORMAT_BGRA64_FLOAT = 0x1a504008u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYF16, SDL_ARRAYORDER_BGRA, 0, 64, 8), */
    SDL_PIXELFORMAT_ABGR64_FLOAT = 0x1a604008u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYF16, SDL_ARRAYORDER_ABGR, 0, 64, 8), */
    SDL_PIXELFORMAT_RGB96_FLOAT = 0x1b10600cu,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYF32, SDL_ARRAYORDER_RGB, 0, 96, 12), */
    SDL_PIXELFORMAT_BGR96_FLOAT = 0x1b40600cu,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYF32, SDL_ARRAYORDER_BGR, 0, 96, 12), */
    SDL_PIXELFORMAT_RGBA128_FLOAT = 0x1b208010u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYF32, SDL_ARRAYORDER_RGBA, 0, 128, 16), */
    SDL_PIXELFORMAT_ARGB128_FLOAT = 0x1b308010u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYF32, SDL_ARRAYORDER_ARGB, 0, 128, 16), */
    SDL_PIXELFORMAT_BGRA128_FLOAT = 0x1b508010u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYF32, SDL_ARRAYORDER_BGRA, 0, 128, 16), */
    SDL_PIXELFORMAT_ABGR128_FLOAT = 0x1b608010u,
        /* SDL_DEFINE_PIXELFORMAT(SDL_PIXELTYPE_ARRAYF32, SDL_ARRAYORDER_ABGR, 0, 128, 16), */

    <* Planar mode: Y + V + U  (3 planes), 'Y', 'V', '1', '2' *>
    SDL_PIXELFORMAT_YV12 = 0x32315659u,

    <* Planar mode: Y + U + V  (3 planes), 'I', 'Y', 'U', 'V' *>
    SDL_PIXELFORMAT_IYUV = 0x56555949u,      

    <* Packed mode: Y0+U0+Y1+V0 (1 plane), 'Y', 'U', 'Y', '2' *>
    SDL_PIXELFORMAT_YUY2 = 0x32595559u,      

    <* Packed mode, U0+Y0+V0+Y1 (1 plane), 'U', 'Y', 'V', 'Y' *>
    SDL_PIXELFORMAT_UYVY = 0x59565955u,

    <* Packed mode, Y0+V0+Y1+Y0 (1 plane), 'Y', 'V', 'Y', 'U' *>
    SDL_PIXELFORMAT_YVYU = 0x55595659u,

    <* Planar mode: Y + U/V interleaves (2 planes), 'N', 'V', '2', '1' *>
    NV12 = 0x3231564eu,

    <* Planar mode: Y + V/U interleaved (2 planes), 'N', 'V', '2', '1' *>
    NV21 = 0x3132564eu,

    <* Planar mode: Y + U/V interleaved (2 planes), 'P', '0', '1', '0' *>
    P010 = 0x30313050u,

    <* Android video texture format, 'O', 'E', 'S', ' ' *>
    EXTERNAL_OES = 0x2053454fu,

    <* Motion JPEG, 'M', 'J', 'P', 'G' *>
    MJPG = 0x47504a4du,
}

enum ScaleMode : const int {

    INVALID = -1,

    <* Nearest pixel sampling *>
    SDL_SCALEMODE_NEAREST,

    <* Linear filtering *>
    SDL_SCALEMODE_LINEAR,

    <* Nearest pixel sampling with improved scaling for pixel art, available since SDL 3.4.0 *>
    SDL_SCALEMODE_PIXELART
}

<* The flags on an SDL_Surface. These are generally considered read-only. *>
enum SurfaceFlags : const uint {

    <* Surface uses preallocated pixel memory *>
    PREALLOCATED = 0x00000001u,

    <* Surface needs to be locked to access pixels *>
    LOCK_NEEDED = 0x00000002u,

    <* Surface is currently locked *>
    LOCKED = 0x00000004u,

    <* Surface uses pixel memory allocated with SDL_aligned_alloc() *>
    SIMD_ALIGNED = 0x00000008u
}

<* Reference to a surface (plane of pixels). *>
typedef Surface = void*;

<* Innards of the structure beyond the Surface handle. *>
struct SurfaceInner
{
    <* The flags of the surface, read-only *>
    SurfaceFlags flags;

    <* The format of the surface, read-only *>
    PixelFormat format;

    <* The width of the surface (in pixels), read-only. *>
    int w;

    <* The height of the surface, read-only. *>
    int h;

    <* The distance in bytes between rows of pixels, read-only *>
    int pitch;

    <* A pointer to the pixels of the surface, the pixels are writeable if non-NULL *>
    void *pixels;

    <* Application reference count, used when freeing surface *>
    int refcount;

    <* Reserved for internal use *>
    void *reserved;
}

<* An optional color palette attached to a surface. *>
typedef Palette = void*;

<* Innards of the palette behind the Palette handle. *>
struct PaletteInner
{
    <* Number of elements in `colors`. *>
    int ncolors;

    <* An array of colors, `ncolors` long. *>
    Color* colors;

    <* Internal use only, do not touch. *>
    uint version;

    <* Internal use only, do not touch. *>
    int refcount;
}

<* Creates a new Surface. *>
extern fn Surface create_surface(int width, int height, PixelFormat format) @cname("SDL_CreateSurface");

<* Allocate a surface using the given pixel data, assuming ownership of the pixel data. *>
extern fn Surface create_surface_from(int width, int height, PixelFormat format, void *pixels, int pitch) @cname("SDL_CreateSurfaceFrom");

<* Creates a new Surface using pixel data from file (BMP and PNG formats are supported). *>
extern fn Surface load_surface(char *file) @cname("SDL_LoadSurface");

<* Destroys the surface and frees all memory associated with it. *>
extern fn void Surface.destroy(Surface* surface) @cname("SDL_DestroySurface");

<* Fills the surface with the given RGBA color, ignoring clip rectangle. *>
extern fn bool Surface.clear(Surface surface, float r, float g, float b, float a) @cname("SDL_ClearSurface");

extern fn bool Surface.fill_rect(Surface surf, Rect* rect, uint color) @cname("SDL_FillSurfaceRect");
extern fn bool Surface.fill_rects(Surface src, Surface dest, Rect *rects, int count, uint color) @cname("SDL_FillSurfaceRects");
extern fn bool Surface.get_clip_rect(Surface surface, Rect* rect) @cname("SDL_GetSurfaceClipRect");
extern fn bool Surface.set_clip_rect(Surface surface, Rect* rect) @cname("SDL_SetSurfaceClipRect");
extern fn bool Surface.set_palette(Surface surface, Palette* palette) @cname("SDL_SetSurfacePalette");
extern fn bool Surface.lock(Surface surface) @cname("SDL_LockSurface");
extern fn bool Surface.unlock(Surface surface) @cname("SDL_UnlockSurface");
extern fn bool Surface.set_rle(Surface surface, bool enable) @cname("SDL_SetSurfaceRLE");
extern fn bool Surface.has_rle(Surface surface) @cname("SDL_SurfaceHasRLE");
extern fn bool Surface.set_color_key(Surface surface, bool enable, uint key) @cname("SDL_SetSurfaceColorKey");
extern fn bool Surface.has_color_key(Surface surface) @cname("SDL_SurfaceHasColorKey");
extern fn bool Surface.blit(Surface src, Rect src_rect, Surface target, Rect target_rect) @cname("SDL_BlitSurface");
extern fn bool Surface.blit_scaled(Surface src, Rect src_rect, Surface target, Rect target_rect, ScaleMode scale_mode) @cname("SDL_BlitSurfaceScaled");

extern fn Palette Surface.create_palette(Surface surface) @cname("SDL_CreateSurfacePalette");
extern fn void Palette.destroy(Palette palette) @cname("SDL_DestroyPalette");

// SDL_render.h -------------------------------------------------------------

<* A structure describing a point with floating point coordinates. *>
struct FPoint {
    float x;
    float y;
}

<* Reference to the renderer. *>
typedef Renderer = void*;

<* Reference to a texture. *>
typedef Texture = void*;

struct Vertex {

    <* Vertex position, in Renderer coordinates. *>
    FPoint position;

    <* Vertex color. *>
    FColor color;

    <* Normalized texture coordinates, if needed. *>
    FPoint tex_coord;
}

<* Color represented as four floating point values: red, green, blue, and alpha. *>
struct FColor {
    float r;
    float g;
    float b;
    float a;
}

extern fn Renderer create_renderer(Window window, char *name) @cname("SDL_CreateRenderer");
extern fn void Renderer.destroy(Renderer r) @cname("SDL_DestroyRenderer");
extern fn void Renderer.clear(Renderer r) @cname("SDL_RenderClear");
extern fn void Renderer.present(Renderer r) @cname("SDL_RenderPresent");
extern fn bool Renderer.set_draw_color_float(Renderer r, float red, float green, float blue, float alpha) @cname("SDL_SetRenderDrawColorFloat");
extern fn bool Renderer.point(Renderer r, float x, float y) @cname("SDL_RenderPoint");
extern fn bool Renderer.points(Renderer r, FPoint* coords, int point_count) @cname("SDL_RenderPoints");
extern fn bool Renderer.line(Renderer r, float x1, float y1, float x2, float y2) @cname("SDL_RenderLine");
extern fn bool Renderer.lines(Renderer r, FPoint* coords, int point_count) @cname("SDL_RenderLines");
extern fn bool Renderer.rect(Renderer r, FRect* rect) @cname("SDL_RenderRect");
extern fn bool Renderer.fill_rect(Renderer r, FRect* rect) @cname("SDL_FillRect");
extern fn bool Renderer.texture(Renderer r, Texture texture, FRect* src_rect, FRect* dst_rect) @cname("SDL_RenderTexture");
extern fn bool Renderer.texture_rotated(Renderer renderer, Texture texture,
                                        FRect* srcrect, FRect* dstrect,
                                        double angle, FPoint* center,
                                        FlipMode flip) @cname("SDL_RenderTextureRotated");
extern fn bool Renderer.texture_affine(Renderer renderer, Texture texture,
                                       FRect* srcrect, FPoint* origin,
                                       FPoint* right, FPoint* down) @cname("SDL_RenderTextureAffine");
extern fn bool Renderer.texture_tiled(Renderer renderer, Texture texture,
                                      FRect *srcrect, float scale, FRect *dstrect) @cname("SDL_RenderTextureTiled");
extern fn bool Renderer.texture_9_grid(Renderer renderer, Texture texture, FRect* srcrect,
                                       float left_width, float right_width,
                                       float top_height, float bottom_height,
                                       float scale, FRect *dstrect) @cname("SDL_RenderTexture9Grid");
extern fn bool Renderer.texture_9_grid_tiled(Renderer renderer, Texture texture, FRect* srcrect,
                                             float left_width, float right_width,
                                             float top_height, float bottom_height,
                                             float scale, FRect* dstrect, float tile_scale) @cname("SDL_RenderTexture9GridTiled");
extern fn bool Renderer.render_geometry(Renderer renderer, Texture texture,
                                        Vertex* vertices, int num_vertices,
                                        int* indices, int num_indices) @cname("SDL_RenderGeometry");

extern fn Texture Renderer.create_texture_from_surface(Renderer renderer, Surface surface) @cname("SDL_CreateTextureFromSurface");

// SDL_events.h -------------------------------------------------------------

enum EventType : const uint
{
    FIRST     = 0,     /**< Unused (do not remove) */

    <* User requests quitting. *>
    QUIT           = 0x100,

    /* These application events have special meaning on iOS and Android, see README-ios.md and README-android.md for details */
    TERMINATING,      /**< The application is being terminated by the OS. This event must be handled in a callback set with SDL_AddEventWatch().
                                     Called on iOS in applicationWillTerminate()
                                     Called on Android in onDestroy()
                                */
    LOW_MEMORY,       /**< The application is low on memory, free memory if possible. This event must be handled in a callback set with SDL_AddEventWatch().
                                     Called on iOS in applicationDidReceiveMemoryWarning()
                                     Called on Android in onTrimMemory()
                                */
    WILL_ENTER_BACKGROUND, /**< The application is about to enter the background. This event must be handled in a callback set with SDL_AddEventWatch().
                                     Called on iOS in applicationWillResignActive()
                                     Called on Android in onPause()
                                */
    DID_ENTER_BACKGROUND, /**< The application did enter the background and may not get CPU for some time. This event must be handled in a callback set with SDL_AddEventWatch().
                                     Called on iOS in applicationDidEnterBackground()
                                     Called on Android in onPause()
                                */
    WILL_ENTER_FOREGROUND, /**< The application is about to enter the foreground. This event must be handled in a callback set with SDL_AddEventWatch().
                                     Called on iOS in applicationWillEnterForeground()
                                     Called on Android in onResume()
                                */
    DID_ENTER_FOREGROUND, /**< The application is now interactive. This event must be handled in a callback set with SDL_AddEventWatch().
                                     Called on iOS in applicationDidBecomeActive()
                                     Called on Android in onResume()
                                */

    LOCALE_CHANGED,  /**< The user's locale preferences have changed. */

    SYSTEM_THEME_CHANGED, /**< The system theme changed */

    /* Display events */
    /* 0x150 was SDL_DISPLAYEVENT, reserve the number for sdl2-compat */
    DISPLAY_ORIENTATION = 0x151,   /**< Display orientation has changed to data1 */
    DISPLAY_ADDED,                 /**< Display has been added to the system */
    DISPLAY_REMOVED,               /**< Display has been removed from the system */
    DISPLAY_MOVED,                 /**< Display has changed position */
    DISPLAY_DESKTOP_MODE_CHANGED,  /**< Display has changed desktop mode */
    DISPLAY_CURRENT_MODE_CHANGED,  /**< Display has changed current mode */
    DISPLAY_CONTENT_SCALE_CHANGED, /**< Display has changed content scale */
    DISPLAY_USABLE_BOUNDS_CHANGED, /**< Display has changed usable bounds */
    DISPLAY_FIRST = DISPLAY_ORIENTATION,
    DISPLAY_LAST = DISPLAY_USABLE_BOUNDS_CHANGED,

    /* Window events */
    /* 0x200 was SDL_WINDOWEVENT, reserve the number for sdl2-compat */
    /* 0x201 was SDL_SYSWMEVENT, reserve the number for sdl2-compat */
    WINDOW_SHOWN = 0x202,     /**< Window has been shown */
    WINDOW_HIDDEN,            /**< Window has been hidden */
    WINDOW_EXPOSED,           /**< Window has been exposed and should be redrawn, and can be redrawn directly from event watchers for this event.
                                             data1 is 1 for live-resize expose events, 0 otherwise. */
    WINDOW_MOVED,             /**< Window has been moved to data1, data2 */
    WINDOW_RESIZED,           /**< Window has been resized to data1xdata2 */
    WINDOW_PIXEL_SIZE_CHANGED,/**< The pixel size of the window has changed to data1xdata2 */
    WINDOW_METAL_VIEW_RESIZED,/**< The pixel size of a Metal view associated with the window has changed */
    WINDOW_MINIMIZED,         /**< Window has been minimized */
    WINDOW_MAXIMIZED,         /**< Window has been maximized */
    WINDOW_RESTORED,          /**< Window has been restored to normal size and position */
    WINDOW_MOUSE_ENTER,       /**< Window has gained mouse focus */
    WINDOW_MOUSE_LEAVE,       /**< Window has lost mouse focus */
    WINDOW_FOCUS_GAINED,      /**< Window has gained keyboard focus */
    WINDOW_FOCUS_LOST,        /**< Window has lost keyboard focus */
    WINDOW_CLOSE_REQUESTED,   /**< The window manager requests that the window be closed */
    WINDOW_HIT_TEST,          /**< Window had a hit test that wasn't SDL_HITTEST_NORMAL */
    WINDOW_ICCPROF_CHANGED,   /**< The ICC profile of the window's display has changed */
    WINDOW_DISPLAY_CHANGED,   /**< Window has been moved to display data1 */
    WINDOW_DISPLAY_SCALE_CHANGED, /**< Window display scale has been changed */
    WINDOW_SAFE_AREA_CHANGED, /**< The window safe area has been changed */
    WINDOW_OCCLUDED,          /**< The window has been occluded */
    WINDOW_ENTER_FULLSCREEN,  /**< The window has entered fullscreen mode */
    WINDOW_LEAVE_FULLSCREEN,  /**< The window has left fullscreen mode */
    WINDOW_DESTROYED,         /**< The window with the associated ID is being or has been destroyed. If this message is being handled
                                             in an event watcher, the window handle is still valid and can still be used to retrieve any properties
                                             associated with the window. Otherwise, the handle has already been destroyed and all resources
                                             associated with it are invalid */
    WINDOW_HDR_STATE_CHANGED, /**< Window HDR properties have changed */
    WINDOW_FIRST = WINDOW_SHOWN,
    WINDOW_LAST = WINDOW_HDR_STATE_CHANGED,

    /* Keyboard events */
    KEY_DOWN        = 0x300, /**< Key pressed */
    KEY_UP,                  /**< Key released */
    TEXT_EDITING,            /**< Keyboard text editing (composition) */
    TEXT_INPUT,              /**< Keyboard text input */
    KEYMAP_CHANGED,          /**< Keymap changed due to a system event such as an
                                            input language or keyboard layout change. */
    KEYBOARD_ADDED,          /**< A new keyboard has been inserted into the system */
    KEYBOARD_REMOVED,        /**< A keyboard has been removed */
    TEXT_EDITING_CANDIDATES, /**< Keyboard text editing candidates */
    SCREEN_KEYBOARD_SHOWN,   /**< The on-screen keyboard has been shown */
    SCREEN_KEYBOARD_HIDDEN,  /**< The on-screen keyboard has been hidden */

    /* Mouse events */
    MOUSE_MOTION    = 0x400, /**< Mouse moved */
    MOUSE_BUTTON_DOWN,       /**< Mouse button pressed */
    MOUSE_BUTTON_UP,         /**< Mouse button released */
    MOUSE_WHEEL,             /**< Mouse wheel motion */
    MOUSE_ADDED,             /**< A new mouse has been inserted into the system */
    MOUSE_REMOVED,           /**< A mouse has been removed */

    /* Joystick events */
    JOYSTICK_AXIS_MOTION  = 0x600, /**< Joystick axis motion */
    JOYSTICK_BALL_MOTION,          /**< Joystick trackball motion */
    JOYSTICK_HAT_MOTION,           /**< Joystick hat position change */
    JOYSTICK_BUTTON_DOWN,          /**< Joystick button pressed */
    JOYSTICK_BUTTON_UP,            /**< Joystick button released */
    JOYSTICK_ADDED,                /**< A new joystick has been inserted into the system */
    JOYSTICK_REMOVED,              /**< An opened joystick has been removed */
    JOYSTICK_BATTERY_UPDATED,      /**< Joystick battery level change */
    JOYSTICK_UPDATE_COMPLETE,      /**< Joystick update is complete */

    /* Gamepad events */
    GAMEPAD_AXIS_MOTION  = 0x650, /**< Gamepad axis motion */
    GAMEPAD_BUTTON_DOWN,          /**< Gamepad button pressed */
    GAMEPAD_BUTTON_UP,            /**< Gamepad button released */
    GAMEPAD_ADDED,                /**< A new gamepad has been inserted into the system */
    GAMEPAD_REMOVED,              /**< A gamepad has been removed */
    GAMEPAD_REMAPPED,             /**< The gamepad mapping was updated */
    GAMEPAD_TOUCHPAD_DOWN,        /**< Gamepad touchpad was touched */
    GAMEPAD_TOUCHPAD_MOTION,      /**< Gamepad touchpad finger was moved */
    GAMEPAD_TOUCHPAD_UP,          /**< Gamepad touchpad finger was lifted */
    GAMEPAD_SENSOR_UPDATE,        /**< Gamepad sensor was updated */
    GAMEPAD_UPDATE_COMPLETE,      /**< Gamepad update is complete */
    GAMEPAD_STEAM_HANDLE_UPDATED,  /**< Gamepad Steam handle has changed */

    /* Touch events */
    FINGER_DOWN      = 0x700,
    FINGER_UP,
    FINGER_MOTION,
    FINGER_CANCELED,

    /* Pinch events */
    PINCH_BEGIN      = 0x710,     /**< Pinch gesture started */
    PINCH_UPDATE,                 /**< Pinch gesture updated */
    PINCH_END,                    /**< Pinch gesture ended */

    /* 0x800, 0x801, and 0x802 were the Gesture events from SDL2. Do not reuse these values! sdl2-compat needs them! */

    /* Clipboard events */
    CLIPBOARD_UPDATE = 0x900, /**< The clipboard changed */

    /* Drag and drop events */
    DROP_FILE        = 0x1000, /**< The system requests a file open */
    DROP_TEXT,                 /**< text/plain drag-and-drop event */
    DROP_BEGIN,                /**< A new set of drops is beginning (NULL filename) */
    DROP_COMPLETE,             /**< Current set of drops is now complete (NULL filename) */
    DROP_POSITION,             /**< Position while moving over the window */

    /* Audio hotplug events */
    AUDIO_DEVICE_ADDED = 0x1100,  /**< A new audio device is available */
    AUDIO_DEVICE_REMOVED,         /**< An audio device has been removed. */
    AUDIO_DEVICE_FORMAT_CHANGED,  /**< An audio device's format has been changed by the system. */

    /* Sensor events */
    SENSOR_UPDATE = 0x1200,     /**< A sensor was updated */

    /* Pressure-sensitive pen events */
    PEN_PROXIMITY_IN = 0x1300,  /**< Pressure-sensitive pen has become available */
    PEN_PROXIMITY_OUT,          /**< Pressure-sensitive pen has become unavailable */
    PEN_DOWN,                   /**< Pressure-sensitive pen touched drawing surface */
    PEN_UP,                     /**< Pressure-sensitive pen stopped touching drawing surface */
    PEN_BUTTON_DOWN,            /**< Pressure-sensitive pen button pressed */
    PEN_BUTTON_UP,              /**< Pressure-sensitive pen button released */
    PEN_MOTION,                 /**< Pressure-sensitive pen is moving on the tablet */
    PEN_AXIS,                   /**< Pressure-sensitive pen angle/pressure/etc changed */

    /* Camera hotplug events */
    CAMERA_DEVICE_ADDED = 0x1400,  /**< A new camera device is available */
    CAMERA_DEVICE_REMOVED,         /**< A camera device has been removed. */
    CAMERA_DEVICE_APPROVED,        /**< A camera device has been approved for use by the user. */
    CAMERA_DEVICE_DENIED,          /**< A camera device has been denied for use by the user. */

    /* Render events */
    RENDER_TARGETS_RESET = 0x2000, /**< The render targets have been reset and their contents need to be updated */
    RENDER_DEVICE_RESET, /**< The device has been reset and all textures need to be recreated */
    RENDER_DEVICE_LOST, /**< The device has been lost and can't be recovered. */

    /* Reserved events for private platforms */
    PRIVATE0 = 0x4000,
    PRIVATE1,
    PRIVATE2,
    PRIVATE3,

    /* Internal events */
    POLL_SENTINEL = 0x7F00, /**< Signals the end of an event poll cycle */

    /** Events USER through LAST are for your use,
     *  and should be allocated with SDL_RegisterEvents()
     */
    USER    = 0x8000,

    /**
     *  This last event is only for bounding internal arrays
     */
    LAST    = 0xFFFF,

    /* This just makes sure the enum is the size of Uint32 */
    ENUM_PADDING = 0x7FFFFFFF
}

<* Common part of all event-describing structures. *>
struct CommonEvent
{
    <* Event type, shared with all events, Uint32 to cover user events which are not in the SDL_EventType enumeration *>
    EventType type;

    uint reserved;

    <* Timestamp in nanoseconds, populated using sdl3::get_ticks_ns(). *>
    ulong timestamp;
}

struct QuitEvent {

    <* Set to EventType::QUIT. *>
    EventType type;

    uint reserved;
    ulong timestamp;
}

<* Base for all window events. *>
struct WindowEvent {

        <* Set to EventType::WINDOW_... *>
        EventType type;

        uint reserved;
        ulong timestamp;

        <* The associated window. *>
        WindowID window_id;

        <* Event-dependent data. *>
        int data1;

        <* Event-dependent data. *>
        int data2;
}

<* Base for events that the user can use for any purposes. *>
struct UserEvent {

    <* Set to one of values obtained from sdl3::register_events(). *>
    EventType type;

    uint reserved;
    ulong timestamp;

    <* The associated window, if any. *>
    WindowID window_id;

    <* User-defined event code. *>
    int code;

    <* User-defined data pointer. *>
    void *data1;

    <* User-defined data pointer. *>
    void *data2;
}

<* An union that can handle any event. *>
union Event
{
    EventType type;
    CommonEvent common;
    QuitEvent quit;
    WindowEvent window;
    UserEvent user;

    <* This is necessary for ABI compatibility between Visual C++ and GCC.
       Visual C++ will respect the push pack pragma and use 52 bytes (size of
       SDL_TextEditingEvent, the largest structure for 32-bit and 64-bit
       architectures) for this union, and GCC will use the alignment of the
       largest datatype within the union, which is 8 bytes on 64-bit
       architectures.

       So... we'll add padding to force the size to be the same for both.

       On architectures where pointers are 16 bytes, this needs rounding up to
       the next multiple of 16, 64, and on architectures where pointers are
       even larger the size of SDL_UserEvent will dominate as being 3 pointers.
    *>
    char[128] padding;
}

extern fn bool wait_event(Event* event) @cname("SDL_WaitEvent");
extern fn bool push_event(Event* event) @cname("SDL_PushEvent");

<* Allocates one or more event types (consecutive numbers) to be used with user events. *>
extern fn EventType register_events(int numevents) @cname("SDL_RegisterEvents");

// SDL_timer.h --------------------------------------------------------------

<* Number of milliseconds per second. *>
const MS_PER_SECOND = 1000;

<* Number of microseconds per second. *>
const US_PER_SECOND = 1000000;

<* Number of nanoseconds in a second. *>
const NS_PER_SECOND = 1000000000LL;

<* Number of nanoseconds in a millisecond. *>
const NS_PER_MS = 1000000;

<* Number of nanoseconds in a microsecond. *>
const NS_PER_US = 1000;

typedef TimerID = uint;

alias TimerCallback = fn uint (void *userdata, TimerID timer, uint interval);

<* Adds a timer that calls a callback after the given interval (in milliseconds). *>
extern fn TimerID add_timer(uint interval, TimerCallback cb, void* userdata) @cname("SDL_AddTimer");
extern fn void remove_timer(TimerID timer) @cname("SDL_RemoveTimer");

<* Returns the current time, in nanoseconds, since the SDL library initialization. *>
extern fn ulong get_ticks_ns() @cname("SDL_GetTicksNS");

<* Pauses thread execution for the given number of nanoseconds (may be more due to OS scheduling). *>
extern fn void delay_ns(ulong ns) @cname("SDL_DelayNS");
