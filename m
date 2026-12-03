Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BD9CB606A33F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:42:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mu89N6Yi
Received: by kanga.kvack.org (Postfix)
	id 817866B05B1; Thu,  3 Dec 2026 08:42:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7EEDA6B05B7; Thu,  3 Dec 2026 08:42:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 72C0D6B05B8; Thu,  3 Dec 2026 08:42:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 096AC6B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:42:41 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 711E51406D1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:42:40 +0000 (UTC)
X-FDA: 85502786880.09.9F7E71B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id A5BCBC000D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:42:38 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mu89N6Yi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796305358;
	b=dYjKqLoZPBzK63fuzdKd/rYs0X2yupnLTh7gBcl/1hP8g5jwvI2xZ+s4Mmu7G0kEG2hdzz
	kIE7XftR9lbPZzfbh5gzCw109BGmpim+my28jc/3kkY5Hc9rX5z7ip2iccGlnIU6KWAPj2
	T1VcYqmQntSfDhC/B1Kgzkja5YKDMok=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796305358;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OYw6JCplNmhJx6k9HUxfJPmV8STT+xSoacYMVClCRz4=;
	b=TeSjF6Jq3xsK74rPgYAQ5ChG214EvrCFYwPdv3gK6Pz/pig/djT5hSe3wqQo+dYJu7BKqC
	B3RMHrRWfpbp1hYkRhF3QCqJivOIxHPXmEGby7lR+VS9lMJFuLlkMqNETyp9jLkm+qsijl
	a6J/9L69norG9XqedY+sMJLLP1ZXpOE=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mu89N6Yi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of vbabka@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DD603452EE;
	Thu,  3 Dec 2026 13:42:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D3D5E1F00896;
	Thu,  3 Dec 2026 13:42:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305357;
	bh=OYw6JCplNmhJx6k9HUxfJPmV8STT+xSoacYMVClCRz4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Mu89N6YiOgITQEUMZ/Mlwr9Zivd/pSS4Vkp++w4PzZ1kcZsqZJj0f54N+B7Q5RfgZ
	 rETxJTjwt+fcTytlblLX9rjNmTcmd5sPFt2oN64eXM+g4zMNI2boUV9kx7sJNesVWb
	 TYj8CfvrvQe4lSBH9jv9muaHw4i1fz8enRqKM40SwtWiSrpydRKbZ5EfLzzeMw420O
	 6WQz81LOkBnIdqhlVhkB9TS4k8AlG7aX0LYdxvPhyxweGL5DBx4XMxzq2ufY2SZfBC
	 dBm2omZu3HphbdtKbhcKNR7JyyRr9Pp/ZLf47+6rcjHQa24EjCinUQThc2UVlYcWPE
	 hVIrEFDiXsCWw==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Thu, 03 Dec 2026 14:42:19 +0100
