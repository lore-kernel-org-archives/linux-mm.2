Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D396A606A31A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 15:23:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fe3nggSF
Received: by kanga.kvack.org (Postfix)
	id B460E6B05F3; Tue,  1 Dec 2026 10:23:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B1DD16B05F8; Tue,  1 Dec 2026 10:23:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5B476B0600; Tue,  1 Dec 2026 10:23:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 79D7F6B05F3
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:23:21 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1FB6CA8EB2
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:23:21 +0000 (UTC)
X-FDA: 85495783002.22.90C1FBC
Received: from mail-ej1-f70.google.com (mail-ej1-f70.google.com [209.85.218.70])
	by imf06.hostedemail.com (Postfix) with ESMTP id E1B8518000E
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 15:23:16 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Fe3nggSF;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of 3Y-YOawUKCMo5948yw44w1u.s421y3AD-220Bqs0.47w@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3Y-YOawUKCMo5948yw44w1u.s421y3AD-220Bqs0.47w@flex--ptosi.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796138597;
	b=uRlC+2YJC2ABOPL6DBTkpmfZfhopQSqlsy8aJGzNenBNqwnJzVXHDoDLtobd391enqE7Xt
	w6Q8HwHmre5LwD4ZCQTn6pnqejgH4OgVfK+XmVGr0LZ5hTLyptNTnG4LUXwIqhHe5hBnpf
	jnk9ippCgx9wZCkcEa7uCn0Shysl8II=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796138597;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=2yxmTGel6peJtwcM9GNCvgxrlEnRY0QJMPwRdQHUnwM=;
	b=UwNkltRO6PMOIZ6N1CQIVuVvF3UNlbzRpM04lDY3AG743sxWEu9UgXAQrCplqUakYBlUgv
	uh2GvIVcIq+lxuFfqM/3wJEyGoy96fT/ryhyuZPVnKzFnjNsFSrXU5FB+8OdZ0dBUSTACm
	OCmUHM7IxykmWUM6Pyv8shUsNTsNDJg=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=Fe3nggSF;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf06.hostedemail.com: domain of 3Y-YOawUKCMo5948yw44w1u.s421y3AD-220Bqs0.47w@flex--ptosi.bounces.google.com designates 209.85.218.70 as permitted sender) smtp.mailfrom=3Y-YOawUKCMo5948yw44w1u.s421y3AD-220Bqs0.47w@flex--ptosi.bounces.google.com
Received: by mail-ej1-f70.google.com with SMTP id a640c23a62f3a-c5095dd1514so1082604566b.0
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 07:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796138595; x=1796743395; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2yxmTGel6peJtwcM9GNCvgxrlEnRY0QJMPwRdQHUnwM=;
        b=Fe3nggSFomRo3T/F+1TFoBSdyaKwtadfQLxP5tNA2JyRLyZpLr/NQssDxC8dAEWT/C
         nCYhKPC8U+xbVHssh9Tzz23hwR2Ud3FuPuQW3rjQf2xYqEEg0QoD+KAXTs1dAwDGU9Lr
         gdb2IupfcQaOWESmm0PGVByrNo1/LWEdswgaio/2AWmR6DyfPkbPzqDBuK5c9V0fmcnV
         GV6OVXCZt+JTKFG7KcFLFj5KnsodnvSr9KcZkAp2koz6JVcN6hqP8WtneJq/8DsivdBB
         M3zVffPNF3kXZTjGx0CG89eXXoEhCGb6D0PAMaRA/SOPmrwC2GYp5sKlCZzjDAqp7vFU
         OmZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796138595; x=1796743395;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:mime-version:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=2yxmTGel6peJtwcM9GNCvgxrlEnRY0QJMPwRdQHUnwM=;
        b=slsl0SNmo/4zX4Ox/2hjLFlHGeEqVT+kIexZCiDq3L7kKlR8hbdl4YTmqCWz/2K/F1
         l36X2/pg9vl8H/RWasNPYoreHat8+JyJNqmzbgARmmcl0usfFXMPlK1PzQLUIlI489o7
         y5pnMEvLJ62C3OD/qGmqO1b2kdSscv4PvA7ji6CfvmZvlL/X8cIb+s0alnDaMSbHeAso
         bO87JuVITmoHfE5iX2Z0UwyGbkF9FUztePEKHHW21jdED+7Koet9xjB439c/6e7rygmC
         rlwK7c1H05Buo2967V9KsDtEgnsHv4MeL+LX7dNBgcsHVmglBQHZZmcxWcC5q0rIAfhp
         OdAw==
