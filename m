Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 692A1606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:15:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R0N0Qjuf
Received: by kanga.kvack.org (Postfix)
	id 34EF26B05D7; Fri, 11 Dec 2026 14:14:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 326636B05D8; Fri, 11 Dec 2026 14:14:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1C8AA6B05D9; Fri, 11 Dec 2026 14:14:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D599A6B05D7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:14:47 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1BB9F140B11
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:14:47 +0000 (UTC)
X-FDA: 85532654214.24.D9BECAD
Received: from mail-ej1-f71.google.com (mail-ej1-f71.google.com [209.85.218.71])
	by imf09.hostedemail.com (Postfix) with ESMTP id 51D01140003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:14:45 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=R0N0Qjuf;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf09.hostedemail.com: domain of 3o0scawUKCAw1504us00sxq.o0yxuz69-yyw7mow.03s@flex--ptosi.bounces.google.com designates 209.85.218.71 as permitted sender) smtp.mailfrom=3o0scawUKCAw1504us00sxq.o0yxuz69-yyw7mow.03s@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016485;
	b=hwquYIM2gjc3Ge1a6FdM1D8elGCc7PUsBSju91d6B7FdhSjBm6aMMT7H/dv7/I42D2i3c0
	9pSOhF2gaOrdyzdllUO0i+2WmHXHme+44Ie5XGlC/Z5+3Sataueq0v20A/8FINTL3nzwL4
	KrZwho1PKJSa6boZ09GjPskLxDzzz7Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016485;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=276/SPj32kBJxrGewxtSxYDM8IMqfGOBQ39Hed1Btdo=;
	b=4mywLMkKLuY3vYZXiDjH3pfyJ19hveTcFDHPGHWQxrsvnbSnXKoTUAeAE6PhgzcsHjw5KK
	ul6jHt9U6YTVUEinsl+2WiO1aJsDgBbdnjvVXK2oAgTQUvHu0Cia9R8j3A9zTOeCiC8Vkn
	FCDix5Gkn0UQFmtlqd5om/41l3ha9Uw=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=R0N0Qjuf;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf09.hostedemail.com: domain of 3o0scawUKCAw1504us00sxq.o0yxuz69-yyw7mow.03s@flex--ptosi.bounces.google.com designates 209.85.218.71 as permitted sender) smtp.mailfrom=3o0scawUKCAw1504us00sxq.o0yxuz69-yyw7mow.03s@flex--ptosi.bounces.google.com
Received: by mail-ej1-f71.google.com with SMTP id a640c23a62f3a-c55c62103eeso133168966b.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016484; x=1797621284; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=276/SPj32kBJxrGewxtSxYDM8IMqfGOBQ39Hed1Btdo=;
        b=R0N0QjufcH/3O0PQZXq0kQooMktaNHVAJpohUezGXnH4q+P28FtXsQxJ1S0JcgA3U1
         AYVhA1NmkhcpEW4V4QnLDXL1+jdLjbBq7B9870ysMoIMh/xPZF+fgvvmXe65s0aW8HeP
         zvVWaz/+uphbfyE0siOGiIY9gqS5oG/a85ycdeg97JngFrWmOq14wICXinqTwfnNngij
         VVuHkYjNqlciZzDiuMTL3lzYfWu84EpyTJ1yUd2DWAMFoEUxENp7H1JunwQOpei/m+HX
         fgWW0PgXwK2g5+m6COD2utFsBlW8P1J6KVsaWnMx+2s90Wghmt5oymvx5ASOh2RzpvP/
         O76A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016484; x=1797621284;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=276/SPj32kBJxrGewxtSxYDM8IMqfGOBQ39Hed1Btdo=;
        b=hAiTJ0AtLZHeIpwwVV8ZCmdX4tNiH0ZykfyTAXuE7Gg922BSgO89TsO3INKyDxCuz/
         UHBY6USHC24elU9hq1e+dTKB3/TCrviF6A62j0gRTM7wJL5KT7e4WYBqhMlRHyvPayOs
         VhQwsxbMFDiUn7yjzJiEm0tSWdCNHi55NORGpeaToObum8RA1NXWiKY9eNWURWydZ83P
         Aet3TRU7MXXRv5sQC8eg9O20n0jvsC8U/HHDftVym/PVovOn9OYiC7hgJd71HgnhqvmV
         DIqRT3eqObJXr2VNsBJbxiV4L3OAYFXZr+houjy9ZLTm76MbRWWS1cCWNnXS3QOeKP7e
         0zeg==
