Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5C39606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 16:00:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=go03Lkl6
Received: by kanga.kvack.org (Postfix)
	id 02ABD6B0601; Tue,  1 Dec 2026 11:00:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EF66D6B0605; Tue,  1 Dec 2026 11:00:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE5966B0606; Tue,  1 Dec 2026 11:00:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 5A5FB6B0601
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:00:17 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DB58D1A0DA5
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:00:16 +0000 (UTC)
X-FDA: 85495876032.02.5658A4A
Received: from mail-ej1-f69.google.com (mail-ej1-f69.google.com [209.85.218.69])
	by imf18.hostedemail.com (Postfix) with ESMTP id B58CD1C0017
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 16:00:13 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=go03Lkl6;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf18.hostedemail.com: domain of 3C-8OawUKCIQx1w0qowwotm.kwutqv25-uus3iks.wzo@flex--ptosi.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3C-8OawUKCIQx1w0qowwotm.kwutqv25-uus3iks.wzo@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796140814;
	b=eYJYhTZX2s6SoLavJfFMnwy336OkAjqrJ5kIqEzL3oGN210Sp70nMh4KPtP9PvISqgdzNh
	aA5WwSYBuPpTRlY7I5+k+99+12LGlocIT1rIE1BXUAOJcj8kD/2/VTMx2VYWGMayyUQi2+
	DwK5oc2uwFTviLNSpFYWPNNacZsV/E4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796140814;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rW6vxiSx+qNo8BvH/5CXqpUpLHuKbPAX/U5U05Rq3FQ=;
	b=g+bzlMmMrDrKKxttUn9Rcw+pjmvtA1Vh4Yn8iz9/i6NDGJzFf8OvhS/Pq8LA0/XHXIx67O
	8pT0w6jqEpRWohaRMdz2dsAlGWoFmGCe1R1whcQlq8SjW4IHPLXyKPFtQjwExEGLAsXBQ3
	l7M005lOkAMYNQsZxKDhVq3J1Nzo1TA=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=go03Lkl6;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf18.hostedemail.com: domain of 3C-8OawUKCIQx1w0qowwotm.kwutqv25-uus3iks.wzo@flex--ptosi.bounces.google.com designates 209.85.218.69 as permitted sender) smtp.mailfrom=3C-8OawUKCIQx1w0qowwotm.kwutqv25-uus3iks.wzo@flex--ptosi.bounces.google.com
Received: by mail-ej1-f69.google.com with SMTP id a640c23a62f3a-c50c9af44d6so1145368966b.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 08:00:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796140812; x=1796745612; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rW6vxiSx+qNo8BvH/5CXqpUpLHuKbPAX/U5U05Rq3FQ=;
        b=go03Lkl6wSccpEXT4/Lt7tRw/MsnpgR/qhPQIiJMYm6aQdJoarthfMullRRdzB9duC
         r7vI8cZi1sZJgr3j2QMU/QaI6KHHO0pu6P8ZgBgiQPkQOmumJAaYufZsY/wJMFwo+XEd
         Kzq3+rQpc+566FUUKPixRZPdebJQxE+6FXRZmbGTCdlMAOxm0iMS6z4iiNKREJjcT3Gg
         PUcXYil2dYLSFbS7YmFq5g3TkYLhHLAh9xyOO9C/dh3TjlgWqbJu2VSU8mg1Cz5zWK92
         dHV38+V+ib/oMEVA+b9N6P88YUua3MTN5wqelg/DjYm8UhwURxKOlmlW34bllx18/ouO
         9lSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140812; x=1796745612;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rW6vxiSx+qNo8BvH/5CXqpUpLHuKbPAX/U5U05Rq3FQ=;
        b=1JDLd+BRwZL3V9u3kW/3cNZtlmwS0PlRSpTIQcXkNNhJOac+NDYLthgGICiKxhOaF+
         BmmssvlizFxqaiSeXmvHVMbVC5zNL/9kS76JSPnbYmL3jx84hq0EvNhpkzWfUdBunDWf
         jTNwTuVbFKj6JKDoESWXzpyRDSzV4ZzH5N3L3+/eTKhwU4tHNGi10MwG25Gwbj9afTuf
         5onRpAaPQP7Ru0CyCjcAel4Ce5IvwZ0CLpyGrMa2qd4FJ8AlfiN4lHWegBSuPPoMKGwC
         SDhaxIx5dhmCQ2YmjkCChS8r530WFpV6lzSjewT4jVmxIV8/KRFzQSoJtYOAYjecHb4R
         rapA==
