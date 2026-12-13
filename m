Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 63FD0606A329
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 23:02:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K3ec3J81
Received: by kanga.kvack.org (Postfix)
	id D659D6B05B3; Sun, 13 Dec 2026 18:02:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CEF9E6B05B5; Sun, 13 Dec 2026 18:02:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BDED06B05B6; Sun, 13 Dec 2026 18:02:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4618E6B05B3
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 18:02:02 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id BEEAB1C42F9
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:02:01 +0000 (UTC)
X-FDA: 85540484442.09.6CF8181
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 9A7422000E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:01:59 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K3ec3J81;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of devnull+rx.enzoventuri.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+rx.enzoventuri.com@kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797202919;
	b=FlDtA3BHzthswrb8TFOAi5lqXNvAdRajA8X2OcSwOGY2WExsQkAu9yNpXpKqJ8ixI2wiv5
	y5JU7Xhg5O/o7FoGckuu7KvmBKi5gDBFtsE1ekif0D7+0g5R6nETwWIBhE1Vk2vpifz4uQ
	pYs8svuLBXMaKGYA1a02fn9rPEH88KM=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797202919;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=lLSQsUVfrqWuDbRHHqBAv1zbyWYxvFSDL4IxZ3xEXeY=;
	b=UNT/t/2q8ZpRUJ55kNJnzw12XvPN+OMe+NOU1krtaQJ2o/srJU0gN/c0xexYWF+yk4a+XQ
	LJOolKcCMlY2fQ7EiRw8gHH5YnkI2OatvhlvUcSZ28D13jZzZYgjUVeGKxExwQTvdy/eC+
	9kr+Yy2UnLMTIr4P/g1gA8fv+fG+New=
ARC-Authentication-Results: i=2;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=K3ec3J81;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of devnull+rx.enzoventuri.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+rx.enzoventuri.com@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D27BC44D71;
	Sun, 13 Dec 2026 23:01:58 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797202918;
	b=Jiv98AaKEgQYrxSEKK1mq3uNTAhhQ6AjG8YCCxys5JdXnpQ2d3GWOEFx/vroV5DWzbIE
	 3y9blhq76+Ayuxp43pWXK7ldxXMc8A7qxCVIb4VISdDJI3mTJhtZEA8WW41jrK1BlM4g5
	 GmizdAvexv/eHbqaXXWJUq5RNuORhx5PHQm4IWs5DoeEdBQbDeEZLg2cfQus0O8w6h9jz
	 kHQL/A89AZeaOI9FCNkyBNiYBnU6nZyM3Bbgdmtq7/zCfNsc9703JArc2LEvHAOgYcuIV
	 RMEn+GY49p1S2QdXLsT5QBG3yZzVDymW7NIc2LNg8OEjnV2O6YHXg9+ts4uTuNSQcIQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797202918;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lLSQsUVfrqWuDbRHHqBAv1zbyWYxvFSDL4IxZ3xEXeY=;
	b=TQBSHc1J8zDAjB43jk1veKJYqqOn+PJKxIrI6vKWJ18UPXDQ5aPjotpKaNxxdOHzTwDM
	 AycDfmtholg1jaHlwBD7N0pFTtkTNVq+KNkO5Yxa4BUVhnmpgPx/gVzrLsz4SZhDg4QC2
	 8KjAUBPcE5BvLHGKArb3mvrlYbZR6d85AJIKrl4EZOtM/d0QB27PkD8GpjpN29nwcYYcL
	 RJ6I0X9qEczmyGQc0Ky/owpOCNK3YFyf6PFhEQSNN5OHtzz7dpBO55snWYxsKxrwvg7E+
	 tATOFHd4jE2dvO4r2NGlEaxSjRN7itd2mcOK+W1e1ow5BNfaDkyI9Zn0v877KI3YPrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1CC2F1F00936;
	Sun, 13 Dec 2026 23:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797202918;
	bh=lLSQsUVfrqWuDbRHHqBAv1zbyWYxvFSDL4IxZ3xEXeY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=K3ec3J81PM1ZogAIbX5zq4XcBhW6VJ/uQIwgfQIjY+jCYIHuhsuWJ1ZPsk0BEJPCN
	 kyEP39KzUUFuSKS164QvKWZlReN6qTemLgPVcMRd7xQjXsXv8XlJ0gg2tfF1xpfeyR
	 M2yZVnSTeaFZjCN/0SPYv4NhTwTY8EN3HfpYSPBSwcI6OOZ5+asgje08f4vMLYpcYO
	 JMLEMRFJqkaPNh0ZGfOq4BYlIqRNuFMcfRNh9gOHQvzsaGdFt/ZtRZLqwyrIUGQUMC
	 aWtwU5wPvkQG66AEI+5NqnbMFQCtzZNz+SiyWHsngHxR70MMvkaFvBCDL9Txe2OO/R
	 zrQuVSRVXjuoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9CC5F53767;
	Sun, 13 Dec 2026 23:01:55 +0000 (UTC)
