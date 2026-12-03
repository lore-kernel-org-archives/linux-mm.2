Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C24D0606A33C
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 13:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jhbh5Zwg
Received: by kanga.kvack.org (Postfix)
	id 09DCD6B05B8; Thu,  3 Dec 2026 08:42:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 026876B05B9; Thu,  3 Dec 2026 08:42:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE2C16B05BA; Thu,  3 Dec 2026 08:42:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 6EF136B05B8
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 08:42:43 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DC0ED1206AB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:42:37 +0000 (UTC)
X-FDA: 85502786754.30.2574A3A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 3504F160017
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 13:42:36 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jhbh5Zwg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796305356;
	b=M0JRvXR4BXgrjAaz2Tk/zoC9VGSDx2OZJr9elNf97tMSCdNnvAj2hMWRVh3GCr5A+/QuUD
	vsHuwn5J3JD5OHKlrPmxGPiGvV1ClRLYenNqLsfebVRzCxt8H6hsOejdppVRfwSGgu/6eV
	9oLSjnxG2ExcN3syafQtYDRoNIXg7eU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796305356;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jCmsjFevkJQLJX8pCwCsVoN22RZUqZD7Wp47mg5xZ0Q=;
	b=3KwtOwkXlCsl+8tnk58HFd8TwpyROFid9auYeuVuLYHO3WTYwCR28eoJvMBfa4GIk/MKEs
	nwxOj+IKn3UHq3kXa3ye07D0PlC7hGdgB8oU9cx9xbyh8ect67aVaWbahaARycyyw8YbGx
	K8guE4xRmL5LQli2gIIaYVuYuccyciU=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jhbh5Zwg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of vbabka@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=vbabka@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ADFBD6298B;
	Thu,  3 Dec 2026 13:42:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77F8B1F00893;
	Thu,  3 Dec 2026 13:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796305355;
	bh=jCmsjFevkJQLJX8pCwCsVoN22RZUqZD7Wp47mg5xZ0Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=jhbh5Zwgbu0Hag/PZ8VsiTgbhNcyK6/ODipcDI3ChVHksN400Hwg/RymlFAVFB6MG
	 Wj+cfL4m4qeZqxGpJM5Ux/4et/X7ecObCLLK60BGvi0mv/ygB0hYLF7a+fKyOctMw7
	 2r0JsEPHmCcrMAWLmRX0GhnJZHu9uB6l6RvfAjWZ7giYOG8oW9JgAGGODO5YcIBgeS
	 fQhLZxRhoAFaBcgt+n/Eq+kuLtW8LIjAj5hCdXQVcd0UDaTl9YolnJkKVrwfPUoJNU
	 ZpSCguKPyQwM0FdYC6pHy16xJgmmRmCg/Ks7yFa+Idw+XYnXN4CUT4hz1BfWtmgBPO
	 dnpBRRbHPPPYA==
From: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
Date: Thu, 03 Dec 2026 14:42:18 +0100
Subject: [PATCH v2 1/3] mm/slab: add ___do_kmalloc_node() to deduplicate
 code
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-kmalloc-entry-rework-v2-1-d718dc4fd906@kernel.org>
References: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
In-Reply-To: <20261203-kmalloc-entry-rework-v2-0-d718dc4fd906@kernel.org>
To: Harry Yoo <harry@kernel.org>
Cc: Chris Down <chris@chrisdown.name>, Kees Cook <kees@kernel.org>, 
 Hao Li <hao.li@linux.dev>, Christoph Lameter <cl@gentwo.org>, 
 David Rientjes <rientjes@google.com>, 
 Roman Gushchin <roman.gushchin@linux.dev>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
