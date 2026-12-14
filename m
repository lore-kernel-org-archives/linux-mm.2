Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB633606A33A
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 04:19:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uNTEJN88
Received: by kanga.kvack.org (Postfix)
	id 7A0A96B05B5; Sun, 13 Dec 2026 23:19:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 729846B05B6; Sun, 13 Dec 2026 23:19:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F11A6B05B7; Sun, 13 Dec 2026 23:19:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 310066B05B5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 23:19:38 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 97FE8C0238
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:19:37 +0000 (UTC)
X-FDA: 85541284794.18.D8B8114
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	by imf21.hostedemail.com (Postfix) with ESMTP id D22BC1C0010
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 04:19:35 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uNTEJN88;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of adityamerchant08@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=adityamerchant08@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797221975;
	b=orERK90FVSy5ULCuoT7bdQW4LcIBmRTl2j6FDCPsWAk9s99NjUkEdTviohwC7eaSTxhxrx
	N5s82uD2cAwiDk03fiL/6+KZc9BHxlnBkJXDrBb19OT1jAS9yzDrx6tzw+b7lhoIWdibGC
	87riyqGCuNf8Q4MtyJneLisCjcx4Xcg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797221975;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ccLJkgV4OcKczkyHzeZmrfz6PmpmGIll9ufA1Po/9P8=;
	b=aluEzFCDU6mw/55MuUPPq/3XE2OfmWTcychEtOFtYdiapgrG6uFbirh3xZWsTahpbsFXiG
	nQdzG+aBzR2q/P6N11zUH9om/BD1B8VjjHteMzOltTZMYbqr6s5QfhDb1OXySeKNQkdNx9
	Pktw8XhetGBEVxXVXlKX6UC4dvHHVIA=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=uNTEJN88;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf21.hostedemail.com: domain of adityamerchant08@gmail.com designates 209.85.214.173 as permitted sender) smtp.mailfrom=adityamerchant08@gmail.com
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f04e3bf46dso23897665ad.2
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 20:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797221975; x=1797826775; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ccLJkgV4OcKczkyHzeZmrfz6PmpmGIll9ufA1Po/9P8=;
        b=uNTEJN88q1jNG6wYRlr7vyb1z0B9LSoVwi1q0KGXes6OJnMzMhESy1J5ksBJZqpizk
         OyjCYUXMoTw98EmkeqwL24wUuju8lXH6vPz3Yo2HTRGd++qC6DVLrgFOrSS2hIxWraum
         nWLTn1Q/9IUxRWAjKTFCF+51vNffSoJP98TEXwIyG/iTzSXVQMdaizidEbCKHjqeh4tL
         MfDwAvJW4+OSwWkM+XV/G+jIVZ3qMAaNwoiJstU6BkbRULhY7op1fj7l8WVbQZ4CRUx5
         O53ZHMtMWiCWk+lkVCcGhahYe12WL3kuwzztDOGWObpPTQQvb7KhziZV3JRAYhPEMgQc
         GS5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797221975; x=1797826775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ccLJkgV4OcKczkyHzeZmrfz6PmpmGIll9ufA1Po/9P8=;
        b=bdRTM2hxkWYaadx/gbY8aP7ES0pmtbCiJCqhRzGDcwi7VAMoeUbVpwLm3Ty1301PBY
         if4z4TbkDqfpD4XqqskSFQAAk0p3ldskhvIllchTTnAH1nf1EHtQ4sI+ATBIdUVdPdEB
         XPbP2CvGgKM5iTiV2zpnaWAA98LxpBuCc8zGxS8uR4//FjBiOONlWWYTXPK8m6ysFzON
         dEGY6A2U4mOxptl15UpDg78zO82gWZrhnu6OiFB6Su/chZBEzF1PF4SQBYnrUwqDDbiR
         x8VibIlw/eey8U+Lj5R/Nmh16kyxDGxhY+wJMX58+Wt9m6GcORbCpodxILkOt4HGZ2rz
         HJhg==
X-Forwarded-Encrypted: i=1; AL+hErGhmYGdE9TZJnatIypHtujCLtxIyRftTcyDM6eEfsig33TCpHfaYFhRY/zQrhnmddUihozs6mqoYQ==@kvack.org
X-Gm-Message-State: AB4q+uEavOrOIu9ALNaSiXafBQinu+Cipve3RwallL+qtEs0NWuLXcQX
	oeW8mU8LV+QbV2SvqP4EVNaZ/ieoXGoGJcFxNP0beLm/axp3yAemt3b+4E1UDxFtHDA=