X-Forwarded-Encrypted: i=1; AL+hErFk3ZcSfpIKWrAd5gGjgdh3gPR0zHXWbr5cmq3+BJ8jPubVd2+HYH44VdosOTypq8WCQgASLV1v4A==@kvack.org
X-Gm-Message-State: APuU4Z/wjzPDeQzd4gELHFQl8Lhv7fQY/zRARDuRt/HxI+2m+6mDuIyV
	h2qnLg7CFVxvU6CSwOiQIiXZn+PU05ahwKuQqcl2TPTaISt8aHOjFkxaFbSQzT2keTkMkQ2x512
	hGw==
X-Received: from ejgp6.prod.google.com ([2002:a17:906:1b46:b0:c3a:a8e2:413f])
 (user=ptosi job=prod-delivery.src-stubby-dispatcher) by 2002:a17:906:9c84:b0:c40:80eb:c541
 with SMTP id a640c23a62f3a-c513a4347e4mr3119334166b.2.1796138595072; Tue, 01
 Dec 2026 07:23:15 -0800 (PST)
Date: Tue, 01 Dec 2026 16:22:45 +0100
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAETmDmsC/x2MUQqAIBAFrxL73UIKGXSV6MPqVQuaohCBdPekz
 4GZKZSRBJnGplDCLVnCVUG1Da2nvQ6wbJVJd9oopQfe5WEPH0NwnJCtjw4M2xu1WBiDnWoaE6r 3b6f5fT8VIArwZgAAAA==
X-Change-Id: 20261127-fix-mempool-resample-ea561bae66ef
X-Mailer: b4 0.14.3
Message-ID: <20261201-fix-mempool-resample-v1-1-79bdf0278f68@google.com>
Subject: [PATCH] kasan: fix resampling of mempool page unpoisoning
From: "=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
To: Andrew Morton <akpm@linux-foundation.org>, Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
	Andrey Konovalov <andreyknvl@gmail.com>
Cc: Alexander Potapenko <glider@google.com>, Dmitry Vyukov <dvyukov@google.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Marco Elver <elver@google.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, kasan-dev@googlegroups.com, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
	"=?utf-8?q?Pierre-Cl=C3=A9ment_Tosi?=" <ptosi@google.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: 8rkpyxjr8g4e5tqxbbxpyt8zt4ucjbmn
