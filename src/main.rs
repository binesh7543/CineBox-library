fn main() {
    let colors = [
        "\x1b[38;5;196m",
        "\x1b[38;5;208m",
        "\x1b[38;5;226m",
        "\x1b[38;5;46m",
        "\x1b[38;5;51m",
        "\x1b[38;5;201m",
    ];
    let reset = "\x1b[0m";
    let text = "Hello CineBox Library";

    let mut out = String::new();
    for (i, ch) in text.chars().enumerate() {
        out.push_str(colors[i % colors.length]);
        out.push(ch);
    }

    println!("{}{}", out, reset);
}