Subject: [PATCH v2 2/3] mm/slab: add own entry points for
 kmem_buckets_alloc() family
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-kmalloc-entry-rework-v2-2-d718dc4fd906@kernel.org>
References: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
In-Reply-To: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Chris Down <chris@chrisdown.name>, Kees Cook <kees@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
X-Mailer: b4 0.16.0
X-Stat-Signature: o7f5pjb965p44qj56dpeymsq1gr4tkhx
X-Rspamd-Queue-Id: A5BCBC000D
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796305358-447381
X-HE-Meta: U2FsdGVkX19vRGUsDSjxeYt2vB9DuBNVqumGaaQqcLOx/JjwqGKGxmedGj9xNnUVdebA8p+wqN3kSqiaT+TeNoXrhoJyhaTGmRnHexRuOM5SmLr0Rcq4V+yo5uEhX8nPpTOt1rEU/12o+j2Ym/N3OercjKDleUStmZpiFjNWz30q24xSVIe6UAbznW7IzueoYGElaM1Aew37qPonvDZeEFtiAcW0XLd7boqcwZe0zHQNKiMGcFPs+ivv3plum3M0hBV1Gk7xE1Gn+F4bPKmRTx7nR461vpJ53R3+3oZ2Xbj1AC4JG6BSsoPDV8x03EbFIb9gS4gndw/lFuyw6Jl+HVrE7tAmXYCU66nOZJ2v/SIyZ12tZpQicpGoKKSiHRN2U7B1I4jQnWlT+CvvBzv1Ii33YIrbsGIir3LU8E54aqUyyCE9zN/QY+0C4TJVD1AbsDwoGxrhv2NFUAbCTffzfw5mNBF/EYNoEI/1Ss2pDxjYRPAeB3LtzFQky2ye9jxJP7pZk/dkIolslRkaLLALoDHCSNjCCOdidr9QQALCiU6mFxCV/MQcaOSeDr/q2MipXfOXuCHTr6f8v+BTBOeqQZykDoQh/r0EcyqovV1bpkjfFCZER2v2ok23sdzN0K/J2SSh5caaMuWGj8q/ICI2Ee5pxnRrWmPueyX25wdOiRK5YUgDHKHupRif1eXd4mz35ZFBv2xXZh4ZFATgVoyIVeRNoQm3B+vH4GIb4dqUmRoytDLuEgPFCXkXOn+gCqO85YqGvd+XZVlsc1+J48WibM6yk7ngj2F3ERukLY8hDagmOkuixGKdxI5Acys8NMhUqI844dwd3qblRuezQxnLxIvZQW1FNk7Y5Lrpqfk+Gx+qZg3lFhjNhF8k82s1TLwh+HO8PZQwll1N0WQB0geDNqZV7qjmOimBI6B8W6b/OjIra7g9pI29pPikGOgmaNiTrJoQVOtCvuYNKRCgJ2f
 hzVPifc3
 XiGrqcObnVZ9kFgE/4DR5YDc8BqlX7pEl1fsgzuTqUZtwpcUpFLrHzHFjtmpAlH6gnBoqyaHMwihf9D8eqMyX0WY7y/8U0ASB5G+bvT2XYPtWB/tsPJV9CcE4ma+pMGrS1PLJonhYkrNewtxZqeSlgHqO5L8jZzu+S3zFxiwjJ2LCP9clo+ngs3akPlKFQC7CdHTJP4aRFYJ5egq70U1rU7nrfWLquehS5gBdosgygTeDf98+i83RXKYLZoBCeTmNjRlhNO/Gj17IjEqsqOQthv2qvdArf8M/Kk0upL/db3xr7mPTyjY4peqm1+OFgQKGxWUAFv8TpXmYu+ObnqTs5YPU8k1W51QrgjNUuHfMEPEbPfpCOSLeTCDFQNEHBVTRmxYIYS4tEaINb5qa7QwI8yB1F0GmMtLsIRcBV6MeL9stZzvqxd8lRobksg23frmofA5i0zg3gOj0pUdIEPwuINjjEfGgI68OwKpWGM3eRV6LqgsM/D/fWOs6XUyL5G7tF9htJuddCrfvN+M=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The way buckets have been implemented was to extend
__kmalloc_node_noprof() and two more functions with the kmem_buckets
pointer parameter, which means all kmalloc_node() callers now have to
pass NULL. To avoid this extra parameter with CONFIG_SLAB_BUCKETS=n,
we added macros for parameter declaring and passing.

This can be avoided by creating own entry points for kmem_buckets
allocations and not using the kmalloc ones. They all end up performing
__do_kmalloc_node() internally.

Since it's just 3 functions with few callers, do not try to do anything
special to eliminate code with CONFIG_SLAB_BUCKETS=n. Only make sure the
bucket parameter is changed to NULL in that case because it would be
ZERO_SIZE_PTR otherwise.

The removal of the now-unnecessary parameter macros is done separately
next.

Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 include/linux/slab.h |  27 +++++++++++---
 mm/slub.c            | 101 +++++++++++++++++++++++++++++++++++++++++----------
 2 files changed, 103 insertions(+), 25 deletions(-)

