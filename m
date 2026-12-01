Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4560B606A334
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 01:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SyFYLSmN
Received: by kanga.kvack.org (Postfix)
	id 8D7896B05B5; Mon, 30 Nov 2026 20:52:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 860F56B05B6; Mon, 30 Nov 2026 20:52:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74FA56B05B7; Mon, 30 Nov 2026 20:52:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3D8366B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 20:52:58 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id D241D160CF6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:52:52 +0000 (UTC)
X-FDA: 85493740584.28.5F08C7D
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	by imf23.hostedemail.com (Postfix) with ESMTP id F33FA140007
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 01:52:50 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SyFYLSmN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796089971;
	b=xUEy52Ex1M4JfnLNE1e0kpKSYYy8kY0ogYUkCfDi4y0J1lxS8hlbpml978KEQCtFEFdWW+
	lBkRv07KT7dqwgpcPONj0l+RUNWI1YAY4KHbjU1Q9n1SRGZsfb8OMPw6vNqZAnj9L2rv+Z
	ycC8Vw1LJNwKaEy+PrY/aRDnu2+2Z3M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796089971;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=vMPkl7srUHp5Z3M0RM0/7LIKrt9jde3EYFwlXVf0iME=;
	b=Z6ZehMW/pNsoMQQKBa5IXP9UUyfyfoWVAUlHjgY5NPgJc5HeDU5zFqJ6nBsLHiqNH3TNud
	NiKIOOBBby2944OCY/FSRCbk2biTi25MAfG+rqzcVN7ybB2pZThs3Z0dtm5KGQndYTaMdE
	e73ke2JBF7ROZklUdyvMNBVpWQvzIFc=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SyFYLSmN;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf23.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.49 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so115175355e9.2
        for <linux-mm@kvack.org>; Mon, 30 Nov 2026 17:52:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089970; x=1796694770; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vMPkl7srUHp5Z3M0RM0/7LIKrt9jde3EYFwlXVf0iME=;
        b=SyFYLSmNlqjbPOB34ujDhmX3njaZkWOuCzfl6CMIV6mfvizcjf9Skrrk64FNoYuRee
         ndPEuTw3Pdznl3+9vDPzTgEd+MkpIbqa/TJmt2JGY4a5QV0Mk7la4zjoJMotN3fT2GRx
         Tlr7CoTmg2GSXjERHXMkzO+bcuRbexTBgg8KqwmCWu7i3zlTpoKyRWJ21KQgaLahZHU1
         QAuNPtfV8lD0JAtm4Wp23PUF6KKTSmPvH49JNe3053h8Kb+TO7yRRlNnd9q0RWBLIbfe
         tB8RG8OdeMECAu6gLqaOlXZ1PpWsxbmTaCYjkwluOV1rw41g2Djg4wGrJ7qX5BnL1JYm
         9aeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089970; x=1796694770;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vMPkl7srUHp5Z3M0RM0/7LIKrt9jde3EYFwlXVf0iME=;
        b=pXKI/S5kzhkm90urnM1Z5FA+avXTMiUS+qBQlPxiaaxmk0rdLE/dGR45g1Z2j3l/Sg
         DmlafUsoTKIam2zPwciR0IXExUsztC3jMZDH+lIBQlRuEU4wPfcyfstEPp4IdteZwqdj
         cGE+itrSq1fZ4LyE5tzNtorsLBwzeZKCVsfAAW7lJ3NkxIhQYxvMe0JX+8DXtwy/bjIP
         j01tKQxBoqGUS6lpzzdfQ9m2vxXUI3D89Pn5Of0z2UsxA0WZAuaTUJVs+WWAnkvv/3/u
         cRGoHw+N1TZqYX881Hg1g+lu4oY2IuXlo4FnZwMSwlkkKZFwOjjR8KrOfvd8GgqxbiUq
         wukQ==
X-Forwarded-Encrypted: i=1; AL+hErFU796yUKNfKTOky9yQBdX7Xehauo6TZzU47rJSfcinwpSpkcmqS9kYfjRYCH91yvjAra/PHbd0wg==@kvack.org
X-Gm-Message-State: APuU4Z/5bQJHj4rCx0ux2H4mYbULTg99V5WpkrssRr80Is/NFGbeVoUw
	3SQaXYZHMLT17i9XN3w7I0t1qd3PzwRo43y+xeLqzcglbZtsXF4a1HiN
