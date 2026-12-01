Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 485DB606A33F
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:00:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=f0hNT0A0
Received: by kanga.kvack.org (Postfix)
	id B4E296B05FE; Tue,  1 Dec 2026 11:00:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B25DE6B0601; Tue,  1 Dec 2026 11:00:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A141D6B0605; Tue,  1 Dec 2026 11:00:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 604CB6B05FE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:00:16 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E5D391C4A0B
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:00:15 +0000 (UTC)
X-FDA: 85495875990.06.47618CD
Received: from mail-ed1-f70.google.com (mail-ed1-f70.google.com [209.85.208.70])
	by imf22.hostedemail.com (Postfix) with ESMTP id C3FF0C0020
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:00:12 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=f0hNT0A0;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 3Cu8OawUKCIMw0vzpnvvnsl.jvtspu14-ttr2hjr.vyn@flex--ptosi.bounces.google.com designates 209.85.208.70 as permitted sender) smtp.mailfrom=3Cu8OawUKCIMw0vzpnvvnsl.jvtspu14-ttr2hjr.vyn@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796140813;
	b=UmhwwcITr62M3mCGuHI5YQ6jecdtMO7LFuodBKyY8MPXfpXKOoUNQEjpr5dTivAGwI6iyl
	1HHVLT8Ti1Nw105Cr3Itzi3AaDqGLHzmP35PbO76riTdPznrZv/y66Ycy2TYqFWS7Do3p6
	8ktukN1d33S/MQaWsDP46vpQQVxnDQ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796140813;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Yf8heE88s9AXUk9J/sVvtXE6Ws/D27ztst4xhiLhzBA=;
	b=LuNYrsKILIxeuSBYzNgKbGrTgR6ILJJhbl2jpk8qrfqFPY706KqtZwwOFQ1W97CdUdqZ20
	Ei2DOQ8Ykt+abbRuYhvHUlmnyi3yT744uGEZ8nDQ2mUIjKeIhDCBkPwxg/eKiKLS2fL5FG
	ncmej7iYtluEE1RxbsIzfPXtwTrpf60=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=f0hNT0A0;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf22.hostedemail.com: domain of 3Cu8OawUKCIMw0vzpnvvnsl.jvtspu14-ttr2hjr.vyn@flex--ptosi.bounces.google.com designates 209.85.208.70 as permitted sender) smtp.mailfrom=3Cu8OawUKCIMw0vzpnvvnsl.jvtspu14-ttr2hjr.vyn@flex--ptosi.bounces.google.com
Received: by mail-ed1-f70.google.com with SMTP id 4fb4d7f45d1cf-6a5d57a8d51so5653567a12.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:00:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796140811; x=1796745611; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Yf8heE88s9AXUk9J/sVvtXE6Ws/D27ztst4xhiLhzBA=;
        b=f0hNT0A0x5AdMNAQHNW2f5JICZoJgnpXXdhegiuutFFWO/mZoOPBBQA5giblWvcK68
         6rbaDctRyuhFjlEiiQ+CjsLuYUTCgaNZoYcytiJ/ekqxsYx2jBLrP1mIkhnKx33gA8a3
         DEUhkILXPSLm9p04bYpzCyBHfMfh6lDSuCk4YM5e6OuHMqex9Vu/cp1WINR2oCOBCqrP
         K7ufpfFNTRrNZ47e1A03uS+ZivbnZOrAp924TYhw9XQvDn4lIXADEV6PtNSORT5h6tF5
         3lspQ1UeOap377ergydpx34Kyg9YTrC8X2vtpyq2cHRfmolDfOGazyiFze6/go1WSAp4
         6BhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140811; x=1796745611;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yf8heE88s9AXUk9J/sVvtXE6Ws/D27ztst4xhiLhzBA=;
        b=EAwkiGfbUjCX9pyjJkRTQGR3tDhK6bUUK5gXMlquj3ZbhDhJWF4pHy6Q/PK4eUdSJD
         HMC7imKaUQlTBzYXpIOfNlARgFQ+W0iriim6458TBhzKKTbgwAVJd+W89yxIaMItVZ+Z
         H4Twi/MgTxsGDbgPV3hiMcvEfCjTf0FzMHKnzVjpIbBkJ8l+qJleXKOtZpIhMXtbYqMF
         aeDqm8jAurNlkjYts6HFzOM9uB7LY5shUyydUsnW4U0fEkbj9kC+ed90+CtoBK1LYUx/
         AcJXrw+65SWJnftnxuWi53m2xmKmYZh2Ih+jYHDJ+emDSz8AyVvxM/TSszFhzu6VScEr
         DNKA==
