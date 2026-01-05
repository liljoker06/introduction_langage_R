answer <- sample(0:1, size = 1)

cat("Est-ce que tu aime R ?")
if (answer == 0){
    cat(" R réflichit..")
    Sys.sleep(1.5)
    cat("Tu aime R :)")
} else {
    cat("R réfléchit...")
    Sys.sleep(1.5)
    cat("Tu n'aime pas R :(")
}