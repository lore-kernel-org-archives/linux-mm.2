Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1155606A680
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:42:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=omYEldCK
Received: by kanga.kvack.org (Postfix)
	id B72B36B05B7; Thu,  3 Dec 2026 08:42:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B23EE6B05B9; Thu,  3 Dec 2026 08:42:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5FF66B05BA; Thu,  3 Dec 2026 08:42:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 3F8E26B05B7
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:42:43 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B2358C0709
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:42:42 +0000 (UTC)
X-FDA: 85502786964.20.E33B15C
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id E6B5F40008
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:42:40 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=omYEldCK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796305361;
	b=ZyswZpXEVt4M4AOpeKjE9jcYIRQukdvEzi4maaFvFKNrSxlxtcKAy+R+7c0IkNiLUdS1R7
	ZlR5rrbehq03QfQ9gbTREdZildcVlCRpzTPcZeaC/E8rw4n5yAWPaTCI0K1CSMdo5Nzdhp
	07Y61pkbW1i1Db4v8R4Z11I+yXTqWI4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796305361;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R0y7B3DKGxgI11IxII2avkoYNYyErpkSBqf2D7f4xRk=;
	b=PTivKSg1rglInqsIfSGEcjccrk4bttextlotT3xi0XZKgZe0KKRScgci8ECZC3VTsLNqMl
	hWXGQkR2xOoNpOkn5JMgodwGGqRR3j/0A9Vi2M6fOI5DzXpxmH4bdtFCLJLS/FPJz4Qm//
	pZwBMvRIx1NKUoUxRhD8rnjNBfjaP4Q=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=omYEldCK;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7365F62991;
	Thu,  3 Dec 2026 13:42:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CDF41F0089A;
	Thu,  3 Dec 2026 13:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305360;
	bh=R0y7B3DKGxgI11IxII2avkoYNYyErpkSBqf2D7f4xRk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=omYEldCKyYuaUViPRsHVHPy88p98HTmORzOq9SxIDyagrDHCnJ7rLbzH2hokpL5C8
	 LruZgiiVxSCj477cynfibX8Z9hReZPmg3WvC82jBHgw/19zfg/jrQD8Nmgynjxrey1
	 H3qe6cBtHIQ0kFsvOL8y6ai0n5E/alqHVY8Kn0+Dbo4L44KcqWF5eAVffNimRGOoBu
	 pR5+2r5/U5dZz8kSFwWM3OWob7k2kEuSyfREdJzSENDNyW+o6p/XPg/xNfU/eymDfu
	 uPNxhDdZIoSaXyOlgqna8IiWk8QFiwrx4cwmisM5Feob70rgy1PYfwI7fp98Ltx0dO
	 Gpq/GTETC0twA==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Thu, 03 Dec 2026 14:42:20 +0100
