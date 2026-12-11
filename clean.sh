#!/bin/bash
rm -rf _build
find . -type f \( -name "*.cmo" -o -name "*.cmi" -o -name "*.cmx" -o -name "*.o" -o -name "*.a" -o -name "*.so" -o -name "*.exe" -o -name "*.ml.d" -o -name "*.annot" \) -delete
echo "Cleaned."   