X-Gm-Gg: AZFdTZeYzqXlQawaf6208RY0O0veA1iLW9t5GEu9wGO1hgFlADMUp/c328o5UCYfRNP
	G0dXv3Dk6loaGmwLZbYjjDNr/VLB1uWn7lk5IymzX3gWRjEwmiJJuodFFc4/9EA3eWMQS0TECks
	fNDoSTctomz8YxYQsjCK9+WwmfVVRYTyyTLc+3knCPwR9lu0uLiPRMCxsADDoVYwhpC5uTmHJMF
	x+HqZ3ceguTPLDWMbDbExHDeseB9uE95004mzDLvvc5kdG9IvFoW+jD50OOpHeicZvnXbRY+CqX
	zvKXxqY95cO3oFKHenkHsd9Mnzug+cd+RfDSScIfC7TfnsfVTFL1bTDEZtBSZ8St1vZglBEladz
	bAVNMkolreZW89meFfvnROQa7PlW8oKPaMJesxxxKFx2ndf7XC+VsNbN7Mz9LM+NlPiZflE95Zr
	fdZxDx5k2W4+XHBr2V6ehL8qe1U54BBQ0or/X3L+kv3qszU66Tg2ThoH2EsimLfwQWE9IhAbOF9
	qcP1NMurqLD/V7cBjSTbFaNn3O/kKiesQVHz4e9GeRhJ4PJpY6iLHHSj1SLHih1WluNvFxK/aPX
	iy83XhvC0DOJSy5Ns5iH+3lWCgL9MoUTR4k6Jw==
X-Received: by 2002:a05:600c:64c7:b0:4bb:68b9:f610 with SMTP id 5b1f17b1804b1-4bb887ffee2mr676853155e9.9.1796089969644;
        Mon, 30 Nov 2026 17:52:49 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:49 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-mm@kvack.org