X-Rspamd-Queue-Id: E1B8518000E
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-26.3 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796138596-106740
X-HE-Meta: U2FsdGVkX1/QzwRD6UKJ69WE2TME9xz0QxQH/VKLlMUTuMzM4WJsjnEyoncDDP3SSfUlsalVui6O9Hwgox/jRMb2sR9hcqqKxLKIlAx7kvg0dNPuvuPjgr+DK45j4h/GG3rBqQJEKSbnDmFbIa1q+a3+Lj7lM46ftxoLI+T54LRyJTUnOa2OpXSyDrLYV2EVTeqgFFd7DHmIekjLWchIj3cruCx11CS4zVULx6UudU/RIdlHmKySnbNuvM3xW7GHcO3uemvm18BLI0aVXtX9yGfF2cr9y07DpmYcycmLiV6LVkvNbuQrM5qFhl3/WCM1fD0vWicEZfbbrdyOhgwfam5g+pn6tnWRc3TEcB468TgjZpk5zyRj74tYI2HN+zJUjLwYhTbOT29WmDuqIOBx8k4+8AHos2/a71BTAN4LKRljLqvAylsu9mUulpJywnHxV+7RI/maV9hTNrh9IzJXkMcsUpYx9Yz1V1gPfDH4iHZhgYMdlO4RTfCtVN8xffAT2Z7pYBtkOqlqsK0JsAYOKLAsCqej/pD0tS5y07AxJUVDq3t1eTTVPXoBCNOWWsR86AAIyEuLyfGf+QvRrT7tUW5t8hGNO9Og72fROcY0bqgUjHw2Q+tu6/dSwxTb3CHR4jfrPU9nKW3lugCqm1oHbncXGd7ZSf0SSJhWZFB06rjN66nOow7c3iBwlgMQ3MTnRJ7cmv1za36Z21LAoUizS/kjeHwn0gejq1K72b9TvwGWcn70ReE/iakhrfmnK08IFjrA/nGg922gqbJPZ83OL4C4OAmnLot+pkdm5NMsej3k1dbInB9OZEy/SIZibnPBs/IVsT/Mbmz/RWtNgxh5fyCrVJpwehwJV39GjO7DjH3blU06+Qkta0A4Pl282TlKRlJXwjlKL6chJe7N5aHqeuwFUKDheuu5/x4jsAEw+jMWqnRHVivm1MVAkkk3B2Qut+KcnHfu7SNn5TIQSCl
 NNBSLPuO
 Yx5b33l6NGQSFaWjip420zNvNTSjIFanyWZgPwUgRZlcNzsu5gbnNGEiRg0V3UjnfeMPANYaMEiSDco1XrFa2xC1kG4OqsgiGO39DIwDq+dR1asOfPNtQ3BHhhEykbNICCBieLhEhrb7iYB+6sPiqrTVJw94P+lwztyVublUgE9In3qu6BGfD6lHezyMePkVlC1WSwwzdE7/nCfdD+Wl28TtytLS5pRYYnqfJwJdsHxEiT0lMFCqqqcoBQZQ4oNsWoWxU6p7zJfeMIVXtOoDXu8ERTiAyWGGhVFIn4UTQm9CYNKeCpE60lOdSw8YJhsjovVEoHSNDDB3Z0T79Y3dXNtvKQqnKYA7wJ7tQfWqmOulrn6BgFFLz2hiCF77bH0la7cvWVk5IDyprdZ4xLhUD/Vw9r4kWr42it5vUAjLu3qEFFzeVwiJAMG/fr/Uy/1Ez6laumeAPBhwDHb826HYIXYztXKPwiROhzLZdZjmQP3P/b/gpMI3PP3h4KAWl+5s1D3ZWZjMkFrxMou8lgolIe9UyT9IkDgZhlgI4Rt2KCeasmLQxnnvUxkTeHjcn0sShLINb8QyjHf4gYdX0055ZN+6kELxtiI5iQ7yWRPOAhXjFfwYu6EU/YdCv7d1iKeIMoDuC9admIxsqcy2IxTuCuScGcxK1RhINjoUw6gxq+9zpurGSXI0bFsKHGNDScuHBadhFzZVSCgOYYRhyiBd7Ns5i67sv4WULPFjKTKcvef+3ZWHllcs8aHoLvooCKJ18NR3Eg2uTVVnW9LFP3uRAjo5WqhYpuSm6GN36vPSmZbk2HxxyXC2yO5fb9XPcFJvtEoKzc2rrym6Ys0tJm8wxROMx2dXP38o2hp1bKVRlbgCwhNIIXYBBpZkGq8csOyCFTq4Q
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With CONFIG_KASAN_HW_TAGS and kasan.page_alloc.sample > 1, alloc_pages()
tags sampled allocations with a random tag while skipped allocations
are marked with KASAN_TAG_KERNEL.

