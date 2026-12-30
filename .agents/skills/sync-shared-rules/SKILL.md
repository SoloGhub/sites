---
name: sync-shared-rules
description: يجيب آخر نسخة من القواعد المشتركة من ريبو ai-hub ويحطها في AGENTS.md. استخدمها لما Solo يقول "حدّث القواعد المشتركة".
---

# تحديث القواعد المشتركة

1. من فولدر المشروع الرئيسي شغّل: `python3 .agents/skills/sync-shared-rules/sync.py`
2. لو الإنترنت مقفول، اعمل clone لريبو `SoloGhub/ai-hub` بره المشروع، وشغّل نفس الأمر وبعده مسار الملف `shared/rules.md`.
3. شغّل `git diff AGENTS.md` وقول لـ Solo إيه اللي اتغير في سطر أو اتنين.
4. احفظ التعديل بـ commit لوحده.

الأمر بيغيّر الجزء اللي بين `shared:start` و`shared:end` بس. قواعد المشروع نفسها ما بتتلمسش.
