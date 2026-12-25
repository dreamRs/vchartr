const { execFileSync } = require("child_process");

// Create HTML pages with R before running tests
module.exports = () => {
  execFileSync("Rscript", ["pages.R"], { cwd: __dirname, stdio: "inherit" });
};