Subject: [PATCH v2 3/3] mm/slab: drop BUCKET_PARAMS and KMALLOC_PARAMS
 macros
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-kmalloc-entry-rework-v2-3-d718dc4fd906@kernel.org>
References: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
In-Reply-To: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Chris Down <chris@chrisdown.name>, Kees Cook <kees@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: E6B5F40008
X-Rspam-User:
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam03
X-Stat-Signature: k4zc7fnbaaoba1h4hmrxq465oqxng7bx
X-HE-Tag: 1796305360-308395
X-HE-Meta: U2FsdGVkX1+MLBcjR1dPDwZyaEeonVmqiRa46dsy/tH93ZTB6EnmgXRqt/nb5Xda+/xYFp7YdHQ+l7g/wUYFKzseDWicdPbXzPSQ0MMUF5r/qzRMkRZJYjWjvWonWR3OcgNjpAjB0PCrSLvGCWw1Kurdjd/ToYxuHq2FFJ1ubnQDDrQX7BYRLnqwY1+DIDfO6W8RKssiIjvBA2H/cSYPVvdC8FP6pOWm3slEtC+ljaQgA/hUOzg5BXPk5uK0Ok/utIk3EjBBplaeCBPVRXGXD0yvhamtFiA3xQxAEiRnKfTHhX6sjtYSYh/9rl2gaB2wfj7MxW0OH07UsLQa3NbBHPmP9LCA9w/Z1qLSUHGT1f0ZF+hiAAW8XlBQqL4vxuwDcwrHdmTxxBPNUkF16uCLpzlVQkWcxase0DBgRFwojA/abcF+E4rRRsnMsRxMY9ZeJ4jWnLcIuzk41Qb3T0MMsTqkif50SyIPbK4qExEJCq/Nl+eUAaifgyKG+jw5uF6xQGhH5f0O8rQVYSnqyRhiinKXmVGnsQUA3DiDWZ9oea9UR3Ne7McfEb0h1T96GREfI2RJw0i2nFYzmSrYHPRYGptZjIw36x7NugD8dZWPHL4EoFQWDhTyFa/i/lQ5Pafv8TENhy0O4qGeuxHF9DyFWQ+wOvAc/MgTy+HfcfSaDlaRBdWqytmzRi/gTtm8EmoSJF/MyEgyJBYR9UKoFLEXWWPzwrM1bCQoAguU5sgjhBLS7CHXr9Zi8sCgofmvIaDvRKBs/U+GbjPWFND/ABchiK0FC696EzEPHvTD31KOjVtt+RHmIFN0D8q7qUEdq0CV0g6UXZS/F8wxJcf5kM6xT3Em+7eD6MjuJPfDr3V1aFD2ffSjmoaDQ8VZEMZBFrrdjOnIcw43f0nbMbC7yN+mnkzGy36kMtxpGW/Q54AjrOPxKnXrOMY0oICedJWgkHLDlyFXlYIkRZgf+bOf/VS
 fzOJ3Pt6
 NJ3E4KMBJNthweyGtt7D/pGABrcXs5t6zpQsAcBAPX52XYsdp6S2c1SFVmvok8jH2TLFNJVwnSInTFo4SqJq72MOAwDZvH5L2T/TVB3Yh8KBNpMc6fraCSN+HfIIirMOS/Av98rmPcBCHzuIi2aOhf8apRyPt7JAcYBV9zM0R9vfhjqQ74v3sy8T/uPRWe0tWFVCm8i2W6RFosLCnL2qOo77EUbzeg2gndOSYvDWD4DI1RsnjEKaYWdime22RV2PzY/wZTRMxe8ulQUNiyklQLe7eqdt/EKJat4+pV4FzW1iYbefvzQV97FTRPwSJhUALUfKCGNpXNTEdJIGlAds/JWS7mSX6yY3i8vMmmjnsGeG+XU4sQKqSCG3Yw6PVdtvKOXxzIILJHFWhCv0W8uMhlMMjngKACkPLyfF6bVHQUENvojq3kpyADB6qTDgs24beZqEpc+zKR7/Y0RjjjDRXTLj2NyjP2JEogz5qJUBJ8eD+3Ur+lQR170MZYQ5YJYhnMfpBsYzlt+4es90=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Now that kmem_buckets allocations have their own entry points, we can
drop the corresponding macros for kmalloc functions. BUCKET_PARAMS can
be dropped completely and KMALLOC_PARAMS users can use TOKEN_PARAMS for
handling just the randomization tokens.

Passing hardcoded NULL kmem_buckets pointer to __do_kmalloc_node() is
cheap because it (and everything that cares about the pointer) is
inlined.

This has a minor reduction effect on kmalloc_node() family of callers
not passing the NULL buckets pointer anymore with CONFIG_SLAB_BUCKETS=y,
as expected.

add/remove: 1/1 grow/shrink: 56/214 up/down: 1413/-1734 (-321)

Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 include/linux/slab.h | 37 ++++++++-----------------------------
 mm/slub.c            | 19 ++++++++-----------
 2 files changed, 16 insertions(+), 40 deletions(-)