diff --git a/include/linux/slab.h b/include/linux/slab.h
index cda126def67a..d9592e700d03 100644
--- a/include/linux/slab.h
+++ b/include/linux/slab.h
@@ -1175,11 +1175,22 @@ void *kmalloc_nolock(size_t size, gfp_t gfp_flags, int node);
 #define kvzalloc_flex(P, FAM, COUNT, ...) \
 	__alloc_flex(kvzalloc, default_gfp(__VA_ARGS__), typeof(P), FAM, COUNT)
 
-#define kmem_buckets_alloc(_b, _size, _flags)	\
-	alloc_hooks(__kmalloc_node_noprof(PASS_KMALLOC_PARAMS(_size, _b, __kmalloc_token(_size)), _flags, NUMA_NO_NODE))
+void *__kmem_buckets_alloc_noprof(kmem_buckets *b,
+		DECL_TOKEN_PARAMS(size,	token), gfp_t flags)
+		__assume_kmalloc_alignment __alloc_size(2);
 
-#define kmem_buckets_alloc_node_track_caller(_b, _size, _flags, _node)	\
-	alloc_hooks(__kmalloc_node_track_caller_noprof(PASS_KMALLOC_PARAMS(_size, _b, __kmalloc_token(_size)), _flags, _node, _RET_IP_))
+void *__kmem_buckets_alloc_node_track_caller_noprof(kmem_buckets *b,
+		DECL_TOKEN_PARAMS(size, token), gfp_t flags, int node, unsigned long caller)
+		__assume_kmalloc_alignment __alloc_size(2);
+
+#define kmem_buckets_alloc(_b, _size, _flags)	                             \
+	alloc_hooks(__kmem_buckets_alloc_noprof(_b, PASS_TOKEN_PARAMS(_size, \
+			__kmalloc_token(_size)), _flags))
+
+#define kmem_buckets_alloc_node_track_caller(_b, _size, _flags, _node)     \
+	alloc_hooks(__kmem_buckets_alloc_node_track_caller_noprof(_b,      \
+			PASS_TOKEN_PARAMS(_size,  __kmalloc_token(_size)), \
+			_flags, _node, _RET_IP_))
 
 #define kmem_buckets_alloc_track_caller(_b, _size, _flags) \
 	kmem_buckets_alloc_node_track_caller(_b, _size, _flags, NUMA_NO_NODE)
@@ -1360,8 +1371,12 @@ void *kvmalloc_node(size_t size, gfp_t flags, int node);
 
 #define kvzalloc_node(_size, _flags, _node)	kvmalloc_node(_size, (_flags)|__GFP_ZERO, _node)
 
-#define kmem_buckets_valloc(_b, _size, _flags)	\
-	alloc_hooks(__kvmalloc_node_noprof(PASS_KMALLOC_PARAMS(_size, _b, __kmalloc_token(_size)), 1, _flags, NUMA_NO_NODE))
+void *__kmem_buckets_valloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(size, token),
+		unsigned long align, gfp_t flags, int node) __alloc_size(2);
+
+#define kmem_buckets_valloc(_b, _size, _flags)	                              \
+	alloc_hooks(__kmem_buckets_valloc_noprof(_b, PASS_TOKEN_PARAMS(_size, \
+			__kmalloc_token(_size)), 1, _flags, NUMA_NO_NODE))
 
 static inline __alloc_size(1, 2) void *
 _kvmalloc_array_node_noprof(size_t n, size_t size, gfp_t flags, int node, kmalloc_token_t token)
diff --git a/mm/slub.c b/mm/slub.c
index ff69988204c1..17199fef1a2d 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5728,6 +5728,35 @@ void *__kmalloc_flags_noprof(DECL_TOKEN_PARAMS(size, token), gfp_t flags,
 	}
 }
 
