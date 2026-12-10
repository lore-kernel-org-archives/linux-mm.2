Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3EA56606A334
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 05:54:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gVtMzw/L
Received: by kanga.kvack.org (Postfix)
	id A4EFB6B06FD; Thu, 10 Dec 2026 00:54:29 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9FFF26B06FF; Thu, 10 Dec 2026 00:54:29 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F0196B0700; Thu, 10 Dec 2026 00:54:29 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 64DDD6B06FD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 00:54:29 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CE40A1205EB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:54:28 +0000 (UTC)
X-FDA: 85527008616.07.3DC4934
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	by imf22.hostedemail.com (Postfix) with ESMTP id 6B92AC0004
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 05:54:26 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="gVtMzw/L";
	spf=pass (imf22.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796882067;
	b=pCC+mbnSutQzsOupx/xLMOciiq8nD0UlIjiOmQH+I9Qk7uhv4uJNqzeF2KOQi6kwW0wyJC
	4gBkJnpNsRO+6F1ZjLmqvjrC6Cy6WCN4ojuYpeZOzJzf4HIb+/yj2C9axLC9J76zKaKA2t
	/QchtkCNLHsRoMyD7PjuJ1r9Z1Maavw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796882067;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PTpWEkcF68c+x/kZjGTgsBU4Ye2sEXOog/EzT0r5WP8=;
	b=u1py1wYsV60Ez7C2/NTKyhwxeDEV+jUUjwiPstcNLc5b3B/JYakxGD6LAvAbbaXnJOxXUs
	8FSa8iJ6VMazJtJCdN/lJN21qpEMBhTQw7MhMylQwqG9yJOK9cg8akbf1i7c0LxF46ByGB
	wVlhZlPYS0FJZiXq0xX5CB3cp7Iy3cc=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="gVtMzw/L";
	spf=pass (imf22.hostedemail.com: domain of songmuchun@bytedance.com designates 74.125.82.47 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d60183f9so2494951c88.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 21:54:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796882065; x=1797486865; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PTpWEkcF68c+x/kZjGTgsBU4Ye2sEXOog/EzT0r5WP8=;
        b=gVtMzw/LERNncfbsXGojqwVTXycQlgLe+20TO79hhnwxMpXWi+qLSqmQ4ZqJEu3mE6
         xULxMIeOPxrOb4K4ph25l7J9XhvE1ZRCsifFBd4PVdwV6bdSoC9N2GmB2TDok024F3FC
         B4LxTqrEd1JgQwn0GNgh9VwWYI1Z941AQWv/TDBI2Pv1yhGwg8ICxU9Zt2RnL2nN16kH
         4egDxkq9gUvI3YHds3u4F9x/M8yqGGRfkgtofNKyti+DatgKSGGd2MGgAzck/qDnUG/9
         sgtmR2xi0AdUN8FpjpuKkBOzffC9DtSid4LVembzzP7O+c1SSB88d9ZDphMINd/w/hBB
         6GQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796882065; x=1797486865;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PTpWEkcF68c+x/kZjGTgsBU4Ye2sEXOog/EzT0r5WP8=;
        b=kIaBUOyyT248pghJDMvlxhZfjKUGCWlkqv/hgDC+W/MhTyXMUl2aBiijZ1jtnLyxcD
         qOkS0bsjPElkp/yjtYicneHoNT4oce2A9T3uXPhlC7ZJ1MiAtAicGj8XfrTNcCqgLKdx
         LgYLR0J67BEnWeMiUvSqcFiSu/VS05KNM5dRonanIV7nX0hV7fklTwrag6OodDluyJ6l
         PnVFcmj3r3T0IQtxtSONx02nw4gbgaC/wvU4FsLCFfSu/5jHEONHX7NT54ux94afiX0o
         YNqWEn2aPnfqYN7140i+EWDE1LhGTiNZDT6EM4qgPVEuBYMW75xvrojgGYR8ma7Nq+sQ
         GmHg==
X-Forwarded-Encrypted: i=1; AL+hErGJKhVRce/eyYhdreMwHGeQhKa54xEuaz6dsNjy9jFJy/2o9LtoxJL0znWI9dZKI90Wk2bn/Y26YQ==@kvack.org
X-Gm-Message-State: AB4q+uG5fplF6BGC+MN2H8LLhINhBAwbSfxbdKXAd5csZ9xbBFY4drrm
	PXmI7M0wrVaDNlHBJe+eRSK3fmfVe3C515mxiWMfSxMu/p2p54T8L4EjidX6xp08OIA=
X-Gm-Gg: AZFdTZfqkDpNv4LPS9Ijp593Sd8CMyYUgQVtFCePC7BH7byYaiEoz7v0ouHL0trqVm2
	kunuDDSHm8xwHXkMfrFYFcYinpwYJ/K6Xe/HkVcICYN92vvPbgGVQmN7QwW5LGvDPxS3bovufUH
	NHGWAyZPYxwW5ko/E/GFWORlOPYFZ2cfSU/lNoSsBIn2z4toC/iQfEce2usWeLsULtTDveAzpRQ
	vTTQSxvTX17N6DQNg0JP6uMnAjwoqd+B8fMIIJSAl+ElnUqQvGUBM+cE2N8x39lbT91S58Yo5Zd
	6oVg/OiGFbh+8dcGTeMCWJWOkUpZmiW77eZMEXiIbMmIwy+Cc1sKtzq4bTcFNBRlH827D6C+PX7
	9AEpoKPQCNfbLmq8bzs3X/33T5TXION168N+n6Uhyyq5cOO3kyxFcjTU9s3mfdQsCvIBCGzsuTD
	x7Yr7TfcOh6CWMJa2Vf8S+7EQlylXsYr46X+DsiTJbxk1LRE6P5x0pFIXUMyIadE1O9A8FUlUW5
	4at7DPbvSL0dLlBcnTA8Rtgv9oFnWW9x1i2ph3K5Z353dkOYXE8hSP1FsDTi1x2s+0ljxPMX0gs
	xlHz5m6Gpqk0wl/L5sGaTRJ32iu5opeUhqPUU/HIEeW7vMCQsr117E6ZLFf+NaCMmC7CHdqXbIX
	PV/Lg7VTJMcJK1g==
X-Received: by 2002:a05:7300:2a9a:b0:382:f0d4:1e77 with SMTP id 5a478bee46e88-389bc3a3717mr4421957eec.36.1796882064883;
        Wed, 09 Dec 2026 21:54:24 -0800 (PST)
Received: from G6L4RL2QG9.bytedance.net ([61.213.176.6])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc33a0sm13965136eec.23.2026.12.09.21.54.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 21:54:24 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>,
	David Hildenbrand <david@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>
Cc: Luiz Capitulino <luizcap@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] mm/sparse-vmemmap: honor page-table allocation orders
Date: Thu, 10 Dec 2026 13:54:07 +0800
Message-ID: <20261210055409.21985-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210055409.21985-1-songmuchun@bytedance.com>
References: <20261208133219.1559914-1-hca@linux.ibm.com>
 <20261210055409.21985-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: bn3pcdew6boqkfq1jffzcoamc1egss4a
X-Rspam-User:
X-Rspamd-Queue-Id: 6B92AC0004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796882066-786323
X-HE-Meta: U2FsdGVkX1+5OI6aKg8zykFQKvQ35GCmLrfq+QxbmcunEIBbVMc38rq9jpQm7OHEJq21JxKl9vLdnZCiLNmlbvo/O1m52zYBRMcVh5Li6Tk4EPMtV1XsxeRHNcgHUrU5CBe0DjZ1o16JXRErC4pOMEMLVuC56hO/ZK5d6+n//caO0eUPr2nY6rEKyJTB4p5ZVLUTIknN5XV+RRRCZFTuud2FlQGLtDImPHOZXNSD4VtHGMcdnhMbHNMT2R7D2zTJfRjQZnLfvc5wAmwGWRbp7Pj6mOZN8Kdz2AX8R9St/L/bGWWQvEAYT64U2YvGysUPdezo/SpuiI0TYPUDgNoxEE3e20cYP1oOr5e/2IAz9iLIp1+ZgAoWojNTmSRlOmOzAZ36PIe0vwxznChLsFxhvAOuy7h4sZsyCkpjMgO7RQVGOTLg5nhsQ+N6qMF7svyZ3WAn1/faPmPH5NAWwXZwfDGD32gFEnRYczRJrh91KVxZmPdGXjkIhaIcTQDOy4JjzjKXQzZyXxZ9mwXshgv6BOSXBx03cYUblDsqJnGhFtrBYwi4Jy5OY8Hb9OoPttrkeX+axvh7QLNsU6dc9RzDB1NLT6DapI6EtZvDxlVBzWu8oTptMbVfMYTs7dXUDZdnezMAP2Wi687i2M+UlSHfSbK9doUu8A3LewbBdJ5RTao/bzFgzZ8uO3SH5tpddkEgyHrXmmzPAQEacVMkCYD5vFufFZZ5vn3wqifKPWvw5JKZECRBEVPeGK5tN07D/ml1c/TbpDCkKaqxJsc4NDOoxP/XfCwKtyz80N5Y0mBGxvaacap/4EZoPo3/m5aT8yNh68yftsCwDP04WGyZ1OnA4CDyPisFLc5ahQnwcuZNo1V0Xn3nOQxChaaUDhpfpbuZKnJCUFLGyG9CstdRG08vkZpKYUmCQNMOWjA9WK3Zag9Ho9ZgQsYvTsHVxHDNUrMSrm0HX4wRDvOy25guUwK
 bgyYD5+Y
 Vy29P+1Hc76FuCGnhcYNxSbi0kuokdm8AT0XeXuJP9kzlbvTwyL896SE3fenasCeIVY1We/5/Sr9oDMSWCLnUQKPmZcQtueDkgqTeDORbQgOaZeE5ccWNQ2jq/gT59TXfVk8GsBEeAV6+VQJi7z6zWg6NXv0OAoVeIAA0LyM1iaHbCMX/kd6VUuIwT47f1plTebwDH0Hn+4nfPbBRSpn1Pbm+0KxCoY0XWhIzZfCxnMSxktbEABald/oP13tc5UEQMeEJ5Hy67WWvfF3w8YZoXDDMMnT6sNrMKgEKZTrLip+tc0DEbUaFnNvlxbF2uaxwZjg5Kaig7Cyf964GW8+8+nesS5mCSriyfb3FEJP9Eu39nRC2H/iwoI59RGo3F51W3bIFcMMU7ZnW3iyAd2fN0lq+1Pe6G43POZmSmaPN2G+CFpKbNuEGSC6xVA7YTAbdXpOVYHHR/xV2wIVNywvX4+/8HYdkU+HHzV5UEGtyg7ZAu+X+Sf/ooZu0U61hNnaRNesbtUC7fL7wziljxCytlXmSFA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The early sparse-vmemmap page-table path allocates one base page at
every level. Architectures whose intermediate tables occupy a
higher-order allocation cannot use this path even when they provide
initialization hooks.

Pass the required order to vmemmap_pgtable_alloc(), use it for the
allocation size and alignment, and initialize P4D tables like the lower
levels. Runtime allocation continues to use the standard page-table
allocators once slab is available.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 mm/sparse-vmemmap.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/mm/sparse-vmemmap.c b/mm/sparse-vmemmap.c
index 7c41b751cc03..310951f4ff3e 100644
--- a/mm/sparse-vmemmap.c
+++ b/mm/sparse-vmemmap.c
@@ -317,12 +317,11 @@ static __meminit int vmemmap_pte_populate(pte_t *pte, unsigned long addr,
 	return 0;
 }
 
-static __ref void *vmemmap_pgtable_alloc(int node)
+static __ref void *vmemmap_pgtable_alloc(unsigned int order, int node)
 {
-	void *pgtable = memblock_alloc_try_nid(PAGE_SIZE, PAGE_SIZE,
-					       __pa(MAX_DMA_ADDRESS),
-					       MEMBLOCK_ALLOC_NOLEAKTRACE,
-					       node);
+	phys_addr_t size = PAGE_SIZE << order;
+	void *pgtable = memblock_alloc_try_nid(size, size, __pa(MAX_DMA_ADDRESS),
+					       MEMBLOCK_ALLOC_NOLEAKTRACE, node);
 	if (!pgtable)
 		panic("Failed to allocate page table for vmemmap\n");
 
@@ -335,7 +334,7 @@ static __meminit pte_t *vmemmap_pmd_populate(pmd_t *pmd, unsigned long addr, int
 		return pte_alloc_kernel(pmd, addr);
 
 	if (pmd_none(*pmd)) {
-		pte_t *pte = vmemmap_pgtable_alloc(node);
+		pte_t *pte = vmemmap_pgtable_alloc(0, node);
 
 		kernel_pte_init(pte);
 		pmd_populate_kernel(&init_mm, pmd, pte);
@@ -354,7 +353,7 @@ static __meminit pmd_t *vmemmap_pud_populate(pud_t *pud, unsigned long addr, int
 			if (!pmd)
 				return NULL;
 		} else {
-			pmd = vmemmap_pgtable_alloc(node);
+			pmd = vmemmap_pgtable_alloc(PMD_TABLE_ORDER, node);
 			pmd_init(pmd);
 		}
 
@@ -375,7 +374,7 @@ static __meminit pud_t *vmemmap_p4d_populate(p4d_t *p4d, unsigned long addr, int
 			if (!pud)
 				return NULL;
 		} else {
-			pud = vmemmap_pgtable_alloc(node);
+			pud = vmemmap_pgtable_alloc(PUD_TABLE_ORDER, node);
 			pud_init(pud);
 		}
 
@@ -396,7 +395,8 @@ static __meminit p4d_t *vmemmap_pgd_populate(pgd_t *pgd, unsigned long addr, int
 			if (!p4d)
 				return NULL;
 		} else {
-			p4d = vmemmap_pgtable_alloc(node);
+			p4d = vmemmap_pgtable_alloc(P4D_TABLE_ORDER, node);
+			p4d_init(p4d);
 		}
 
 		smp_wmb(); /* See comment in pmd_install(). */
-- 
2.54.0


