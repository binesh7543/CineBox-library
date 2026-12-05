const colors = [
  "\x1b[38;5;196m",
  "\x1b[38;5;208m",
  "\x1b[38;5;226m",
  "\x1b[38;5;46m",
  "\x1b[38;5;51m",
  "\x1b[38;5;201m",
];
const reset = "\x1b[0m";
const text = "Hello CineBox Library";

let out = "";
for (let i = 0; i < text.length; i++) {
  out += colors[i % colors.length] + text[i];
}
console.log(out + reset);