+void *__kmem_buckets_alloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(size, token),
+		gfp_t flags)
+{
+	const struct slab_alloc_context ac = {
+		.caller_addr = _RET_IP_,
+		.orig_size = size,
+		.alloc_flags = SLAB_ALLOC_DEFAULT,
+	};
+
+	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
+		b = NULL;
+
+	return __do_kmalloc_node(b, flags, NUMA_NO_NODE, PASS_TOKEN_PARAM(token), &ac);
+}
+
+void *__kmem_buckets_alloc_node_track_caller_noprof(kmem_buckets *b,
+		DECL_TOKEN_PARAMS(size, token), gfp_t flags, int node, unsigned long caller)
+{
+	const struct slab_alloc_context ac = {
+		.caller_addr = caller,
+		.orig_size = size,
+		.alloc_flags = SLAB_ALLOC_DEFAULT,
+	};
+
+	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
+		b = NULL;
+
+	return __do_kmalloc_node(b, flags, node, PASS_TOKEN_PARAM(token), &ac);
+}
 
 static noinline void free_to_partial_list(
 	struct kmem_cache *s, struct slab *slab,
@@ -7102,26 +7131,10 @@ static gfp_t kmalloc_gfp_adjust(gfp_t flags, size_t size)
 	return flags;
 }
 
-void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long align,
-			     gfp_t flags, int node)
+static void *__kvmalloc_fallback(size_t size, unsigned long align, gfp_t flags,
+		int node, const void *caller)
 {
 	bool allow_block;
-	void *ret;
-	const struct slab_alloc_context ac = {
-		.caller_addr = _RET_IP_,
-		.orig_size = size,
-		.alloc_flags = SLAB_ALLOC_DEFAULT,
-	};
-
-	/*
-	 * It doesn't really make sense to fallback to vmalloc for sub page
-	 * requests
-	 */
-	ret = __do_kmalloc_node(PASS_BUCKET_PARAM(b),
-				kmalloc_gfp_adjust(flags, size),
-				node, PASS_TOKEN_PARAM(token), &ac);
-	if (ret || size <= PAGE_SIZE)
-		return ret;
 
 	/* Don't even allow crazy sizes */
 	if (unlikely(size > INT_MAX)) {
@@ -7147,10 +7160,60 @@ void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long
 	 */
 	return __vmalloc_node_range_noprof(size, align, VMALLOC_START, VMALLOC_END,
 			flags, PAGE_KERNEL, allow_block ? VM_ALLOW_HUGE_VMAP:0,
-			node, __builtin_return_address(0));
+			node, caller);
+}
+
+void *__kvmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), unsigned long align,
+			     gfp_t flags, int node)
+{
+	void *ret;
+	const struct slab_alloc_context ac = {
+		.caller_addr = _RET_IP_,
+		.orig_size = size,
+		.alloc_flags = SLAB_ALLOC_DEFAULT,
+	};
+
+	/*
+	 * It doesn't really make sense to fallback to vmalloc for sub page
+	 * requests
+	 */
+	ret = __do_kmalloc_node(PASS_BUCKET_PARAM(b),
+				kmalloc_gfp_adjust(flags, size),
+				node, PASS_TOKEN_PARAM(token), &ac);
+	if (ret || size <= PAGE_SIZE)
+		return ret;
+
+	return __kvmalloc_fallback(size, align, flags, node,
+				__builtin_return_address(0));
 }
 EXPORT_SYMBOL(__kvmalloc_node_noprof);
 
+void *__kmem_buckets_valloc_noprof(kmem_buckets *b, DECL_TOKEN_PARAMS(size, token),
+		unsigned long align, gfp_t flags, int node)
+{
+	void *ret;
+	const struct slab_alloc_context ac = {
+		.caller_addr = _RET_IP_,
+		.orig_size = size,
+		.alloc_flags = SLAB_ALLOC_DEFAULT,
+	};
+
+	if (!IS_ENABLED(CONFIG_SLAB_BUCKETS))
+		b = NULL;
+
+	/*
+	 * It doesn't really make sense to fallback to vmalloc for sub page
+	 * requests
+	 */
+	ret = __do_kmalloc_node(b, kmalloc_gfp_adjust(flags, size),
+				node, PASS_TOKEN_PARAM(token), &ac);
+	if (ret || size <= PAGE_SIZE)
+		return ret;
+
+	return __kvmalloc_fallback(size, align, flags, node,
+				__builtin_return_address(0));
+}
+
 /**
  * kvfree() - Free memory.
  * @addr: Pointer to allocated memory.

-- 
2.56.1