X-Forwarded-Encrypted: i=1; AL+hErHG2790biT6yxuYT0i10WVY5QUMNr6IIoKhWPU1XGUKbvg3u98dOPN+vf9ECXWwABQVRaBzQxSd2A==@kvack.org
X-Gm-Message-State: APuU4Z8W1ntherWVAMC6Y8VqJCz3nhrxWlUIjLxW53qN4M9lECXN9HBV
	oXpHDU7FdqJNG9sIIVmvkvikiyEIjqUfqxL6nomUGzpgEBreP8NKAb5qrZiQ9Lb8WcvopIyaQCq
	DQQ==
X-Received: from ejeo4.prod.google.com ([2002:a17:906:8c4:b0:c50:4283:8716])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:7309:b0:c51:f5a3:b77d
 with SMTP id a640c23a62f3a-c51f5a3b7e8mr793597466b.1.1796140811972; Tue, 01
 Dec 2026 08:00:11 -0800 (PST)
Date: Tue, 01 Dec 2026 16:59:36 +0100
In-Reply-To: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261201-kasan-poison-pages-v1-0-6b262a1e4c2f@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261201-kasan-poison-pages-v1-2-6b262a1e4c2f@google.com>
Subject: [PATCH 2/4] kasan: add page-granularity (un)poison helpers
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
X-Stat-Signature: w1n8147a848k9q9gaj33nqgoi1cmpjmi
X-Rspam-User:
X-Rspamd-Queue-Id: B58CD1C0017
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796140813-675673
X-HE-Meta: U2FsdGVkX19G67KbfZNcU++j9tQIxlM/t0YUFs3CjHTWeZjkdQ+KWIfPbaRolpwClu2jAiybQ9Eb2DFXqFC6Vpr9MYI6s3yc46PHFq/6dOY6uLV8s+bxES8GD3DClat51TQX7hvx0hrauTNeyiTsmehBz8WzKyqfW4YZrb9JC2aT+nabCJvSI9SIHUTmEvsU/8snFBfxp6wwJbse1XV7IWFzl50FfwljEgVrATkGWAWTx4bog+yb8zpQMXRvLK8DshiuJARnAQOU5GACLnEk8sP4SWrQb6Qta6coclzvMrSIw3b6XqhWavPAAtiIVMD/Mhi1wFf3UA+RpGVPAD1eevGHVuXSdDWQpaBe6OhFkvgiNAnEcYL6i72yq6s6+C51G3rV+i5kNgPs8+B6UntKPXoa82EarlDzCSXXD/7gWAo65oXPEX20/w2tbhrFwapuBMtK9MfLjFpXmYa18N+gQgg9Qa1Il/H53DFLGzqSNIXpR9i05Wzb1KR4ayqPta+/bvMTCZi0wFFK8+fkZvdDgb+MPSI4o1G+sfvLuFScShCDmnvjNYa3nbVogzGB02aeHfwducNU467haFcHfRsR/DG3p/HO2RsJ+jJIbFIRF2HXTvheC20WTPULL9f1SkLcVmOXF5Wy/JEZ0y2o4qYbRpGE1D2RaRb4UMnwvzsHGou0eQTqreDBN4MTISlkxoseZIeAaMKbZIwauLBWENf5ZyPnh2idvybwlStZjiY5PWnVqs5AMMlGhGH9gDNLUaULvwB0m3lztEP5olJ+OfhDMHyxnnEospxbdSb7sGBBUfyJ88Dv6/bN7O856KgfaD6UngdySucWAgGpXtNOba6QAUkCxXhvlCd1OSOTEuJ139BPMIi3jOVWv+A6FCBIfP61yw3LZIX0ALstwwYLtJy2mp0wTkVQsknwcXjuiYtaM4tZsIhT6nnZGcyNU/DW8a8zx01gxbkwNjsbe8kydxr
 oEfX1lzB
 /sG9b19SRpXTgUeOp2YJkm1I4kJarHUB0J49t1aaaUBmvq4b2Ao5/cTOW0ZEiM8jxyb8YD0qhSVGJ0zMynRVnUmngmOKXkfGeczxtOZpcVg4kMPPuk2xKsA6Ul0zMB99YKn0ewpnTZmWf7lDB1RpnWX09sweTeXuHPV+nd5UhEq/Fb2OVSRB6Q6gZe8Mlv64wVtLoCksInBIhFgSNysaFdmCDCXf5f/iZBNCiEzxaSQscRImoYgNhAU0MtpWo6vEBNVS/KQQm2aBdG5+S5gNQ1rgL0GdXQqlY26w4dFsaPBhVSVBc+eBPGlrf9ZiSsRr26j35ky7gWpseIOCgTRjJMBd5MptZ9svqoSrgVYgM/sWscbqyK5N+dDx8tCQnqKN+EtJPzyM5sS9ltOdkBCkO8b3xcDAB+HaHBDLp7Cbk4VLn9EQ3taCJKn6Vn//wZBMpxDC9hEgQNLYQWotwgZbyLZNauPMzFqTOb6Z2/VmGBF55WvZ8VziGjpfMpBjsPEX/Esdbopi6s9pWV+dS/8PBTaKy48f2vO+EwEebBOaBfFWy9IUtptr7HarBNtjufLAU6gZDbC/CR9XuWNJ8MRaXcLKbDr7Blt3IIVfippOQyTGqfb74GDvrTJDlGiONz4tAFN+FXE2Aw2rm00fTpsVsoZhgXT6IOkCx+LZ03+PuZUfRCjrEJQn/8BF+5W+OJhT6kYPp6pQrM4haog69N83wEjMYUUj0uJBMXL2meBcgr4RM4K08O5GiT2W4ey5NUphX262rDQP/NGH6ZqZ/WCpV4vkSd1yWamCx6i2KNwAhZH2HTav+Jc2CfqgLdpDyiBcCFYTlxGXpOknTQ2CB5AQ0B4gHxMTPgbu87dbnZbqV8bwld38=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Multiple KASAN callers deal with whole-page ranges, which they pass
