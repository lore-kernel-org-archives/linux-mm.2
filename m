Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A418C606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=cmpxchg.org header.i=@cmpxchg.org header.a=rsa-sha256 header.s=google header.b=DPsrBUww
Received: by kanga.kvack.org (Postfix)
	id C46CE6B05B1; Fri,  4 Dec 2026 12:39:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C1E126B05BE; Fri,  4 Dec 2026 12:39:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B33A86B05BF; Fri,  4 Dec 2026 12:39:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 82C536B05B1
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:39:39 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0ADE81A0465
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:39:39 +0000 (UTC)
X-FDA: 85507012878.24.130178B
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	by imf07.hostedemail.com (Postfix) with ESMTP id E82B940010
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:39:36 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=DPsrBUww;
	spf=pass (imf07.hostedemail.com: domain of hannes@cmpxchg.org designates 209.85.128.174 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	dmarc=pass (policy=none) header.from=cmpxchg.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796405977;
	b=cOyHcT+3EAdAZEfGfJhe5RiQF1AlvoRToUEhrRDZJQcE4E71FmkdOhiKKQnjtqFEJ6k+Eg
	pwQXy0v/UmGx48MHdMyyZEODoVIsEDce7Far3xXhvAOpHM/lZyb/wPhtiR5vTWsmgfXEm7
	Uc6rsyouYMqtRH/sjue8vp9q9XYuawE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796405977;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X0TqF7uR9BJVe6ZmyFBghKd1Ovz8mhaI6wHoayF7WUQ=;
	b=fGi9XAKFg0SzKxS940f23rdwpWLso6VUwqPLq0moUMsH6CzIXDD+URauiUk3Ma5a8jHx1D
	BKoXot/CIlR/IeTGz8nrcJePFpSYeZo13yTPOQd/x57nzeCgMjYOxP5KFLWlj0RZQcfAMM
	JgGCEcIUXXPjHv4b6cNnlHQByaRQWbQ=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=cmpxchg.org header.s=google header.b=DPsrBUww;
	spf=pass (imf07.hostedemail.com: domain of hannes@cmpxchg.org designates 209.85.128.174 as permitted sender) smtp.mailfrom=hannes@cmpxchg.org;
	dmarc=pass (policy=none) header.from=cmpxchg.org
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b503e2a87bso12277957b3.3
        for <linux-mm@kvack.org>; Fri, 04 Dec 2026 09:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cmpxchg.org; s=google; t=1796405976; x=1797010776; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X0TqF7uR9BJVe6ZmyFBghKd1Ovz8mhaI6wHoayF7WUQ=;
        b=DPsrBUwwhGZkiX4WHgEQa/iH4UMhxhnqn5T/JnusEDH0NXcxu9lLir1KlvoMdD0w4a
         Vo8RvH+KKAGIhUq9IB0oYMx5Vhqax9jaMAkZwVmK1iLCaaM9tYkbLwlpXsJnZgTgXKIq
         xgLTJu73039r7hFYicqnlTZfZVfL/mkPPlL65ma8+Jp0347yhRZXHxcdpM1fE0LnHZLJ
         COmwtB9/f36IRor5a0y4jhdviCNCQbiITdCQ0dt6bUfeFl+EePY49QF7o51DG4N2CUId
         ebBkzgRhDzMy/wmNnolzLHx8f1iGa+NnbhzMLGqKttRByXxKvk9X3DKt+AObUIC+kJOh
         zOrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796405976; x=1797010776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X0TqF7uR9BJVe6ZmyFBghKd1Ovz8mhaI6wHoayF7WUQ=;
        b=T5ySddflV8oUxzlhec7qj0LaalCGqi8oTSoN7xvjJsEYQRaJhs2pKcuhr/nMwPJgIA
         g1V6wRDj/ELULhkodGxMwgbJk8nuBpdr7B5COlXSfBhOsUG5Zn3QFcpWotQ1ZGhShDWo
         wRpHg394UQ7PpAz/XSAgaOCM8Dy4DpPA0Ty2W+rAzW+WyD5xKK3bHDin8Z0IBVWkszwz
         d/ckEb3NOODXL/uVegu55RIg9k53cYuZ1KPICJ8K3DIvr1KUUqBW2UXE+sxSU2LUP4v6
         KcNms7J0TeGyEj7pj0tfywLLYAyJdBWFJHB2DIDNmQHnnVUvoX6ckFtsYpM+GVw9YHUv
         rUjg==
X-Forwarded-Encrypted: i=1; AL+hErHdu1lgP4EwY9DHAGANGgO+7Zc+uQlmasvp2itVy0STVjQ4A6T7KJaS3nunuMyqOYaIBRkVtCIg8w==@kvack.org
X-Gm-Message-State: AB4q+uGp9GDLINmGe0rY/lW2fIU2a4PSNjO5WMpoqQjq2fcKSwnG4i7t
	1DNAyWBSx9vhQ4jCcqaQqMU5pOMbHSMqR17Ec7B22OOq6E6EKR3XB6KX6QqfH+b6Xp4=
X-Gm-Gg: AZFdTZcHQRKyfOgYZmy2m+Q+K1Wqif0m/5OcqIMICpHIO7IdijQZ9Aj+aQHu7HqQTPp
	WtJzWgSY7jljxKcVwh+HjM7xu83PrLHAAYfF26WURSW7kjvKN1oD9DmsMCEKaGfQuILuo4lx6qk
	z3A+ir5xVr/6mPe1qJAGtL5aTFvmqt5H2DRdD3SVk3Au+vlNDT7tvgTtN0N5W9IFpgCy8ViS4Hr
	XazWsyAkeiQZ6LS1JKsnIRpqM09hgaMl7MYl6LQZxmrRBrSHFnClAkfrNwKuVouDk0r3wdRvoHt
	QkjqflE1IHIpJ56ktRI2PUX89kg/kto2awH5Ztr4c3kXN6/Uy8Szw06gyt1QIGk9L2mO585Ewqt
	p/+ooyS7efVBbDqBHnmN8Fk1PCI0HmThM6BQSnYxXpH+JdvsCtiHl8V4Oe7iDmSemzGZeCkNEsQ
	BG6HTzAKgz4rYbBzdcKI2zjLbrET7k+H5j+S8cUWqt3pMEM5vxmNRzt5UA2MkDgzwAu4RPZn3b/
	KWuyCG0gAlyqsDsokUcicH4ohazgA1IAbSvf07g0zcFJIujGRlTnSa2pk5L8fJdpg8SlDSUvNtL
	WTnGjQR4QvnPDl0V2dPwjMI9IU0=
X-Received: by 2002:a05:690c:c87:b0:8b4:d6de:975a with SMTP id 00721157ae682-8b6606629cfmr13186977b3.17.1796405975802;
        Fri, 04 Dec 2026 09:39:35 -0800 (PST)
Received: from localhost ([2605:8600:200:dc6:365a:60ff:fe62:ff29])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b66086625dsm12844347b3.14.2026.12.04.09.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:39:35 -0800 (PST)
From: Johannes Weiner <hannes@cmpxchg.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Chris Mason <mason@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Dave Chinner <david@fromorbit.com>,
	Harry Yoo <harry@kernel.org>,
	Hugh Dickins <hughd@google.com>,
	Kairui Song <kasong@tencent.com>,
	Matthew Wilcox <willy@infradead.org>,
	Muchun Song <muchun.song@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	Qinyun Tan <qinyuntan@linux.alibaba.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	Zi Yan <ziy@nvidia.com>
Subject: [PATCH 2/2] mm: list_lru: charge per-memcg lists and XArray nodes
Date: Fri,  4 Dec 2026 12:39:29 -0500
Message-ID: <20261204173929.2355221-2-hannes@cmpxchg.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204173929.2355221-1-hannes@cmpxchg.org>
References: <20261204173929.2355221-1-hannes@cmpxchg.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: c16ahn4ycgt6neeuw7s479ot81qq4puy
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E82B940010
X-Rspamd-Server: rspam01
X-HE-Tag: 1796405976-908284
X-HE-Meta: U2FsdGVkX1+LaVt4gR6Z5DPYlyxgJwtxM9XLp81g4VhLgUvPQcSdil2aUakpMjqT3gPs3VUwP8l/fNRWlonToQg6qgarEtrf/ogXZffOFgdU6+uaCZzJ6NNh0QmXIpB3XMfWyupwsBUpij9ZAy9EociIL1jipFCfNQR19mwMgYJ8vros+vc1SS31LZlGlzWOqULllIPcnIAdDMnnLVSU9KPMfD476EzLfzMKgtZm3vVwz6HoUD99tQDII1mz5KlssmKCbC6/7tDrQ11aoklJZHsxprd/ZEySGMRKTcBm4qbcVz074HqzteSNY3cUZwrhDthzi0DrwYglURZQIg2Z1jXGK+cVXQlI8f9ix/6W0hs9oW3mxU+d1TUl0rQt9byj8rIjmnvvysPp0oUC0X6gq+Bnbcm9dYDwHN4Dua4ulveO6ZLKaNkha5Ni3ccGOrC6nlSIpichf8BQpOeJA80kx+XNtSW/CPmrtFBWzMZLYt9rSU4Wb9Z03ZZzNoxABWGTXP5S931BEp/v329wX9zlpLADGTVp/kK+kF3VEuNXcTtJEN5O0Gdo4x25REK0cFvaT5HkU5kETrqxdqLqIaI1zNmBU6082lfc0O2XcSQX0Mci8HjMIN6jN4Wqce8twJlx6k/XKzdK1KKkhZorrB8hYnfrjfiAEjFWzlwYKfemKKnJNUuSAkXCJsxBcoCs5DOeo5CF0rqyRnvIiNYqlOHhHg27kf+BA6hn8c/SdC7k5Ui68x52T9XvCugwjG1iDCtpMFk7u/6pw4Fa1iXEFwupdGAITujSUX/wO5zv74BiidGMEwgtTUTm9n1n5Rl3Zo6TmYqhTTUhJqglxxLJCzw/0yN3eThDIA4gBAkEqclt+aq5jeuNuXUthynd0PaTVAwnlNaoZJYNwYWndx7wTpAVs7LwapP6uzKtdreHECmQ6dRk90uinyXv9v2Y+sXyROpd3mfX4TiqZTR6U/F8rEf
 /5BowCUy
 kq/5uTA8Z+p9CK2SC7NExsLXtTpNV+Lxhv6GZcY/Tj1IeS2LGAi00w3XYrHlkqtZHcXvoCllgFn2Ay44bUCRzksWlCP8J/LLAJ5hmUuhC/eEV1LEAZKCydfnm4Gk3nT1wzv1bDCLRcDN07EDeGmkzYsw+/1B1qWcdsfeaFqP9HELd6nobfCiL+SWub22ND/mBjDK/KtNyNtjCIdfOAl9gHLZ+2lZipzBlzhax1TDW7zWXHspLPsA/nveu41rWS2r1fTH+TOEQL9cuf6L70NubXI/LhR02Wshu8fotbg9DNUwO58YN4j6UxrKs69NnQL239UjgdmmhoQWaXRKeQ2M7RyYKPQ9MUySK+8hYCquHVB8yhTTXZxDkDVjTiQ5idtwCp7jza2YysMksefJ/JM9Kdn0HyXwUfUxGztJaHqS6Cy3YvjBskGJQic7g6Z4GUUrySi/3nk+ePcz3ZIlFWgxjtysqvp1G5onyboBN//I4kGqxe01jjIuiTa9g7PxAAmLzTEl0+pZdsybBDdNUAKwKYfsjbWne3cL72Kcp8b3iv8RVe8yYpyVBSRpisLTYU7cU3/wTKx4M1DFeVnu5u/BFCCUs5z4azQ8S9LuOZgIQK+kmvEr+FVA6V5si0qE+F4KRPBz5IS92oY7QVnmcUOTnXsV6kUp5Fa0MwEhkwshM4GBQVj2EwmEmjs6Fh5DLOKkbilWfRS33fPmFwfOMkK3trSUShRWX0PWoGGfYbMzfJLXnT3AnwM7USx9OlmqcaWw1HYF2ygxJWb6+hmHBDaZl4jqZFQFy1Kajbhz486m0HqqVseiahP5q5kWdA1ysNT9iUv+VZLRHH6xSoyCvHzyBk/jzoOhfNe1/S5lVcIiBQq+1DRoQTit8som1xz8qvVMGmyW3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Chris Mason <mason@kernel.org>

If many child cgroups each create files on many filesystems, they can
consume several times their parent's memory.max in kernel memory that is
not charged to any memory cgroup.

A memcg-aware list_lru needs one struct list_lru_memcg per memory
cgroup, and each superblock has two such list_lrus: its dentry LRU and
its inode LRU. __memcg_list_lru_alloc() allocates the struct when the
cgroup first allocates an object for that list_lru, and stores it in the
XArray lru->xa. The struct stays until the cgroup goes offline or the
list_lru is destroyed, even if the object is freed right away. So N
child cgroups that each create a file on each of M filesystems leave
2 * N * M structs behind, plus the XArray nodes that hold them.

None of this memory is charged: __memcg_list_lru_alloc() masks
__GFP_ACCOUNT out of its gfp mask, and lru->xa lacks XA_FLAGS_ACCOUNT.

Charge the structs and the XArray nodes to the cgroup they belong to.
__memcg_list_lru_alloc() makes that cgroup the active memcg for the
duration and adds __GFP_ACCOUNT to its gfp mask, so the struct and
the nodes, which the XArray allocates itself, are billed to it rather
than to whichever task is running. This covers every list_lru,
whether the object came from kmem_cache_alloc_lru() or the caller
allocated the lists directly.

The deferred split lists are allocated right after a large folio was
charged. They now take the folio's gfp mask instead of GFP_KERNEL, so
a failed charge fails the way the folio's would, and the fault falls
back to smaller pages instead of invoking the OOM killer.

Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: Dave Chinner <david@fromorbit.com>
Cc: Harry Yoo <harry@kernel.org>
Cc: Hugh Dickins <hughd@google.com>
Cc: Kairui Song <kasong@tencent.com>
Cc: Matthew Wilcox <willy@infradead.org>
Cc: Michal Hocko <mhocko@kernel.org>
Cc: Muchun Song <muchun.song@linux.dev>
Cc: Qi Zheng <qi.zheng@linux.dev>
Cc: Qinyun Tan <qinyuntan@linux.alibaba.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Shakeel Butt <shakeel.butt@linux.dev>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Zi Yan <ziy@nvidia.com>
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
[hannes@cmpxchg.org: charge all callers, pass the folio's gfp for the deferred split lists]
Signed-off-by: Johannes Weiner <hannes@cmpxchg.org>
---
 include/linux/huge_mm.h |  4 ++--
 mm/huge_memory.c        |  7 ++++---
 mm/khugepaged.c         |  2 +-
 mm/list_lru.c           | 21 ++++++++++++++-------
 mm/memory.c             |  2 +-
 mm/migrate_device.c     |  2 +-
 mm/swap_state.c         |  2 +-
 7 files changed, 24 insertions(+), 16 deletions(-)

diff --git a/include/linux/huge_mm.h b/include/linux/huge_mm.h
index fac05120ab77..6dd1e2d30f56 100644
--- a/include/linux/huge_mm.h
+++ b/include/linux/huge_mm.h
@@ -424,7 +424,7 @@ static inline int split_huge_page(struct page *page)
 	return split_huge_page_to_list_to_order(page, NULL, 0);
 }
 
-int folio_memcg_alloc_deferred(struct folio *folio);
+int folio_memcg_alloc_deferred(struct folio *folio, gfp_t gfp);
 
 void deferred_split_folio(struct folio *folio, bool partially_mapped);
 
@@ -678,7 +678,7 @@ static inline int folio_split(struct folio *folio, unsigned int new_order,
 	return -EINVAL;
 }
 
-static inline int folio_memcg_alloc_deferred(struct folio *folio)
+static inline int folio_memcg_alloc_deferred(struct folio *folio, gfp_t gfp)
 {
 	return 0;
 }
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index d065b26a94df..329da86c388e 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1048,11 +1048,12 @@ static inline void hugepage_exit_sysfs(struct kobject *hugepage_kobj)
 }
 #endif /* CONFIG_SYSFS */
 