X-Mailer: b4 0.16.0
X-Stat-Signature: p16f9fwk4edhr8ckgy75hpw8xhucdfqj
X-Rspamd-Queue-Id: 3504F160017
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796305356-194900
X-HE-Meta: U2FsdGVkX19SpeF3VT5qZBBO6uMCqzLnZ6SMt5b2d+FkFi1Ch55EfbpYlqusPSv4Cq0dLfoTByl+5OOQMiPrqRdt00qpPpYn6edazaiZ8aOeQb5yH8b/BFaUoxyiwF5In453ehVpfq1owDkf/JWO5iJVRUZRM/u3f0o6S3/zjQ/fjijz6lWw8oyk18GxrRKsJr0CSQyzk69/Hc88OXCw/oBVGbK7XUYC3EwQyeTnJpKRikt0Awv1kX92rsDcFAgA8fBgzCtMfs3dJ5cz122BJDiqssTQ4S99SURJvlTXQROHhU1XoMKWiXvL2GfkLAlDRqL4r0BQQFUZ+fs4WlEypU50gAvtJYwwAOlPTm25iJ3w3B6RUxcPPTNPUfhpuneShPZk3FkjoKJCGUTwNB/BbgioOvhNP3X6mp0MqgdU5mJaJdE36Qyg4Tm6i2XfmsOw3d/0/Y03GnIuZm9UhQvMSzHdITOZv+0hRUI/dZ9SuTCYUgBnAb3hKDrZRateCqBwjhEkQCROC3CgCvFbHz7UoDS9NbSuPMd1zP9ayOUzQOTYoc3P4/8yBTY3RQZL7k95udHDoFVI6lvLKlJsdfko6vkibqIPEKDrrwwHN85t+yFks9wf390IYWFwbrP6socSC0kpWbPlNyadlYuIyTbbem3Zw7gqxn4fg9yDBN/5f+LIyNUUOdJWHEZvGM3B4QhRivArQ9j6rdMXTZDXszG33bsZBa/odZUl2umRal9RRjYgclS4fv/rGCg5lf7wh25257/7YQUWlMbg/Km7wqz5N3mVnuNjqXq+MddRJM4vSx7692VgCltEDPhFR/gUap6GbGAzajH39W0yyKxM8trYkdYhwkZHxENYvjSt2Ql3yCD5+fSFIVSoMDSvCaaFVEGIBJefsY8bxVttsvc7w/Af36xfpoibNKG4J7WCE0kh3QLPWBX9CPcaGCh16ewFkIJgRY9gtharIcAIlUEZfo7
 CbcsFDLu
 zAGuHjYbAdB1S9F4puI6z/Oc3D5myHP2gYZ8TMLXB5ExaLkZJi1/ujWY46+Vu7Ds60it6/XxuPxD2sU0b8AQKmqTBqhbsyZZKpek51s+6qNOwC0bmxH3JBD5z9fvdJdSxUoibWRFIkp8XFG4XOETcqWPF9wCDn0itD82cdmHEIYpu5aaMdXuKgWpykqiWFPVfKUHqq6JwoQR/hObpLVA5FQbbx+7HGVGNTCKhkd+L9vLHKwmZuyIZdQ8Srddim9Z5WZotcBT1xUp6H+OsVMfwjCFbPD7F3LF8D5KsZhYK5ol6WgeNFaAu01xWriZFWqjpbWioynaSb/RlOoqUumJljo1U8CyVVdiE0PEso0PIhSLaLOI/sn/2CRxNUs6Y5emmDd2nqxaYdtIwIuzp8yS9eDRILNDvRXKFHdjHdFoCC09uBq0ahhEeuDT2TVlZtRY9SCuKU3hF6z+xwvfsnXujmlg9zMqeU0TuKlMnf3uofr+zsFlWpqh0Gl0KaJ5XANW2fsTe6rUOcDRHJEs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Most kmalloc family entry points end up performing __do_kmalloc_node().
What it does are roughly two phases. First, selecting the right cache
via kmalloc_slab(). Second, performing slab_alloc_node(),
kasan_kmalloc() and trace_kmalloc().

