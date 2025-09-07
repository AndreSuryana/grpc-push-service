PROTO_DIR := proto
GO_OUT := backend/api
JAVA_OUT := android/proto

PROTOC := protoc
PROTO_FILES := $(shell find $(PROTO_DIR) -name '*.proto')

proto: proto-go proto-java

proto-go:
	@command -v protoc-gen-go >/dev/null 2>&1 || \
		{ echo "protoc-gen-go not found, run: go install google.golang.org/protobuf/cmd/protoc-gen-go@latest"; exit 1; }
	@command -v protoc-gen-go-grpc >/dev/null 2>&1 || \
		{ echo "protoc-gen-go-grpc not found, run: go install google.golang.org/grpc/cmd/protoc-gen-go-grpc@latest"; exit 1; }
	
	@mkdir -p $(GO_OUT)

	@echo "Generating Go code..."
	$(PROTOC) \
		--go_out=$(GO_OUT) --go_opt=paths=source_relative \
		--go-grpc_out=$(GO_OUT) --go_opt=paths=source_relative \
		$(PROTO_FILES)

proto-java:
	@command -v protoc-gen-grpc-java >/dev/null 2>&1 || \
		{ echo "protoc-gen-grpc-java not found. Install from: https://github.com/grpc/grpc-java"; exit 1; }
	
	@mkdir -p $(JAVA_OUT)

	@echo "Generating Java code..."
	$(PROTOC) \
		--java_out=$(JAVA_OUT) \
		--grpc-java_out=$(JAVA_OUT) \
		$(PROTO_FILES)

clean:
	@echo "Cleaning generated files..."
	rm -rf $(GO_OUT)/* $(JAVA_OUT)/*