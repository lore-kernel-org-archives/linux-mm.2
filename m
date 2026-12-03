Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 00094606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:28:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BBIeFYWW
Received: by kanga.kvack.org (Postfix)
	id 19BB36B05BD; Thu,  3 Dec 2026 04:28:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 173D16B05BE; Thu,  3 Dec 2026 04:28:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 064FD6B05BF; Thu,  3 Dec 2026 04:28:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8D5456B05BD
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:28:27 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7BD3014060A
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:28:26 +0000 (UTC)
X-FDA: 85502146212.23.16F6507
Received: from mta1.migadu.com (out-51.mta1.migadu.com [95.215.58.51])
	by imf22.hostedemail.com (Postfix) with ESMTP id 965F5C0009
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:28:24 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=BBIeFYWW;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.51 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796290104;
	b=jcw9zZnFi0fZc84JVyEXxdik7p5If8IljQ0O1FINUqx4+cofEgG0rtkfkeMQ1++uwX9nl0
	k1sAzKniGnih6C6Bw3nsKh+dzSu+t2eVo5ISiD4RKdDWNZATvNEoF1k3/2Q4XfBVHKUJ3g
	DCcTW+diilmKM0ej1V6o5h7U9bph4fA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796290104;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=M+evWG/63QBE6R7XD6hiSfccW7TvajfNYVTQFXmJ7Ls=;
	b=g1yWTTE48QEYoTicx71HNhNVWI8/fIWNOisyOP+rWqA+qP3459MuZBI4Vrsq+y9W4dcQQN
	FAg20WJwAJnfADI0O9MY4vohDNtAIU19bZxfPsQqJ+AORLTZ4JCXmFX6Eacl//f51JcAYa
	bcep8Zl4gzfZtj4nB5K9jJ/AtuaM0Eg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=BBIeFYWW;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.51 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=6Mi+0u23xsVdSjBq24HtTXMEXqisINadv1/CQaRj6S8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290103; v=1; x=1796894903;
 b=BBIeFYWWUCW2hIyrUamSpK2jc7+vt0Ld+tHRIboAmTLdfS5JWiRZqOQBKhG8ZJly21XoSxYD
 PY349KCFK8+zWmB60HD9+VVDN2G86ODubnqtsipZSruiilDhy4CAdct7oKd/la2z0MNpb/ygnsn
 3jsS7+0A1iZnrt4bVhkH2Fqg=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d7f22b47149df17d;
	Thu, 03 Dec 2026 09:28:23 +0000
X-Mizu-Trace-ID: d7f22b47149df17d
X-Migadu-Flow: FLOW_OUT
From: Hao Ge <hao.ge@linux.dev>
To: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>,
	Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>
Cc: linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com,
	linux-mm@kvack.org,
	Hao Ge <hao.ge@linux.dev>
