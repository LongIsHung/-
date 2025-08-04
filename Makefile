# كونكشن انفيدر - Makefile

.PHONY: help start dev build clean test lint

# Default target
help:
	@echo "كونكشن انفيدر - أوامر متاحة:"
	@echo "  start    - تشغيل خادم محلي"
	@echo "  dev      - تشغيل خادم تطوير مع إعادة تحميل تلقائية"
	@echo "  build    - بناء المشروع للإنتاج"
	@echo "  clean    - تنظيف الملفات المؤقتة"
	@echo "  test     - تشغيل الاختبارات"
	@echo "  lint     - فحص جودة الكود"

# تشغيل خادم محلي
start:
	@echo "تشغيل خادم محلي على http://localhost:8000"
	@python -m http.server 8000

# تشغيل خادم تطوير
dev:
	@echo "تشغيل خادم تطوير مع إعادة تحميل تلقائية"
	@npx live-server --port=8000 --open=/index.html

# بناء المشروع
build:
	@echo "بناء المشروع للإنتاج..."
	@mkdir -p dist
	@cp *.html dist/
	@cp *.css dist/
	@cp *.js dist/
	@cp *.json dist/
	@cp *.svg dist/
	@cp *.txt dist/
	@cp *.xml dist/
	@echo "تم البناء في مجلد dist/"

# تنظيف الملفات المؤقتة
clean:
	@echo "تنظيف الملفات المؤقتة..."
	@rm -rf dist/
	@rm -rf node_modules/
	@rm -f package-lock.json
	@find . -name "*.tmp" -delete
	@find . -name "*.temp" -delete
	@echo "تم التنظيف"

# تشغيل الاختبارات
test:
	@echo "تشغيل الاختبارات..."
	@echo "لا توجد اختبارات محددة حالياً"

# فحص جودة الكود
lint:
	@echo "فحص جودة الكود..."
	@echo "HTML validation..."
	@npx html-validate *.html || true
	@echo "CSS validation..."
	@npx stylelint *.css || true
	@echo "JavaScript linting..."
	@npx eslint *.js || true

# تثبيت التبعيات
install:
	@echo "تثبيت التبعيات..."
	@npm install

# تحديث التبعيات
update:
	@echo "تحديث التبعيات..."
	@npm update

# إنشاء نسخة احتياطية
backup:
	@echo "إنشاء نسخة احتياطية..."
	@tar -czf backup-$(shell date +%Y%m%d-%H%M%S).tar.gz *.html *.css *.js *.json *.svg *.txt *.xml *.md

# نشر للموقع
deploy:
	@echo "نشر الموقع..."
	@make build
	@echo "يرجى رفع محتويات مجلد dist/ إلى خادم الويب"

# إحصائيات المشروع
stats:
	@echo "إحصائيات المشروع:"
	@echo "عدد الملفات: $(shell find . -name "*.html" -o -name "*.css" -o -name "*.js" | wc -l)"
	@echo "عدد أسطر الكود: $(shell find . -name "*.html" -o -name "*.css" -o -name "*.js" -exec wc -l {} + | tail -1)"
	@echo "حجم المشروع: $(shell du -sh . | cut -f1)"