Subject: [RFC PATCH v2 03/43] mm: page_frag: Use PAGE_SIZE_MIN/MAX limits in page_frag_cache
Date: Tue,  1 Dec 2026 01:51:35 +0000
Message-ID: <20261201015240.1017259-4-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: F33FA140007
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: tzdhhguopgmtut5i3ziwnau39uuq5nc8
X-HE-Tag: 1796089970-594385
X-HE-Meta: U2FsdGVkX194yTpDXzmmKKCxxh4lxx8cuV/aAnZfYRtHWzt1N5VQ576i3OTjVvLOeoMS5ckx2FjyRHoBrMUQo3hjXVveMAbx1EePun7Otv/2/fbqoXhzQAnQi52s9+70R67lHpGJSGkGV+bCiZBSYIDW0QsfJ5/IKjAqwHZTNHyx9S91Ox6s1vTzDOrTjQj5EOW4UuYYj96359f0q7Wpn3A0SAJU7SDG6HXkqpFIvUohCGfVfJ1qyLBJvsoARSKvZGrdcnrbrPLA6mpV8NBMxlHbeeIIup87h0Q0hiqC5efxW4p+LGQ8pey4Q6Z+Jq452M++enwsuxRviQuUI2DuSuRUAvIbFfrfU8eXYjdlHjTryPGZ73Q3uzSOVhrlpt56ksSKyPVPXuFnJT9rUEhevbqdIAD+l9t0tfo/EqH55lr5AphDkXnGxQ+CVkMSiHswsl3gjcQ+MO3PCsREDyewC6+D8SrPZvjiZUHeEmHo9Rw8tQmMRE2fhIZdD8AjG1fHzz6PM41hc1SN/UPFn1gi+dlVPHxNcOTgLweRZeaapJmzI/lGTg5grA9I2IDHqwyUV/Sxvx5inmY1IeurfduRtZAVwJBJcuY90Z10H+Nm2sWDlFHBOwuGDqcr9YobFI0LK2c4RgsFy2AaR31Vvm+IjT9/svC+IU8UwDLJXB/f+peatriExxBIKMXoJxuFr2S6JvGUA2/a2LzHOYylaUlu+mHz0cNkOCXxmNtDcI1Hx9+DTTUMb//F1iVCN/kisz2kOMH1fPsdG7M4mKSyQ4Thqbl1uipHtwv0aUGtM6AlkYVQ3bSty5FdoIR0wNXgjF/ssrleoVsjrxZmuz0I1wkSf+gWlx1s6vkyEXJcT2WEj+EjUN6C9p/ck8wQ+Qb1nizBDB8dyldmwUwsbqi5p2FTwXcPQewPJrig79SfnBLnCBxTLmvhFOaMKGZN4UlGOy4p8DkTDFJgaL25Sddxj9d
 I+fIewHX
 Uin0M90mnI7MOwMvoMVcNsiijN0196hvgjzzrPXEoi+5+FkvWwMZlDTJud5S44ebxQ2QPuxW+Mf/02eaQH8N1cixgHcKHDMwaVoDl3Mwc0ZSQlp0OeI7L/ngxL9tVaM2YdeBUzh2NOnFq5bipGLIZkYKpKhQyASlUcUvS47nWJ6B/sD4hen3/40CJ10DZzVv6h4/FrQf7cR1UwT8qpSIwmquip4skTkMy7FS2offUUo39nOBpig8trn5iSBVaMAn9lUT9nanSSwAqSW1VtaAD99+Rwycs3btZYhgLH59UtI96wfZHWKRczE1Wh1+mZMDGZPvZjolaviulvwougw3hFA5dplUZ5wq5gEx5QlNM6Y8xBWLm/OM6/YFOXmNjCqDEYAKfyDEVyCsUR5Sy61xDNCXXe14N0Wbs8lnO6EtWI+ZDW9aAqU90qNx2JAd2kprJ/blXxqBYQ/crW4dVnaEklxNw0OsItpf+3yYaBEaf9nEEQRXRHz5UpCTLQ6Sqo7bT5eTJzHWIHMQgBrwOC3Mjnsj9XzuefhwV3dqsLlzzQbeAGWMrgbpW0Aj9yGrljrlcvzKSPDN8Xbk9k65oJ61vtEJXaHxjzcHQzVNnXWGeEa2ywXdcGtRWz2MHmKwHP90mpCG2Sym6jdc3nB8czQf5PbUk+KfsnP/p1ftr/SRT4awWmOfdPwShlXuZ/ewI1/ZgxYFp+C0yFDdE7kEe3oq2JMDEJOFmS7jtoz929oVwYAa+64LYpj1OLIsoaed/U4TWcCYvcp+l2fCSsbLrmt1w9vJHoDDtXQy/ecS8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

With boot-time page size selection, PAGE_SIZE and PAGE_MASK are not
compile-time constants, but struct page_frag_cache, the order mask and
the BUILD_BUG_ON() checks in encoded_page_create() need constants.

Define PAGE_FRAG_CACHE_MAX_SIZE with PAGE_MASK_MIN. Choose the layout of
struct page_frag_cache using PAGE_SIZE_MAX, and choose
PAGE_FRAG_CACHE_ORDER_MASK using PAGE_SIZE_MIN. Make the
BUILD_BUG_ON() checks in encoded_page_create() use PAGE_SHIFT_MIN and
PAGE_SIZE_MIN.

In __page_frag_cache_refill(), turn the #if on PAGE_SIZE into a C if
statement so that the large-order attempt is decided at run time and is
dead-code eliminated when the page size is fixed.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Acked-by: Vlastimil Babka <vbabka@suse.cz>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit c15bbe772338e7c74cd1eaa8d1034a0c9ad0c0f9)
---
 include/linux/mm_types_task.h   |  4 ++--
 include/linux/page_frag_cache.h |  2 +-
 mm/page_frag_cache.c            | 17 +++++++++--------
 3 files changed, 12 insertions(+), 11 deletions(-)

diff --git a/include/linux/mm_types_task.h b/include/linux/mm_types_task.h
index 11bf319d78ec..704c3c31d11d 100644
--- a/include/linux/mm_types_task.h
+++ b/include/linux/mm_types_task.h
@@ -44,7 +44,7 @@ struct page_frag {
 #endif
 };
 