From: Enzo Venturi via B4 Relay <devnull+rx.enzoventuri.com@kernel.org>
Date: Sun, 13 Dec 2026 17:59:48 -0500
Subject: [PATCH 1/4] kasan: support shared vmalloc shadow pages
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261213-kasan-sparse-shadow-v1-1-9d0de5194925@enzoventuri.com>
References: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
In-Reply-To: <20261213-kasan-sparse-shadow-v1-0-9d0de5194925@enzoventuri.com>
To: Andrey Ryabinin <ryabinin.a.a@gmail.com>, 
 Alexander Potapenko <glider@google.com>, 
 Andrey Konovalov <andreyknvl@gmail.com>, Dmitry Vyukov <dvyukov@google.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jonathan Corbet <corbet@lwn.net>, 
 Randy Dunlap <rdunlap@infradead.org>, Uladzislau Rezki <urezki@gmail.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, Shuah Khan <shuah@kernel.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 bpf@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Enzo Venturi <rx@enzoventuri.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=13182;
 i=rx@enzoventuri.com; h=from:subject:message-id;
 bh=zwaBxE3z+Ymr/7c09JJj+5VEtGdcpiimM+Klaprcy5Y=;
 b=owGbwMvMwCUWa2A3rdeuehnjabUkhmx55SlNd52Mam7uvZr/5GZNdcv/35P9UyS+L2g5orD61
 LTt9s6BHRNZGMS4GCzFFFk+f1/kNvtP/qTelkdKMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 IZChY8TAxSkAU626leGfQnL2L/1drnvYZ85zduDs6H/5yzPsiaTeN5UD904mPUkVZ2S4otQ88ff
 d38vE6sPeCAVNZhMOPPb70a8u26VBG+TaFwfzAwA=
X-Developer-Key: i=rx@enzoventuri.com; a=openpgp;
 fpr=6610CDB0C745DECA18C5BECAD65DC95183336518
X-Endpoint-Received: by B4 Relay for rx@enzoventuri.com/default with
 auth_id=1866
