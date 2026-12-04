Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08539606A32C
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUPfaHGB
Received: by kanga.kvack.org (Postfix)
	id DE8A16B05B9; Fri,  4 Dec 2026 12:17:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D99DE6B05BA; Fri,  4 Dec 2026 12:17:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CAF996B05BB; Fri,  4 Dec 2026 12:17:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 99BAC6B05B9
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:17:29 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 3830D1A0475
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:17:28 +0000 (UTC)
X-FDA: 85506956976.10.C350469
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 838BD160010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:17:26 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aUPfaHGB;
	spf=pass (imf08.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796404646;
	b=zZlGtZt1NC5llhGAgvyXDaHXBl1NcOa70/o2wLvWdyW2MlWJWA8G9hsqDOglVGYa6L0iJc
	KW4trsv1+xNkM+pU9qDj+8YDnlHhBKSLQQIVGZHHrtVQ+IVdNa2PTnvyMMAsZSdaW9YluR
	b9vQYjuK1vCSYIOd4ZQbADO46ARkYdo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796404646;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=t39x0PhPigcfjQFHPYhjl85pot9XgmrTTsmbxc872P4=;
	b=XU2n0wgOi4jNmHHNltA/MiaV++qtzX0kKrP8LzcXeyd/6+Am4EBA+nyG0I6qzs8R5I5uYs
	GvEUPP2TUkpspV8S10nqvjasAqzpeH2n/2QRa9xRWeA+j7llH3l7jseHEVdhivLffFLCCD
	VJGOZ/Ff5/5vLls9hGQ840UVT1TkC+E=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=aUPfaHGB;
	spf=pass (imf08.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B2AF44081F;
	Fri,  4 Dec 2026 17:17:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE9711F0093B;
	Fri,  4 Dec 2026 17:17:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796404645;
	bh=t39x0PhPigcfjQFHPYhjl85pot9XgmrTTsmbxc872P4=;
	h=From:Date:Subject:To:Cc;
	b=aUPfaHGBiyFKEIjCI5M4lhQxrUpJfCw/4olBzYMioscXi6yrncm0zjIFNcwLQlpFM
	 WLvjOd8L+hUXdHlRb/mfpdkbaUmxD4djKkRbf0TSmzttQ6/WOYapAYoKZGqeZn0J77
	 /xFGf9V4a2/RYt1anTHPVOjhuzH+gCxgK3O9nUyKzOxOO7CR/fnwOnamm+BHLqfujf
	 SjjFYNwzaM3HUZyj/37cfP+0b4ztJGfxSA1ztTDXNsZuqIAA0zP0uR2+f/wWgiaEAX
	 xvZymD+lHjUPxVGIBkY4qee6UruYFe1pNT8+QxGhIMwLQjQ8Vc6Gr7cGb2qrMNMmm6
	 955pnm4lrZSOA==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Fri, 04 Dec 2026 18:17:19 +0100
Subject: [PATCH] mm, slab: guarantee kmalloc alignment for
 kmem_buckets_alloc()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-buckets-align-fix-v1-1-1526f39fde03@kernel.org>
X-B4-Tracking: v=1; b=H4sIAJ71EmsC/yXMQQqDMBCF4avIrDsQo8nCq0gXOh11VKJktBQkd
 29sl9+D91+gHIUVmuKCyG9R2UJG+SiApi6MjPLKBmusL62psT9p4UOxW2UMOMgHmdzgK0eVsQ7
 yb4+c51+zff6tZz8zHXcIUvoC0sBoh3UAAAA=
X-Change-ID: 20261204-buckets-align-fix-ec5f635c3025
To: Harry Yoo <harry@kernel.org>
Cc: Hao Li <hao.li@linux.dev>, Kees Cook <kees@kernel.org>, 
 Catalin Marinas <catalin.marinas@arm.com>, 
 Chris Down <chris@chrisdown.name>, Koichiro Den <koichiro.den@gmail.com>, 
 Christoph Lameter <cl@gentwo.org>, David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, sashiko-bot@kernel.org, 
 stable@vger.kernel.org, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
X-Mailer: b4 0.16.0
X-Stat-Signature: 47coj4ccaitxoxbfdsogzctnwmdadjsq
X-Rspam-User:
X-Rspamd-Queue-Id: 838BD160010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796404646-625362
X-HE-Meta: U2FsdGVkX1972TDrVrshWA1W53nWYCG6oqv9dJxmjQOSgNNHb/mLcV8rA+k/d7KgFxGoY2GIS2hFOozH6nvMbXiLvi6+bn6jBdZbm91m6p4FvWDfUzaq9cDw295alWvWwQQy0lwMmsWzA0y1szg4BGJhJYLBjqYMBaiTAy1R/j9D4BNH2yOBmhAojhnT7l3Z5n/WeTJDol/zib3ucdaX553ylEFGU8uNgYW2fduA6Li1JpnlWcEn43xkgvYoFetoKMoGqP5KN0ISJlOxaznYOmOOfMqe0bYZmzEGvP+pMFRDIz8nwwpUATtxx41j/O9jvbxrpCelRfG505EaYTLYNPT9NMLxFlu/9FkW/HntoJogmlJcuDYPQ+4iRip7sCmRCeJPlW6GkrW11c/boRH+vN0ZmjKfNajC6PnOdI/wmQBRXLFhfZo680O+CjmtOISgiQAKhOHGA6Ouo94pY3dnqr6cZyHltgW6Vg1YNzgAZabz5Hwvq1lsetdB9XV4JJvI92OC6DmO+jvS2EUZts8RI/3vKycECAGmBkIf0f2m15J/zBLqP4NL59JLKuBSU4h7xPR66BAdIyz24yW27xK/0bkGJ1+B8XgVb/5/XDQ6O8R4r4i2gpQq/1OIJDtIXS3nTcmclAjd3jgNZzH0w10IAC4aoYNCjNOfVrtqGHbj+QY20uKjWD8FHSv8v+ZCbp+UZD2Uzt4NUxpEAh6HuIAcpSd7BYM3Ac6KSpOI1cJ7vDOQBuEbEq6sjou5HhHXLcWXj8IRg5lMCxxeMNKwvDrhKjEJbGaZhkAuyWViTrZWdaFcr9fP5ot00q8aZ0sk0BEXjq5rLsvaE+FrSHioq2Ks3Mevu+Ls8C7ERfYkgka4hhoepOQeJF85GkXATPIA9gB77BS8LmH468YcOisMTtOCZL0Bz7TXHBLzT0VFpoAoDJkY9Vb95p1s7shy9xY1HKVky8dloSJtN85Sw4rEbJO
 FRwSZX1H
 W378XKj7e4hz2OJHOfgkbGkKYiJTwDXJfU8Cc18beeN+yCksHNlFSXxjVlj2aRAqkqk6j6mItHm4sVh2ogg6Mu+Jjy55tSX4HDuEf5nsh2nRzZE7WGVfB2xq574un41SjQRG7lbmek8OVmYExrKOV+i2n60a89iEr/p3YiUetRzp2B9AP7Ynt1n9bognh0VcsCN2EUmW70sb8DXgUf9VIOpQVjOHDT3YF6ixyHH+sCtj0IpaEYHQwkxKgN/y2m3nFYpcqcmanBQiRYCPPuepWcTT9uJkJvPShKeNrWhOny8xPUit3IeZlY1eDJmx4jpauOS1VGVqlx8OyMzy3gwCHCO8sFYzzauPowbHwmiCitJS36b/+UV679Z1CS/epcVsEaQa5wrDzswyq9IhefkYJghA2pjAYvtyUtaLlLhLcDfdzydurvs6SJgLQr1jBANIyu7RNEB1tOyo/nY8zYNYecXQap92mjF5fk1SYNcb/aT0kFfi+ziXjwm8pjR4K5wZK2oSG41kTLG0kt39ZtMipoSlRbhSOOkw0yA98pFMOPSTDhrwfbqup3W/Ylfop4VpDgmPfM0vnuwr9+P4o7ZGDR8mOaw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Sashiko report for my patch suggested that it broke
__assume_kmalloc_alignment for kmem_buckets_alloc_node_track_caller().
However it seems to me that's already the case for kmem_buckets_alloc()
which does have this annotation but indeed the buckets are created with
no special alignment.

Since kmem_buckets work like a private kmalloc() array of caches, it
makes sense that they provide the same alignment guarantees, which
actually goes beyond ARCH_KMALLOC_MINALIGN guaranteed by
__assume_kmalloc_alignment.

Thus ensure same guarantees are provided by extracting the code from
create_boot_cache() to kmalloc_cache_align() and have
kmem_buckets_create() use it, with bit of a cleanup and comment
clarifying that __kmalloc_minalign() is observed too (I initially
thought it wasn't either).

As a side-effect, the non-kmalloc boot caches (kmem_cache and
kmem_cache_node) will now be aligned only to arch_slab_minalign()
instead of ARCH_KMALLOC_MINALIGN, but that's sufficient for those.

Reported-by: sashiko-bot@kernel.org
Closes: https://lore.kernel.org/all/sashiko-outbox-247997@kernel.org/
Fixes: b32801d1255b ("mm/slab: Introduce kmem_buckets_create() and family")
Cc: stable@vger.kernel.org
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
Based on/intended for slab/for-7.5/misc. Not urgent for rc hotfix.
---
 mm/slab_common.c | 39 ++++++++++++++++++++++++++++-----------
 1 file changed, 28 insertions(+), 11 deletions(-)

diff --git a/mm/slab_common.c b/mm/slab_common.c
index 71ac646349e3..41d0edd0285c 100644
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -149,6 +149,17 @@ static unsigned int calculate_alignment(slab_flags_t flags,
 	return ALIGN(align, sizeof(void *));
 }
 
+/*
+ * kmalloc caches guarantee alignment of at least the largest power-of-two
+ * divisor of the size. For power-of-two sizes, it is the size itself.
+ */
+static inline unsigned int kmalloc_cache_align(unsigned int size)
+{
+	unsigned int align = ARCH_KMALLOC_MINALIGN;
+
+	return max(align, 1U << (ffs(size) - 1));
+}
+
 /*
  * Find a mergeable slab cache
  */
@@ -461,15 +472,19 @@ kmem_buckets *kmem_buckets_create(const char *name, slab_flags_t flags,
 		char *short_size, *cache_name;
 		unsigned int cache_useroffset, cache_usersize;
 		unsigned int size, aligned_idx;
+		struct kmem_cache *ref_kmalloc_cache;
 
-		if (!kmalloc_caches[KMALLOC_NORMAL][idx])
+		ref_kmalloc_cache = kmalloc_caches[KMALLOC_NORMAL][idx];
+
+		if (!ref_kmalloc_cache)
 			continue;
 
-		size = kmalloc_caches[KMALLOC_NORMAL][idx]->object_size;
+		/* Includes possible size adjustment due to __kmalloc_minalign() */
+		size = ref_kmalloc_cache->object_size;
 		if (!size)
 			continue;
 
-		short_size = strchr(kmalloc_caches[KMALLOC_NORMAL][idx]->name, '-');
+		short_size = strchr(ref_kmalloc_cache->name, '-');
 		if (WARN_ON(!short_size))
 			goto fail;
 
@@ -483,11 +498,18 @@ kmem_buckets *kmem_buckets_create(const char *name, slab_flags_t flags,
 
 		aligned_idx = __kmalloc_index(size, false);
 		if (!(*b)[aligned_idx]) {
+			/*
+			 * buckets should provide the same alignment guarantees
+			 * as kmalloc to prevent surprises when converting
+			 * kmalloc users to it
+			 */
+			unsigned int align = kmalloc_cache_align(size);
+
 			cache_name = kasprintf(GFP_KERNEL, "%s-%s", name, short_size + 1);
 			if (WARN_ON(!cache_name))
 				goto fail;
 			(*b)[aligned_idx] = kmem_cache_create_usercopy(cache_name, size,
-					0, flags, cache_useroffset,
+					align, flags, cache_useroffset,
 					cache_usersize, ctor);
 			kfree(cache_name);
 			if (WARN_ON(!(*b)[aligned_idx]))
@@ -713,16 +735,11 @@ void __init create_boot_cache(struct kmem_cache *s, const char *name,
 		unsigned int useroffset, unsigned int usersize)
 {
 	int err;
-	unsigned int align = ARCH_KMALLOC_MINALIGN;
+	unsigned int align = 0;
 	struct kmem_cache_args kmem_args = {};
 
-	/*
-	 * kmalloc caches guarantee alignment of at least the largest
-	 * power-of-two divisor of the size. For power-of-two sizes,
-	 * it is the size itself.
-	 */
 	if (flags & SLAB_KMALLOC)
-		align = max(align, 1U << (ffs(size) - 1));
+		align = kmalloc_cache_align(size);
 	kmem_args.align = calculate_alignment(flags, align, size);
 
 #ifdef CONFIG_HARDENED_USERCOPY

---
base-commit: 152bb61a6134d1d2b736cead67f653ce57ba559b
change-id: 20261204-buckets-align-fix-ec5f635c3025


