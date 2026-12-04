Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0235606A330
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 04:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=HvhcgQA4
Received: by kanga.kvack.org (Postfix)
	id A066F6B05CB; Thu,  3 Dec 2026 23:23:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B6566B05CC; Thu,  3 Dec 2026 23:23:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8CCB36B05CD; Thu,  3 Dec 2026 23:23:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 526FF6B05CB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 23:23:58 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C01551A0257
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:23:57 +0000 (UTC)
X-FDA: 85505007714.16.46DFF5C
Received: from mta1.migadu.com (out-35.mta1.migadu.com [95.215.58.35])
	by imf03.hostedemail.com (Postfix) with ESMTP id BB7382000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 04:23:55 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HvhcgQA4;
	spf=pass (imf03.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.35 as permitted sender) smtp.mailfrom=hao.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796358236;
	b=4JNfKT2EAHT8aAF1JZQLLxS82a9kE7vY6WRDwnvSualr0PphznS8w+jyP47gLxFfg8Ru+B
	Lopic/yiUAc8nA0LQ+hm3Vr4h6hl3/pPab9SCfxohSfhjnaSZ9Qy5jNHZOBex3X/+xWsFR
	UUuY878Tk6ilrRZg2LmQRHF69SBBkdI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796358236;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=EVaA7IzKJSTtBdKeUU1H/dKJIgvpYQLBcp3om1OIm5g=;
	b=kefMivT+HhSHaMxvuE3TKOVS74uLsBzovBMWZ3FWleTrTWJp3zbykoLTGxHp6B2mrLr8Sp
	Otkt3rDVNr/ry/udZkzvPk+AZoo3prVSgqTys8lx4ZsushfYOYHS4Vc74J/f50uawu6e4p
	jUH88UnWTcQcaXvpNJDndPN19IrNSzk=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=HvhcgQA4;
	spf=pass (imf03.hostedemail.com: domain of hao.li@linux.dev designates 95.215.58.35 as permitted sender) smtp.mailfrom=hao.li@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=IDxsB120BNtd2r3YX8vtmQ7V9O4ny65uVU79CZNB4/w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796358233; v=1; x=1796963033;
 b=HvhcgQA4ix4G3wiEUEsfBcRmPnmbHyNjDkFcFYVVBCfBWoCHFWMFtjgTo3dnqCkKv0qC6BBP
 ziIXLW1q/YqWLRvOqq8NWEv7FsYACfQ0KVo2N/CZTCIGW5pIZYtOMzfJ3dAXNaomjLkoxlOqnCX
 lHScG1y1dlBXQEYTqrBrqjEI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 3ad4d4d0b8078e2b;
	Fri, 04 Dec 2026 04:23:53 +0000
X-Mizu-Trace-ID: 3ad4d4d0b8078e2b
X-Migadu-Flow: FLOW_OUT
From: Hao Li <hao.li@linux.dev>
To: vbabka@kernel.org,
	harry@kernel.org,
	akpm@linux-foundation.org
Cc: cl@gentwo.org,
	rientjes@google.com,
	roman.gushchin@linux.dev,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Hao Li <hao.li@linux.dev>