X-Original-From: Enzo Venturi <rx@enzoventuri.com>
Reply-To: rx@enzoventuri.com
Content-Transfer-Encoding: 7bit
X-Stat-Signature: mpxyxzz7f5y9aaxtn1yp4acpzxq8naf8
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 9A7422000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1797202919-112885
X-HE-Meta: U2FsdGVkX1+AWjiW2j5zR5qSE0McsM1828tVs2b9T95HTCaGIjDaccdDk8j3Ze6hXV6bokJQ2MyAVXwIkYv/3JQjSFTuMf5rKyLWVEdnAlfKLem+rlncf/zWEXMESsvj+nF55XmvMuDfxhLbN2RgAdnNx5bSXgS0LzMqZx1FCl4V26XvEWPh+dXAGw18C5j9Vzg1zlXv5CS3nOOTRHVXDp5YIz8ntd0fmAS5KuLkn/1U7bDraJuILLKi4paHJ/qk6JrTksN+KtvALQwlkI62lqHfjC0pZ7o92ObCc9k0JmsZgeryf3OJpNjhN99GI7tgkmtFmRK77Wbet3+K6S0UqTArlW7EteFr+yqZxUZ9A4+cmqwsUC605sVGWaSvODjvrHx0Pa4mSU/6hQs2g33OdP/TBOPtUsA6fH2WNfn4HQ6elYMjhpibQWM/O6TQs/3mpDC+xpKyvsVUzDO7oAseKXwG4P2OvUZMqkziiUkNQH1it1Owulm1R0J6AkJfPxwGZdg8k9js89Wm9NtPJCkqQa936c3hf16tOlLv6uqGDxaVVIgtJJcakKCXJNPtEDmXYTTniDsyFGY7t0fQdujbtDAx/Uum6XngBHzWYMD8NpMV1AXUvUHWWcy/UVeHRqDualWu6zIsTZLUEeO2aIdIhoPBgUwAE81Q/fbBjFZNB529FmgnRwaMD71Ltk3mn8knWCDbCpgyHn7r2spCnbyFlET4ioCEmLw6xPzxgco7pnOTw8fZJEFsCdGZKXUWf5lo4YrTv6Ugb8gRAa8IlS9xYvFkqM/JELRbqWYW42Q/6RGSH4jvHcbnr0hklqcGCrXNSVDqBGqScMNthDinQuP3OGZn/2CJPYNrKhsvJDBVbpNMVnjLmI/hIj90yS0DAurDpWcJVTUzR6QEtOUsVo349Gr4QHK4XirJazvZP6k3iY/W8CUgtIB4VY1ypYqnB0YtCr6ijpm5kE3HoBka4Dv
 GdnL8WJq
 uS+2KvT9NatxbtFKGeOgXNTnZaLf91dtlGVzrlwUDo1bho5SpgEJO/bl1Otm4NAEcEQ/P8NwFjEs0dr8mOUK1vV3fpHy6o1Aqhg9f6JFBimIEs+9zlkaL8nECGcr8DXB6Z4yrh6OiF/Wl/LAxGL2b63qRL+L5YOeG89UUzhf0W+s0ZT9qIPtXjw4BK3fW6ZX+vacGsXy3LECjBhG/79E2FHyg8EkY5vVFMkHGKn3mvZn0rqv9uN92K23dacGM1z+CsTb5BH4Qz0Ehq/trmsvoNJvJTbTuJuALJ2o1VFHGZ/av38wn41tZdxWlvPXua/ez7sonIHVcwWhRwS4c6MJh8cQPOV64aSFUxsvYdICBnpoL5moGx9xdi1LJ56LefsaE+rdCl07vK6MyvygVQjF+xdvnADiQhRv6FgfNylD3G2pZxGESZoiN5h/kpEpX44pGr8+A9wzKImuYU54zrc1GOR25jLOpzLzaK7tU5LPWijxyZUc1Gey1CrmPiwELSAMz+cFh9GTAl57rQSXHKiw/BhMJ7go4q5ud/XeP4H4pD3ENLpq15O5mI46hriLVgrLRIScR3MXxbYcX8CTfuCXCCBGlH6nGbrJVvGvDvsP7A9P+gzgzhI/zS/eBa7RD1mq0TwmK5q6OwLRHzHL1TLJMG5+pchGgxWTfyENTsjiS0M/UM0CCQAq1d/SDFro+nXlWw6cU6jjVZVbvlhbKdpx++SLWs3BShwNdSSVPCu+YV8XqydDXT5MtKrcvn0QCjrOno4TLtYE4ZulTtgtT5ce/FGB1lG6b+M+SfxIevtffV/AaHDw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Enzo Venturi <rx@enzoventuri.com>

Under Generic KASAN with CONFIG_KASAN_VMALLOC, kasan_populate_vmalloc()
allocates one physical shadow page for every 8 data pages across the
entire reserved virtual range. When a sparse reservation's interior
shadow contents remain uniform across its lifecycle (poisoned on
allocation, unpoisoned on activation, poisoned on removal, and cleared
on lazy purge), those shadow pages hold identical bytes.

