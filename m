Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 18F12606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 11:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Bd10ZPNo
Received: by kanga.kvack.org (Postfix)
	id 161316B05B3; Wed,  9 Dec 2026 06:30:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 138746B05B4; Wed,  9 Dec 2026 06:30:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 04F1D6B05B5; Wed,  9 Dec 2026 06:30:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 963056B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 06:30:40 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 0BFC514037F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:40 +0000 (UTC)
X-FDA: 85524227040.22.C2C3C4E
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	by imf26.hostedemail.com (Postfix) with ESMTP id CC8D2140012
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 11:30:37 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Bd10ZPNo;
	spf=pass (imf26.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796815838;
	b=ULXnobg21DPCpyrsUWVg9hZW4qQVoat/vCjqSraItR5lKmjbq43cY+K4ieXIIBJH9JdtaN
	cmW11Qa8dnKO07Ld7sQNBhM8AOxmCNC17ov12t2kvfUMGvBWZYMMmthr61vm+rcki6r7b3
	175l28B+zs5VDVbPX/mcX8zBpJuNEpU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796815838;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=E48TOPmZ54dfC8cgSh/prdMSUvgfqumiZWASko1t3g4=;
	b=gO+ZM22+Q5ZX2Gkv5WMDOveHfEQ4BAHVSidPExxAvzN/RbJm9s5Q/Gpq8CHDUpQIKNDy9q
	1RLqVXwm2c2E2SzZV1QfNdg1HvbI/HRQAs0aSSCNizSL0ZJF8x43Lg9MSn2zxxcSWU0gW3
	rjbd7ZEiCFCZoyoYNLxYtMYkAOcfm/g=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=Bd10ZPNo;
	spf=pass (imf26.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.176 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-33fb4680717so1816642eec.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 03:30:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796815837; x=1797420637; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E48TOPmZ54dfC8cgSh/prdMSUvgfqumiZWASko1t3g4=;
        b=Bd10ZPNoD42k+CNdptdbzrvLcqNaAZXPezrGPvPVPWT6aWGRkw27aL1fqkLT+HJk4J
         zAOiBqxQ00VxSZ7NkCJ+81WVyabMWqI2xtO/JfXZBXwpP1WwTNNKmq+wgYW6W5oRakx9
         Zi8P6FOcgYH84xtfG5MbaWikxRzDJB9VA8Ije1HtDznqjFd67VrFDRvY0qKfzrLC8UaP
         AvC9QzCPRs9qIG0YCAIkZBVi0wfIz1+zc8bLu0mb6dPicr/MVNyljecY/k6Y6i2OiQwb
         /9YVNvfMjfFz9hT0UMIt8mUZBOSGIbO985mMMnOmhPD3WlRL1uJnJfy5nWsypDZxNEdT
         UAQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815837; x=1797420637;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E48TOPmZ54dfC8cgSh/prdMSUvgfqumiZWASko1t3g4=;
        b=K94Ml3pov57YbDZgxSi3IaeEYMu87ugSCmSLgx2S9BZ7RWtg+aYBRC2gcUksR9Y59w
         JGmtKxtQeA/V1Yn9QF8D8XYcboFFx/kLjdO++RN6Vgnpy2QJIbzlMCHiqr3x3rayyQmq
         iYIPygdqWTektGpeKxxmDzz4GD/wD1bWN1vQ6qXC/v8YtDkWR8z+y18LoqXpMUULGQTU
         Kk+t+ChEkVkRfhGOm0mqeOAlhMMmaIVHF0WaMNIBK6xJnEuL2sWg/YcSJ16YrA2ulZ3b
         PQJC8is0vsBMLzpmuIbQF3BG0JP5vpogX5/sCGKrt0azMCcffnIN/gCkPfYAXzMiDsAe
         u7Ew==
X-Forwarded-Encrypted: i=1; AL+hErF73oLFbdl0yP1DE5CcohURV6lTpz8yaYXklU/XA+dSwkfX+J9d9dZw3gcUE4eD8v87/162S4/9eg==@kvack.org
X-Gm-Message-State: AB4q+uHUGD+6jywkiyEXCSKWW04AIqbPKDVEQmsCL9GVT24l+Y7H2oSs
	hlrRVlD3JRHf9LiVQfjOwDGcuNNX1J8jfboLOeadYua57Lre9WXiuEhEjru/vMK29Rw=
X-Gm-Gg: AZFdTZfa+Yq9qVmajWcLRhCUEXDjGy5JcJC+7digwMhwWROv1rw4mRherDwcYUrwGpQ
	KTB/bR6s5E4zfCnua0jqLqAdtiTC/HBS/4dOqxlv/mJbMmIGh6IsM5mM/xJeAFkAvx/X/j6nP+K
	/vv34emN710BM8RDToX8LpI9YrUlvg7vPJCkTV5hnntuP23Okx3AQXLbAI3pff8cSL13q3GnARs
	FfEjNExpI7cNV4MlaZHznA+roda4t9SlxWiqL0/y6EWkrptXmBdwmGtT43VT/jahY53XxLsFZUu
	IyAzBYf19/WgWBaSaAzwpXyjohSV8jPU1zOmS/p4uC3cVIiOLrZvCYLShI87AEyzgG5xsgocQwc
	06XGdzSAHTtlwSKOp6gwKd3/iKpLmfqHPtmjNEN8NY4U1O0yBLIJNPp2WwkXWLxHciWjeuGqObY
	KyNrRKV5FQ4eV29my9uyPCN9yWK+2ls3d8uHA1BeXoDhSzoKWFnG1Kh4uCvD4Z1uh+KwONHXPFu
	Mz7iNn8DLThRHnFY9DB9L8AgGxbxI5CAUlATvrmiRwL4mm64c0UAW5pTQ13h72UOguGAx5QjjJW
	EsPHISZLUO+73F0gBMEcVyWBLQ6Hmcw155A4JoQ3uFf9L/r/O8yRoQUOIs4FDgE=
X-Received: by 2002:a05:7300:8249:b0:37a:cafa:6d78 with SMTP id 5a478bee46e88-389bc393359mr2728722eec.33.1796815836551;
        Wed, 09 Dec 2026 03:30:36 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.12])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befa229dsm8545380eec.17.2026.12.09.03.30.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 03:30:36 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Mike Rapoport <rppt@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linux-mm@kvack.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 2/7] mm/hugetlb_vmemmap: rename vmemmap page list helpers
