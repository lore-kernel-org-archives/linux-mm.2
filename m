Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 75D3B606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=n4hwYyr8
Received: by kanga.kvack.org (Postfix)
	id 98DB46B05BF; Wed,  2 Dec 2026 08:35:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9178D6B062E; Wed,  2 Dec 2026 08:35:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 806776B05C1; Wed,  2 Dec 2026 08:35:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E2C4C6B062E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:35:14 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0351B402FE
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:35:12 +0000 (UTC)
X-FDA: 85499139306.17.6628E63
Received: from mta0.migadu.com (out-26.mta0.migadu.com [91.218.175.26])
	by imf13.hostedemail.com (Postfix) with ESMTP id DD3A620007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:35:10 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=n4hwYyr8;
	spf=pass (imf13.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.26 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796218511;
	b=Bh8V5EGgcPNYI837xFh7peLt7YdHRQKLv1+ylFRKZw37GM5p9fIVUkAVltzPTCbRM3EaY8
	FB+aKpXZnxN6rctQAQ2WwFbErSHdUH6R2hX+to3i15d5Bq9ymYzwp2ZcXGiqsQWhdcBstZ
	yMkg3zO5Ku2TVaprpYtA4Gkq+wJ8NGk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796218511;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=b0RKuY2jDrhHeyGAQx2IW3L84IhVR+djTXfLGAmjoH4=;
	b=t7QwIsP7OzC/pXfvSnvAsOethhHfaDZqltxh6GYdFT7Qhz88uqgEzXE1eYp55JBwParXAT
	KrjABr0s1By0XsuxOLDS13pODtiz+JH0Xj9WtL1kIuZTBYxk1/kJxTRlmHhoPFUGGIcW5x
	nRkiod+/dG4ZF05WGGETaKgF+ezuW90=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=n4hwYyr8;
	spf=pass (imf13.hostedemail.com: domain of lance.yang@linux.dev designates 91.218.175.26 as permitted sender) smtp.mailfrom=lance.yang@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=P9Gv9qL9eC2k5/qk42Tr/oFknG+ZGDX8En5HZf7xt/Y=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796218509; v=1; x=1796823309;
 b=n4hwYyr8tscEB/gx1/Bhu+Z//20dL0GDs4HbIY265wo02I8ld1xfSU7Znqix/pvti1a/SMFK
 PIb69duHbesh/BR9e3TJcw8DV3PyZEhg8BfEKT/t1ZcT9b7lJCbaqavLNOWJp4G0KIL49uJGOoq
 Zjheb8zEO0BPfVsKwjgYXMzY=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id eded1443d857e004;
	Wed, 02 Dec 2026 13:35:07 +0000
X-Mizu-Trace-ID: eded1443d857e004
X-Migadu-Flow: FLOW_OUT
From: Lance Yang <lance.yang@linux.dev>
To: songmuchun@bytedance.com
Cc: akpm@linux-foundation.org,
	rppt@kernel.org,
	maddy@linux.ibm.com,
	muchun.song@linux.dev,
	david@kernel.org,
	mpe@ellerman.id.au,
	ritesh.list@gmail.com,
	aneesh.kumar@linux.ibm.com,
	pavrampu@linux.ibm.com,
	lance.yang@linux.dev,
	qi.zheng@linux.dev,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org
Subject: Re: [PATCH 1/7] mm/sparse-vmemmap: use page-table constructors for runtime tables
Date: Wed,  2 Dec 2026 21:35:02 +0800
Message-ID: <20261202133502.78002-1-lance.yang@linux.dev>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261201115651.3400202-2-songmuchun@bytedance.com>
References: <20261201115651.3400202-2-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: DD3A620007
X-Rspam-User:
X-Stat-Signature: qj8expigiam7ntnxpjqzund7m4xfipkn
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796218510-839615
X-HE-Meta: U2FsdGVkX186E82muxkM/XRB/5DBQdYJV1nZjUUPx96uljBULq9PurVqWrB2eXlqRo86GvSpTvtjh29FSmp/0vYOdPYs9kEc6j4u6FrJDIK+PlD4VhsT+b9F9lAfbjAOf4JB28YGNkAne2UrLLVA43QGsUZHWIXKUyaW5QRelF4IYqXYHLspxMPYGl2dd+HBjeo/y809efSYWex8uH/89JXiE+JjGaEco3qnk3hnMhEEbaK4peJScvqaw8BGChsN+eMYyftfuXuzOiBsFYHWfu5LB3f4yeYBGRIQ+JeAxc9NO2iyJ70AOJ1dGkaIENYI6DlfsEK62iP9XhMByTNeggs4+lNZLk2JNBkbnlHePvikpc18+9KNTLdg/ZCYmMFbJ4/qA1eMa3LU2k74oigAWplc3wtRxXcEwjnrY7Q3HHXISPCSiTKSVJoWYXIkrxh+Wy7vnqeKh4+eirQdeQrHVJMQuMB8J62sdr6LFEtwYtxsCNlO5/wr2OMfASOqSPfXRUlMB1pcpZNXdAPfvGFDQU7wr2upny89vsZpG2nV9TqdiAylO1lj9J/5OorkWTcDMLi0Wix0s5SNzDwfJtOI4tES2cf7pIzhuxRqg3BojAoUfBTYu7hg8d4oNPIAr8sSz2c01SmTdYBbO9DQvFTs+ExzuBonYVKGIBb2jV0yPx/cWEE+77Jqyljpr5kEbVgcql4w7HSo+4BaCgixD4I198k/Vs4dd8frMokiuX9mYFTwK+WarH4r4yn5lAZfZRMNylBRkdbR5zYanipxAMP480mb0bmTmq6Xz7+mvRQdcGBrwV7XNQNRdb/8mx1yaRyLLvn14PznIocc9MuacWVEgVfWPBGOJURGe9LWk3/w16mgprmsXXv/38TCpocfuRSNSeoX7Itqrhsc9H7Yv6uxVC78qGc8CQG9qPQ8YuDCMe/ocDZnhDUSRIFYxQzWNANIYKhCwpcdms1xIOMmZnq
 8rrKOS9a
 IwzNq6k9qHX4pZZV9XIuTR3qYrpg3J6ib8N9Yts+zfSHq12wR9FYUiJHym7bjdn0t3yDF5aktPduusz4H7d0PDCSj5NMNdH5unJb0rf8Sw40KsKFbxHZhaWlZd0Q0dUJvyUZAFObabEbuJ1B9Hcn/UwQhCAmli2Hj1AFgbBAcTUi6qebfjbCe4BIP5xBgBcFB+HOLGSSkgc6zD2oawB4kaS9GzOskpiM3GUvwZ6ojfJ4QnWsZW9COwaSqIQj6MYX5VJoZjVbReowii7xIoGkYIfV9cu6wm515RWB/wWfhs532KxAVmlxla4EYA6CJUeXMvtUTN+nKanamR3pw+EO0PhYZMM9EnqIi111fp0auFUcNDLQ8i6O/rW6zNSJzrMvT1VQskeY68p9o/PaoLOoTVZQbFBoonOJV2O0NQNKTYN+JKwtP6C/RNlY1+0nOG9U2Hn2ROJj3jTbkLJR0N0LBAYSF5ppr0qEt7JUeEzFLxkPOw8spHUaHfw4j3usbUEW1O1LfpeM8nVr7aO2eCg05/J42OwKd8iq3FFt/fexqdbIQ67s=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, Dec 01, 2026 at 07:56:45PM +0800, Muchun Song wrote:
>Runtime page-table pages are expected to pass through matching
>constructors and destructors. The generic sparse-vmemmap path instead
>allocates intermediate tables with vmemmap_alloc_block(), leaving even
>runtime tables constructor-free.
>
>This mixed lifecycle has already required NR_PAGETABLE teardown fixes on
>x86-64, arm64, and RISC-V. Use the standard page-table allocators once
>slab is available, while retaining memblock allocation for early tables.

Nice cleanup!

>Signed-off-by: Muchun Song <songmuchun@bytedance.com>
>---
> mm/sparse-vmemmap.c | 90 ++++++++++++++++++++++++++++++---------------
> 1 file changed, 60 insertions(+), 30 deletions(-)
>
>diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
>index 51fa77982ca5..5224eb4d8cf0 100644
>--- a/mm/sparse-vmemmap.c
>+++ b/mm/sparse-vmemmap.c
>@@ -150,17 +150,6 @@ int __meminit section_nr_vmemmap_pages(unsigned long pfn, unsigned long nr_pages
> 	return 0;
> }
> 
>-static void * __meminit vmemmap_alloc_block_zero(unsigned long size, int node)
>-{
>-	void *p = vmemmap_alloc_block(size, node);
>-
>-	if (!p)
>-		return NULL;
>-	memset(p, 0, size);
>-
>-	return p;
>-}
>-
> #ifdef CONFIG_VMEMMAP_OPTIMIZATION
> #define VMEMMAP_OPTIMIZATION_NR_ORDERS	(MAX_FOLIO_ORDER - VMEMMAP_OPTIMIZATION_MIN_ORDER + 1)
> 
>@@ -317,15 +306,32 @@ static pte_t * __meminit vmemmap_pte_populate(pmd_t *pmd, unsigned long addr, in
> 	return pte;
> }
> 
>+static __ref void *vmemmap_pgtable_alloc(int node)
>+{
>+	void *pgtable = memblock_alloc_try_nid_raw(PAGE_SIZE, PAGE_SIZE,
>+						   __pa(MAX_DMA_ADDRESS),
>+						   MEMBLOCK_ALLOC_NOLEAKTRACE,
>+						   node);
>+	if (!pgtable)
>+		panic("Failed to allocate page table for vmemmap\n");
>+	memset(pgtable, 0, PAGE_SIZE);

Can we use memblock_alloc_try_nid() here? It already zeroes the page,
so memset() can go :D

Nothing else jumped out at me, so, feel free to add:

Reviewed-by: Lance Yang <lance.yang@linux.dev>

