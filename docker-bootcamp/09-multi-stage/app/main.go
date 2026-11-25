package main

import (
	"fmt"
	"log"
	"net/http"
)

func main() {
	http.HandleFunc("/", func(w http.ResponseWriter, r *http.Request) {
		fmt.Fprintln(w, "BOOTCAMP-09: men scratch ichidagi yolg'iz binarman")
	})
	log.Println("0.0.0.0:8080 da tinglayapman")
	log.Fatal(http.ListenAndServe(":8080", nil))
}