X-Gm-Gg: AZFdTZe1g1uALvoEmX9RUvpuiHeDXlN1K+fgiKt5hiwAwlkHVXTije7jHPiHaDsrJbN
	KY9KjSh0Q4++5bHQUQEYjmpLr4xr9uD1MLwICapSyODDN6gWDqHEYihPH0CuVqqtWJrK0+BaASi
	GjXTIPDBK4ZrKaT7hFwwvtPj35aUPzlkxfyK5axywWcab0Evkrm24c+mBymd2T2IQEe71cFG0U8
	zTh/FXdpmGRmARYAiSJ0xKhsP24jFf9qGu5TNh67TDyJ/hTeuCXxFaW1/c5WOsqi8Wj/FicHI8h
	s1uChzyEgRPred+ol2nRVK/CUdQJAmoz2AMwVZitpjSveHjy1I13cU2DnIuKh0Vjh8+zf/eSt9c
	Qf4WMYyDX8fgbC5WexItA1lzEn0LHd/FBM26MIskhRt2orZHnKakanKrqJ2Zc+3Y6YLjpWlsn0/
	FG6FskPmmAnzApkOBz+uEOqT5cFRSrbPaje8xmSkXOCo2u0/Rbk44/qL+8c7oLmdShJq+PT9KKI
	Cs9U42geAvYEQbND6uV4CSnjO+g+vH2DmZAW8ndLE5ElCjUlF11h71uyJoh3UnSRS+rHbUAgvts
	doF7Qr8pQK1XAfJQRrgwLuFJwr0Rcdemd2y9uZoe9KslmuzggLQ/wx1tiVmRdgYWJjjkFS8Aj/R
	a4lzJ7qaKWEK+dkWq3RrdnSrrerCmUrsloQa8IXKjnoUX37oJaW7zHwjb8I/YXXN+jw==
X-Received: by 2002:a17:902:d510:b0:2ef:ee74:792 with SMTP id d9443c01a7336-2f4a973bd5amr38981745ad.41.1797221974529;
        Sun, 13 Dec 2026 20:19:34 -0800 (PST)
Received: from localhost ([137.23.55.188])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb9398sm29031815ad.73.2026.12.13.20.19.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 20:19:34 -0800 (PST)
From: Aditya Merchant <adityamerchant08@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>
Cc: Viacheslav Dubeyko <slava@dubeyko.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Tal Zussman <tz2294@columbia.edu>,
	David Howells <dhowells@redhat.com>,
	ceph-devel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] libceph: use alloc_page() for ceph_pagelist pages
Date: Mon, 14 Dec 2026 09:49:16 +0530
Message-ID: <20261214041917.2370-2-adityamerchant08@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261214041917.2370-1-adityamerchant08@gmail.com>
References: <20261214041917.2370-1-adityamerchant08@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: D22BC1C0010
X-Stat-Signature: gxz4napy77qoch4dz7d8izjmowczojcd
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797221975-83942
X-HE-Meta: U2FsdGVkX1+PJClFx7fFrRI2B47l75lbu59Tr92pUsvLsmlyUse+pHVyueXRckJ1nGLcElT6WVp01pC+9NpXKI7buXl/Pgxya11P6k/IRpmQNMXXx8RAlmWQIOv5hNqsw3suvy1O8Gec7SSQqg/TenL3h7Crz9I7uwYo/d9COhncI7dO46DZJwiJS8QLi5Kz8gjYho2mIDBAaFZGfJ0c6eGpXF8jW+n47mRrbYnAUwrfNY+DkAcwQS8mkpxLGYgoNXjiChZ0KLQQH+Q1UXVJ6/oIwdskW3aWnwjoSPjEMgArPiREYK/KKA1rPoLcowloYCIPqc/3Uky/TSxGdFQ969nIc1vlA8qdiqjYhBRoAqRE3gqt/6O7gZiGRNidLffRsYf/mgERWMMLEik1RVWy3NuW3tHhKe0atYqehpDktvZGqt2KLhJHlUzeYiDiXe5O4TFVlVCAVVvZ/j0wlM8ZnG0MlL1R8t41XVNjJ7jg14DcFiLy5Z2x6dOCiW8HtM9HrIb7/apu2aQj92pR6kCj/07KwyG8etjuAC97LpQEVQjt35VbBVMUxHnkiMb8GNypAgVjMypjtCYFwyvGcRTOjOQbF8yRAO3w3Fbe13PTITxI85FnT1PwSwuyBhjvtbQJ3zw/dLXmtwFzgUNsCdL+sIxQIqm3mIFdHz07SuYwvzlhlbDmJan7h4dXGi6ZSLmkYUWo/4lfYeq3/QJR74DE/vTGP/JNMS3NP2199YxiESbkTHZgUel23Z04Y4KF1O3xKT83w2t+DVDTpagfsOUmMu8yOtXfy0LtGLQ5XjFO68r55bHnZjANfIy421ZzNlXthgYi4gfvsd/mg2sIt7TyQ7g8TEhZIa+2IeEfot0ZsltppOtbY+s8P43TkfwYej1LwEflr9zt6pJ+mW0GaMqEwUDJUB7OvXoK8YGu92VqW4d3EtUkioS3/4FdiSuWw8B2jQeyYtHkQ6nW2DS0ktY
 hX5dUCsB
 jKW+pjPY6jY+6bqbgCYZevSZkcuu3Xz7AHLGAzsIzM+9nKBOGMLUFy89r8wyx3RpxAQLgJBHQJ+MF0cxl6wtkXd/DLcX6COoVyZhvTzJFlRVVKKjJRREvdMTi/thB9zAyNbsyDI5Nu9BRXkBAh6Xvbqomh8ASkH8NRCfFvFxBxyQHjBwp8oCsriO41KE9TApwB+L9jQXqZC51dOlj2CJ2atff+VpF85RZBFj6F/HFdvKTrQhwSgoAbdMmGDrPkaH76q8qTGVhLOUlp6MeYj+AIADWqkCyvWmDF7NvVeZdHD8MgCaCOmjTXkocT6LekLXb/qGQXQWH9j1pXCBnkWJn6FMqFwA0jA0CrPXoUHfKSfbeyngHiHTi7KUec3M/N811mYgeV+HLu73TFRBdM6pUW0w9wopufSegiOWwOtayZCoDtYiPW62oqOyF+QN8V8GUh+OckxIkFmc9NmEkfSHX1/HippA8nbiQ7nwD58AxKmA1uIMPl9NS6rpL06m6jTGRUA6G9aQ33Cs1W3YpYRB5rEa+Xu902vpmigAbOpkyev+t/LvPuAvuBZpjABBlZFQa8/gJZDCPVGbNPNl1RGp7na9kJGaYGmdMY/8CH3ijdPfpk0unPx/NXbljNdvHxmEwrVlCsxzHnwiE7kF86VywrIkIY4fYH/H9P/oCeIl9evKHSGjNiDK0wjLdkX7CLu/1y0Jz/Af6jp0IeyO02PRtMB9ZPL/avRRruZBt+z6k2ciyRUsmWCoJxjXjFQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ceph_pagelist_addpage() and ceph_pagelist_reserve() allocate the pages