-#define PAGE_FRAG_CACHE_MAX_SIZE	__ALIGN_MASK(32768, ~PAGE_MASK)
+#define PAGE_FRAG_CACHE_MAX_SIZE	__ALIGN_MASK(32768, ~PAGE_MASK_MIN)
 #define PAGE_FRAG_CACHE_MAX_ORDER	get_order(PAGE_FRAG_CACHE_MAX_SIZE)
 struct page_frag_cache {
 	/* encoded_page consists of the virtual address, pfmemalloc bit and
@@ -55,7 +55,7 @@ struct page_frag_cache {
 	/* we maintain a pagecount bias, so that we dont dirty cache line
 	 * containing page->_refcount every time we allocate a fragment.
 	 */
-#if (PAGE_SIZE < PAGE_FRAG_CACHE_MAX_SIZE) && (BITS_PER_LONG <= 32)
+#if (PAGE_SIZE_MAX < PAGE_FRAG_CACHE_MAX_SIZE) && (BITS_PER_LONG <= 32)
 	__u16 offset;
 	__u16 pagecnt_bias;
 #else
diff --git a/include/linux/page_frag_cache.h b/include/linux/page_frag_cache.h
index 41a91df82631..49a0b0b51446 100644
--- a/include/linux/page_frag_cache.h
+++ b/include/linux/page_frag_cache.h
@@ -8,7 +8,7 @@
 #include <linux/mm_types_task.h>
 #include <linux/types.h>
 
-#if (PAGE_SIZE < PAGE_FRAG_CACHE_MAX_SIZE)
+#if (PAGE_SIZE_MIN < PAGE_FRAG_CACHE_MAX_SIZE)
 /* Use a full byte here to enable assembler optimization as the shift
  * operation is usually expecting a byte.
  */
diff --git a/mm/page_frag_cache.c b/mm/page_frag_cache.c
index 8914437ddc51..d4419caa0c06 100644
--- a/mm/page_frag_cache.c
+++ b/mm/page_frag_cache.c
@@ -23,8 +23,9 @@
 static unsigned long encoded_page_create(struct page *page, unsigned int order,
 					 bool pfmemalloc)
 {
-	BUILD_BUG_ON(PAGE_FRAG_CACHE_MAX_ORDER > PAGE_FRAG_CACHE_ORDER_MASK);
-	BUILD_BUG_ON(PAGE_FRAG_CACHE_PFMEMALLOC_BIT >= PAGE_SIZE);
+	BUILD_BUG_ON(order_base_2(PAGE_FRAG_CACHE_MAX_SIZE >> PAGE_SHIFT_MIN) >
+		     PAGE_FRAG_CACHE_ORDER_MASK);
+	BUILD_BUG_ON(PAGE_FRAG_CACHE_PFMEMALLOC_BIT >= PAGE_SIZE_MIN);
 
 	return (unsigned long)page_address(page) |
 		(order & PAGE_FRAG_CACHE_ORDER_MASK) |
@@ -53,12 +54,12 @@ static struct page *__page_frag_cache_refill(struct page_frag_cache *nc,
 	struct page *page = NULL;
 	gfp_t gfp = gfp_mask;
 
-#if (PAGE_SIZE < PAGE_FRAG_CACHE_MAX_SIZE)
-	gfp_mask = (gfp_mask & ~__GFP_DIRECT_RECLAIM) |  __GFP_COMP |
-		   __GFP_NOWARN | __GFP_NORETRY | __GFP_NOMEMALLOC;
-	page = __alloc_pages(gfp_mask, PAGE_FRAG_CACHE_MAX_ORDER,
-			     numa_mem_id(), NULL, ALLOC_DEFAULT);
-#endif
+	if (PAGE_SIZE < PAGE_FRAG_CACHE_MAX_SIZE) {
+		gfp_mask = (gfp_mask & ~__GFP_DIRECT_RECLAIM) |  __GFP_COMP |
+			   __GFP_NOWARN | __GFP_NORETRY | __GFP_NOMEMALLOC;
+		page = __alloc_pages(gfp_mask, PAGE_FRAG_CACHE_MAX_ORDER,
+				     numa_mem_id(), NULL, ALLOC_DEFAULT);
+	}
 	if (unlikely(!page)) {
 		page = __alloc_pages(gfp, 0, numa_mem_id(), NULL, ALLOC_DEFAULT);
 		order = 0;