directly into the byte-granularity kasan_[un]poison() API. However,
certain KASAN implementations such as MTE (HW_TAGS on arm64) already
provide optimized page-granularity routines, for tagged user memory.

Therefore, introduce a KASAN abstraction for such arch APIs, which are
expected to perform better (purpose-built & I-cache resident if user MTE
is active) and lead to more compact KASAN code by replacing the inlined
arch_set_mem_tag_range() and its unnecessary head/tail handling code.

Fall back to the byte-granularity API if this API isn't supported. For
now, that includes arm64 but a future change will switch it over.

Convert whole-page users to the new API, slightly improving readability.

Note that npages=3D=3D0 is short-circuited since there's nothing to do,
permitting arch_set_mem_tag_pages() to directly wrap arch routines that
assume a non-zero page count.

Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/common.c | 19 ++++++++++---------
 mm/kasan/kasan.h  | 56 +++++++++++++++++++++++++++++++++++++++++++++++++++=
++++
 2 files changed, 66 insertions(+), 9 deletions(-)

diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index b9f58320eff1..574146d852b4 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -144,8 +144,8 @@ static void unpoison_page_alloc(struct page *page, unsi=
gned int order,
 	unsigned long i;
=20
 	tag =3D kasan_random_tag();
-	kasan_unpoison(set_tag(page_address(page), tag),
-		       PAGE_SIZE << order, init);
+	kasan_unpoison_pages(set_tag(page_address(page), tag),
+			     1U << order, init);
 	for (i =3D 0; i < (1UL << order); i++)
 		page_kasan_tag_set(page + i, tag);
 }
@@ -166,19 +166,19 @@ bool __kasan_page_alloc(struct page *page, unsigned i=
nt order, bool init)
 void __kasan_page_free(struct page *page, unsigned int order, bool init)
 {
 	if (likely(!PageHighMem(page)))
-		kasan_poison(page_address(page), PAGE_SIZE << order,
-			     KASAN_PAGE_FREE, init);
+		kasan_poison_pages(page_address(page), 1U << order,
+				   KASAN_PAGE_FREE, init);
 }
=20
 void __kasan_poison_slab(struct slab *slab)
 {
 	struct page *page =3D slab_page(slab);
+	unsigned long nr =3D compound_nr(page);
 	unsigned long i;
=20
-	for (i =3D 0; i < compound_nr(page); i++)
+	for (i =3D 0; i < nr; i++)
 		page_kasan_tag_reset(page + i);
-	kasan_poison(page_address(page), page_size(page),
-		     KASAN_SLAB_REDZONE, false);
+	kasan_poison_pages(page_address(page), nr, KASAN_SLAB_REDZONE, false);
 }
=20
 void __kasan_unpoison_new_object(struct kmem_cache *cache, void *object)
@@ -525,7 +525,7 @@ bool __kasan_mempool_poison_pages(struct page *page, un=
signed int order,
 	if (check_page_allocation(ptr, ip))
 		return false;
=20
-	kasan_poison(ptr, PAGE_SIZE << order, KASAN_PAGE_FREE, false);
+	kasan_poison_pages(ptr, 1U << order, KASAN_PAGE_FREE, false);
=20
 	return true;
 }