__kmalloc_cache_noprof() and __kmalloc_cache_node_noprof() already have
the cache pointer, so they both opencode the second phase. Add
___do_kmalloc_node() for the second phase, called by both of those and
__do_kmalloc_node().

Make it also inline so the whole kmalloc fast path keeps being inlined.
An attempt to not make it inlined resulted in a visible slab kunit
benchmark regression.

Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
---
 mm/slub.c | 35 +++++++++++++++++------------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/mm/slub.c b/mm/slub.c
index 145a32c334cb..ff69988204c1 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5512,6 +5512,19 @@ void *__kmalloc_large_node_noprof(size_t size, gfp_t flags, int node)
 }
 EXPORT_SYMBOL(__kmalloc_large_node_noprof);
 
+static __always_inline
+void *___do_kmalloc_node(struct kmem_cache *s, gfp_t flags, int node,
+			 const struct slab_alloc_context *ac)
+{
+	void *ret;
+
+	ret = slab_alloc_node(s, flags, node, ac);
+	ret = kasan_kmalloc(s, ret, ac->orig_size, flags);
+	trace_kmalloc(ac->caller_addr, ret, ac->orig_size, s->size, flags, node);
+
+	return ret;
+}
+
 static __always_inline
 void *__do_kmalloc_node(kmem_buckets *b, gfp_t flags, int node,
 			kmalloc_token_t token, const struct slab_alloc_context *ac)
@@ -5532,11 +5545,9 @@ void *__do_kmalloc_node(kmem_buckets *b, gfp_t flags, int node,
 
 	s = kmalloc_slab(size, b, flags, token, ac->alloc_flags);
 
-	ret = slab_alloc_node(s, flags, node, ac);
-	ret = kasan_kmalloc(s, ret, size, flags);
-	trace_kmalloc(ac->caller_addr, ret, size, s->size, flags, node);
-	return ret;
+	return ___do_kmalloc_node(s, flags, node, ac);
 }
+
 void *__kmalloc_node_noprof(DECL_KMALLOC_PARAMS(size, b, token), gfp_t flags, int node)
 {
 	const struct slab_alloc_context ac = {
@@ -5671,38 +5682,26 @@ EXPORT_SYMBOL(__kmalloc_node_track_caller_noprof);
 
 void *__kmalloc_cache_noprof(struct kmem_cache *s, gfp_t gfpflags, size_t size)
 {
-	void *ret;
 	const struct slab_alloc_context ac = {
 		.caller_addr = _RET_IP_,
 		.orig_size = size,
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	ret = slab_alloc_node(s, gfpflags, NUMA_NO_NODE, &ac);
-
-	trace_kmalloc(_RET_IP_, ret, size, s->size, gfpflags, NUMA_NO_NODE);
-
-	ret = kasan_kmalloc(s, ret, size, gfpflags);
-	return ret;
+	return ___do_kmalloc_node(s, gfpflags, NUMA_NO_NODE, &ac);
 }
 EXPORT_SYMBOL(__kmalloc_cache_noprof);
 
 void *__kmalloc_cache_node_noprof(struct kmem_cache *s, gfp_t gfpflags,
 				  int node, size_t size)
 {
-	void *ret;
 	const struct slab_alloc_context ac = {
 		.caller_addr = _RET_IP_,
 		.orig_size = size,
 		.alloc_flags = SLAB_ALLOC_DEFAULT,
 	};
 
-	ret = slab_alloc_node(s, gfpflags, node, &ac);
-
-	trace_kmalloc(_RET_IP_, ret, size, s->size, gfpflags, node);
-
-	ret = kasan_kmalloc(s, ret, size, gfpflags);
-	return ret;
+	return ___do_kmalloc_node(s, gfpflags, node, &ac);
 }
 EXPORT_SYMBOL(__kmalloc_cache_node_noprof);
 

-- 
2.56.1


