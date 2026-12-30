package test

import (
	"os"
	"path/filepath"
	"testing"

	"github.com/gruntwork-io/terratest/modules/terraform"
)

// Build isolated fixtures so tests never touch a caller's state or credentials.
func fixture(t *testing.T, files ...string) *terraform.Options {
	t.Helper()
	dir := t.TempDir()
	for _, file := range files {
		data, err := os.ReadFile(filepath.Join("..", file))
		if err != nil {
			t.Fatal(err)
		}
		if err := os.WriteFile(filepath.Join(dir, filepath.Base(file)), data, 0600); err != nil {
			t.Fatal(err)
		}
	}
	return &terraform.Options{TerraformDir: dir}
}

func TestInputs(t *testing.T) {
	opts := fixture(t, "variables.tf", "locals.tf", "tests/offline/inputs.tftest.hcl")
	terraform.RunTerraformCommand(t, opts, "test", "-no-color")
}

func TestMockedPlan(t *testing.T) {
	if os.Getenv("TERRATEST_OFFLINE") == "true" {
		t.Skip("provider tests disabled")
	}
	opts := fixture(t, "versions.tf", "variables.tf", "locals.tf", "main.tf", "outputs.tf", "tests/plan.tftest.hcl")
	terraform.RunTerraformCommand(t, opts, "init", "-backend=false", "-input=false")
	terraform.RunTerraformCommand(t, opts, "validate", "-no-color")
	terraform.RunTerraformCommand(t, opts, "test", "-no-color")
}