@@ -552,7 +552,8 @@ bool __kasan_mempool_poison_object(void *ptr, unsigned =
long ip)
 	if (unlikely(PageLargeKmalloc(page))) {
 		if (check_page_allocation(ptr, ip))
 			return false;
-		kasan_poison(ptr, page_size(page), KASAN_PAGE_FREE, false);
+		kasan_poison_pages(ptr, compound_nr(page), KASAN_PAGE_FREE,
+				   false);
 		return true;
 	}
=20
diff --git a/mm/kasan/kasan.h b/mm/kasan/kasan.h
index 43d608899544..ee31fedad722 100644
--- a/mm/kasan/kasan.h
+++ b/mm/kasan/kasan.h
@@ -458,6 +458,11 @@ static inline const void *arch_kasan_set_tag(const voi=
d *addr, u8 tag)
=20
 #ifdef CONFIG_KASAN_HW_TAGS
=20
+#ifndef arch_set_mem_tag_pages
+#define arch_set_mem_tag_pages(addr, npages, tag, init) \
+	arch_set_mem_tag_range((addr), (size_t)(npages) << PAGE_SHIFT, (tag), (in=
it))
+#endif
+
 #define hw_enable_tag_checks_sync()		arch_enable_tag_checks_sync()
 #define hw_enable_tag_checks_async()		arch_enable_tag_checks_async()
 #define hw_enable_tag_checks_asymm()		arch_enable_tag_checks_asymm()
@@ -469,6 +474,8 @@ static inline const void *arch_kasan_set_tag(const void=
 *addr, u8 tag)
 #define hw_get_mem_tag(addr)			arch_get_mem_tag(addr)
 #define hw_set_mem_tag_range(addr, size, tag, init) \
 			arch_set_mem_tag_range((addr), (size), (tag), (init))
+#define hw_set_mem_tag_pages(addr, npages, tag, init) \
+			arch_set_mem_tag_pages((addr), (npages), (tag), (init))
=20
 void kasan_enable_hw_tags(void);
=20
@@ -529,6 +536,30 @@ static inline void kasan_unpoison(const void *addr, si=
ze_t size, bool init)
 	hw_set_mem_tag_range(kasan_reset_tag(addr), size, tag, init);
 }
=20
+static inline void kasan_poison_pages(const void *addr, unsigned long npag=
es,
+				      u8 value, bool init)
+{
+	if (!npages)
+		return;
+	if (WARN_ON((unsigned long)addr & ~PAGE_MASK))
+		return;
+
+	hw_set_mem_tag_pages(kasan_reset_tag(addr), npages, value, init);
+}
+
+static inline void kasan_unpoison_pages(const void *addr, unsigned long np=
ages,
+					bool init)
+{
+	u8 tag =3D get_tag(addr);
+
+	if (!npages)
+		return;
+	if (WARN_ON((unsigned long)addr & ~PAGE_MASK))
+		return;
+
+	hw_set_mem_tag_pages(kasan_reset_tag(addr), npages, tag, init);
+}
+
 static inline bool kasan_byte_accessible(const void *addr)
 {
 	u8 ptr_tag =3D get_tag(addr);
@@ -561,6 +592,31 @@ void kasan_poison(const void *addr, size_t size, u8 va=
lue, bool init);
  */
 void kasan_unpoison(const void *addr, size_t size, bool init);
=20
+/**
+ * kasan_poison_pages - mark the page range as inaccessible
+ * @addr: page range start address, must be aligned to PAGE_SIZE
+ * @npages: page count
+ * @value: value that's written to metadata for the range
+ * @init: whether to initialize the memory range (only for hardware tag-ba=
sed)
+ */
+static inline void kasan_poison_pages(const void *addr, unsigned long npag=
es,
+				      u8 value, bool init)
+{
+	kasan_poison(addr, (size_t)npages << PAGE_SHIFT, value, init);
+}
+
+/**
+ * kasan_unpoison_pages - mark the page range as accessible
+ * @addr: page range start address, must be aligned to PAGE_SIZE
+ * @npages: page count
+ * @init: whether to initialize the memory range (only for hardware tag-ba=
sed)
+ */
+static inline void kasan_unpoison_pages(const void *addr, unsigned long np=
ages,
+					bool init)
+{
+	kasan_unpoison(addr, (size_t)npages << PAGE_SHIFT, init);
+}
+
 bool kasan_byte_accessible(const void *addr);
=20
 #endif /* CONFIG_KASAN_HW_TAGS */

--=20
2.56.1.839.g22a8290db9-goog


