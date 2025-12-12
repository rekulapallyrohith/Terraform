provider "local" {
  # Configuration options
}

resource "local_file" "first" {
  filename = "temp2.txt"
  content  = "This is a temp file"

}