diff --git a/include/linux/slab.h b/include/linux/slab.h
index d9592e700d03..8655778830ad 100644
--- a/include/linux/slab.h
+++ b/include/linux/slab.h
@@ -933,27 +933,6 @@ void *kmem_cache_alloc_from_sheaf_noprof(struct kmem_cache *cachep, gfp_t gfp,
 
 unsigned int kmem_cache_sheaf_size(struct slab_sheaf *sheaf);
 
-/*
- * These macros allow declaring a kmem_buckets * parameter alongside size, which
- * can be compiled out with CONFIG_SLAB_BUCKETS=n so that a large number of call
- * sites don't have to pass NULL.
- */
-#ifdef CONFIG_SLAB_BUCKETS
-#define DECL_BUCKET_PARAMS(_size, _b)	size_t (_size), kmem_buckets *(_b)
-#define PASS_BUCKET_PARAMS(_size, _b)	(_size), (_b)
-#define PASS_BUCKET_PARAM(_b)		(_b)
-#else
-#define DECL_BUCKET_PARAMS(_size, _b)	size_t (_size)
-#define PASS_BUCKET_PARAMS(_size, _b)	(_size)
-#define PASS_BUCKET_PARAM(_b)		NULL
-#endif
-
-#define DECL_KMALLOC_PARAMS(_size, _b, _token) DECL_BUCKET_PARAMS(_size, _b) \
-					       DECL_TOKEN_PARAM(_token)
-
-#define PASS_KMALLOC_PARAMS(_size, _b, _token) PASS_BUCKET_PARAMS(_size, _b) \
-					       _PASS_TOKEN_PARAM(_token)
-
 /*
  * The following functions are not to be used directly and are intended only
  * for internal use from kmalloc() and kmalloc_node()
@@ -963,7 +942,7 @@ unsigned int kmem_cache_sheaf_size(struct slab_sheaf *sheaf);
 void *__kmalloc_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t flags)
 				__assume_kmalloc_alignment __alloc_size(1);
 
-void *__kmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), gfp_t flags, int node)
+void *__kmalloc_node_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t flags, int node)
 				__assume_kmalloc_alignment __alloc_size(1);
 
 void *__kmalloc_cache_noprof(struct kmem_cache *s, gfp_t flags, size_t size)
@@ -1208,7 +1187,7 @@ static __always_inline __alloc_size(1) void *_kmalloc_node_noprof(size_t size, g
 				kmalloc_caches[kmalloc_type(flags, token)][index],
 				flags, node, size);
 	}
-	return __kmalloc_node_noprof(PASS_KMALLOC_PARAMS(size, NULL, token), flags, node);
+	return __kmalloc_node_noprof(PASS_TOKEN_PARAMS(size, token), flags, node);
 }
 #define kmalloc_node_noprof(...)		_kmalloc_node_noprof(__VA_ARGS__, __kmalloc_token(__VA_ARGS__))
 #define kmalloc_node(...)			alloc_hooks(kmalloc_node_noprof(__VA_ARGS__))
@@ -1276,10 +1255,10 @@ void *krealloc_array(void *p, size_t new_n, size_t new_size, gfp_t flags);
  */
 #define kcalloc(n, size, flags)		kmalloc_array(n, size, (flags) | __GFP_ZERO)
 
-void *__kmalloc_node_track_caller_noprof(DECL_KMALLOC_PARAMS(size, b, token), gfp_t flags, int node,
+void *__kmalloc_node_track_caller_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t flags, int node,
 					 unsigned long caller) __alloc_size(1);
 #define kmalloc_node_track_caller_noprof(size, flags, node, caller) \
-	__kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(size, NULL, __kmalloc_token(size)), flags, node, caller)
+	__kmalloc_node_track_caller_noprof(PASS_TOKEN_PARAMS(size, __kmalloc_token(size)), flags, node, caller)
 #define kmalloc_node_track_caller(...)		\
 	alloc_hooks(kmalloc_node_track_caller_noprof(__VA_ARGS__, _RET_IP_))
 
@@ -1305,7 +1284,7 @@ static inline __alloc_size(1, 2) void *_kmalloc_array_node_noprof(size_t n, size
 		return NULL;
 	if (__builtin_constant_p(n) && __builtin_constant_p(size))
 		return _kmalloc_node_noprof(bytes, flags, node, token);
-	return __kmalloc_node_noprof(PASS_KMALLOC_PARAMS(bytes, NULL, token), flags, node);
+	return __kmalloc_node_noprof(PASS_TOKEN_PARAMS(bytes, token), flags, node);
 }
 #define kmalloc_array_node_noprof(...)		_kmalloc_array_node_noprof(__VA_ARGS__, __kmalloc_token(__VA_ARGS__))
 #define kmalloc_array_node(...)			alloc_hooks(kmalloc_array_node_noprof(__VA_ARGS__))
@@ -1334,10 +1313,10 @@ void *kzalloc(size_t size, gfp_t flags);
 #define kzalloc(size, flags)			alloc_hooks(kzalloc_noprof(size, flags))
 #define kzalloc_node(_size, _flags, _node)	kmalloc_node(_size, (_flags)|__GFP_ZERO, _node)
 
-void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long align,
+void *__kvmalloc_node_noprof(DECL_TOKEN_PARAMS(size, token), unsigned long align,
 			     gfp_t flags, int node) __alloc_size(1);
 #define kvmalloc_node_align_noprof(_size, _align, _flags, _node)	\
-	__kvmalloc_node_noprof(PASS_KMALLOC_PARAMS(_size, NULL, __kmalloc_token(_size)), _align, _flags, _node)
+	__kvmalloc_node_noprof(PASS_TOKEN_PARAMS(_size, __kmalloc_token(_size)), _align, _flags, _node)
 #define kvmalloc_node_align(...)		\
 	alloc_hooks(kvmalloc_node_align_noprof(__VA_ARGS__))
 #if 0 /* kernel-doc */
