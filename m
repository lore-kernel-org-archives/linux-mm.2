Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52296606A6AE
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:05:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=kAXYfSVR
Received: by kanga.kvack.org (Postfix)
	id DBF186B05BD; Fri, 11 Dec 2026 14:05:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D6FC86B05BE; Fri, 11 Dec 2026 14:05:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C84EA6B05BF; Fri, 11 Dec 2026 14:05:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 96F916B05BD
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:05:03 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 310F7A7F58
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:05:03 +0000 (UTC)
X-FDA: 85532629686.20.3605764
Received: from mail-ej1-f72.google.com (mail-ej1-f72.google.com [209.85.218.72])
	by imf18.hostedemail.com (Postfix) with ESMTP id 596801C000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:05:01 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kAXYfSVR;
	spf=pass (imf18.hostedemail.com: domain of 3W0kcawUKCL4txswmksskpi.gsqpmry1-qqozego.svk@flex--ptosi.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3W0kcawUKCL4txswmksskpi.gsqpmry1-qqozego.svk@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797015901;
	b=eg+YY7q4HwKtdLrFRyiR85iMGOgIxy26c+xnlzOnHTzh69D1udxL+AoeB/eTdXOwAuljHK
	VLSKeXchPn6JGNiicRjpSLDlsk+SF01X4EOms1Ii1bX3HXznj7gDlAbwqGri83EKT3hhoE
	OKk1/CaESrrd25xWnIaAHSRUjkFnEF0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797015901;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o/hSiCqTwAummc33xopXEF4FTL6V8IEOUTXpnk0/V44=;
	b=Krnh6ReePbANtE4KHjm7QRV7db0YF408+i97OTW2Gsub2miwtlmghzN69WOf4QExhS6F//
	v9oUUfx1xbEmx0v2qui0VngQ/LiIdPw/BJpWXBdFZ8D00amoOpyYaO8cgtUEEryB1CpHkd
	pNJaNLvvJFbuMmGA+Rv6CGMiJeU5JJY=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=kAXYfSVR;
	spf=pass (imf18.hostedemail.com: domain of 3W0kcawUKCL4txswmksskpi.gsqpmry1-qqozego.svk@flex--ptosi.bounces.google.com designates 209.85.218.72 as permitted sender) smtp.mailfrom=3W0kcawUKCL4txswmksskpi.gsqpmry1-qqozego.svk@flex--ptosi.bounces.google.com;
	dmarc=pass (policy=reject) header.from=google.com
Received: by mail-ej1-f72.google.com with SMTP id a640c23a62f3a-c55d3b13b11so118898666b.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:05:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797015900; x=1797620700; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o/hSiCqTwAummc33xopXEF4FTL6V8IEOUTXpnk0/V44=;
        b=kAXYfSVRMqMWY4OZ/wJVf6xSV/LX0dXhTmaO/7oNjAGSP0+7+C+KVNL0uHplkKR+Dp
         Ab0hH+xHqkfFHIBnnTHslyaIu59+WwAnI46LKQEb3zoNIYweP52rypvjsHwqyvQU9Png
         hpSWukq/TVxMHnslYim6Ck69BaqUlT+xhUB9Od4v3iqwaYQbjPYRMEHAWIluJDWmmzA4
         IfETu/jhyZALE5hQlVAc4av8tatrmHDfTl7M2XbEptoRKs6Y42MWpLvccx2/eNnbb7Cl
         Og4iPEmxDt7FBddSNKc5KAUBBU3hVw+1h/hq8jU1i9XC94q2GE5tv6+r383b8fI7BPpf
         shRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797015900; x=1797620700;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o/hSiCqTwAummc33xopXEF4FTL6V8IEOUTXpnk0/V44=;
        b=wkufZ4ENFrMv7Ob0o7eIBeZ++QT6Zl078VH6gylY1SugW0rUepDun5Zxv3CwCYrYsE
         wGoWrBiek7Vu+ywG5rrCxOorPSCEqKDKm+Pvxn8aSRsbBx63O7Ktcf32Os4jcH/M9RYg
         MG0QVOMiQING0zrrS8nqUhDBh+su8upl6e9MdTkRmvtPy+cpUkxZbq2KX0AJd86io7IK
         n1QTuB9ZYnCEvLW9ReggtZBM0S02U9Q05PiTfJKp50WPvqa4P3bRV5r5PG4gKvLcpqrK
         ZGujl/E1ig+H6kAr7xuy+0P3YJwuRjXJmmZ3WO8XsFRLNihgNe/Wrb8jk45HzCPw/8lq
         fzHQ==
X-Forwarded-Encrypted: i=1; AL+hErF93BK0NNOFJz6u6/nWLwweGwrRXZcXwpC0QwaxfAPi7L8JOHNBAYdOoGkbDFBfpgJe4ARZ2b0S7A==@kvack.org
X-Gm-Message-State: APuU4Z9oEleVH7uec5T/ZmfT0bNdM9x8h/In8afl3uTPdtGU8Aagc6VP
	vSoYiyfqyWaFz6e3wUNhH3sq2sZ33hLKeiL3kXoek35rVbE8VGM6rWQIdfzyUJsSbVG5cBALLet
	B7A==
X-Received: from ejcxh7.prod.google.com ([2002:a17:907:d707:b0:c51:2661:f999])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:7917:b0:c52:4ce6:5e58
 with SMTP id a640c23a62f3a-c55d120a3f6mr276005566b.38.1797015899902; Fri, 11
 Dec 2026 11:04:59 -0800 (PST)
Date: Fri, 11 Dec 2026 20:04:53 +0100
In-Reply-To: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-fix-unpoison-vmalloc-v1-0-ed7a0adbd1cd@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-fix-unpoison-vmalloc-v1-1-ed7a0adbd1cd@google.com>
Subject: [PATCH 1/5] kasan: make kasan_vmalloc_enabled() public
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Uladzislau Rezki <urezki@gmail.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 6crkmg841dens55u5niwoi96hgr6k6bb
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 596801C000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797015901-841706
X-HE-Meta: U2FsdGVkX19VcrmjtBukS4IqhzjApsCaOBkv3iSipCbORnaX4A3ZDubqaD5Q0KrgEuk+4dY+Z2HLikQweMgR+hCBb8Qr+pUytPDF2l3srWqLcZ/GlT6H+lF9ERKkWKqcQOcysPTbC2A1gfIeZL8QVmk1wGdg8qDIbNz2trGe6oejx2c40m4RI+4ydcu2vKp36gDeahxCxNeZVTVgaWUx0Yu8/97hf8vW5VzPWpWJ1FSrShwPJyfBCSEXGMZi63pcEcHC9evyzzcB1t1QATi9bQczniW3EtrPl+kV1SLkJe2kRylLtuXvQudM0czLszsuL/ZGdkpPKybkbnDSoN4vr+lsWO/Y9c2w9/31n8Nv/ntH+g8V/QzwaoDCxlfxtrPwYoaz17boQUDsd72hLmFw1KffSRgUctbFwCFDqOEfC/ZIJ/HlqCM8OeIDY5RUhdch8qRZMUZlu/eU5lbvMm3Ddx03lu4kvP0VJO2eQEv+pGCBkbxBUg/RZ7J9YiaoQel2vFrhtoqgkFtJWxAMbI1Lj84DFMA4UsamatgaLqZj/59mUdbwy8c7R2dzHChaGuALk85igw/a24xYQEo7kdS70gaWX/yGUrozaZadqJQSWiuJRwU234SWHx/10WKsLSSAi90HH8V7Nr49my3atAn6DlxWsjekOsVb6f9yldeYGeNakFmD/gG+nSVbq5zHM61tsszWonNW0uLQnSzABM9ceO0NHRFcmNKDw2WqHlIBzJnzMlb6Mnxw6s47r/FV1w6VLiEVE7S4+8L9HSHx/tNOroqu6km0MB/I9baODsu7eChgb6OeWv+6ZvRf25Of5Nk6pabgebsDAgs/z2SmlYzdb/j07jbaTTJTnOHNUGj5OtdgAT/JT07zZxGg3svpEwLBj4YoaBJQboA2oIIDdn1CXCez7+wZlsy69TRJ43SrB3PgSItVxJo2BcG3LbNtqY6QtTq4gUnd8KgYgcQqOOM
 13kEM7ip
 u6ECvvFzuFZzIw9wPKHNoRvNGXuBe2tTOy0YJZUQ+z5V6gwTlq2bJa9X0gpYfKjfcyIVkBBKnX0NQEpI5k1M6Nzx5WCYB7dBP4VctqW+fQfptaUx4TIIsZWrmBorJBo/ng+w09lqT0vGAY0AcJ7/fj6cPuVv5AsQ2a/QVAIMhV/PIgry4tz2o9UJk9JLTGYmMiYfIXsNL0ytyzDm7X2wDfxbMl+uTOSCW6Ge5E/uQMDP08okOmhqeRectz8k8rpwcjYoEmfeOsd8thObkb76PjmZRxNcuwJpmIa8ezYXCYNAqSvdkUexFGn69O8EB7Cs5ekSYQLmnINzvy+iFWKXJHcvascge0TvAA8uLRe1qRoG+eJCtFI4xebje3DH4f7zTjR1FbePizT2/NBzGgGwaYik63ycfipTlWITUYl+SXiKEtAEsvktVl0SjEZ3H9f4dfyuw3mTd7UlO/p1cQ4eXDwUHute41pewU3cs4/aN1bcTe05nyMbZ9UgEohjGi3ImK5QhKZrRIMVNUIwQaaInw7vD70TgKhmgea+RJuFOzA+l7Vn63as+KyuA8k4y9s/bEeKRaPdYH7s2+4A7Jf032+n/yaji3I/9NYtDttWI6s16kp+fWxGkrknU76JcT+hv5BX5jpEmGfnLPkrhXzdvAe80Gdul/mvGBuv8D+YBuXBVgAsc72keHIZvTCpE8TpTtzvWdLMLQ17XMAinp6xbVqur+lKs9j+6LK18CqfiAlVeVfvIR686+7bbzVzB2GhKSu2rmoR4fi9CEFRgtniywkVapCimKmi71iUd/8BIHzB32bun4o+8ie9ChcodIPd5IKgiN4tE7//EG4oo9Og/7xMYbE4m/7KzpcRhMv0bAwg+SAgsI5F/eOZFzVR7tXH1GXQeB4anFkYZr+x9MdEzfVr/tg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move it out of the private mm/kasan/kasan.h to linux/kasan-enabled.h,
enabling upcoming calls from mm/vmalloc.c and public headers.

Note the need to mimic the static key definitions in hw_tags.c; a future
change will also clean that up and unify the different paths.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/kasan-enabled.h | 19 +++++++++++++++++++
 mm/kasan/kasan.h              | 13 -------------
 2 files changed, 19 insertions(+), 13 deletions(-)

diff --git a/include/linux/kasan-enabled.h b/include/linux/kasan-enabled.h
index 9eca967d8526..4f9e76b37bfe 100644
--- a/include/linux/kasan-enabled.h
+++ b/include/linux/kasan-enabled.h
@@ -46,4 +46,23 @@ static inline bool kasan_hw_tags_enabled(void)
 }
 #endif /* CONFIG_KASAN_HW_TAGS */