Add Generic KASAN helpers to back the shadow-page-aligned interior
[ALIGN(addr, KASAN_MEMORY_PER_SHADOW_PAGE),
ALIGN_DOWN(addr + requested_size, KASAN_MEMORY_PER_SHADOW_PAGE)) with a
single reservation-private, reference-counted order-0 page mapped
read-only across all interior shadow PTEs. Unaligned boundaries,
partial-granule tail redzones, and guard pages keep ordinary writable
shadow and neighbor sharing.

Each installed interior PTE acquires a mapping reference via
try_get_page(), while the reservation retains one owner reference.
Before installing read-only aliases, any stale writable shadow pages
left by earlier unpurged boundaries inside the exclusively owned
interior are cleared and TLB-flushed before being freed. Activation and
removal resolve the backing page via __vmalloc_to_page() and update it
in place through the direct map without replacing shadow PTEs;
__kasan_poison_vmalloc_shared() returns the page so vmalloc can release
the owner reference after the batched shadow TLB flush completes.

Reservations with empty interiors, aliasing data caches
(cpu_dcache_is_aliasing()), or interior alias counts approaching
FOLIO_REF_COUNT_LIMIT fall back to ordinary writable shadow.

Signed-off-by: Enzo Venturi <rx@enzoventuri.com>
---
 include/linux/kasan.h |  66 +++++++++++++
 mm/kasan/shadow.c     | 262 +++++++++++++++++++++++++++++++++++++++++++++++++-
 2 files changed, 325 insertions(+), 3 deletions(-)

