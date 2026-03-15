module c3_sdl3_test;
import std::io;
import sdl3;
import std::math::random;

sdl3::EventType update_event_type;

const UPDATE_INTERVAL = 30.0;

struct WanderingPoint {
	float x, y;
	float dx, dy;
}

struct WanderingLine {
	WanderingPoint start;
	WanderingPoint end;
}

const LINE_COUNT = 10;

WanderingLine[LINE_COUNT] lines;

fn void WanderingPoint.update(&self, float limit_x, float limit_y)
{
	self.x += self.dx;
	if (self.x <= 0) { self.x = 0.0; self.dx = -self.dx; }
	if (self.x >= limit_x) { self.x = limit_x; self.dx = -self.dx; }

	self.y += self.dy;
	if (self.y <= 0) { self.y = 0.0; self.dy = -self.dy; }
	if (self.y >= limit_y) { self.y = limit_y; self.dy = -self.dy; }
}

fn void WanderingLine.update(&self, float limit_x, float limit_y)
{
	self.start.update(limit_x, limit_y);
	self.end.update(limit_x, limit_y);
}

fn void WanderingLine.setup(&self)
{
	self.start = {
		random::rand_in_range(0, 640), random::rand_in_range(0, 480),
		random::rand_in_range(-3, 3), random::rand_in_range(-3, 3)
	};
	self.end = {
		random::rand_in_range(0, 640), random::rand_in_range(0, 480),
		random::rand_in_range(-3, 3), random::rand_in_range(-3, 3)
	};
}

fn void WanderingLine.render(&self, sdl3::Renderer renderer)
{
	renderer.set_draw_color_float(0.9, 0.9, 0.9, 1.0);
	renderer.line(self.start.x, self.start.y, self.end.x, self.end.y);
}

const float SCREEN_WIDTH = 640.0;
const float SCREEN_HEIGHT = 480.0;

fn void setup()
{
	foreach (&line : lines) {
		line.setup();
	}
}

fn void update()
{
	foreach (&line : lines) {
		line.update(SCREEN_WIDTH, SCREEN_HEIGHT);
	}
}

fn void redraw(Renderer renderer)
{
	renderer.set_draw_color_float(0.1, 0.1, 0.6, 1.0);
	renderer.clear();

	foreach (&line : lines) {
		line.render(renderer);
	}
}

fn int main(String[] args)
{
	if (!sdl3::init(sdl3::InitFlags.INIT_EVENTS | sdl3::InitFlags.INIT_VIDEO)) {
		io::printfn("sdl3::init() failed: %s", sdl3::get_error());
		return 1;
	}
	defer sdl3::quit();

	sdl3::Window window = sdl3::create_window("C3+SDL Test", 640, 480, 0);
	if (!window) {
		io::printfn("sdl3::create_window() failed: %s", sdl3::get_error());
		return 1;
	}
	defer window.destroy();

	sdl3::Renderer renderer = sdl3::create_renderer(window, null);
	if (!renderer) {
		io::printfn("sdl3::create_renderer() failed: %s", sdl3::get_error());
		return 1;
	}
	defer renderer.destroy();

	// allocate a user-defined event type for our Update event
	update_event_type = sdl3::register_events(1);

	// start the timer that sends periodic Update events
	sdl3::TimerID timer_id = sdl3::add_timer((uint)(1000.0/UPDATE_INTERVAL), &update_timer_callback, null);
	if (timer_id == 0) {
		io::printfn("sdl3::add_timer() failed: %s", sdl3::get_error());
		return 1;
	}

	bool need_redraw = false;

	// initial setup and render (sometimes, e.g. on Wayland, necessary for the window to even appear)
	setup();
	redraw(renderer);

	// the main event loop
	for (;;) {
		Event event;
		sdl3::wait_event(&event);
		if (event.type == sdl3::EventType.QUIT) {
			break;
		}
		if (event.type == sdl3::EventType.WINDOW_EXPOSED) {
			need_redraw = true;
		}
		if (event.type == update_event_type) {
			if (need_redraw) {
				redraw(renderer);
				renderer.present();
			}
			update();
			need_redraw = true;
		}
	}

	return 0;
}

fn uint update_timer_callback(void *userdata, TimerID timer, uint interval)
{
	// generate an Update event
	UserEvent update_event = {
		.type = update_event_type,
		.reserved = 0,
		.timestamp = sdl3::get_ticks_ns(),
		.window_id = 0,
		.code = 0,
		.data1 = null,
		.data2 = null
	};
	sdl3::push_event((Event*) &update_event);

	// arrange for the timer to proceed with the same interval
	return interval;
}