Date: Wed,  9 Dec 2026 19:30:04 +0800
Message-ID: <20261209113010.86993-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261209113010.86993-1-songmuchun@bytedance.com>
References: <20261209113010.86993-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: CC8D2140012
X-Rspamd-Server: rspam03
X-Stat-Signature: tnxgjhym9454c5y5jh65gee5tee7dpf8
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796815837-891646
X-HE-Meta: U2FsdGVkX19dkDJXP0W64AHr/174jwUbrUafm6E84ik4f7KsbO+sKRHne5sKOAkLYDtHSYiNBHzc8sraloxpGVJYCIDOOfRcVo4ckwsa46ufZC3H5+76CXpTFU5Znvzkmiv/pJlrqInh6q0T3TbY2eVJ2aTggYNxETqVlkNktejMF7w2B2Ack9VFMWuX2BWmsRnY0QvHsLhfYD2sLDmPRgHBdxgWByDvF3zDukNKew9rHVGSsEGd1kld9uCo5wKdKGEetklpDfzJzHmu0lPs7e9Drp4cD349d1EE1lXdeJ5Csu9Cpjmg9wkfA3mbQ4zBd9Rhd/gYa8e/MvSeiyyVFFs7p2I78+B5OniMLDnp22uAqB0OiN66CAijhapw+6FjKDWrxqE+goy6HznMxjq+BkcJ+GNKJxY/ssnyRRQZtRwtEbqwobOZ5TxUDbpodN6NZsSmtUADhdL3V/deIxRdfs5LJ8tZfuojgs9cg7kqqIllBvyGCLvuO1tC1OUKeE+VUGhgz2vWWwfJWR2r8V/xAp2KCyFPga/h5alx+blRfa2r3oYklslPJ7Enx5xqRT/biB/qwiqTfhbe/h0loVsogNmtCn2pW9GZ8/34S5J+BE9mhMIK1d7pgqYF8qO+ywc5+mEkDEHGuvj4PwLDWCL8e2uOiEmKPHF1yQbcB4za9t35RfXTFCMSPlPTIDfMBdcJWzFFHQOmmaVJp/TKFBEx+IFz8Vxabb1U5mnE19em1otExL8xLjIKK2WpyKfpOTBiq1GsdezZdhTixnwXN1u7cBqqWR06T8YOukNgTQV6VXY6TB3TEJ9+Gn2PDvW7DFgD8pKnFOSusY8Oq8a74Mm84BCXNyRrIuGOaA4qsPkrbiBKKmuVZ8sinLZvOjd/NDd3T3mZmjH4x6yqMfEOFqwackmLBN+AhI9pzGh79rdVE2jGOhXKcypEA/oVdPukNF6a0Eg6FQRKgBYCbUL2JWB
 tUvLbvWG
 /TLYGE+a0ETLfUMFMQmFMlBqTfkcyOQsEB7wwU/r6S/cIqRV9zRmV2uLD18DEAi8In9LL3zKQJs/KzbP08E/hXBCHvoDSdDdytkMVGwylP9eNz7oD12mXP+nEoo3mCKEjF1MW8XKMfpb5ygZj9oNEzvOhRTqEhIQVXCjbSYWFoBf9hD1aNg3Ra1eduXv1hk7k6ziZOlK7wzsKhIHT/FOaNe5P1uE+KU8OtM2Lmgi1PSpbsby++PdI9dtJFP9lO8B+Mz4Ka5xsnR+TFcJOWJlpDg7ySf/nhNPOrgILkJtea6D7AgkyDLRefHIONmeNZDQHmOQi6otdeSG760mO/s1f1EnjDNUaL0ASD7xfy+pvDyOxgvKQp9Wtk/m6yc6+tEnCmTt2dIAlCS1zjeiWUoz8R3VkJ0MueyD8aghl1XmRAiIjCB/Pqf1Ghbwk+QWt8aXhqCIIpOdB3/XtU8bdzKX9YyaseddYWEfVW34rRwkCLZAqsvxi2Xq1sCL57roPmFaCT/zDvEYQAJozOH+rKXGm6BdTxeEJETXSM1aNOOWYOfca4ue2AXpGT9Z5K6Y0oFqoAYzQBODWNzcxzj4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Most helpers in hugetlb_vmemmap.c use the vmemmap_*() prefix, but
