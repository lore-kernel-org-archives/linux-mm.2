Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA68B606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:28:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Yb+G7mY1
Received: by kanga.kvack.org (Postfix)
	id 237096B05BB; Thu,  3 Dec 2026 04:28:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1E75C6B05BC; Thu,  3 Dec 2026 04:28:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0FD436B05BD; Thu,  3 Dec 2026 04:28:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E20AF6B05BB
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:28:08 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 664B1405DA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:28:08 +0000 (UTC)
X-FDA: 85502145456.11.D590C45
Received: from mta1.migadu.com (out-34.mta1.migadu.com [95.215.58.34])
	by imf23.hostedemail.com (Postfix) with ESMTP id 8E57F140006
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:28:06 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Yb+G7mY1;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.34 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796290086;
	b=ABm8G7sFIqeSBDAQd+nBHX8fnJio6R6MlGPuTvHFhXvox+IJPMbz9VD6tbd87PYh5mTSrU
	oESWXIfVbgmnPiw/Hcf4FaYf4jSBR9Ze3p58TuoT4qv5YpvhTFNIABvM8UpZhS/12v7Hkd
	4OUmAfv7X9+Q3brYqGQVw5LXNZwFt4g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796290086;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QBE9tVogzCHY6Gnkecz3fAM8G85tlH+gMP8PI0ZbTxI=;
	b=6PNwNPHXdiiJIzl+wg/9cVlVbfw8+OtltngpTh7WQgrsrLCIn0TGgr/k8t5tO/vB7JWjYL
	qmvdGvY/m/ylGfeIgVQegLSzVKN5wQTTzU8eouVTdNjhqG/aCnB5nkOG53q8cgZ3N5jRMM
	W4EI7ipNGEgf5lXDkQhxPbLyEWl2Yek=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=Yb+G7mY1;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.34 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=xUnXIdFpVLe+8UNXXbmSiIFQ7IyBhOzyfrFH0dC+05c=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796290085; v=1; x=1796894885;
 b=Yb+G7mY1iAerEVWTqnwxR9po0Q+0yt6k2MXGVLoEWpmL+EiVQxhph80f3cV5wUxFefkm8TeK
 SobSNnvVxYRSIc2x6HBV53xS43U3KaKZRbTs1I/N0LqGRb9F72CYPIlOtsRAi0czb+bBXIkAP0h
 5e9PXHppuejIhiW0KxibzyBw=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 0fabaf45938aa5d0;
	Thu, 03 Dec 2026 09:28:04 +0000
X-Mizu-Trace-ID: 0fabaf45938aa5d0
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
	Hao Ge <hao.ge@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH v6 03/10] mm/vmalloc: fix a typo in the __vunmap_range_noflush() comment
