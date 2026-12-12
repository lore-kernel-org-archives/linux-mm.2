Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 07C84606A31D
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 01:11:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TPzHcxbC
Received: by kanga.kvack.org (Postfix)
	id E5F166B05B4; Fri, 11 Dec 2026 20:11:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E368A6B05B5; Fri, 11 Dec 2026 20:11:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFEA96B05B6; Fri, 11 Dec 2026 20:11:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 917F06B05B4
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 20:11:47 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DEDEF1A0B61
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:46 +0000 (UTC)
X-FDA: 85533553812.13.6A4EEB5
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by imf01.hostedemail.com (Postfix) with ESMTP id 3041E40009
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 01:11:45 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=TPzHcxbC;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf01.hostedemail.com: domain of 3UJ8cawsKCGEM9L9MFTK9SHFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--namangulati.bounces.google.com designates 209.85.222.200 as permitted sender) smtp.mailfrom=3UJ8cawsKCGEM9L9MFTK9SHFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--namangulati.bounces.google.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797037905;
	b=ySEz3NXKtk0fb+bMdTpmCafvL3edqFaqrEljd7GbKB6BtogtVd8M6+Kx8d8CT73zWwcYjg
	RxB37b3nAY/oSCrQP/JypltrNZkUQXYudhFTwwVirfsYNJ1kpzhMxEnPdmzgFkyJ9VU3Ya
	06DDuJbCzCAR8ecYGnFSNpJrZYNUmFE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797037905;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HWHCtwjmIiERVsJVKjxFifi6JQyKGF67P896CQI9aRo=;
	b=yVxJdrCsqWgQ9hSgBbN2KMzLPfSXR3Vav1VjdLVQVxPwAk7SGuGnZovKUyAXQfbHLI8JDI
	nruzpZ+UJN40GtkvmOuJcK/XtuzAMj/o963LvanCFWDAoAapnWrekbE1D/1vOFK1MEHHcF
	SIElB+u6Ofzaxkc6avs+T73ahefZFLE=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=TPzHcxbC;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf01.hostedemail.com: domain of 3UJ8cawsKCGEM9L9MFTK9SHFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--namangulati.bounces.google.com designates 209.85.222.200 as permitted sender) smtp.mailfrom=3UJ8cawsKCGEM9L9MFTK9SHFNNFKD.BNLKHMTW-LLJU9BJ.NQF@flex--namangulati.bounces.google.com
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94a92c98adcso134339485a.1
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 17:11:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797037904; x=1797642704; darn=kvack.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HWHCtwjmIiERVsJVKjxFifi6JQyKGF67P896CQI9aRo=;
        b=TPzHcxbC9U/B4O2Si+fWUSKvOWI07wAe6Pcx8TKvsc7WjXVzr5jkMK1zjTRsE3LOJM
         enXvGYzo5nkaA9Fr53SATAhLUL/+6Pg7XB6UQZsakykkccx2pdBOuLjqNrc2u2sqEQ7E
         4hvEF8XoyfC9JK0a623Z2TnV/wyJBsnsdw5RVENaxoBZfbt/o6gxcVeBveuYWPiWueIW
         /aCbWddQ4fwxSMd+7OsxhV1VFPYfrLPjF2XLseDR/aFRoIQTR8Lxa+tu8Lu4q3ZdgOOL
         Rw2LaGWD3WM9zXvf6e9uBLbNaiw0UVCxTdjXw3U53hohwt19frlTbYzRIIDFnrooUoW7
         IZEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797037904; x=1797642704;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HWHCtwjmIiERVsJVKjxFifi6JQyKGF67P896CQI9aRo=;
        b=1uotVY66r93UG9QPmYGCyAwxUhI373jXgfVDlVtQFavz4Y7lKdcmi8LD+vgtnO/bdi
         ZXrwGAuCDb4mqpqVGkPeBwY5YQcQORvimfVmjOreVnYlhzuqPyB8E7/j3vIq/St7FKbu
         xdlNeVAojvCExcL40iPvvzaDBg/habOyPIsOKVGaL+V3VxfeXvPzUZOmZS9uqElVlJd6
         Cqvq4Bhq/NbDFIufkz81YjVRTvHhNNiGIqeRuS0V79VTjdQbDJ1dJqLw8pUmQoQSCbci
         H80FdgjuZefjKOP+TyyflD8Sv3DCoifXQoG7Vi+wF/+uEJFutQl/XFVWJJz0aK8a99kI
         BKBw==
X-Gm-Message-State: APuU4Z+7VYU+HMFVNlqIB8CXpfvgTFJkKxcDBExobXsISLxp8/7y1pa0
	PjBN34G/kl6fOXMadzTpn0dNQSgBuXDRNvR/jgoI9+tPe3YcmJyCGj9dU5wLZ+AYy2zAdMBb+YB
	Te6XGWj4rZXXbDhec+ntuIM/SPA==