of a pagelist with __page_cache_alloc(). These pages never enter the
page cache: they are kept on the pagelist through page->lru, mapped
with kmap() and freed with __free_page(). They do not need the cpuset
memory spread policy that __page_cache_alloc() applies, and
__page_cache_alloc() is slated for removal [1]. Use alloc_page()
instead, as commit f97509aff515 ("libceph: use alloc_page() in
ceph_alloc_page_vector()") did for page vectors.

This also fixes how the pages are accounted with
CONFIG_MEM_ALLOC_PROFILING. __page_cache_alloc() is an inline function
in pagemap.h that allocates through the alloc_hooks() macro
filemap_alloc_folio(), so the allocation tag belongs to the line in the
header, and the two call sites in pagelist.c share it. /proc/allocinfo
with five pagelist pages allocated:

     20480        5 include/linux/pagemap.h:664 func:__page_cache_alloc

and with this patch:

     12288        3 net/ceph/pagelist.c:110 func:ceph_pagelist_reserve
      8192        2 net/ceph/pagelist.c:59 func:ceph_pagelist_addpage

The numbers are from x86_64 defconfig with CEPH_LIB and
MEM_ALLOC_PROFILING, booted in QEMU, and a small test module that
reserves three pages on one pagelist, appends 6144 bytes to another,
reads them back and releases both. Not tested against a Ceph cluster.

Fixes: b951aaff5035 ("mm: enable page allocation tagging")
Link: https://lore.kernel.org/20260913-ceph-alloc-page-v1-0-c436f2f4c068@columbia.edu [1]
Assisted-by: Claude:mythos-5.2
Signed-off-by: Aditya Merchant <adityamerchant08@gmail.com>
---
 net/ceph/pagelist.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ceph/pagelist.c b/net/ceph/pagelist.c
index 40847d873cff..f848dfcf60cc 100644
--- a/net/ceph/pagelist.c
+++ b/net/ceph/pagelist.c
@@ -56,7 +56,7 @@ static int ceph_pagelist_addpage(struct ceph_pagelist *pl)
 	struct page *page;
 
 	if (!pl->num_pages_free) {
-		page = __page_cache_alloc(GFP_NOFS);
+		page = alloc_page(GFP_NOFS);
 	} else {
 		page = list_first_entry(&pl->free_list, struct page, lru);
 		list_del(&page->lru);
@@ -107,7 +107,7 @@ int ceph_pagelist_reserve(struct ceph_pagelist *pl, size_t space)
 	space = (space + PAGE_SIZE - 1) >> PAGE_SHIFT;   /* conv to num pages */
 
 	while (space > pl->num_pages_free) {
-		struct page *page = __page_cache_alloc(GFP_NOFS);
+		struct page *page = alloc_page(GFP_NOFS);
 		if (!page)
 			return -ENOMEM;
 		list_add_tail(&page->lru, &pl->free_list);
-- 
2.53.0


