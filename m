Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB34F606A68D
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 19:14:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ooRiv7/Q
Received: by kanga.kvack.org (Postfix)
	id 438BA6B05D5; Fri, 11 Dec 2026 14:14:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C35E6B05D6; Fri, 11 Dec 2026 14:14:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2B2626B05D7; Fri, 11 Dec 2026 14:14:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id DF5496B05D5
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 14:14:46 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 69910140B02
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:14:46 +0000 (UTC)
X-FDA: 85532654172.24.FA78800
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	by imf23.hostedemail.com (Postfix) with ESMTP id 7EA1414000F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 19:14:44 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="ooRiv7/Q";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of 3okscawUKCAs04z3trzzrwp.nzxwty58-xxv6lnv.z2r@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3okscawUKCAs04z3trzzrwp.nzxwty58-xxv6lnv.z2r@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797016484;
	b=6ok2ddVt1gRJGk4IslZXrzmE68FMvggE888bvI2q9o368SW4L/8naO8HbCcsIYZwzJ7Hf8
	aYZdPvoGdpNU6pZfrkDn2MRTQrEewDPQoHSKt0qB/FPgHKQRC9xFdU5MPnScZmHEMX6uOg
	bczcs6fr+qUx1F7AKwdIven6nP3lUkA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797016484;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eTl9VMPWsDlcmxG732IyE8aGznykD0jEXSAbzTTjh3c=;
	b=iJS4qkk7eqrEHlNCW9oyF8liWFvDrNNVbP7NCdBQRP0T/OJoh4jtrHKa+34iAD4XPtPhBT
	jL63Ipesgv2osG26wG9EDicpbJ2ML9ImBZ1/HWUkwNGr79BYDiifcScQfcu0TwwOXWidMI
	kGvCs1RTmmaGuvOJ2KGUYfg3QAKs0QM=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b="ooRiv7/Q";
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf23.hostedemail.com: domain of 3okscawUKCAs04z3trzzrwp.nzxwty58-xxv6lnv.z2r@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3okscawUKCAs04z3trzzrwp.nzxwty58-xxv6lnv.z2r@flex--ptosi.bounces.google.com
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c559ebec1d2so92423266b.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797016483; x=1797621283; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eTl9VMPWsDlcmxG732IyE8aGznykD0jEXSAbzTTjh3c=;
        b=ooRiv7/QN8qNRrrecQ+A2+du2viDeYeytyyTZXDirenaZhldUaEZ+joiFO4fdYceeV
         gVZfEAzY3mef4X9kqrm6JIs2gaXa1TaGoyWKKte+aXYzYnpCI4yyTSiFe6DT2h4aIjtY
         SUSWAIj2eoLV+QC6sK4EHSseIy8u4hgv9tJLYUU8jRoiNE7uu4u6z7mw5NTbrZQtzkTt
         j6qTGg9K6slwg9CdXqMqasgSNOk/rA+tM8BcDLLc0MYLsSKN5heYaxh+XSg1edBS01T/
         hcrzhhpVypmKSMh8iIjmqRFrW9soUhS2wBuZUEpIWkZ+7YWC6NQuKzxVg+PHcWOoCS8N
         xTOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797016483; x=1797621283;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eTl9VMPWsDlcmxG732IyE8aGznykD0jEXSAbzTTjh3c=;
        b=xK+cpaDmP7zwXj6V+VtQCF4VZpjNi0s8W9DVyxQWEnZ2lbRlorloyFEVVj01xKV5V3
         HM2tFSfW7rdKMIiOnJfhGyMLnEpdhztutURvHePT5bBTw3D1v2BwLUv9I+AZu2J2hXc+
         G8QExRI8BAXQON7lZiVmHikCWRI3pxV3Kl7gMgWzaazOvrVKsFG1VZSUsVBY0YWuc7sF
         TW6Cw7SMJGW4msMZW//SD8ITwcAg1bjbNNbrifJNfMjaMOZeLH4rykfkodk0/JqJYVnM
         8rDl3FJUrRDhxfNek+FaCC8bhdvR/K7+8Z0+JmfwkVS7o42J9PRm+A0Qtl49S11BtMgU
         qBKA==
X-Forwarded-Encrypted: i=1; AL+hErGbPxV6YP8sF4uSUl+0z02KMEaV51ZXneehvSMQAxrk7/l4xqKYuvjfN9E1vx+WIMbsNSfeU+NU6w==@kvack.org
X-Gm-Message-State: APuU4Z/sblXZf+jJqZp8wj6g9o7x9bfCxWFn7gHJzuw+7L6z09c5a9W9
	eqeeLgKGVkPqqUyxeidDv5eqtVp4zIhBXjuOH9zBJsNqWA785yDeV2AoSyCX5ku6Niom3vTZ6Xj
	0Ug==
X-Received: from ejbuz25.prod.google.com ([2002:a17:907:1199:b0:c55:7321:d0d4])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:907:d08c:b0:c55:854c:3742
 with SMTP id a640c23a62f3a-c55d114b5d9mr245332466b.22.1797016482831; Fri, 11
 Dec 2026 11:14:42 -0800 (PST)