Subject: [PATCH] slub: avoid duplicate trace_kmalloc() in __do_kmalloc_node()
Date: Fri,  4 Dec 2026 04:18:16 +0000
Message-ID: <20261204042323.94164-1-hao.li@linux.dev>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: BB7382000C
X-Rspam-User:
X-Stat-Signature: ss7wrbje53gx5ic6h5xpw18rot348gx4
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796358235-132810
X-HE-Meta: U2FsdGVkX192gD1qsqLzyMCHcZmai5WHx/3/RZ4Mw34MlZdodGMP2i2r68eGrYKWuAw3LPatCafsWTgWm6P6NOll4MVWzcVCaY/7NrAVmIVfiotXPqp/Va/9CD4uM6iPx8Yw9xSNNQiYvzvMDdmxj2FI0YRk52oi7ZguhzTybkGzOBiNFKF/KryLMHPVFbDTwoetsdrXkppJWlroJysD+DvwRbrX69VebLraCxsqrBv3/681GTBRvZnX9yUcGNhXqtWNwIMPreP9ZUxA8VvAmvh5ttqCW6whvAC8wD51nxndR50RbyWIzp5omAKdfbWmyUQj2oS99VBNKO3L8CNDTmcgDmgJCCRuCazDtFZ+kFVWBgiwqgo7INNwPimMwxJlLf8wPVNTuPSc6kZY46s+NazZFBDW65/tfqEY9bvFDSZegffDH6ikV416W/fEzFrZIXHCgSYbvphYRsepCh3hDU1SBDEee6FMyAxjDDCHttQZnP6n+Zty9qV1nBEXf2JCkV8uc/pGxkHv8EhXlgDvdTvtEOrHBzrMG6UMkRvw1Q10xnrNJMmvRaMzrwP8yklh294+/on+3oS+7ZhWMQwLHDgEWeXKtww+PdimATbMjgGVppGhsDPnO78kNd4SFJuE7Dq0n+sxzqiqI7pyBe3W6MYv+HQMo1GNDZ8lE5fd5QSSdoUcPw8OS3U/UaWf5/1+iOvt+30bpCnexI4+7ZOn1//dSbnBHH4iw9qppgeJiHP2MRbiJzm2E7Zd1KWmwfUonSMXp37Vh+CzVfUNB98E6XbmE6Bdt0Oh/x1rD7QgJWong6FMgygV1FkGwa/TiwpbH/afD5SywziYi9X9VO6MEdOfUKqqMgNOijFdklaxSElOJ0wl/wd1pcxrnOCq9juySyWnT/vMi4GU45+I5lqFRW7hVS56uAoqEB0JB1hAg1wNqKVaL0dftVeDRYyD7ZRUhEm1oOIWEbTKIPdL4XQ
 aVpwIMva
 6rcE3W9CCcFnvB/7eF24m3mOYf5T1m13LCKAE3wzMPBJX1d9aAFjxIBhJLPXX4LzZHkICY/lI4gEscOYFr2DRxHu5F6T9oNQSOvmUyYaRoer6lH9pfC4fdoxFMow70qM4uW3mW/MlbNuNBvEvjJN/fJ/y1r/Zvi9M3ZTO6/8qTtvXm7uy+lCt8wjDb4Uj2vwjWfL6M8nEJRAc5A33qFBDEM6Jd03Pk/7LL/XogC51Rwv/RfxtAxFi3iO4KZPItgottyHKAc+Lp+KwIIZ3mxwK7B3qEZd03DPe8vzXXLNNx0yGwU63p55pLjVXsQeFQiBAqa7EGyazoc0rAuW2fZ5bbyYBEnNxaDnUUOr520zYXtgWca+HU2iRz55Np+GlVPo2evp3uKODkujXPyfpqUwkhxs+ybHtntRTpk7IkG7OHLsCck+MCyf6AammTmiqQGzF/871XTSl+jW2ON80nq7ZwnqjcBk2+poxqIbCz/2Al0lYK48=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The call path __do_kmalloc_node() -> __kmalloc_large_node_noprof()
results in duplicate trace_kmalloc() calls.

Since __kmalloc_large_node_noprof() is a thin wrapper around
___kmalloc_large_node(), call ___kmalloc_large_node() directly instead.
This skips the trace_kmalloc() in __kmalloc_large_node_noprof() and
eliminates the duplication.

Fixes: a0a44d9175b3 ("mm, slab: don't wrap internal functions with alloc_hooks()")
Signed-off-by: Hao Li <hao.li@linux.dev>
---
 mm/slub.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/slub.c b/mm/slub.c
index 5c33d1247060..5399f636be9f 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -5516,7 +5516,7 @@ void *__do_kmalloc_node(kmem_buckets *b, gfp_t flags, int node,
 	void *ret;
 
 	if (unlikely(size > KMALLOC_MAX_CACHE_SIZE)) {
-		ret = __kmalloc_large_node_noprof(size, flags, node);
+		ret = ___kmalloc_large_node(size, flags, node);
 		trace_kmalloc(ac->caller_addr, ret, size,
 			      PAGE_SIZE << get_order(size), flags, node);
 		return ret;
-- 
2.56.1