diff --git a/include/linux/kasan.h b/include/linux/kasan.h
index c1ac79716..25aa8986a 100644
--- a/include/linux/kasan.h
+++ b/include/linux/kasan.h
@@ -693,6 +693,72 @@ static inline void kasan_vrealloc(const void *start, unsigned long old_size,
 
 #endif /* CONFIG_KASAN_VMALLOC */
 
+#if defined(CONFIG_KASAN_VMALLOC) && defined(CONFIG_KASAN_GENERIC) && \
+	!defined(CONFIG_UML)
+
+int __kasan_populate_vmalloc_shared(unsigned long addr, unsigned long size,
+				    unsigned long requested_size,
+				    gfp_t gfp_mask, bool *shared);
+void __kasan_unpoison_vmalloc_shared(const void *start,
+				     unsigned long requested_size);
+struct page *__kasan_poison_vmalloc_shared(const void *start,
+					   unsigned long size,
+					   unsigned long requested_size);
+
+static inline int kasan_populate_vmalloc_shared(unsigned long addr,
+						unsigned long size,
+						unsigned long requested_size,
+						gfp_t gfp_mask, bool *shared)
+{
+	*shared = false;
+	if (kasan_enabled())
+		return __kasan_populate_vmalloc_shared(addr, size,
+						       requested_size,
+						       gfp_mask, shared);
+	return 0;
+}
+
+static inline void kasan_unpoison_vmalloc_shared(const void *start,
+						 unsigned long requested_size)
+{
+	if (kasan_enabled())
+		__kasan_unpoison_vmalloc_shared(start, requested_size);
+}
+
+static inline struct page *
+kasan_poison_vmalloc_shared(const void *start, unsigned long size,
+			    unsigned long requested_size)
+{
+	if (kasan_enabled())
+		return __kasan_poison_vmalloc_shared(start, size,
+						     requested_size);
+	return NULL;
+}
+
+#else /* CONFIG_KASAN_VMALLOC && CONFIG_KASAN_GENERIC && !CONFIG_UML */
+
+static inline int kasan_populate_vmalloc_shared(unsigned long addr,
+						unsigned long size,
+						unsigned long requested_size,
+						gfp_t gfp_mask, bool *shared)
+{
+	*shared = false;
+	return kasan_populate_vmalloc(addr, size, gfp_mask);
+}
+
+static inline void kasan_unpoison_vmalloc_shared(const void *start,
+						 unsigned long requested_size)
+{ }
+
+static inline struct page *
+kasan_poison_vmalloc_shared(const void *start, unsigned long size,
+			    unsigned long requested_size)
+{
+	return NULL;
+}
+
+#endif /* CONFIG_KASAN_VMALLOC && CONFIG_KASAN_GENERIC && !CONFIG_UML */
+
 #if (defined(CONFIG_KASAN_GENERIC) || defined(CONFIG_KASAN_SW_TAGS)) && \
 		!defined(CONFIG_KASAN_VMALLOC)
 
diff --git a/mm/kasan/shadow.c b/mm/kasan/shadow.c
index d286e0a04..d2781e540 100644
--- a/mm/kasan/shadow.c
+++ b/mm/kasan/shadow.c
@@ -10,6 +10,7 @@
  *        Andrey Konovalov <andreyknvl@gmail.com>
  */
 
+#include <linux/cacheinfo.h>
 #include <linux/init.h>
 #include <linux/kasan.h>
 #include <linux/kernel.h>
@@ -25,6 +26,7 @@
 #include <asm/tlbflush.h>
 
 #include "kasan.h"
+#include "../vmalloc.h"
 
 bool __kasan_check_read(const volatile void *p, unsigned int size)
 {
@@ -465,8 +467,13 @@ int __kasan_populate_vmalloc(unsigned long addr, unsigned long size, gfp_t gfp_m
 	return 0;
 }
 
+struct vmalloc_reap_data {
+	struct list_head pages;
+	bool cleared;
+};
+
 static int kasan_depopulate_vmalloc_pte(pte_t *ptep, unsigned long addr,
-					void *unused)
+					void *data)
 {
 	pte_t pte;
 	int none;
@@ -480,14 +487,198 @@ static int kasan_depopulate_vmalloc_pte(pte_t *ptep, unsigned long addr,
 		pte_clear(&init_mm, addr, ptep);
 	spin_unlock(&init_mm.page_table_lock);
 
-	if (likely(!none))
-		__free_page(pfn_to_page(pte_pfn(pte)));
+	if (likely(!none)) {
+		struct page *page = pfn_to_page(pte_pfn(pte));
+
+		if (IS_ENABLED(CONFIG_KASAN_GENERIC) &&
+		    !IS_ENABLED(CONFIG_UML) && data) {
+			struct vmalloc_reap_data *reap = data;
+
+			reap->cleared = true;
+			list_add(&page->lru, &reap->pages);
+		} else {
+			__free_page(page);
+		}
+	}
 
 	lazy_mmu_mode_resume();
 
 	return 0;
 }
 
+#if defined(CONFIG_KASAN_GENERIC) && !defined(CONFIG_UML)
+struct vmalloc_shared_data {
+	struct page *page;
+	pte_t pte;
+	unsigned long mapped_end;
+};
+
+static bool kasan_vmalloc_shared_interior(unsigned long addr,
+					  unsigned long size,
+					  unsigned long requested_size,
+					  unsigned long *shared_start,
+					  unsigned long *shared_end)
+{
+	unsigned long end, req_end, start;
+
+	if (!requested_size || requested_size > size)
+		return false;
+
+	if (check_add_overflow(addr, size, &end))
+		return false;
+
+	req_end = addr + requested_size;
+	start = ALIGN(addr, KASAN_MEMORY_PER_SHADOW_PAGE);
+	if (start < addr)
+		return false;
+
+	*shared_start = start;
+	*shared_end = ALIGN_DOWN(req_end, KASAN_MEMORY_PER_SHADOW_PAGE);
+
+	return *shared_start < *shared_end;
+}
+
+static void kasan_reap_stale_vmalloc_shadow(unsigned long shadow_start,
+					    unsigned long shadow_end)
+{
+	struct vmalloc_reap_data reap = {
+		.pages = LIST_HEAD_INIT(reap.pages),
+	};
+	struct page *page, *next;
+
+	apply_to_existing_page_range(&init_mm, shadow_start,
+				     shadow_end - shadow_start,
+				     kasan_depopulate_vmalloc_pte, &reap);
+	if (!reap.cleared)
+		return;
+
+	flush_tlb_kernel_range(shadow_start, shadow_end);
+	list_for_each_entry_safe(page, next, &reap.pages, lru) {
+		list_del(&page->lru);
+		__free_page(page);
+	}
+}
+
+static int kasan_populate_vmalloc_shared_pte(pte_t *ptep, unsigned long addr,
+					     void *_data)
+{
+	struct vmalloc_shared_data *data = _data;
+	bool installed = false;
+	int ret = 0;
+
+	lazy_mmu_mode_pause();
+
+	if (WARN_ON_ONCE(!try_get_page(data->page))) {
+		lazy_mmu_mode_resume();
+		return -EOVERFLOW;
+	}
+
+	spin_lock(&init_mm.page_table_lock);
+	if (likely(pte_none(ptep_get(ptep)))) {
+		set_pte_at(&init_mm, addr, ptep, data->pte);
+		data->mapped_end = addr + PAGE_SIZE;
+		installed = true;
+	}
+	spin_unlock(&init_mm.page_table_lock);
+
+	if (unlikely(!installed)) {
+		WARN_ON_ONCE(1);
+		__free_page(data->page);
+		ret = -EBUSY;
+	}
+
+	lazy_mmu_mode_resume();
+
+	return ret;
+}
+
+int __kasan_populate_vmalloc_shared(unsigned long addr, unsigned long size,
+				    unsigned long requested_size,
+				    gfp_t gfp_mask, bool *shared)
+{
+	unsigned long shared_start, shared_end;
+	unsigned long shadow_start, shadow_end;
+	unsigned long sh_shared_start, sh_shared_end;
+	struct vmalloc_shared_data data;
+	struct page *page;
+	unsigned int flags;
+	int ret;
+
+	*shared = false;
+
+	if (!is_vmalloc_or_module_addr((void *)addr))
+		return 0;
+
+	if (cpu_dcache_is_aliasing() ||
+	    !kasan_vmalloc_shared_interior(addr, size, requested_size,
+					   &shared_start, &shared_end))
+		return __kasan_populate_vmalloc(addr, size, gfp_mask);
+
+	sh_shared_start = (unsigned long)kasan_mem_to_shadow((void *)shared_start);
+	sh_shared_end = (unsigned long)kasan_mem_to_shadow((void *)shared_end);
+	if (PFN_DOWN(sh_shared_end - sh_shared_start) >= FOLIO_REF_COUNT_LIMIT - 1)
+		return __kasan_populate_vmalloc(addr, size, gfp_mask);
+
+	shadow_start = PAGE_ALIGN_DOWN((unsigned long)kasan_mem_to_shadow((void *)addr));
+	shadow_end = PAGE_ALIGN((unsigned long)kasan_mem_to_shadow((void *)addr + size));
+
+	if (sh_shared_start > shadow_start) {
+		ret = __kasan_populate_vmalloc_do(shadow_start, sh_shared_start,
+						  gfp_mask);
+		if (ret)
+			return ret;
+	}
+
+	if (shadow_end > sh_shared_end) {
+		ret = __kasan_populate_vmalloc_do(sh_shared_end, shadow_end,
+						  gfp_mask);
+		if (ret)
+			return ret;
+	}
+
+	page = alloc_page(gfp_mask);
+	if (!page)
+		return -ENOMEM;
+
+	__memset(page_to_virt(page), KASAN_VMALLOC_INVALID, PAGE_SIZE);
+
+	/*
+	 * [sh_shared_start, sh_shared_end) covers whole shadow pages strictly
+	 * inside [addr, addr + requested_size). Clear any residual writable
+	 * shadow left behind by an earlier unpurged boundary before installing
+	 * read-only aliases of the reservation-private page.
+	 */
+	kasan_reap_stale_vmalloc_shadow(sh_shared_start, sh_shared_end);
+
+	data.page = page;
+	data.pte = pte_wrprotect(pfn_pte(page_to_pfn(page), PAGE_KERNEL));
+	data.mapped_end = sh_shared_start;
+
+	flags = memalloc_apply_gfp_scope(gfp_mask);
+	ret = apply_to_page_range(&init_mm, sh_shared_start,
+				  sh_shared_end - sh_shared_start,
+				  kasan_populate_vmalloc_shared_pte, &data);
+	memalloc_restore_scope(flags);
+	if (ret) {
+		if (data.mapped_end > sh_shared_start) {
+			apply_to_existing_page_range(&init_mm, sh_shared_start,
+						     data.mapped_end - sh_shared_start,
+						     kasan_depopulate_vmalloc_pte,
+						     NULL);
+			flush_tlb_kernel_range(sh_shared_start,
+					       data.mapped_end);
+		}
+		__free_page(page);
+		return ret;
+	}
+
+	flush_cache_vmap(shadow_start, shadow_end);
+	*shared = true;
+
+	return 0;
+}
+#endif /* CONFIG_KASAN_GENERIC && !CONFIG_UML */
+
 /*
  * Release the backing for the vmalloc region [start, end), which
  * lies within the free region [free_region_start, free_region_end).
@@ -651,6 +842,71 @@ void __kasan_poison_vmalloc(const void *start, unsigned long size)
 	kasan_poison(start, size, KASAN_VMALLOC_INVALID, false);
 }
 
+#if defined(CONFIG_KASAN_GENERIC) && !defined(CONFIG_UML)
+void __kasan_unpoison_vmalloc_shared(const void *start,
+				     unsigned long requested_size)
+{
+	unsigned long addr = (unsigned long)start;
+	unsigned long shared_start, shared_end;
+	unsigned long req_end;
+	struct page *shared_page;
+
+	if (!is_vmalloc_or_module_addr(start))
+		return;
+
+	if (!kasan_vmalloc_shared_interior(addr, requested_size, requested_size,
+					   &shared_start, &shared_end)) {
+		kasan_unpoison(start, requested_size, false);
+		return;
+	}
+
+	if (shared_start > addr)
+		kasan_unpoison(start, shared_start - addr, false);
+
+	shared_page = __vmalloc_to_page(kasan_mem_to_shadow((void *)shared_start));
+	if (!WARN_ON_ONCE(!shared_page))
+		__memset(page_to_virt(shared_page), 0, PAGE_SIZE);
+
+	req_end = addr + requested_size;
+	if (req_end > shared_end)
+		kasan_unpoison((void *)shared_end, req_end - shared_end,
+			       false);
+}
+
+struct page *__kasan_poison_vmalloc_shared(const void *start,
+					   unsigned long size,
+					   unsigned long requested_size)
+{
+	unsigned long addr = (unsigned long)start;
+	unsigned long shared_start, shared_end;
+	unsigned long end;
+	struct page *shared_page;
+
+	if (!is_vmalloc_or_module_addr(start))
+		return NULL;
+
+	if (!kasan_vmalloc_shared_interior(addr, size, requested_size,
+					   &shared_start, &shared_end)) {
+		__kasan_poison_vmalloc(start, size);
+		return NULL;
+	}
+
+	if (shared_start > addr)
+		__kasan_poison_vmalloc(start, shared_start - addr);
+
+	shared_page = __vmalloc_to_page(kasan_mem_to_shadow((void *)shared_start));
+	if (!WARN_ON_ONCE(!shared_page))
+		__memset(page_to_virt(shared_page), KASAN_VMALLOC_INVALID,
+			 PAGE_SIZE);
+
+	end = addr + size;
+	if (end > shared_end)
+		__kasan_poison_vmalloc((void *)shared_end, end - shared_end);
+
+	return shared_page;
+}
+#endif /* CONFIG_KASAN_GENERIC && !CONFIG_UML */
+
 #else /* CONFIG_KASAN_VMALLOC */
 
 int kasan_alloc_module_shadow(void *addr, size_t size, gfp_t gfp_mask)

-- 
2.56.1



