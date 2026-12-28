# Keep this equivalent to pot() in ../make.py.
cd ..
xgettext -d bos -k_ -L Lua -o languages/bos.pot `find -name "*.lua" -or -name "*.sms" | sort`
cd engine
xgettext -d engine -C -k_ --add-comments=TRANSLATORS -o ../languages/engine.pot `find -name "*.cpp" -or -name "*.h" | sort`