@@ -1386,7 +1365,7 @@ _kvmalloc_array_node_noprof(size_t n, size_t size, gfp_t flags, int node, kmallo
 	if (unlikely(check_mul_overflow(n, size, &bytes)))
 		return NULL;
 
-	return __kvmalloc_node_noprof(PASS_KMALLOC_PARAMS(bytes, NULL, token), 1, flags, node);
+	return __kvmalloc_node_noprof(PASS_TOKEN_PARAMS(bytes, token), 1, flags, node);
 }
 #define kvmalloc_array_node_noprof(...)		_kvmalloc_array_node_noprof(__VA_ARGS__, __kmalloc_token(__VA_ARGS__))
 #define kvmalloc_array_noprof(...)		kvmalloc_array_node_noprof(__VA_ARGS__, NUMA_NO_NODE)
diff --git a/mm/slub.c b/mm/slub.c
index 17199fef1a2d..bffb113ae3b0 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5548,7 +5548,7 @@ void *__do_kmalloc_node(kmem_buckets *b, gfp_t flags, int node,
 	return ___do_kmalloc_node(s, flags, node, ac);
 }
 
-void *__kmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), gfp_t flags, int node)
+void *__kmalloc_node_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t flags, int node)
 {
 	const struct slab_alloc_context ac = {
 		.caller_addr = _RET_IP_,
@@ -5556,8 +5556,7 @@ void *__kmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), gfp_t flags, in
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	return __do_kmalloc_node(PASS_BUCKET_PARAM(b), flags, node,
-				 PASS_TOKEN_PARAM(token), &ac);
+	return __do_kmalloc_node(NULL, flags, node, PASS_TOKEN_PARAM(token), &ac);
 }
 EXPORT_SYMBOL(__kmalloc_node_noprof);
 
@@ -5666,7 +5665,7 @@ void *_kmalloc_nolock_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t gfp_flags, in
 }
 EXPORT_SYMBOL_GPL(_kmalloc_nolock_noprof);
 
-void *__kmalloc_node_track_caller_noprof(DECL_KMALLOC_PARAMS(size, b, token), gfp_t flags,
+void *__kmalloc_node_track_caller_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t flags,
 					 int node, unsigned long caller)
 {
 	const struct slab_alloc_context ac = {
@@ -5675,8 +5674,7 @@ void *__kmalloc_node_track_caller_noprof(DECL_KMALLOC_PARAMS(size, b, token), gf
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	return __do_kmalloc_node(PASS_BUCKET_PARAM(b), flags, node,
-				 PASS_TOKEN_PARAM(token), &ac);
+	return __do_kmalloc_node(NULL, flags, node, PASS_TOKEN_PARAM(token), &ac);
 }
 EXPORT_SYMBOL(__kmalloc_node_track_caller_noprof);
 
@@ -7078,7 +7076,7 @@ __do_krealloc(const void *p, size_t new_size, unsigned long align, gfp_t flags,
 	return (void *)p;
 
 alloc_new:
-	ret = __kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(new_size, NULL, token), flags, nid, _RET_IP_);
+	ret = __kmalloc_node_track_caller_noprof(PASS_TOKEN_PARAMS(new_size, token), flags, nid, _RET_IP_);
 	if (ret && p) {
 		/* Disable KASAN checks as the object's redzone is accessed. */
 		kasan_disable_current();
@@ -7163,7 +7161,7 @@ static void *__kvmalloc_fallback(size_t size, unsigned long align, gfp_t flags,
 			node, caller);
 }
 
-void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long align,
+void *__kvmalloc_node_noprof(DECL_TOKEN_PARAMS(size, token), unsigned long align,
 			     gfp_t flags, int node)
 {
 	void *ret;
@@ -7177,8 +7175,7 @@ void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long
 	 * It doesn't really make sense to fallback to vmalloc for sub page
 	 * requests
 	 */
-	ret = __do_kmalloc_node(PASS_BUCKET_PARAM(b),
-				kmalloc_gfp_adjust(flags, size),
+	ret = __do_kmalloc_node(NULL, kmalloc_gfp_adjust(flags, size),
 				node, PASS_TOKEN_PARAM(token), &ac);
 	if (ret || size <= PAGE_SIZE)
 		return ret;
@@ -7278,7 +7275,7 @@ void *kvrealloc_node_align_noprof(const void *p, DECL_TOKEN_PARAMS(size, token),
 	n = krealloc_node_align_noprof(p, PASS_TOKEN_PARAMS(size, token), align, kmalloc_gfp_adjust(flags, size), nid);
 	if (!n) {
 		/* We failed to krealloc(), fall back to kvmalloc(). */
-		n = __kvmalloc_node_noprof(PASS_KMALLOC_PARAMS(size, NULL, token), align, flags, nid);
+		n = __kvmalloc_node_noprof(PASS_TOKEN_PARAMS(size, token), align, flags, nid);
 		if (!n)
 			return NULL;
 

-- 
2.56.1