-int folio_memcg_alloc_deferred(struct folio *folio)
+int folio_memcg_alloc_deferred(struct folio *folio, gfp_t gfp)
 {
 	if (mem_cgroup_disabled())
 		return 0;
-	return folio_memcg_list_lru_alloc(folio, &deferred_split_lru, GFP_KERNEL);
+	/* The folio's gfp: a failed charge falls back the way the folio's does. */
+	return folio_memcg_list_lru_alloc(folio, &deferred_split_lru, gfp);
 }
 
 static int __init thp_shrinker_init(void)
@@ -1366,7 +1367,7 @@ static struct folio *vma_alloc_anon_folio_pmd(struct vm_area_struct *vma,
 		return NULL;
 	}
 
-	if (folio_memcg_alloc_deferred(folio)) {
+	if (folio_memcg_alloc_deferred(folio, gfp)) {
 		folio_put(folio);
 		count_vm_event(THP_FAULT_FALLBACK);
 		count_mthp_stat(order, MTHP_STAT_ANON_FAULT_FALLBACK);
diff --git a/mm/khugepaged.c b/mm/khugepaged.c
index 964f78c3856b..00e4270d5ec3 100644
--- a/mm/khugepaged.c
+++ b/mm/khugepaged.c
@@ -1273,7 +1273,7 @@ static enum scan_result collapse_huge_page(struct mm_struct *mm,
 	if (result != SCAN_SUCCEED)
 		goto out_nolock;
 
-	if (folio_memcg_alloc_deferred(folio)) {
+	if (folio_memcg_alloc_deferred(folio, cc->policy.gfp)) {
 		result = SCAN_ALLOC_HUGE_PAGE_FAIL;
 		goto out_nolock;
 	}
diff --git a/mm/list_lru.c b/mm/list_lru.c
index 5d4b660f9fe4..a00cd1f4ceec 100644
--- a/mm/list_lru.c
+++ b/mm/list_lru.c
@@ -481,7 +481,7 @@ static struct list_lru_memcg *memcg_init_list_lru_one(struct list_lru *lru, gfp_
 static inline void memcg_init_list_lru(struct list_lru *lru, bool memcg_aware)
 {
 	if (memcg_aware)
-		xa_init_flags(&lru->xa, XA_FLAGS_LOCK_IRQ);
+		xa_init_flags(&lru->xa, XA_FLAGS_LOCK_IRQ | XA_FLAGS_ACCOUNT);
 	lru->memcg_aware = memcg_aware;
 }
 
@@ -591,10 +591,13 @@ static int __memcg_list_lru_alloc(struct mem_cgroup *memcg,
 {
 	unsigned long flags;
 	struct list_lru_memcg *mlru = NULL;
-	struct mem_cgroup *pos, *parent;
+	struct mem_cgroup *pos, *parent, *old_memcg;
 	XA_STATE(xas, &lru->xa, 0);
+	int ret;
 
-	gfp &= GFP_RECLAIM_MASK;
+	/* Charge the heads and the XArray nodes to @memcg, not to current. */
+	gfp = (gfp & GFP_RECLAIM_MASK) | __GFP_ACCOUNT;
+	old_memcg = set_active_memcg(memcg);
 	/*
 	 * Because the list_lru can be reparented to the parent cgroup's
 	 * list_lru, we should make sure that this cgroup and all its
@@ -614,8 +617,10 @@ static int __memcg_list_lru_alloc(struct mem_cgroup *memcg,
 
 		if (!mlru) {
 			mlru = memcg_init_list_lru_one(lru, gfp);
-			if (!mlru)
-				return -ENOMEM;
+			if (!mlru) {
+				ret = -ENOMEM;
+				goto out;
+			}
 		}
 		/* Set before the lists are published, and never changed after. */
 		mlru->memcg = pos;
@@ -631,10 +636,12 @@ static int __memcg_list_lru_alloc(struct mem_cgroup *memcg,
 		} while (xas_nomem(&xas, gfp));
 	} while (pos != memcg && !css_is_dying(&pos->css));
 
+	ret = xas_error(&xas);
 	if (unlikely(mlru))
 		kfree(mlru);
-
-	return xas_error(&xas);
+out:
+	set_active_memcg(old_memcg);
+	return ret;
 }
 
 int memcg_list_lru_alloc(struct mem_cgroup *memcg, struct list_lru *lru,
diff --git a/mm/memory.c b/mm/memory.c
index 7d09749c2676..74ee41255154 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -5486,7 +5486,7 @@ static struct folio *alloc_anon_folio(struct vm_fault *vmf)
 			folio_put(folio);
 			goto next;
 		}
-		if (order > 1 && folio_memcg_alloc_deferred(folio)) {
+		if (order > 1 && folio_memcg_alloc_deferred(folio, gfp)) {
 			folio_put(folio);
 			goto fallback;
 		}
diff --git a/mm/migrate_device.c b/mm/migrate_device.c
index b4660eeb975a..f39a27e70dff 100644
--- a/mm/migrate_device.c
+++ b/mm/migrate_device.c
@@ -843,7 +843,7 @@ static int migrate_vma_insert_huge_pmd_page(struct migrate_vma *migrate,
 		goto abort;
 	}
 
-	if (folio_memcg_alloc_deferred(folio)) {
+	if (folio_memcg_alloc_deferred(folio, gfp)) {
 		count_vm_event(THP_FAULT_FALLBACK);
 		count_mthp_stat(HPAGE_PMD_ORDER, MTHP_STAT_ANON_FAULT_FALLBACK);
 		ret = -ENOMEM;
diff --git a/mm/swap_state.c b/mm/swap_state.c
index d9e36c505398..9e0058fe3b5c 100644
--- a/mm/swap_state.c
+++ b/mm/swap_state.c
@@ -489,7 +489,7 @@ static struct folio *__swap_cache_alloc(struct swap_cluster_info *ci,
 		return ERR_PTR(-ENOMEM);
 	}
 
-	if (order > 1 && folio_memcg_alloc_deferred(folio)) {
+	if (order > 1 && folio_memcg_alloc_deferred(folio, gfp)) {
 		spin_lock(&ci->lock);
 		__swap_cache_do_del_folio(ci, folio, entry, shadow);
 		spin_unlock(&ci->lock);
-- 
2.56.1