X-Received: from qkch4-n2.prod.google.com ([2002:a05:620a:a884:20b0:94a:91f:7324])
 (user=namangulati job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:394b:b0:945:e177:895b with SMTP id af79cd13be357-94af876573fmr149180885a.7.1797037904206;
 Fri, 11 Dec 2026 17:11:44 -0800 (PST)
Date: Sat, 12 Dec 2026 01:08:05 +0000
In-Reply-To: <20261212010810.3436586-1-namangulati@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212010810.3436586-1-namangulati@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212010810.3436586-4-namangulati@google.com>
Subject: [RFC net-next 3/8] net: page_pool: allow memory providers to fall
 back to regular pages
From: Naman Gulati <namangulati@google.com>
To: netdev@vger.kernel.org
Cc: linux-mm@kvack.org, Jesper Dangaard Brouer <hawk@kernel.org>, 
	Ilias Apalodimas <ilias.apalodimas@linaro.org>, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>, Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R . Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Mina Almasry <almasrymina@google.com>, Willem de Bruijn <willemb@google.com>, 
	Luigi Rizzo <lrizzo@google.com>, Naman Gulati <namangulati@google.com>
Content-Type: text/plain; charset="UTF-8"
X-Stat-Signature: m5udkomkkkkau4xxnht86nurwrw9kbx4
X-Spam-Status: No, score=-26.7 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3041E40009
X-HE-Tag: 1797037905-773124
X-HE-Meta: U2FsdGVkX19Kwye0dd82MmV2gYvaOkUDcmtLrm5AsHEcqhjaR2rnxKsFly6v5F8fofX9Va61TqWccKV7OqGbrE27hbFZdmLBP8Qdc9qozylbJZpFHNq4JjRZWzX9vySQ9/QaLZ2wAfv5wKz5PVG3H3qAuclEbpBNNGjwpR0fqBTWPnuR8xArpelQua7HqkG43cej/LHpTJ5dVvMXFNY9Q9yfvmqBjCYB13RzwuuL4cphvooRl3aItBQTcpPaJVWNgdVdYhILgz0SWtgjyxZ07XmVwnahiJQ5FxwCKwJD4IvbOC3vtxWPCKG/fZ9R+jr7jK+msKHvLmMydzNooEPxeY6WuFNHQmwaHdAMI430z9jTd5MX4eC0EQdw9GbHr5uTQMKLiUfTLhiAtG3/veSxXftXKSpdYz4aaPBAmzAwrj1iAsQmNUA3qdg++PlVlPTA3HS0/ha7SsljW8NPuYTKJf4LSf+F01PhDlFxYv25fbo/dErJr52L1+6Qk+fHhKRDPXSTEDFdycBypBWnwO73jTbTcj4vYx+sRz+H1QvvDmfC+QJEwhy+k4BCV1oKCN/d7Cw65/z8alDO1sltCmIfHIbC5sQPPin8ne8fsZmIW+/On/OzupehO8fqRDHL3ODKSjgyrTCrUf8gjZi4tS1J8Ih/TgJYj4YarjDVp3+Fho7AF5WYns184715OFMQRZkZ5Vio1pYcFa/2lUawrr7YsM8mxmL/49xx1gsl7oZOfUaAYe75n7dyNLnVkL8UneHteT2hfpYhuXJQRUolfiD3HVV9zNl7yEZr3LH7fbq+Xtz6LR8+WWfXrzAPJYepWu94DfRMm2U3eMHHWa1N1Lj62EIjuhHpHIk/ruD37UN1dc725uKSCVSd7NDDSHLyTu3oPrqaw3jdkxe0n5TtViSA4cFdQmwN6mKcJk7PQhIE57dkUZm7qtZGg4I/ZPhPZalp5IcaSG8EeVENkG3dy7i
 XG1oB9nd
 snEJbcqUpM2uneM/J7+gv4wY/Xn75mldQ7+g4QuEpq4gzF4/os4EW9Zbc0wE6wkEYKSeHTaoFoRULIX/n65LOop/lASYMUlfMwvnUUtc9dfza6ltgL6mheqwuXuLeRJjEDjTwULgyZ5HzV99UJG1Kc1OavrdNjhbwe2Km8RT2vkyqwXkhYdCpv6P1ST1Z1n7+Ppc1OgiZ4uPMmEh8fd+J+ZPY8ukndSTziACGx3GPPezCAFBsGO6fN6A14jacmPTcu7UxHg0OH4b4b0BhxoPyucs4sa5mnqeuNatyEE01Uy0mv0QZpOXywIu7K+ZtaZYugLAN2cxzGMnCgu02QUEDJkApNH8QcbOT5rvdiQiPhJg2UI1wOg8+FiGhaYAnwJgU2CzACF9Ihmt18ywllVYaKe2ZtCaPqo8hSgOsqPP5pTkZTcGFKpFVKI8Ru0oCsS+2anHvQGPZwd8J7p1kWs9EizM2dAnw+eOv/afvP3qxDSFke7Jhzo4fxgrcjl0DqRq1KsplgjuAspOM8loIlPZC9qK5mtvwSNf9zG/iYBa5UntOx2ZJFRyTc52tx/JLUb6Xg+kMXxatW8FZVKUiB6MieCiUycjFyjDSyO6fTsrOa4Mr19Sokwb3M5bZFBJmhLAhWoi8Tr0m1Qm2BOsk9E5fiBs/KYwEsGVh3b6jqHD7nG8p/OD4ya2kl4MBGP4C9SQfzWB8bswSbyFQyk19vDggtKtN1HC/cNut4SAmYSWEPn3DHQtDMWZF1OAx2Jt46xK11F4rmQL9BLLJga+mfMM5azHSD6FoP5mkht4sAa4abkEmwF8M6zL1CkF4ZW2Ht/6raZzDisupz/h2VvoraQzgrhABvDJ++wH0BnfL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A memory provider that hands out ordinary pages may need to fall back to
page_pool's own pages when it cannot allocate from its own backing memory.

Expose __page_pool_alloc_netmems_slow() inside net/core via
page_pool_priv.h so a provider can call page_pool's slow path directly.
On release, when mp_ops->release_netmem() returns true for a page,
page_pool_return_netmem() now also runs __page_pool_release_netmem_dma()
so a fallback page mapped by page_pool is unmapped and untracked before
being put.

Signed-off-by: Naman Gulati <namangulati@google.com>
---
 include/net/page_pool/memory_provider.h | 3 +++
 net/core/page_pool_priv.h               | 2 ++
 net/core/page_pool.c                    | 7 ++++---
 3 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/include/net/page_pool/memory_provider.h b/include/net/page_pool/memory_provider.h
index c56c397dadcba..96244bb766022 100644
--- a/include/net/page_pool/memory_provider.h
+++ b/include/net/page_pool/memory_provider.h
@@ -19,6 +19,9 @@ struct sk_buff;
  * Per-provider custom logic must be delegated to memory_provider_ops rather
  * than handled directly in page_pool core code.
  *
+ * If @release_netmem returns true for a page, page_pool releases the page as
+ * one of its own: it unmaps it if it mapped it, and puts it.
+ *
  * @scrub is for a provider that maps memory for the pool's device and has no
  * other point at which to unmap it before the device goes away. page_pool
  * calls it once when the pool is destroyed, after emptying the alloc cache,
diff --git a/net/core/page_pool_priv.h b/net/core/page_pool_priv.h
index 430b97cd88dad..38b3c91ed84c1 100644
--- a/net/core/page_pool_priv.h
+++ b/net/core/page_pool_priv.h
@@ -32,6 +32,8 @@ void page_pool_set_pp_info(struct page_pool *pool, netmem_ref netmem);
 void page_pool_clear_pp_info(netmem_ref netmem);
 int page_pool_check_memory_provider(struct net_device *dev,
 				    struct netdev_rx_queue *rxq);
+/* For memory providers that fall back to page_pool's own pages */
+netmem_ref __page_pool_alloc_netmems_slow(struct page_pool *pool, gfp_t gfp);
 #else
 static inline void page_pool_set_pp_info(struct page_pool *pool,
 					 netmem_ref netmem)
diff --git a/net/core/page_pool.c b/net/core/page_pool.c
index a3bdf1ded3f00..54a22c72e4df4 100644
--- a/net/core/page_pool.c
+++ b/net/core/page_pool.c
@@ -608,8 +608,8 @@ static struct page *__page_pool_alloc_page_order(struct page_pool *pool,
 }
 
 /* slow path */
-static noinline netmem_ref __page_pool_alloc_netmems_slow(struct page_pool *pool,
-							  gfp_t gfp)
+noinline netmem_ref __page_pool_alloc_netmems_slow(struct page_pool *pool,
+						   gfp_t gfp)
 {
 	const int bulk = PP_ALLOC_CACHE_REFILL;
 	unsigned int pp_order = pool->p.order;
@@ -771,7 +771,8 @@ static void page_pool_return_netmem(struct page_pool *pool, netmem_ref netmem)
 	put = true;
 	if (static_branch_unlikely(&page_pool_mem_providers) && pool->mp_ops)
 		put = pool->mp_ops->release_netmem(pool, netmem);
-	else
+	/* Also a page a provider hands back: unmap it if page_pool mapped it */
+	if (put)
 		__page_pool_release_netmem_dma(pool, netmem);
 
 	/* This may be the last page returned, releasing the pool, so
-- 
2.56.1.987.g2ec0ab4260-goog