X-Forwarded-Encrypted: i=1; AL+hErGb2dMivyyOFn1HV227VIYX+921QJOmPStXzcJ2SSHjlD0y/w5JwE0DOqN6spZSbrrdczYjkRobyA==@kvack.org
X-Gm-Message-State: APuU4Z9ZYGbeWJaeFtD+TY2TVMoV8823Ob6cHrTEPWaWSeuH0lrODJG0
	wXZ3aqL7CPoAZ0eggZEN4IONlHMo9mm3+k0QCaZiryeCeRZUmv46lTsC5prvxlwc8rkI+pvj+Bl
	sfg==
X-Received: from edf28.prod.google.com ([2002:a05:6402:21dc:b0:6ba:7b6b:4d4b])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6402:c4cb:10b0:6b4:bd6d:2eef
 with SMTP id 4fb4d7f45d1cf-6ba37ac7adbmr20212848a12.0.1796140810870; Tue, 01
 Dec 2026 08:00:10 -0800 (PST)
Date: Tue, 01 Dec 2026 16:59:35 +0100
In-Reply-To: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-kasan-poison-pages-v1-1-6b262a1e4c2f@google.com>
Subject: [PATCH 1/4] kasan: rename kasan_[un]poison_pages() as hooks
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: m3uaaggwh1fg8zrj764ojdjtpe6tmk5p
X-Rspamd-Queue-Id: C3FF0C0020
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796140812-219944
X-HE-Meta: U2FsdGVkX1+N+Ujb03Dnq6IiX3Jhul8iZo6bUWmQkc6QtNkXkMqMbgcMaKEwaBiPwKLAu03xkp3OQry+0Hjfx/ofPajlr15Mm+RxuQzBf/Cb8zL6iH8aCa4NqSiNnkN4//U9aSgGPi8vEePacrcH8IECVARHWs2GUWG7RrcEGUaCYxqxmDfltZzak8LN46cQz4d0vGaz+EmKhJTU8e6Hf1NmuVlVZWtAY7Wp+BmFebXIM3JZdeq8xGz+/Ms9G45D8AMS799HworkgyMpA6ZP55KtjtHGxhJKTX2gODoHzHl0olnz4tZI4hfFG3ekmboRcDVWw8Mb81qCNTbk93mqXGD0JR0isv/+dR+GJhApkcmr5hqkKhHfSkdGPyswVvjiDB2aZGr9IaxQ/xgZ/0ByK0Oy6Y4R04IvSQJ7KZI7LdCkRZSB7gerpsN4UvYFLtfJkBmAyuVJmQ7EoCuLysFZ9vsRYoJp/zQjWVG64pBFiNhFTbd9gugIrhQUP+dVAQoI/O3cZ57PnvFC6e/dF9xIV73xj1UpOmIZBnnqTTDAkotQmlDI/m4nuAHYG6PWTIVDFqZ6CEw9OXEH5WJVW3jQXxjI5owKyvi5KYQmBO84sDEZmT4ygzB3wqRGWCImLlCinnD9J6KeTp7Mjh2fYJQr7siXVfzI3TZerPllyH1FdGyVmMHeB7cSnjduDEI3F3C19ZW1JP8/UbdrNgjIqpxSdzMWs+S11WgBXZENQ4xz7K897Sn+x9mzECUCnGojej4QAluI9Wgc1N0nivywmfsFKGUWWSMggI+Vfz2dDbbwUsNfeL5WVQ9+eY6c3vgauRgwEf7yb5a5qFHki/Ak5VqW1M62ec6fKl/1PdaAYEhDaZc0kBphsi6xWXHw5UWrLaAxCmJ9liOUVk4l6c0FZ9pwQXRG6tTIByLCIZ0BuPIOIYXIH0qZl6OLVLRN3Bv4QQxmLNYZSmwxKiPheTRJR/2
 zU6x/4uv
 QmR37oyc97bLd9OmLXEO7R+WuY2cdI8hg71xrJi4hTtYSOOcXm/LnWYusKZ8tEExYeNlOIAkFVkYpUbQNvOJ/m6RdSj+rT2CyyHrpUoODrncfNa/n2Xg90djbqrFkHR+xbkjlCbu7jt8VxTVGJLkqI3kkiS4kKzwqAESatkccM2gFx4qcCq2Z/e24JXYYr6RVAbZwdfMqDrY1QD19+DgF33dcXPVLI9zQbVvfH5zrmc+UV+WUkYYF4+csz0gFP5EmEao1hYp4gCc4HA6msanl1/gOcRzRXGYY9Miy4b7zcg5G/M2LOtZtCxEDeNoeOM40cUfPpHpoBMCXvmrXBCYfNXkiPXWZlRyWfmFBuklN/6a5IZDDwrHZk0IhJ4s4YHf9E3fNXsMWNqx6jIi7g/2ISVUgKRRHh2WNOjwjaiAG12CzPGoeHzom+KRyXyoxa/b3lytBVWLR8LrPmgykG7xwFwe2EQqbXlJC0e07ycTECoRIi8xoTqWC/hAlsvtoLOmG3pjeVjhOCAVVaHgX7v+C4CNfTZVK5Ov1LS+02X8v6KRJOh190f0hAaBLhvNiKc3DuyrUtNQbA0/5uQar6AVoq2mVdv5yIIZ5gmOrdwe4ICFIXXIDHxnf+dPrQmycUA3FHMNBZ7Edd2PSJMAoPimKWLXqk7GvIlaDg8pcIC5EcyuyQhCqYgmfO/yOwibYQfrNaWWpFtEUQp8b0+F26xW+3WSDGbdtv9o7+jpgs1d+X/a+XqQx4ChnOOCmbzoWyXbWnYCnLEhJqvINrhVn0rkLwGTtliwNwe2qs7M3YXZJ7S2JNNywT6H+qoR0fp6xkoOssqVrTtpQUhoRzDBoCEn94Y9ZnHYcbjzlCHEtPUldQNtV0zg1SYwS6f+WlDWUhjvHq4H8poFnO/ucIpIggbHVJMD82g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These functions are page_alloc lifecycle hooks, called exclusively from