X-Forwarded-Encrypted: i=1; AL+hErFIY23PyQqDa4m3REuReHS3qyW3urC/5SNWihPu703HWrKOhONJi6zZY/llNzCNfwJbfWJAEJmY5Q==@kvack.org
X-Gm-Message-State: AB4q+uGsMHfYnYL6aM4Aw/XzwMAq4WtQ/q1lQQVPRt6pZEU+tS5Whcpa
	vQKriYUSJ7Iu6YKk16e6RSVMQi6LxvkgUMzNZK+YcaVgwJ2JmbuzGEQkI8RBtTL3BL78sjmBfB7
	z6Q==
X-Received: from ejcwt6.prod.google.com ([2002:a17:907:b806:b0:c2e:2d7a:5fbe])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:3ea0:b0:c55:8df1:402d
 with SMTP id a640c23a62f3a-c55d11998b8mr257309766b.35.1797016483796; Fri, 11
 Dec 2026 11:14:43 -0800 (PST)
Date: Fri, 11 Dec 2026 20:14:20 +0100
In-Reply-To: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-poison-pages-v2-2-8f41913b6705@google.com>
Subject: [PATCH v2 2/4] kasan: add page-granularity (un)poison helpers
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Vlastimil Babka <vbabka@kernel.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Zi Yan <ziy@nvidia.com>, 
	Harry Yoo <harry@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Dev Jain <dev.jain@arm.com>, 
	Jeff Xu <jeffxu@chromium.org>, Ryan Roberts <ryan.roberts@arm.com>, kasan-dev@googlegroups.com, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 51D01140003