Date: Thu,  3 Dec 2026 17:27:21 +0800
Message-Id: <20261203092728.157806-4-hao.ge@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261203092728.157806-1-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 8E57F140006
X-Rspamd-Server: rspam12
X-Stat-Signature: zga1db8n47ynr3d1c3wdwkiczmbsr91f
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796290086-841940
X-HE-Meta: U2FsdGVkX1/ansXAR0vpmkMvy6LHcZKP9Yfk5uFEno3LAiLI18ZLfDwq/1S4uxrHSwMKifB383KZGp9wkK7aZsI7pojL4cmJtx08h6zLgHeH3qMPLVaLfS6nESKiCEBPrX3CK4t3CBF9JUu0KkkEhDNqwuX801qdBGJ4cCDlit8NoDMcJZCUzMJz8W44HJq2O1y1LiEo33tpMz9is7jESjbiAcQJP59ICw+hRn8/YNqyEM3qhZkh+dlOKXySIUjapnqmYERwAYtzhrsi15nb02bQrM/dypGtbvmB/v69jK9ZNkVY2RCoFeRoZ4WheBcdilkGQozQNMgF5qf0Oo+5iGeemqqg+3E848ub4hZT44GbGZiFHLapvz9OOfykj4l6+S1bJ8Srt+K2nI8KsFSbxHoXtcnTYOsNDV+Tt8QrhDiUGckgrWR5eFYT46bb4rsgOaGOFiZ6YX0LmU5pWpw7dslwHGEa/KVbStqiUVSk5eDic7YHSvBQSb/gZ05a5QvzzsQdHg8yIfgAugZ6ZFk6J+a6iQk4MFHhf8ecOdHvCfiOmkrKen5UHh9E1Ih4LQWUofxLJlID6FXD63XxgZ9X08F5XvRy1twcscNtfHVzlwOdBSlMH3KMGx8OIi8+rm5LVTuHXcfwjIw48vae1Lt8B8Re52JWrnsfRZVghTZw1YF1B8z94YlcJdHTgdxwZOtrceE3rYbTXAX7tvmH8ooKHn5qN4amn2nZZwktnjooM5S1BxJwuKpEv/oNNKt/fY8rwTtCdb+AfCaoFkRliD9zYgCYMRCLU5qAHvSEVD0ZhJH2nhjwR5veVXuhCFVRpy4Y1DH17HGucioNNu6y//CKIDavOYylErxhCs2JZ+pE48QXEgWPnZW18shomAxNewNY4ai1vcJFOcJqqQ06q40DdB2NDWdfz58l7g/IBXhGcMTfalshk+xT2+3nZePlfP2HmcJT+uSKFse5tSp/H1w
 acmVHdaR
 iaCfLGhus+L/4kQwc2QCJs/wEYqRTXC8cy2/i7h/iAyInW1uSjTOBEr6LS/x1JTb7/Gk+PuMHDU+VVipq18mg63svFig7xIg1GRrlX8uy/uH6PA0m6wwHOgsfneG4erRU91h9PVhNPRsNxTMpmDDQ4M8259Si7JwdqNq4aLe8R34m9hYeAQ8OQRGEGg3r0+IT4cTK00PSVk7CboJXtDk6nPVgwYF9H+8hnoOsyt57c3qlp+kBjithXJ7Y2B71JLRviDaknd0ZX72/KdJztq+LaTWrgvVlE8pXXz7yxOUmGaXT2J/o8Z6nz6ZKMe3nfZgZKMBwqB7Axh30aTKYh4lKmAsdID+Mm7Q8EWNofRMP/6pmzSFnE9FP+AQjq63KO9jnLIIFTy1ZTw5Lkk8nLfe8N1Is5vn5LB+vcpUhSwVd9mFaAd48Zwg1zJitr4kMxPet29rf+iSLEqjKGiGFXFcMfOsBRetXsUJry4GSZtmqjZUDleAR5bhUx9Q/DKfjtw9s8ncz5wxQ4R8gWq6G8hRx1rBMfXjSDWrZ4xx+EKzL+vKUAx60OsjswLFUP/UTYaQF4DJUR6N85TLBjnQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The comment asks the caller to call flush_cache_vmap() before calling
this function. flush_cache_vunmap() is meant here, the old comment that
commit 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range") replaced
said flush_cache_vunmap(), and Documentation/core-api/cachetlb.rst and
vunmap_range() both use flush_cache_vunmap() before the page tables are
torn down.

Fixes: 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range")
Cc: stable@vger.kernel.org
Signed-off-by: Hao Ge <hao.ge@linux.dev>
---
 mm/vmalloc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index 1fe81a7e617b..1580b2c72727 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -506,7 +506,7 @@ static void vunmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
  * vunmap_range_noflush is similar to vunmap_range, but does not
  * flush caches or TLBs.
  *
- * The caller is responsible for calling flush_cache_vmap() before calling
+ * The caller is responsible for calling flush_cache_vunmap() before calling
  * this function, and flush_tlb_kernel_range after it has returned
  * successfully (and before the addresses are expected to cause a page fault
  * or be re-mapped for something else, if TLB flushes are being delayed or
-- 
2.25.1