__free_pages_prepare() and post_alloc_hook(), and are more than raw
page-poisoning primitives, as their name would suggest by analogy with
kasan_[un]poison().

Therefore, rename them to kasan_page_{alloc,free}(), matching
kasan_slab_{alloc,free}() and page_table_check_{alloc,free}(), which
clarifies their allocator-hook semantics and frees up their previous
names for upcoming page-granularity tagging helpers.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 include/linux/kasan.h | 24 ++++++++++++------------
 mm/kasan/common.c     |  8 ++++----
 mm/page_alloc.c       |  6 +++---
 3 files changed, 19 insertions(+), 19 deletions(-)

diff --git a/include/linux/kasan.h b/include/linux/kasan.h
index c1ac7971601e..d1a7bbb8c217 100644
--- a/include/linux/kasan.h
+++ b/include/linux/kasan.h
@@ -110,20 +110,20 @@ static __always_inline void kasan_unpoison_range(cons=
t void *addr, size_t size)
 		__kasan_unpoison_range(addr, size);
 }
=20
-void __kasan_poison_pages(struct page *page, unsigned int order, bool init=
);
-static __always_inline void kasan_poison_pages(struct page *page,
-						unsigned int order, bool init)
+void __kasan_page_free(struct page *page, unsigned int order, bool init);
+static __always_inline void kasan_page_free(struct page *page,
+					    unsigned int order, bool init)
 {
 	if (kasan_enabled())
-		__kasan_poison_pages(page, order, init);
+		__kasan_page_free(page, order, init);
 }
=20
-bool __kasan_unpoison_pages(struct page *page, unsigned int order, bool in=
it);
-static __always_inline bool kasan_unpoison_pages(struct page *page,
-						 unsigned int order, bool init)
+bool __kasan_page_alloc(struct page *page, unsigned int order, bool init);
+static __always_inline bool kasan_page_alloc(struct page *page,
+					     unsigned int order, bool init)
 {
 	if (kasan_enabled())
-		return __kasan_unpoison_pages(page, order, init);
+		return __kasan_page_alloc(page, order, init);
 	return false;
 }