X-Stat-Signature: ijpa4b7kr419hug5ofg43joatnn11u9e
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797016485-375291
X-HE-Meta: U2FsdGVkX1+9NPKnbM0f+pI2HdszMXs0LEcAs9h+SjPZRoKxDoUWoMBH9ybuk1pJfehADtM+zaCVDB0Hr2uLFVdB0qkFonNRgGS3bvYFpXN/1HxbLk/S8ueXR6vs883si+RV/MOqyOObg/YPi6i8HK0bhDt3irbNveLWPVrbEAMxZaiSS8Vg9U6KbpqZSmdOUg/lT9PMLF7Q7f4X4UkGoYYjSiVeehk0blweubcfacwRjmEyB5askN2P2JklCBdvAa+72uWb2CYuwoYtLWD5GhQ4on1waZOMT5rWP49VkJkAs2OYJO2qwhBikk5MJb7izxMBuEEs9fx5ZsIpz6gawV4girNC+fmBPXFZZU707mXVBJAFRHS9x94P3YgPbuZ4HrvfzeJ+3Z1EplPKmN5dcFJaYgh62l/8dv5OQs7hLiuQjDvJhaRuXiDw/gxM/ehm8er7E5g9jU0H/69AWopb+cZh5cgb7yKeoz3ks2wGpqqKTkZmYTsFAHaWMqfNht6JnrJFNE4PUpjU6SK/IbQ2MyrdQZE3VpPoGSV/0AgbyHaioKyxjQ5wUBGECZ5wbIzMKvsub+enUp9/pSAajUzqF30xldSQCZs4HnQ5BdOPZjAndbKP7brXsg8SO0RpKmgvAnFXJK7wJV4b36ZeIhEqj1tZS3c8T+1NSb65yLASP2eC4nPeDDUOZwJrqrZNjfFqGc6xEAss/ASIGFf3I7JCLLdwr4YMYR19336kevKP4bYZpbxPrV5dJ98pS0mjcR23PEXzxl+YiFO0E0zkexit9nHmBkloG8hxm8ynRZd48Lo4hUPk8zEM3Vxn7uwcG5Bnqp4DtTz7gikiuU4eNlEBCz+MXJnWr8Wn1ay0B6/X8U0R7GQFNCuIi5mfLZl0i+orOViB3vz76yS6qznkFTGGXFINT3x1YAasMvy2NOKjRc54lX+MxyS6MacsFG3pvRTM4bnBnO/GQW5pQRlkEY9
 1oR2IJgu
 nm4PfGJDMId8WJPVRpv776YQntXmzJYmcmvRUU40lX5y2VyH4LLd9/TsvYNkUYymOVskfV0lgqqVrfRXVWhNXgqWMY3BXTPVnIxYIPzR7k1nd0PEzayTRrJ0/Ca6ilGVr6zGnnJ5ORCBoaDy+BBh8TpqJSq54D4Ra/1MHnV5X4yepiuJKo9ZOZnaq6VJ0ynlm5S0Q0Pcc9pA4yQhmVmaFfCJmkeNRbSHDn8cz3Wx3Y9z29riu5t9DA7IHzsBWObul6W5lo2j8PG8kxeCvog58Ry2mlkcDWSa4UWigCJzr6u3mu35WUanIeAHnCC0Z0VH2H5VHrxq/Ykn3i/qM6EYCfv2y/E1tjScTPx3F9QHGm0w3Ta+BoTMRGee27uEJdSDUYsdZki+ZiXcGRKd8mGZdi84X9lO8tGDjJ/9yDLQVOfkMpv8KyBzYTXFdZ5chOZr9YFRSvj1q+Xxg01y+K1tuoXCY/RmOBHy/a68fy2DJLl1WuVEu6+mBKahvITcFbeoYiNFv72+tGer6aJ4KTVwEmw2rNmxP0LvLVUdum18oY0DeUYBK39jz1t+Dm4DqhKTkk5v7SSTeZlksmfwMEQWAOdi4PbEtmeXIAdan0Az1UMUGYCNzbutFxjlAJHquBXh9KN/JyUPEy6Y0u8efnBCPCDwA48soB5QS3VkCl1XSrhHkyzP1nevqS3JY0gBj6fGOx9HGuEdUiAqSmtXPM1rAzNtySWBKvZwPB48xus2yWRwVB3Gj6mdvFVH3jpz2ztszI0Mk+HBKKqWRK4U6y03ra8+xgfSlGPLKFNM1yDrI0XwMwQmHHKpcBghdtqRY31bHeacM6NUed9PfyuG4GBOHxZsMp0xjml52K/rD58DyIJezWnI=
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
index a24db9a51106..c0a16596e350 100644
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
index c6ebe8d07de8..157bf3f0e0ae 100644
--- a/mm/kasan/kasan.h
+++ b/mm/kasan/kasan.h
@@ -445,6 +445,11 @@ static inline const void *arch_kasan_set_tag(const voi=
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
@@ -456,6 +461,8 @@ static inline const void *arch_kasan_set_tag(const void=
 *addr, u8 tag)
 #define hw_get_mem_tag(addr)			arch_get_mem_tag(addr)
 #define hw_set_mem_tag_range(addr, size, tag, init) \
 			arch_set_mem_tag_range((addr), (size), (tag), (init))
+#define hw_set_mem_tag_pages(addr, npages, tag, init) \
+			arch_set_mem_tag_pages((addr), (npages), (tag), (init))
=20
 void kasan_enable_hw_tags(void);
=20
@@ -516,6 +523,30 @@ static inline void kasan_unpoison(const void *addr, si=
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
@@ -548,6 +579,31 @@ void kasan_poison(const void *addr, size_t size, u8 va=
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
2.56.1.987.g2ec0ab4260-goog