Date: Fri, 11 Dec 2026 20:14:19 +0100
In-Reply-To: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261211-kasan-poison-pages-v2-0-8f41913b6705@google.com>
X-Mailer: b4 0.14.3
Message-ID: <20261211-kasan-poison-pages-v2-1-8f41913b6705@google.com>
Subject: [PATCH v2 1/4] kasan: rename kasan_[un]poison_pages() as hooks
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
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: jjcd9eaungjsgoc1d16rko78sh4oq3ju
X-Rspamd-Queue-Id: 7EA1414000F
X-HE-Tag: 1797016484-399876
X-HE-Meta: U2FsdGVkX1+oA4CcxrJRQ/HurqbapQRcXZ/Fj9wejxixnpsrpO4JOnOnMQa4RpLQUXBLXFOOWgL0JdnPnQnIyKg1WzvyI5xUwF0yRuGk4p1QAzvaz3AERb5WyfHLhbxlyEhcuTNbyglfcaLzVwzvwUkOFN126fVouWFh9LTA8oN1e1Y6IDkO8yvyrvp3sWK+H/vmCY41eG7yfbLvPo+JNIMBbz8M5ZzJI+b9rDscXqzFhZb23AHRPeYPIphYAaNy1/Y6IWS6OZHPh9hJju9fcXhqWsBP2Cmj2ai4OH76RHR1MZKhYOlk5Jzeg/YD+tU2rweXF1entXPmio4mqWEsk/jPpEHmhB/yiUGY+UID1E/McuPJoIbla1oQkbgjJAlwpADdCg/TIIxTN08tWbb/nqe7W0DjkBKo/fb3tZoillARZA3ZwPVmqyPbi7S03PboTntcCNwebK5KhD2kxpw0wdP5eOOvHTBHKzdAPJbclGwdnqwYtRdza+F0FAQarVc6r9XgBtEpoW2YdY3KI/KUGdZW2AnvHdIpD8N95N2JVqyDMtIa9r8gESwgUPHvvUzzbGZXndfzGELqJm5oiaONZocJr43PB7sKOnRc1frW/cAn/Wj+4fIUKrRipei3bRS10zG48BoBJeWJWBl0yXJ7haq/f781yUCuwkYxFrGWflzWUVMluq6raALd0YrA3YPQOJXX5R2r37poTJW9CzKGGRE5pUj6LOjWc2PZTPvFgs7JxhGe8VpX86sPQGdpfbPowJYdQfq3ua9/na6tCiJH4KsIXVtAFnsmrg/aWM0n0AA+PC5zJb2jm/HgWrM2p7AgEm5wHCr18NVqYqLHbqtc7r44gaerpWNoy4V8Z3pm9edvDggOIJD+JA3f6CFhjM7r/8BYjXTWIi6RsCJV9BU25Sw7x5zk7/0ARcnOAU29Pk/dRfUy9sZVqNgsRcawgv45bSpVQYuJcQZNf6p4jkw
 ndGoN+bQ
 QdQuXu16Tc+qApQeYfRBsG4peDFYgSjtf7h1nda5ls6oogVRPOaebmBfL5AJHsXvtz/uGXFAtOY5WXYeVKcit2NPKaqBU77f+leu14ctc33+19y8585FfE+t4rFGENi13R7Y543cKdypZOOGibJ0OL4boyw7QJuityzNePQgyMXrYdm4R8V8V+9m8lf+kT7OP9nLQz1zzUK3D2QoDXJvwC6jUVk694Ew7jwGHOejkaBgEjdH0HfyTYhlOfOkPrfJy37t/zw3EI+TlWIEXxKASZ8O+Dqcl1RxVt/WK5dLfru8mf2t9q6QoKdO7HDJ37xnPbRWDjbJzCwpQTJGAAcJZAXmWclISNX/n45oMKAdgL17410wX28frLhZCMyHqoKjzY3AG7FMAl+MkMChI79bGG+U3hrsCDxjbCtymHlFgvy3+kSwYiLKcxlW7yopW9qmFcLfMYiYhgUi3dtF+e6o+aaw4+JbjpMV1+wQ8BkKZqyLicJM8pV141RR87kEUsrlO93r/qhHVW72igO0PzMHnA5Vvnwls7pEza4783uE8uquLxxPBlMrgZeEJIgaCz8U91OiznQYI7YYCXUTn7pxuMANnXIR5/EdwLuRO3XXvdaR5uH8AnlXsVn3taJatsuqhF3Z+9xyzn5JBraxEvndEQ4WRnejVQrO3/v9djS4KKRca1Ebw6qH8JouBT+t8qHxukoRdrsRDUFn/fk65ozLmhMiQY3yGz40UWGNIOGKIJKvcL7Siap/5HkNE1EHXGvFJx7NyGIEabUzRBJtcj/yESSFxzVuSetm8tLMlK20TvWCmhGyeuMh0/DczNS4f3KcMLcqlNdjkH+6XbSyAM6/O9JLNo52wH8t5GxybpSqxMUlfk9F2+FjRp2XD3EgbhJLH6llxIj2f6rgbvqn4/tFo1Xi1Yw==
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
index 942fc4dda0b3..68138aa8f0dc 100644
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
index 1a6d6a87a88e..a24db9a51106 100644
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
2.56.1.987.g2ec0ab4260-goog


