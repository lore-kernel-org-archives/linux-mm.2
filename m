Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46216606A69E
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 09:43:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bSIJZK4t
Received: by kanga.kvack.org (Postfix)
	id B1F2D6B06A7; Fri, 11 Dec 2026 04:43:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA7DB6B06A9; Fri, 11 Dec 2026 04:43:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9BEA96B06AA; Fri, 11 Dec 2026 04:43:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 7D58B6B06A7
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 04:43:43 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 66FE1120971
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:42 +0000 (UTC)
X-FDA: 85531215084.06.97B1888
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	by imf28.hostedemail.com (Postfix) with ESMTP id 0494BC0016
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 09:43:39 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=bSIJZK4t;
	spf=pass (imf28.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.45 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796982220;
	b=zu0oDvXoi04nbtv/fkQIKGdTBLElEr1zmTxRQCcR8DeGNv6i4V2iI4Orh9PuUPDGbvIenc
	UHcTdTpr/+Uvn7wxXazJFbgu3b+Cb9PCjkQlGGMsKBTyoLdsOM7wgPIxeWMF4S8S3omtmj
	fjpAV+6hldw3SEERYVXF3H7vcBzascY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796982220;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tPFUEbP1EkaHzBUcLhbIf65ybkbYePGchWStUa4MBSk=;
	b=lBeMR9Dg4VvkSWKBXnQF9kDp4RVlbR2ItBCiO9TDCQETU8orJ2wGMrXLEhT2BIaRJ65MjC
	1wEN2wimueOfi3hU41SgbGmQ5xWnMe9c0pLlB1PZEujN4sn7ZK2/aHBia0HpCRsoddI9vS
	qGGq2z5CG0urXXyKtg3FtiPA8eauLQo=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=bSIJZK4t;
	spf=pass (imf28.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.45 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so430150a91.0
        for <linux-mm@kvack.org>; Fri, 11 Dec 2026 01:43:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796982219; x=1797587019; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tPFUEbP1EkaHzBUcLhbIf65ybkbYePGchWStUa4MBSk=;
        b=bSIJZK4tueykaRQmAhA9kOcuIYrMZp1wvMWWUUFL+9I/lewgVQ1ImRJadZU142/IvP
         KhKj/kB7uSDRA8eiNhZ80l1P0ONZ0JOAnRY1kXHbjw6YfZOQF84DReO7N+2k0lLIwE+G
         +KvdSVjmb+0ZScIvexszIoip3BaYqxY1Juh5Hy7zYK9vwSHZiBJfZLNEHWbYMyrEoaph
         P38QuEQ4yeQeyuDGvDYCzLoTrnUoTIfgY814xSragQC+X00IdGxjA+rmsf9+P1zOREoT
         ecXGNtKDxAkpSGrxCwjbxFvViDsEE1gZ67jQOVNxYm1aGlNsz+u282IsedUtc9Ww+MxB
         DHag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796982219; x=1797587019;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tPFUEbP1EkaHzBUcLhbIf65ybkbYePGchWStUa4MBSk=;
        b=LFUDEkzIsCiRlWtuq3bnft08rCyi10n1S2p6XRrxnuC58EC45W9pEJnByl+BymTJos
         0kQRcsLSQ1jFgGdImaNK1sv9F4JbvAXuu+naEd7/WnOrOhXhQHfjtz8D9mSqZ99jslnW
         piwzr6Vi6gVQEXoWQs5mj65Sg1J0ZfSoxuxgRh/xffWfVLtkpUOwSAkCgLAyZaM2ZdNW
         P4fC9/U+9NPn3Lo32/tQ0t43OrE65RdpHdecssiTKbAQY2tV7Vkgjoub156KVE2LMt0/
         hzA96Wb/td80yFm4NueMh+l8rofX6c7wDqpQn+BfR4nb9fIIjx6R5tleUsG4jM9zyxBH
         kn0w==
X-Forwarded-Encrypted: i=1; AL+hErHEuhgqDKO4LeM35S9vpocVqelA//IqlUQXsHz7nlkUHj5zIyC75DFJLbU+LSqq4WUvf7+as7uAIw==@kvack.org
X-Gm-Message-State: AB4q+uH+jHQcU7cqLa58U+cBW8MNQRdciYpeUNbrWXWD4LsC66P3LBQ9
	it7HNPiqCQ7mxpOL61X6FRGipRRMvHDUH0sRHWESf6WTEREIsOBE7Vwx398Vi+BesLk=
X-Gm-Gg: AZFdTZcjYIwXEOcqx0w7o4IWkqia2ehTgwgZLTPjS8qL1aDc7urQjVWWaL2mdiMhrQC
	8RA+aNdPgZYStOKz5nnsrkXw3TacRnFCQwrGffBr6j4Ttzic3w1459ToIpzJxM83gAMnrXEeoxL
	RfhTSFGAoz1i1RZBMc0jr2nS6R0rL+y8scBcu8uKOq73C/k54hWAqAs9/fDY/BtZJGfW1HeWBGf
	C6/QJmXV1Rpq24Rl2wi94CQIR9H0PB7wyIRCuR3GH0zt5i3Yy+LsVwscQXNdtBqyMRiIRYT4IH6
	wqnzcD1YI/EdSOeA67yUZzRs5MKnQPFERaAUixiA/ifdBPOYdh2NYtAAW8zaUyrYqWbUAxt6enw
	mkYXbvUX+tm6/VAKuy11qXAOaCOxMsJUWtHgoC8yw4NE6x/0U20cMiSyZAaU2Qzhy7aF0M06yAE
	rItSiEyMdK24CFuq1ZSUDahr0MmxoptubXn7u4Gx6AwwKuJbQdLj+0WUIMlQHnV/QoD9gAH8+0f
	Bxf5sz8qCZPezadyLpNQTj4ywfQ6EW/1MHNw7QtlE6miwn3b5giZKWCjNI/k8XhcoLGUECpNtL7
	Mencuekaq3iMV8Eyqs/q7tuxK/BELO9iqg0QKRr92G7xIy3YJ9w=
X-Received: by 2002:a17:90b:5608:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b8ba6dafa6mr1712916a91.10.1796982218731;
        Fri, 11 Dec 2026 01:43:38 -0800 (PST)
Received: from n232-176-004.byted.org ([36.110.163.99])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8cba1f340sm1335869a91.2.2026.12.11.01.43.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:43:38 -0800 (PST)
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
Subject: [PATCH v2 2/7] mm/hugetlb_vmemmap: rename vmemmap page list helpers
Date: Fri, 11 Dec 2026 17:43:15 +0800
Message-ID: <20261211094320.1731184-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261211094320.1731184-1-songmuchun@bytedance.com>
References: <20261211094320.1731184-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 0494BC0016
X-Stat-Signature: 45mopu61yofi3dx4mhjm1mhmtpqktu4x
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796982219-729542
X-HE-Meta: U2FsdGVkX180KDawezVGpW4AruePILipagInXzH6z5SOv75lFMO/beU0Lt9iizu3bMjCuiKOFEq9eiRF5EaX2gdCpZ0gtPi7Fm4v6IEmw+j2V3gq4M/kdcKSziCjQDFsvgIUFL/Ca5aLZVociOpsY0YnWTDYJvEoPAvw++HKakNLwmLmprkNqTijhQDesfw2pGDeoIyMePbd/VDsOcyjiFjbjhm86V7fxO+zu0f8gYKjXB1nFgehtGh79T+HjbpxVLKjI7dB1sabsgydPPihxGGURPXvWEPyM6u5rkHVf3/HBitiBz87f5O+hQKgnSgmNreZjmwYkfVNd+2sGZ7HxNDCtfqOwoRVHWoVdcNDAmIgaPXcurP0TiidvNtBGUuFNPCUV/DaajRrGl8iFL/dFHzsBFPceWBQdEcU0B+oCoCbtJeMW/Xku4ESG7ehfjhumg8dYgDxNd7cWfYXrp4OwcY7YpXoR5RVSI057L+hEaJVEtG+FVVfx5nxCiVPdLsQfpvKEP5BsGtISovt7SGf8wD/rC8p7UqdBEEyCKAfGJluHYtFQITyRNas4j3Xo1osS72TwixuAZHqc+jWYxZyuusRAjuVesFjHh8V32jXU1R70/65z29lRAJknj2CT4r2TaCGiSo2nRk5UJARGrBM6CTExlFEYv4kTgzfRvSnVRqRDKdv0CBB9jKR98+c6WgTpbimhGhiEe6XB3LF+/Ajn/pzlLG7WifHjDp55PiAGXlDjD7CbPJLClTvFzYyAAvMMm2reRvRzFGNg/MDxC9Cd/NPAgER+9sGDt77NtPbNGKTUe5kiVKqPUov6UsuuBg19pV8c4hH6JZ+bBt8+4Wulk4MAtH9wM3IB8QSXuPwVEf7RlvQytTTFYAVrOJ9Yba6G38WKWK71kxuI14OPv4ay5nHYqBarG6SbNKFQ/I2ZDWZafMN1ne8lQDterlhUFh/Creo4+gMNJp6amxzYZO
 FkiYAEzi
 unB+oUr3jih+UCkp4iJaZUu0scLJmE8FoNQEFRzzlB/uUuP2sSemzw6zzMxboL9cLK8P60tMqgfwPDCmDit/dAejZltqNu+M4JeBaMthfGxoALPEb6WRxH0k8jGLddbIylbEidSDBtqO2A++PAivI6ZcR/sUPLutrc+EjUH+yCJ0/nIvNu6djaKMMRydZS6vz3cOKDXgeHdpVvdSeSElxE6G8g7FJGTYBMXB6k907UaFJFLa7bBdGZmWs0rWYRlCq3beH0HB2sBX0ovEFntgbAJBPvK3J9vC8PcZ6missNFxLSH0bm4xV4Apd8jHh+ecB5/3yawKcceNFyBV1Wp61penPzvXicG1T8Pb7huX86nv5Yboq2hs3fVvcAH2kCLHWejJ70drihCJeaHQ5/JM6SaP9vjKxnCx4zvzft37eO69u+yR6h3XwLfcxm5egovIuExhVK6abKeN0KZZxzySUSunOjtIOg/lfCppVqrG4wzUYy5AWp+vGnHueplMvX4bAujGnJp0dXvoiEEbwwZsXYC9JJgna3eNrZx85OjeUKK4A5MNnVnEeGBxWyBAZAvEbpKatUpmz/XW8Z7Q/pnZcOn17p9we+D5kwdSD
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
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Reviewed-by: Lance Yang <lance.yang@linux.dev>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
---
v2:
- Collect Reviewed-by from David Hildenbrand, Lance Yang and Qi Zheng
---
 mm/hugetlb_vmemmap.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index dd61e981ac0b..b3b9fdfa687f 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -171,7 +171,7 @@ static int vmemmap_remap_range(unsigned long start, unsigned long end,
 	return 0;
 }
 
-static void free_vmemmap_page_list(struct list_head *list)
+static void vmemmap_free_page_list(struct list_head *list)
 {
 	struct page *page, *next;
 
@@ -186,7 +186,7 @@ static void free_vmemmap_page_list(struct list_head *list)
 	}
 }
 
-static int alloc_vmemmap_page_list(struct list_head *head,
+static int vmemmap_alloc_page_list(struct list_head *head,
 		unsigned int nr_pages, int nid, gfp_t gfp_mask)
 {
 	struct page *page, *next;
@@ -364,7 +364,7 @@ static int vmemmap_optimize_folio(const struct folio *folio,
 	if (!vmemmap_optimizable_order(folio_order(folio)))
 		return -EOPNOTSUPP;
 
-	ret = alloc_vmemmap_page_list(vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
+	ret = vmemmap_alloc_page_list(vmemmap_pages, VMEMMAP_OPTIMIZATION_PAGES,
 				      nid, gfp_mask);
 	if (ret)
 		return ret;
@@ -402,7 +402,7 @@ static int vmemmap_restore_folio(const struct folio *folio, unsigned long flags)
 		return 0;
 
 	start += VMEMMAP_OPTIMIZATION_SIZE;
-	ret = alloc_vmemmap_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
+	ret = vmemmap_alloc_page_list(&vmemmap_pages, (end - start) / PAGE_SIZE,
 				      nid, GFP_KERNEL);
 	if (ret)
 		return ret;
@@ -500,7 +500,7 @@ void hugetlb_vmemmap_optimize_folio(struct folio *folio)
 
 	guard(rwsem_read)(&vmemmap_remap_rwsem);
 	__hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, 0);
-	free_vmemmap_page_list(&vmemmap_pages);
+	vmemmap_free_page_list(&vmemmap_pages);
 }
 
 void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_list)
@@ -550,7 +550,7 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
 		 */
 		if (ret == -ENOMEM && !list_empty(&vmemmap_pages)) {
 			flush_tlb_all();
-			free_vmemmap_page_list(&vmemmap_pages);
+			vmemmap_free_page_list(&vmemmap_pages);
 			INIT_LIST_HEAD(&vmemmap_pages);
 			__hugetlb_vmemmap_optimize_folio(folio, &vmemmap_pages, flags);
 		}
@@ -558,7 +558,7 @@ void hugetlb_vmemmap_optimize_folios(struct hstate *h, struct list_head *folio_l
 
 	flush_tlb_all();
 	up_read(&vmemmap_remap_rwsem);
-	free_vmemmap_page_list(&vmemmap_pages);
+	vmemmap_free_page_list(&vmemmap_pages);
 }
 
 void __init hugetlb_vmemmap_optimize_bootmem_page(unsigned long pfn, unsigned int order)
-- 
2.54.0