=20
@@ -410,10 +410,10 @@ static __always_inline bool kasan_check_byte(const vo=
id *addr)
 #else /* CONFIG_KASAN */
=20
 static inline void kasan_unpoison_range(const void *address, size_t size) =
{}
-static inline void kasan_poison_pages(struct page *page, unsigned int orde=
r,
-				      bool init) {}
-static inline bool kasan_unpoison_pages(struct page *page, unsigned int or=
der,
-					bool init)
+static inline void kasan_page_free(struct page *page, unsigned int order,
+				   bool init) {}
+static inline bool kasan_page_alloc(struct page *page, unsigned int order,
+				    bool init)
 {
 	return false;
 }
diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index 0c198ad895b4..b9f58320eff1 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -150,7 +150,7 @@ static void unpoison_page_alloc(struct page *page, unsi=
gned int order,
 		page_kasan_tag_set(page + i, tag);
 }
=20
-bool __kasan_unpoison_pages(struct page *page, unsigned int order, bool in=
it)
+bool __kasan_page_alloc(struct page *page, unsigned int order, bool init)
 {
 	if (unlikely(PageHighMem(page)))
 		return false;
@@ -163,7 +163,7 @@ bool __kasan_unpoison_pages(struct page *page, unsigned=
 int order, bool init)
 	return true;
 }
=20
-void __kasan_poison_pages(struct page *page, unsigned int order, bool init=
)
+void __kasan_page_free(struct page *page, unsigned int order, bool init)
 {
 	if (likely(!PageHighMem(page)))
 		kasan_poison(page_address(page), PAGE_SIZE << order,
@@ -343,7 +343,7 @@ void __kasan_kfree_large(void *ptr, unsigned long ip)
 {
 	check_page_allocation(ptr, ip);
=20
-	/* The object will be poisoned by kasan_poison_pages(). */
+	/* The object will be poisoned by kasan_page_free(). */
 }
=20
 static inline void unpoison_slab_object(struct kmem_cache *cache, void *ob=
ject,
@@ -469,7 +469,7 @@ void * __must_check __kasan_kmalloc_large(const void *p=
tr, size_t size,
 	if (unlikely(ptr =3D=3D NULL))
 		return NULL;
=20
-	/* The object has already been unpoisoned by kasan_unpoison_pages(). */
+	/* The object has already been unpoisoned by kasan_page_alloc(). */
 	poison_kmalloc_large_redzone(ptr, size, flags);
=20
 	/* Keep the tag that was set by alloc_pages(). */
diff --git a/mm/page_alloc.c b/mm/page_alloc.c
index aa1ed599c7c6..24a4d8f10de9 100644
--- a/mm/page_alloc.c
+++ b/mm/page_alloc.c
@@ -1192,7 +1192,7 @@ static int free_tail_page_prepare(struct page *head_p=
age, struct page *page)
  * 2. The allocation was not unpoisoned due to __GFP_SKIP_KASAN, with the
  *    exception of pages unpoisoned by kasan_unpoison_vmalloc.
  * 3. The allocation was excluded from being checked due to sampling,
- *    see the call to kasan_unpoison_pages.
+ *    see the call to kasan_page_alloc.
  *
  * Poisoning pages during deferred memory init will greatly lengthen the
  * process and cause problem in large memory systems as the deferred pages
@@ -1433,7 +1433,7 @@ static __always_inline bool __free_pages_prepare(stru=
ct page *page,
 	 * page becomes unavailable via debug_pagealloc or arch_free_page.
 	 */
 	if (!skip_kasan_poison) {
-		kasan_poison_pages(page, order, init);
+		kasan_page_free(page, order, init);
=20
 		/* Memory is already initialized if KASAN did it internally. */
 		if (kasan_has_integrated_init())
@@ -1853,7 +1853,7 @@ inline void post_alloc_hook(struct page *page, unsign=
ed int order,
 		init =3D tag_clear_highpages(page, 1 << order, /* clear_pages=3D */init)=
;
=20
 	if (!should_skip_kasan_unpoison(gfp_flags) &&
-	    kasan_unpoison_pages(page, order, init)) {
+	    kasan_page_alloc(page, order, init)) {
 		/* Take note that memory was initialized by KASAN. */
 		if (kasan_has_integrated_init())
 			init =3D false;

--=20
2.56.1.839.g22a8290db9-goog