the page-list helpers still use alloc_vmemmap_page_list() and
free_vmemmap_page_list(). Rename them to vmemmap_alloc_page_list() and
vmemmap_free_page_list() to align them with the existing helper naming
style.

No functional change.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/hugetlb_vmemmap.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 9eda9d8f91af..1537e023fc0d 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -172,7 +172,7 @@ static int vmemmap_remap_range(unsigned long start, unsigned long end,
 	return 0;
 }
 
-static void free_vmemmap_page_list(struct list_head *list)
+static void vmemmap_free_page_list(struct list_head *list)
 {
 	struct page *page, *next;
 
@@ -187,7 +187,7 @@ static void free_vmemmap_page_list(struct list_head *list)
 	}
 }
 
-static int alloc_vmemmap_page_list(struct list_head *head,
+static int vmemmap_alloc_page_list(struct list_head *head,
 		unsigned int nr_pages, int nid, gfp_t gfp_mask)
 {
 	struct page *page, *next;
@@ -365,7 +365,7 @@ static int vmemmap_optimize_folio(const struct folio *folio,
 	if (!vmemmap_optimizable_order(folio_order(folio)))
 		return -EOPNOTSUPP;
 
-	ret = alloc_vmemmap_page_list(vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
+	ret = vmemmap_alloc_page_list(vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
 				      nid, gfp_mask);
 	if (ret)
 		return ret;
@@ -403,7 +403,7 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 		return 0;
 
 	start += VMEMMAP_OPTIMIZATION_SIZE;
-	ret = alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
+	ret = vmemmap_alloc_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
 				      nid, GFP_KERNEL);
 	if (ret)
 		return ret;
@@ -501,7 +501,7 @@ void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 
 	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	__hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, 0);
-	free_vmemmap_page_list(&vmemmap_pages);
+	vmemmap_free_page_list(&vmemmap_pages);
 }
 
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
@@ -551,7 +551,7 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
 		 */
 		if (ret == -ENOMEM && !list_empty(&vmemmap_pages)) {
 			flush_tlb_all();
-			free_vmemmap_page_list(&vmemmap_pages);
+			vmemmap_free_page_list(&vmemmap_pages);
 			INIT_LIST_HEAD(&vmemmap_pages);
 			__hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, flags);
 		}
@@ -559,7 +559,7 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
 
 	flush_tlb_all();
 	up_read(&vmemmap_remap_rwsem);
-	free_vmemmap_page_list(&vmemmap_pages);
+	vmemmap_free_page_list(&vmemmap_pages);
 }
 
 void __init hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned int order)
-- 
2.54.0


