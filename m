Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CCEA606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hCkbnE5g
Received: by kanga.kvack.org (Postfix)
	id B7F1F6B05B4; Wed, 30 Dec 2026 14:43:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B28206B05B5; Wed, 30 Dec 2026 14:43:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9EFA96B05B6; Wed, 30 Dec 2026 14:43:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 656126B05B4
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:43:50 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C0DF0A8922
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:43:48 +0000 (UTC)
X-FDA: 85601674536.28.FECD5BC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 1EF83A000B
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:43:46 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hCkbnE5g;
	spf=pass (imf15.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798659827;
	b=gmHXwRbcYQaeVUSSiqW7NCh65HVcBalE3qOoBZ/urhFtKB1ncIbNO1+WLaq0OPwS7wGpug
	x41Qlv7P1D1ykN9OOXJryn1orf1wdBF5pDEl6yCC7BIX15n1895HWr/I8pT5z9Vo8WzBQu
	MfytRfgdK8bfxU3BqImJ+wHfxQPaH9o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798659827;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FRXRA2N5uJsyrJsQ1IxaCqMDlb6TuFb2P9dT+EIg9BM=;
	b=ZQ0D5e/1ajN4bF9n2EDmF4X9+dLRLrJugmeqOSWIyjGnAO6SrflARWMAxv44uo29hz1JFg
	XVRbeQo2JZfiJdIT68W4T7eYWA8Z/IBVS0sCBvCGWqmiofl1HuKyXHY/T6bKStgjgb9v27
	K+VhI5HIYIxXmk1jK0uPHTZTwIlimXU=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=hCkbnE5g;
	spf=pass (imf15.hostedemail.com: domain of rppt@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AA7AB60106;
	Wed, 30 Dec 2026 19:43:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A12D61F000DA;
	Wed, 30 Dec 2026 19:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798659826;
	bh=FRXRA2N5uJsyrJsQ1IxaCqMDlb6TuFb2P9dT+EIg9BM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=hCkbnE5g1CpssB2tfBRqla8FOz6R8S1milGX0FqlOQtsfPK8s/MaH7Non+9U0r1r1
	 s39sZOaYSpWG0S2buPIg0xQ2sNBfXxJM1dkLOr22uEdpKMQ+OjwvUk7Z+orzclVPH/
	 7FDcsmieqQJ5WMtMMwu76PB4ZX8ejdZy/Hw/h94y8vNHLDKf/V679wLg229aTZMQ6B
	 wcNDvu0NEpXURGu+OGFbj4W/IsfjZNpfqCM6lupat2fQzLxCVGE0qFWihYtFAhU4sP
	 QHz0/g94zrkyaEw4njLkWIXhJuvwVRpJ1V5v3bw5rCH5o+En13g/xgegKntjsXuNzs
	 +MyT0Ta88AIcg==
From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Date: Wed, 30 Dec 2026 21:43:16 +0200
Subject: [PATCH 02/39] mm/page_alloc: make alloc_contig_frozen_pages()
 private to mm
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261230-mm-drop-unused-exports-v1-2-2b0dde337b57@kernel.org>
References: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
In-Reply-To: <20261230-mm-drop-unused-exports-v1-0-2b0dde337b57@kernel.org>
To: Alexander Potapenko <glider@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, Gregory Price <gourry@gourry.net>, 
 Harry Yoo <harry@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>, 
 Lorenzo Stoakes <ljs@kernel.org>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Michal Hocko <mhocko@kernel.org>, Oscar Salvador <osalvador@suse.de>, 
 Roman Gushchin <roman.gushchin@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Vlastimil Babka <vbabka@kernel.org>
Cc: Alistair Popple <apopple@nvidia.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 Brendan Jackman <brendan.jackman@linux.dev>, 
 Dmitry Vyukov <dvyukov@google.com>, Hao Li <hao.li@linux.dev>, 
 John Hubbard <jhubbard@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Marco Elver <elver@google.com>, 
 Matthew Brost <matthew.brost@intel.com>, Mike Rapoport <rppt@kernel.org>, 
 Muchun Song <muchun.song@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Rakie Kim <rakie.kim@sk.com>, Suren Baghdasaryan <surenb@google.com>, 
 Ying Huang <ying.huang@linux.alibaba.com>, Zi Yan <ziy@nvidia.com>, 
 Christoph Hellwig <hch@lst.de>, cgroups@vger.kernel.org, 
 kasan-dev@googlegroups.com, linux-cxl@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
X-Mailer: b4 0.16.1-dev
X-Stat-Signature: e489ohxpfirbm9p78smeukmniuetxhrf
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 1EF83A000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1798659826-718722
X-HE-Meta: U2FsdGVkX19pSm3AM0qm5rJMwJuxWvkgyuLfNLSWTafryJuhGDGoqXTzxBgl4yALo4FJDjOznt5qJNDuts/uj0E/NyL/4o/7ihgeViFetNXsOOxhbx+w02NeC0LUjMoxFvhFeXGRhYcgtZ/1IUkwyKG1oNxPWxOiC1Dy23pKoEfOnMybkNma/ghUcaG8X6iFIGUgBzj+5nIBwKWo148LWcfMs5EhXnXSdOyNwJ31CMj8XinD9QqC+iVqrdR089Z1gX8ZJOShmq6xeljQw2MVGmeTAr6DYtmfl4FobqUeNTOkifryygtflfo/ATcreuaI47UY6f8PiWpwc8EcQZoSzlO2kn6cj2i07KtDfWYDzLJzWHT9O44pgCPFSnawWK9FlYZwiqQJ/KIGt3Wd8IKkfQl890mOXVFxf2XcW2c8QdkHesW1vVkfIypW5ca55FFQXf269ksuFgOj2eMuF8fO4mX8RqDxVeNJfqBpgZvkmtuiXn6wHaQptdiPSMi22fXwyFibs0NC1vN3xa1ngjq1JMehjtwLu0Y8KSSLTy65qBO/oNZjd5w6aTKI5x/jiJlrmWyIqTq3o0fAAaa93G4CSm56cDqwIciABmxRancxxjXPfg+aURMF2shOtunypJoa7qdfg1nbObmSuEL4FAv74K2LLFAMu55rWcONh9x9EB9mO1V+6a1DIVnjUAacjVaQ395XH/5yF4hDHsBvDs1jSYaxd34Zrhvrl7FSc5Zz3xGvhzzGA9HCgvpI3zKekfMc3+8ZJ0rXZ9WuYjVY+bZfYf6fEeACGlPU+SabQpfl39cwlMrPjFrFyXBtSWO72bAUArgN6eNhEpid+EPi75a4Mf/zdKOFEwUiGgQiTNA9ZWODY2ghAozffKtPWXTK+w7kDe/GrwGZxYyBVwBhXcs1GuFDp4aOoKESGxhkzWVLbNnTConEb3puFfMyHzeASd/OwFSxG1M4bHaEe7M+CCs
 fHG1jzxL
 3pegMX1n/VI8UebV/dBoFSd/Vb6tQUcWkUWDPOZUE9zMauKp0AMH5WqMePUEK7z8bkRCTp0BBKAbOwVYLMabBuk1I0T1V4WvlUnMqsyrpe3OgfLRUrBjAfQLr1wI1bgPiPOkPIFjtsFG2q/nFXfE/X2Ly8jXklTulYRHCz1yLPm5d2chkqWuKIAixW0N+fyw7d0m12zqKRSKQMj5oYl7a96k94yHWAVtAiXyCevQ4kc0P1fTY1UjRzvfKyiMhWxq4VjI/N69MYCkqS+3nYdXVIMsmqn0sHwKQI4GVVbx7xGaD2NOih49HHaTNTzrpM8VtupnbYM8AHL4Y0xx+SNgcPwF9vzPCgzA0NoAQh4+bkLieZ7penuXKQ0onl1VdrW7OcsfDnbkC0I0qQ0cAW7ncXqmuj4xNV5Cb1Tj1IeO12C7rI9K7fCqyGd/bJw/padeH65ennsp9CP69uhWfwUq8jJUDGjHK889NN6CvIn+UrVWKtgkCCVI8kLMJBz+lCGPvAaXVG9eh1tLDYS/WCIOB3gmLu1gKHk8J4wyQ1vXRnq64B3OGInxYdvCTrdNHXuKpVpCKw+0cFRDDiwjhXIQZByfzKw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Only the page allocator and hugetlb use alloc_contig_frozen_pages().

Move the declaration and its allocation-profiling wrapper to
mm/page_alloc.h.

Keep the declaration under CONFIG_CONTIG_ALLOC, like the implementation.

Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
---
 include/linux/gfp.h | 5 -----
 mm/page_alloc.h     | 8 ++++++++
 2 files changed, 8 insertions(+), 5 deletions(-)

diff --git a/include/linux/gfp.h b/include/linux/gfp.h
index 63a7654c725fc..4d49bb2603224 100644
--- a/include/linux/gfp.h
+++ b/include/linux/gfp.h
@@ -398,11 +398,6 @@ int alloc_contig_range_noprof(unsigned long start, unsigned long end,
 #define alloc_contig_range(...)	\
 	alloc_hooks(alloc_contig_range_noprof(__VA_ARGS__))
 
-struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
-		gfp_t gfp_mask, int nid, nodemask_t *nodemask);
-#define alloc_contig_frozen_pages(...) \
-	alloc_hooks(alloc_contig_frozen_pages_noprof(__VA_ARGS__))
-
 struct page *alloc_contig_pages_noprof(unsigned long nr_pages, gfp_t gfp_mask,
 		int nid, nodemask_t *nodemask);
 #define alloc_contig_pages(...)	\
diff --git a/mm/page_alloc.h b/mm/page_alloc.h
index 5a5a90907ec18..622385eb341f0 100644
--- a/mm/page_alloc.h
+++ b/mm/page_alloc.h
@@ -262,6 +262,14 @@ struct page *__alloc_frozen_pages_noprof(gfp_t gfp, unsigned int order, int nid,
 void free_frozen_pages(struct page *page, unsigned int order);
 void free_unref_folios(struct folio_batch *fbatch);
 
+#ifdef CONFIG_CONTIG_ALLOC
+struct page *alloc_contig_frozen_pages_noprof(unsigned long nr_pages,
+					      gfp_t gfp_mask, int nid,
+					      nodemask_t *nodemask);
+#define alloc_contig_frozen_pages(...) \
+	alloc_hooks(alloc_contig_frozen_pages_noprof(__VA_ARGS__))
+#endif
+
 #ifdef CONFIG_NUMA
 struct page *alloc_frozen_pages_noprof(gfp_t, unsigned int order);
 #else

-- 
2.53.0