Subject: [PATCH v6 05/10] mm/vmalloc: reject an unaligned range in vmap_page_range()
Date: Thu,  3 Dec 2026 17:27:23 +0800
Message-Id: <20261203092728.157806-6-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203092728.157806-1-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Stat-Signature: 1s36s37zs7cpqz6rgyyfq97itu114p6p
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 965F5C0009
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796290104-529928
X-HE-Meta: U2FsdGVkX1/jWPlgX6YyEeHrLeVp3MAveGy07gpBP934Nye8jXWlDFjszUmkq0ry1ZMkC419VnfZACeqakYlXA1TxKtajEDbak4wOuNZbTJmld8KiVoHAa8UPhxqc4aggnVkw3GCmqf/BVMudL9GGK+vH4IT12tIAeFz/W2xGi38znPtBG+KS3mAL03uhsUduL/CXA0uAzolBovtAk43O2dsxXC5uRu37acCWtEouH6nKRs4ZRsJCqCpOM8K5iCVg92qjknHzfHo70XzjZ8qx/JBSnC5kiICeNhsk7yMMYZ63A5Yc6eYQ0OmXX8QmxNxs3mYiq7mDPkAkanm2/LNAonEQ1fTUtRTYGUVUUTn07f0G6ZZdKi2e1Ozs3P5pLSU9ll/lGfZWw/7M8g6MwCS+eYANIAdzniJT7Bygm7Hd4TjKrRrEf2gyQD68qbgsAHU1vAAwRJ8hCblMr5nxArhOuVJdfm5xWZ/GInNGb12NtZbdhgZz40pntqdLseUArErDdNWNmdn6o8DIVmD3vZDK3Gm46psS9HbZyH/H8uxcw2rErA0XVM8rGbs1K6WSYFnwy2Myuw2ZA8+ioP/5qUCmHgACJy1iB4pwPsxSSlBvHNFXp9Uzvbp009FOdLGQ6ttVj+SJgnmF+OkdjuHAitj+YhkUgv+Zh0eZ2oF9RwxEHNlENi0sKFy2H4jDf5dy9zjYDp/BL2yuLS/P6WtoxJJ/3gBfmOefzRi5P9WMbrApU/I0aECQKLjL/CGjHr2BQLUruzm8HpC5MA8XR1S6fIRKcgAVHM0+8yI89TlMCtGKKr1GP6c9SWXqD/nnEhN6+0TXun39G7BV3hdXh8ebkCRvUiwa6S8ld48Sj2mc66jr3UoQ1anzvO6XU+Nrr8aRDRoa8mfsaTh8yBjVqsy59gUWEGEG/XHMWql/YiAWrnfdxCKUbEEI9FNQbPv3irRNA2JKUP8Zt3Q/+Ycyz+hGGj
 v8lmipFg
 EiXmz+crQamyLExj6HwVYe+7vfrt1NlXcMBDq8JeJYnnP9J10dCwTwsuhjoccxCbxcV4D3o8ejbbb77QI1d18hqQEKs0InClt5xtSjz8f8c0cJAWhXHhnHGf0txmRl8JuNQjTWS9/Oxcr5AA+YgyUcU/dDjs9ST5y3yZFQ0Y/1QfyXPNCMLVWKWLCmIQdIkRI03fdeCCUmciTSg6LzWsX4dEMJHT3ipW/F/ChAS5x3aN1uSwVjmHDkjICUKf6ByksuSyjsGl+NmC/C3FnPMnOJ40c4VezFgYShCO8z2c2qsfcqrc7E7G/vkIlz0GHNGnbTjdsyXD4OwIsisPHSb8UDuJI+ovhhph6R7jNsNtHR85+veNhgnF/NpIf5jBrZRKo4g7qdvavGgQkh6PZQUWDjrrEpyBLFsKXeqiQ6NZRiMief7eeuIHG+5Vf4wC0dw5TrKsNDcnCPfQnOSTY0VGWpGx1OYGSv0Yw4aV0TRNmKGrSsKllQV0vFdqHD01nLbYIUn+0PUPJPn7hYsEIq2F3HYw/mqAQ/TmlM0cjpGFfGatDF8jCWr5fKOad2G2n0vhWQKk/CBhgnssagvgQQKyuZoFPpqDI7nkSbdzNhQmo0VUWgJlMM622Wpq55aKnx/VXuKkeqyiVLnyGj4OKGjNCv3qFKAzbPbCw+LN9
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

commit a739e6b557af ("mm: vmalloc: WARN_ON if mapping size is not
PAGE_SIZE aligned") put the check in vmap_pte_range(), which is too
late, because the upper levels may already have installed page tables
for a range that is rejected anyway.

The pte loop maps whole pages and stops only when addr lands exactly
on end. An unaligned end lets addr jump over it and the loop keeps
mapping past the range. An unaligned start maps the page below the
range and usually misses end too. Such a range is never a legitimate
request.

vmap_range_noflush() has a single caller, vmap_page_range(). Warn on
addr and end there and bail out with -EINVAL before any page table is
installed, and drop the check from vmap_pte_range().

Suggested-by: Suren Baghdasaryan <surenb@google.com>
Suggested-by: Dev Jain <dev.jain@arm.com>
Reviewed-by: Dev Jain <dev.jain@arm.com>
Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Reviewed-by: Suren Baghdasaryan <surenb@google.com>
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 mm/vmalloc.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 1580b2c72727..081c672f63ee 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -125,9 +125,6 @@ static int vmap_pte_range(pmd_t *pmd, unsigned long addr, unsigned long end,
 	unsigned long size;
 	unsigned int nr_pages;
 
-	if (WARN_ON_ONCE(!PAGE_ALIGNED(end - addr)))
-		return -EINVAL;
-
 	pfn = phys_addr >> PAGE_SHIFT;
 	pte = pte_alloc_kernel_track(pmd, addr, mask);
 	if (!pte)
@@ -369,6 +366,11 @@ int vmap_page_range(unsigned long addr, unsigned long end,
 {
 	int err;
 
+	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
+		return -EINVAL;
+	if (WARN_ON_ONCE(!PAGE_ALIGNED(end)))
+		return -EINVAL;
+
 	err = vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
 				 ioremap_max_page_shift);
 	flush_cache_vmap(addr, end);
-- 
2.25.1