=20
+#if defined(CONFIG_KASAN_HW_TAGS)
+#if defined(CONFIG_KASAN_VMALLOC)
+DECLARE_STATIC_KEY_TRUE(kasan_flag_vmalloc);
+#else
+DECLARE_STATIC_KEY_FALSE(kasan_flag_vmalloc);
+#endif
+
+static __always_inline bool kasan_vmalloc_enabled(void)
+{
+	/* Static branch is never enabled with CONFIG_KASAN_VMALLOC disabled. */
+	return static_branch_likely(&kasan_flag_vmalloc);
+}
+#else
+static __always_inline bool kasan_vmalloc_enabled(void)
+{
+	return IS_ENABLED(CONFIG_KASAN_VMALLOC);
+}
+#endif
+
 #endif /* LINUX_KASAN_ENABLED_H */
diff --git a/mm/kasan/kasan.h b/mm/kasan/kasan.h
index 43d608899544..c6ebe8d07de8 100644
--- a/mm/kasan/kasan.h
+++ b/mm/kasan/kasan.h
@@ -32,8 +32,6 @@ static inline bool kasan_stack_collection_enabled(void)
=20
 #include "../slab.h"
=20
-DECLARE_STATIC_KEY_TRUE(kasan_flag_vmalloc);
-
 enum kasan_mode {
 	KASAN_MODE_SYNC,
 	KASAN_MODE_ASYNC,
@@ -46,12 +44,6 @@ extern unsigned long kasan_page_alloc_sample;
 extern unsigned int kasan_page_alloc_sample_order;
 DECLARE_PER_CPU(long, kasan_page_alloc_skip);
=20
-static inline bool kasan_vmalloc_enabled(void)
-{
-	/* Static branch is never enabled with CONFIG_KASAN_VMALLOC disabled. */
-	return static_branch_likely(&kasan_flag_vmalloc);
-}
-
 static inline bool kasan_async_fault_possible(void)
 {
 	return kasan_mode =3D=3D KASAN_MODE_ASYNC || kasan_mode =3D=3D KASAN_MODE=
_ASYMM;
@@ -82,11 +74,6 @@ static inline bool kasan_sample_page_alloc(unsigned int =
order)
=20
 #else /* CONFIG_KASAN_HW_TAGS */
=20
-static inline bool kasan_vmalloc_enabled(void)
-{
-	return IS_ENABLED(CONFIG_KASAN_VMALLOC);
-}
-
 static inline bool kasan_async_fault_possible(void)
 {
 	return false;

--=20
2.56.1.987.g2ec0ab4260-goog