When a page-backed mempool caches an allocation in add_element(),
__kasan_mempool_poison_pages() already skips unsampled pages. However,
a later remove_element() ends up rolling kasan_sample_page_alloc() a
second time, from executing __kasan_unpoison_pages() through
__kasan_mempool_unpoison_pages().

When remove_element() rolls a "no-sample" on an element previously
sampled by alloc_pages(), it skips unpoisoning and the region stays
tagged with KASAN_PAGE_FREE while page_address(page) is tagged with
the random tag. Any subsequent access to the allocation (or returning it
to the mempool) triggers tag mismatches and false-positives such as

    "BUG: KASAN: double-free [...] Pointer tag: [fd], memory tag: [fe]"

during mempool_free(), under

    kasan.mode=3Dsync
    kasan.page_alloc.sample=3D2
    kasan.page_alloc.sample.order=3D2

Note that in this illustration, mempool then drops the element (as it
should for genuine double-frees) which leaks its pages, permanently
shrinking the pool's reserve.

Therefore, skip unsampled allocs in __kasan_mempool_unpoison_pages() and
remove the double-sampling, as likely originally intended.

Fixes: 44383cef54c0 ("kasan: allow sampling page_alloc allocations for HW_T=
AGS")
Fixes: 9f41c59ae316 ("kasan: introduce kasan_mempool_unpoison_pages")
Cc: stable@vger.kernel.org
Signed-off-by: Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>
---
 mm/kasan/common.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/mm/kasan/common.c b/mm/kasan/common.c
index 4187606a88cf..0c198ad895b4 100644
--- a/mm/kasan/common.c
+++ b/mm/kasan/common.c
@@ -137,22 +137,28 @@ asmlinkage void kasan_unpoison_task_stack_below(const=
 void *watermark)
 }
 #endif /* CONFIG_KASAN_STACK */
=20
-bool __kasan_unpoison_pages(struct page *page, unsigned int order, bool in=
it)
+static void unpoison_page_alloc(struct page *page, unsigned int order,
+				bool init)
 {
 	u8 tag;
 	unsigned long i;
=20
+	tag =3D kasan_random_tag();
+	kasan_unpoison(set_tag(page_address(page), tag),
+		       PAGE_SIZE << order, init);
+	for (i =3D 0; i < (1UL << order); i++)
+		page_kasan_tag_set(page + i, tag);
+}
+
+bool __kasan_unpoison_pages(struct page *page, unsigned int order, bool in=
it)
+{
 	if (unlikely(PageHighMem(page)))
 		return false;
=20
 	if (!kasan_sample_page_alloc(order))
 		return false;
=20
-	tag =3D kasan_random_tag();
-	kasan_unpoison(set_tag(page_address(page), tag),
-		       PAGE_SIZE << order, init);
-	for (i =3D 0; i < (1 << order); i++)
-		page_kasan_tag_set(page + i, tag);
+	unpoison_page_alloc(page, order, init);
=20
 	return true;
 }
@@ -527,7 +533,15 @@ bool __kasan_mempool_poison_pages(struct page *page, u=
nsigned int order,
 void __kasan_mempool_unpoison_pages(struct page *page, unsigned int order,
 				    unsigned long ip)
 {
-	__kasan_unpoison_pages(page, order, false);
+	if (unlikely(PageHighMem(page)))
+		return;
+
+	/* Bail out if allocation was excluded due to sampling. */
+	if (!IS_ENABLED(CONFIG_KASAN_GENERIC) &&
+	    page_kasan_tag(page) =3D=3D KASAN_TAG_KERNEL)
+		return;
+
+	unpoison_page_alloc(page, order, false);
 }
=20
 bool __kasan_mempool_poison_object(void *ptr, unsigned long ip)

---
base-commit: 130b10745521b04ea857b9ac33580c9cb421143b
change-id: 20261127-fix-mempool-resample-ea561bae66ef

Best regards,
--=20
Pierre-Cl=C3=A9ment Tosi <ptosi@google.com>


