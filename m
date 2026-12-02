Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 229B060A2612
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 03:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vCvHQc4n
Received: by kanga.kvack.org (Postfix)
	id 2E63E6B0615; Tue,  1 Dec 2026 22:17:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2BDDA6B061A; Tue,  1 Dec 2026 22:17:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1ADAC6B061F; Tue,  1 Dec 2026 22:17:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E48C06B0615
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 22:17:32 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 694021A0183
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:17:32 +0000 (UTC)
X-FDA: 85497582744.21.D95BC7C
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	by imf16.hostedemail.com (Postfix) with ESMTP id 874E8180003
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 03:17:30 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vCvHQc4n;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796181450;
	b=mb3Dg8Y0M1nSX+MG+2MwmMO9+HMTv7H7mMwYQVoGvSVjX19LitmzC+IYZ5LYz0b58fH1Da
	jRYbQ5X2rRKWZTP+k9YZrDY9UF36P9X6mkdMO5jMpcvHEJIhdMpHbPl7bmPEQHImr6K37O
	ScN+Lrjbhaqgw1LxxNzBAgSmcMH3P/0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796181450;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ogq1nm96zz0opKC5BpZLS13zzRJ1ZG58rHygDZImGBM=;
	b=G/jnOmQn5J3FkMvM7z7WzilwqRbsPO16Aq/jUwuSroV25pVxv5Iu9oVY2m44vQqv0Hs1w+
	NLF4lRRKnYLpgSktpaF3P2CerLy6vlp79/gAhttKZkDA51z/Ke/aI3pY1dz9T0kMZoj4Vq
	0IWahlz0oDl2/dpjjrUJROdIcSadWLA=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=vCvHQc4n;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf16.hostedemail.com: domain of ericcurtin17@gmail.com designates 209.85.128.42 as permitted sender) smtp.mailfrom=ericcurtin17@gmail.com
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso126301435e9.1
        for <linux-mm@kvack.org>; Tue, 01 Dec 2026 19:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181449; x=1796786249; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ogq1nm96zz0opKC5BpZLS13zzRJ1ZG58rHygDZImGBM=;
        b=vCvHQc4ngBt8G5Y4W6qytkEaUUfopf21wQAkzHk4J9fmMXi2LoQlwC9DwnHBMGLZuy
         iIgMDt1fa6UId8IkSaQ6NkR/gDrI/5kuWc38HDh32eFVF78N2Z7CnjAt4ybHzLf6uG68
         Hgrd/3hya4ggr6DDzMf0Hkicxj0xxB7eB3MlpHLpxIMYS3n+RH1yf8iKqsSkYB6RS2HS
         Q4NTaBDXzcQPftxeKyOjVMdcQbjg7lJr+O3CbjRmTvR/QTQgVshL2nQiGbSpTa6xWBOB
         Ts5sgxklkcbvqbLW+n8qJJhnqNOvnWqr13p+ltlzgjWTVA0DkIMGvv3SZBbXvqftJR7A
         pe1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181449; x=1796786249;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ogq1nm96zz0opKC5BpZLS13zzRJ1ZG58rHygDZImGBM=;
        b=QJj09osTUoUzbk9wkj+SI1ERE6o8fZMAAIgQcOhA4+HtHe8KPLri2DgjHP2gHE3ZGW
         XRXjvevTcokOvVoyjN6ytfuEREbqMmV7ZyrBFdvftb+vwjQ63uzUVjXQkU1ZjaMnNdF4
         fMc57K1hxQfHdXLvABK4F0LLAL0zys6h6iLlx+Y/nqIIwXn5J0nDXGoNPUTO9k7buWrl
         6qw3cQ0cXBHNSGtMPyEeoLvr5S63RJ5fw86Mnqjz/T95dgfswfB+KGgZesB8yNL5saMW
         0qjeIJ+MmDhWxL/ePT6sps13DVApTdkD1TUNOn1Od4ekQ4ux8bWnlyygPfATg5y1xTV/
         QL5A==
X-Forwarded-Encrypted: i=1; AL+hErGh9CU67N8Mx+dbdTz/OghtS9jL/Sn77PFNjYBW+i58Ud+hqQhKcWtmZ058MSvnE7pJBqgNkM6vvw==@kvack.org
X-Gm-Message-State: APuU4Z+GrIMchsk9E+ARKtR9IENGY+Vrw5sKdCAQH7Mr9BGwsZDhoKSw
	8zHONCmIeRjorP/FQlKIhU0ZWzy0Cdukbo/+e0PEGjbWK974I6OM9FNz
X-Gm-Gg: AZFdTZfcTBsCPZdM9fKWFbfP2cQ0YDwwUwWzODB30jPwGx/eF9LeucqZStOKQrmp0rY
	L7XDVURr052ThPoI9Sl7GfaSMEAYC+D9p0X2cv71wOJQXExDZtjFaPGumK7u7CNdhPdopSvsGWo
	mc0pG3+dem6JNH4I1OEQge4uM6JZeSQpbZMSUFtG2GSfYkSFbiaJhK7Sd/VSsmkq71MySGGZW9t
	rh9uK4qKRRUXRPj9IRNTR+9Sf44tGLp3dBwiSbs3Vk8lZy5XKy0DZuc5lk0VTaEb/UFC0LTIKIn
	wU+tw+74aNJR9qCCi/X5uyUMebvLx6UTpBwGOfZ6hzTyXQKowfVmXlskBv3wW/dPGaP0yzX+hpC
	5wEqvo/oa3yhNo4r0ftLZNBQpw4Q0y8tDkfC+MVSdkQg4BH7NI/jEP1qpTvTsTDvROSUZGdRGb2
	5uqhnE+WztZJxrcvaDkK8c3eStMRRTu0WSCy58quUKdDs8oVdTGqLpPyb+BXAXOHzTwrBed7OX7
	koVnYSP2xb68eB15mIHba2LNiXXrxN+V2alVugnaLORAbXBd0elt393UH7kvTVsFU8G2uupwGCR
	lU+C5U2NfF9J/p5eNM3TtO13BszCrl0Fg8fqcN0=
X-Received: by 2002:a05:6000:2990:10b0:492:b5e9:4916 with SMTP id ffacd0b85a97d-4abb079237dmr53580457f8f.24.1796181449145;
        Tue, 01 Dec 2026 19:17:29 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4b34e9c3ffesm61468691f8f.19.2026.12.01.19.17.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:17:27 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Richard Weinberger <richard@nod.at>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Dan Williams <djbw@kernel.org>,
	Vishal Verma <vishal.l.verma@intel.com>,
	Dave Jiang <dave.jiang@intel.com>,
	Alison Schofield <alison.schofield@intel.com>,
	Ira Weiny <iweiny@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Harry Yoo <harry@kernel.org>,
	Hao Li <hao.li@linux.dev>,
	Christoph Lameter <cl@gentwo.org>,
	David Rientjes <rientjes@google.com>,
	Roman Gushchin <roman.gushchin@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Youngjun Park <youngjun.park@lge.com>,
	Zi Yan <ziy@nvidia.com>,
	Nico Pache <nico.pache@linux.dev>,
	Dev Jain <dev.jain@arm.com>,
	Lance Yang <lance.yang@linux.dev>,
	Usama Arif <usama.arif@linux.dev>,
	Kiryl Shutsemau <kas@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Muchun Song <muchun.song@linux.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Pedro Falcato <pfalcato@suse.de>,
	Jann Horn <jannh@google.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>,
	Jan Kara <jack@suse.cz>,
	Uladzislau Rezki <urezki@gmail.com>,
	linux-mtd@lists.infradead.org,
	nvdimm@lists.linux.dev,
	linux-mm@kvack.org,
	cgroups@vger.kernel.org,
	linux-fsdevel@vger.kernel.org
Subject: [RFC PATCH v2 13/13] mm: Use PAGE_SIZE_MIN/MAX where a compile-time constant is required
Date: Wed,  2 Dec 2026 03:16:34 +0000
Message-ID: <20261202031647.1690622-14-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031647.1690622-1-ericcurtin17@gmail.com>
References: <20261202031647.1690622-1-ericcurtin17@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 73iu1qoppt6qowhwjuxqqth8ra1r77kn
X-Rspam-User:
X-Rspamd-Queue-Id: 874E8180003
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796181450-451183
X-HE-Meta: U2FsdGVkX18NQ+iaJF9OB/GPQ6WzUwSHeUZ8ouKCu+ueSUmr/9l/wiJuNKWoeXY9wRAwfbCnXJxDTcOyEHO4Ms4ICzB1xSB03mQOiqxU1i0A3Ut8M2LcBngG1PbdrdbdP5+zXkCdkfdh4KnOARxAKcC747qsc4nPQKy3n/wY4bkU5PXAekdOIz5V9bI0WzqZLoDZTGGRqplBIWmdgAwJkkY6lIwkeZRDZrQQwi/KI6ZfXeX8LjZ7bS2RpWvDqZIJpHg8I20pZc5qZUHhsQW7uVV0ndPk1RXqCwTxDqgMnGgSULgJlbSZ7PaqAtBidvwlDv8EblXdXWDicviHFJJhJEAIlwIEPtdqh+G2lmdlmouDXlAuwoFZIW13bMWH6iHQHmEkSZiWOHMTbK1pFuRQAR8qLSMq6ah4nmdoM5TMFJA1dQ8MOZEYwQ2BfNOHtFPEUNnaOGGt0Ewf6RgJ1SxG3mq7EUM5EOFAM9t5KnU6SpWN5T25MrQQsqokfGOhYAEghRCT7EcCAfiZNBqkaCWQFlrsQQi6ZFnddiNjcvnOeFwwKLKIz0J69plHooVnCgjhoqf+NyYVvFlXPb90KWo6ZpIxxQNo/LWNe/yqMJP5UBsbmBQbYOOfG32S6uBt4V8snvy48y0BdaqnCUry/OxBKOHoVhQmnMWF2d2OpFJUwRnEJfy7LeTf1FqII7JEcGa2x8HOs+vW8jP1JdnwoMs3R1TqbSLoVh7XjwGxMvbzZQBK/Z4y+XtmzEqNHqKf4wvgfx1TzrSK+I8kOxVBUXOH2xt26gYSs+2euY4V28cNHR9TAxTOleGcRqGm5VEvRCe7c8M6hGVlIzM0HkF8wfaTxfeuyrkkWUTFrjCaSa5SfqnQ1+UHEE5dCQYOG2RHRnAdIINxzqCmYOakffxZ8f7qfhDULnm4JEbJbl8WIJDUZcPnbla/Cg2TX0qlqSUKp1uqRkwlxjgIX5QbRbX69ch
 PlJ3KTdr
 xNUkpZGb58XTWprtzZ2BHbnW6NDSJ6yflEs3/0JVKg5c/eqaeKbHGxNbEt2QADpjJVN6xlSV4adFXsbsjK5aKZR5cXM0EkATzvGJOaw9Aw5GR/JlFCwzIgjlhknlprWokwFVxeP2sGk+4hAVh6wVAoCo3gFbfHnqvyTQhc8JKv/9tc8QujNs6RC1onia6NwdhrVe8pOxE/YfG7boPH5SaNnhbB7wxXjEhGsQugyOefkLGZ9XodOuC6Bb6kKaaf8119RxN0SP+DjfYPuReA47csn+k4JA1gKkqhDe4X5UjIzuLbD01vDWfms3ZXxwgflacA+rptj4qG4RbhwHipUpAtzeeAKpCV2xq0lcfQdUY6NLV7FXVd05aBL69rgxeTG0WbLo4Nb1NugGSKABRV+QexAV2gOfivx6X004Keb5mqQSbFjh/7ti6aZLYxUfyJkJg5sKGdCFj9sFFQu+tqF9RduVfNi1D9OPy6aGxFIGFl1ISx/0v4/XEurN5NYLn08GG0KEWTYXZLst/a7reaGh7G9gfF9tWn99WUPieXdWZBZVqm/1cuXgezZomOjuYMuBxCHdZnvl0ImUEYw/yiFSO8Q2o+AFF0Vb6B6NyZ0OufsXbI5nOeZe2e9RfCHZjTPqsfIbFAKsxKQQF7D29rpO+18f2ZFQbPhcrwjiWEEANLBxvNtik0EmM1ZJQyY12Sp/ytV77Ju266J5yCje0COgh4t26fWe5CvNj/bLkQiQwg2Zx3KSFeCly5C0P2vXdlo+eXQvvGZKDe1o/qR3cndQUfDWvGNuBJMzN2I1FT6FyNCiWAMp3WlYtUssUTwEgAumc0ZFy1DTWMtbqZkofPOLZ4XWIiQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ryan Roberts <ryan.roberts@arm.com>

With arm64 boot-time page size selection, PAGE_SIZE and PAGE_SHIFT are
not compile-time constants. Convert the mm code that needs a constant,
using the PAGE_{SIZE,SHIFT}_{MIN,MAX} limits.

- struct vmap_block: replace the used_map bitmap with a flexible array
  and size the allocation in new_vmap_block() with struct_size().
- union swap_header: drop the page-sized "magic" member and locate the
  signature at SWAP_HEADER_MAGIC, i.e. PAGE_SIZE - 10, using pointer
  arithmetic. Update MAX_SWAP_BADPAGES, read_swap_header() and mtdswap.
- BUILD_BUG_ON(), static_assert() and #if checks in memcontrol, mmzone,
  slub, sparse, leafops and ptep_lockptr() now compare against the
  appropriate limit. Add PFN_SECTION_SHIFT_MIN and SWP_PFN_BITS_MAX for
  this. struct page_frag uses PAGE_SIZE_MAX to choose its field widths.
- stack_guard_gap, fault_around_pages and dirty_bytes_min are defined
  with DEFINE_GLOBAL_PAGE_SIZE_VAR*() so that they can be initialised
  at boot.
- str_dup[] for thp_anon= is a fixed SZ_4K instead of PAGE_SIZE; a
  valid string fits easily for any page size.
- kmem_buckets is sized with KMALLOC_SHIFT_HIGH_MAX, and
  __assume_page_alignment uses PAGE_SIZE_MIN. Add KMALLOC_SHIFT_HIGH_MIN
  and _MAX, and KMALLOC_MAX_CACHE_SIZE_MIN and _MAX, for this.
- _kmalloc_noprof() and _kmalloc_node_noprof() keep the compile-time
  large-versus-cache choice for sizes outside the MIN/MAX cache size
  range. Constant sizes in between go to __kmalloc_noprof() and
  __kmalloc_node_noprof(), so the decision is made at run time.

The ND_MIN_NAMESPACE_SIZE format in nvdimm is changed to %#lx with a
cast, as it is no longer an int constant.

No functional change for compile-time page sizes.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 drivers/mtd/mtdswap.c           |  4 ++--
 drivers/nvdimm/namespace_devs.c |  4 ++--
 include/linux/leafops.h         |  2 +-
 include/linux/mm.h              |  2 +-
 include/linux/mm_types_task.h   |  2 +-
 include/linux/mmzone.h          |  3 ++-
 include/linux/slab.h            | 30 ++++++++++++++++++++----------
 include/linux/swap.h            | 16 +++++++++++-----
 include/linux/swapops.h         |  4 ++++
 mm/huge_memory.c                |  4 ++--
 mm/memcontrol.c                 |  4 ++--
 mm/memory.c                     |  4 ++--
 mm/mmap.c                       |  2 +-
 mm/page-writeback.c             |  2 +-
 mm/slub.c                       |  2 +-
 mm/sparse.h                     |  2 +-
 mm/swapfile.c                   |  2 +-
 mm/vmalloc.c                    |  6 ++++--
 18 files changed, 59 insertions(+), 36 deletions(-)

diff --git a/drivers/mtd/mtdswap.c b/drivers/mtd/mtdswap.c
index 92e38ece8931..7b20e49d5a25 100644
--- a/drivers/mtd/mtdswap.c
+++ b/drivers/mtd/mtdswap.c
@@ -1063,13 +1063,13 @@ static int mtdswap_auto_header(struct mtdswap_dev *d, char *buf)
 {
 	union swap_header *hd = (union swap_header *)(buf);
 
-	memset(buf, 0, PAGE_SIZE - 10);
+	memset(buf, 0, SWAP_HEADER_MAGIC);
 
 	hd->info.version = 1;
 	hd->info.last_page = d->mbd_dev->size - 1;
 	hd->info.nr_badpages = 0;
 
-	memcpy(buf + PAGE_SIZE - 10, "SWAPSPACE2", 10);
+	memcpy(buf + SWAP_HEADER_MAGIC, "SWAPSPACE2", 10);
 
 	return 0;
 }
diff --git a/drivers/nvdimm/namespace_devs.c b/drivers/nvdimm/namespace_devs.c
index 3aa0a9026efa..10d5ce31eb4f 100644
--- a/drivers/nvdimm/namespace_devs.c
+++ b/drivers/nvdimm/namespace_devs.c
@@ -1478,8 +1478,8 @@ struct nd_namespace_common *nvdimm_namespace_common_probe(struct device *dev)
 
 	size = nvdimm_namespace_capacity(ndns);
 	if (size < ND_MIN_NAMESPACE_SIZE) {
-		dev_dbg(&ndns->dev, "%pa, too small must be at least %#x\n",
-				&size, ND_MIN_NAMESPACE_SIZE);
+		dev_dbg(&ndns->dev, "%pa, too small must be at least %#lx\n",
+				&size, (unsigned long)ND_MIN_NAMESPACE_SIZE);
 		return ERR_PTR(-ENODEV);
 	}
 
diff --git a/include/linux/leafops.h b/include/linux/leafops.h
index 4c1476ae3234..414da42ffc4c 100644
--- a/include/linux/leafops.h
+++ b/include/linux/leafops.h
@@ -355,7 +355,7 @@ static inline pte_marker softleaf_to_marker(softleaf_t entry)
 static inline bool softleaf_has_pfn(softleaf_t entry)
 {
 	/* Make sure the swp offset can always store the needed fields. */
-	BUILD_BUG_ON(SWP_TYPE_SHIFT < SWP_PFN_BITS);
+	BUILD_BUG_ON(SWP_TYPE_SHIFT < SWP_PFN_BITS_MAX);
 
 	if (softleaf_is_migration(entry))
 		return true;
diff --git a/include/linux/mm.h b/include/linux/mm.h
index 14a35440c806..caca5fcff031 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -4070,7 +4070,7 @@ static inline spinlock_t *pte_lockptr(struct mm_struct *mm, pmd_t *pmd)
 static inline spinlock_t *ptep_lockptr(struct mm_struct *mm, pte_t *pte)
 {
 	BUILD_BUG_ON(IS_ENABLED(CONFIG_HIGHPTE));
-	BUILD_BUG_ON(MAX_PTRS_PER_PTE * sizeof(pte_t) > PAGE_SIZE);
+	BUILD_BUG_ON(MAX_PTRS_PER_PTE * sizeof(pte_t) > PAGE_SIZE_MAX);
 	return ptlock_ptr(virt_to_ptdesc(pte));
 }
 
diff --git a/include/linux/mm_types_task.h b/include/linux/mm_types_task.h
index 2f760f472e19..2fe24a31e24d 100644
--- a/include/linux/mm_types_task.h
+++ b/include/linux/mm_types_task.h
@@ -35,7 +35,7 @@ struct page;
 
 struct page_frag {
 	struct page *page;
-#if (BITS_PER_LONG > 32) || (PAGE_SIZE >= 65536)
+#if (BITS_PER_LONG > 32) || (PAGE_SIZE_MAX >= 65536)
 	__u32 offset;
 	__u32 size;
 #else
diff --git a/include/linux/mmzone.h b/include/linux/mmzone.h
index 72ffb2959c4f..bf317cc1a83a 100644
--- a/include/linux/mmzone.h
+++ b/include/linux/mmzone.h
@@ -1990,6 +1990,7 @@ static inline bool movable_only_nodes(nodemask_t *nodes)
  */
 #define PA_SECTION_SHIFT	(SECTION_SIZE_BITS)
 #define PFN_SECTION_SHIFT	(SECTION_SIZE_BITS - PAGE_SHIFT)
+#define PFN_SECTION_SHIFT_MIN	(SECTION_SIZE_BITS - PAGE_SHIFT_MAX)
 
 #define NR_MEM_SECTIONS		(1UL << SECTIONS_SHIFT)
 
@@ -1999,7 +2000,7 @@ static inline bool movable_only_nodes(nodemask_t *nodes)
 #define SECTION_BLOCKFLAGS_BITS \
 	((1UL << (PFN_SECTION_SHIFT - pageblock_order)) * NR_PAGEBLOCK_BITS)
 
-#if (MAX_PAGE_ORDER + PAGE_SHIFT) > SECTION_SIZE_BITS
+#if (MAX_PAGE_ORDER + PAGE_SHIFT_MAX) > SECTION_SIZE_BITS
 #error Allocator MAX_PAGE_ORDER exceeds SECTION_SIZE
 #endif
 
diff --git a/include/linux/slab.h b/include/linux/slab.h
index cda126def67a..8078eb3eb0f5 100644
--- a/include/linux/slab.h
+++ b/include/linux/slab.h
@@ -653,7 +653,7 @@ static inline unsigned int arch_slab_minalign(void)
  */
 #define __assume_kmalloc_alignment __assume_aligned(ARCH_KMALLOC_MINALIGN)
 #define __assume_slab_alignment __assume_aligned(ARCH_SLAB_MINALIGN)
-#define __assume_page_alignment __assume_aligned(PAGE_SIZE)
+#define __assume_page_alignment __assume_aligned(PAGE_SIZE_MIN)
 
 /*
  * Kmalloc array related definitions
@@ -664,6 +664,8 @@ static inline unsigned int arch_slab_minalign(void)
  * (PAGE_SIZE*2).  Larger requests are passed to the page allocator.
  */
 #define KMALLOC_SHIFT_HIGH	(PAGE_SHIFT + 1)
+#define KMALLOC_SHIFT_HIGH_MIN	(PAGE_SHIFT_MIN + 1)
+#define KMALLOC_SHIFT_HIGH_MAX	(PAGE_SHIFT_MAX + 1)
 #define KMALLOC_SHIFT_MAX	(MAX_PAGE_ORDER + PAGE_SHIFT)
 #ifndef KMALLOC_SHIFT_LOW
 #define KMALLOC_SHIFT_LOW	3
@@ -671,8 +673,12 @@ static inline unsigned int arch_slab_minalign(void)
 
 /* Maximum allocatable size */
 #define KMALLOC_MAX_SIZE	(1UL << KMALLOC_SHIFT_MAX)
-/* Maximum size for which we actually use a slab cache */
+/* Maximum size for which we actually use slab cache (may not be const) */
 #define KMALLOC_MAX_CACHE_SIZE	(1UL << KMALLOC_SHIFT_HIGH)
+/* Smallest maximum size for which we actually use slab cache (always const) */
+#define KMALLOC_MAX_CACHE_SIZE_MIN	(1UL << KMALLOC_SHIFT_HIGH_MIN)
+/* Largest maximum size for which we actually use slab cache (always const) */
+#define KMALLOC_MAX_CACHE_SIZE_MAX	(1UL << KMALLOC_SHIFT_HIGH_MAX)
 /* Maximum order allocatable via the slab allocator */
 #define KMALLOC_MAX_ORDER	(KMALLOC_SHIFT_MAX - PAGE_SHIFT)
 
@@ -738,7 +744,7 @@ enum kmalloc_cache_type {
 	NR_KMALLOC_TYPES
 };
 
-typedef struct kmem_cache * kmem_buckets[KMALLOC_SHIFT_HIGH + 1];
+typedef struct kmem_cache * kmem_buckets[KMALLOC_SHIFT_HIGH_MAX + 1];
 
 extern kmem_buckets kmalloc_caches[NR_KMALLOC_TYPES];
 
@@ -836,7 +842,7 @@ static __always_inline unsigned int __kmalloc_index(size_t size,
 	/* Will never be reached. Needed because the compiler may complain */
 	return -1;
 }
-static_assert(PAGE_SHIFT <= 20);
+static_assert(PAGE_SHIFT_MAX <= 20);
 #define kmalloc_index(s) __kmalloc_index(s, true)
 
 #include <linux/alloc_tag.h>
@@ -984,13 +990,15 @@ static __always_inline __alloc_size(1) void *_kmalloc_noprof(size_t size, gfp_t
 	if (__builtin_constant_p(size) && size) {
 		unsigned int index;
 
-		if (size > KMALLOC_MAX_CACHE_SIZE)
+		if (size > KMALLOC_MAX_CACHE_SIZE_MAX)
 			return __kmalloc_large_noprof(size, flags);
 
-		index = kmalloc_index(size);
-		return __kmalloc_cache_noprof(
+		if (size <= KMALLOC_MAX_CACHE_SIZE_MIN) {
+			index = kmalloc_index(size);
+			return __kmalloc_cache_noprof(
 				kmalloc_caches[kmalloc_type(flags, token)][index],
 				flags, size);
+		}
 	}
 	return __kmalloc_noprof(PASS_TOKEN_PARAMS(size, token), flags);
 }
@@ -1189,13 +1197,15 @@ static __always_inline __alloc_size(1) void *_kmalloc_node_noprof(size_t size, g
 	if (__builtin_constant_p(size) && size) {
 		unsigned int index;
 
-		if (size > KMALLOC_MAX_CACHE_SIZE)
+		if (size > KMALLOC_MAX_CACHE_SIZE_MAX)
 			return __kmalloc_large_node_noprof(size, flags, node);
 
-		index = kmalloc_index(size);
-		return __kmalloc_cache_node_noprof(
+		if (size <= KMALLOC_MAX_CACHE_SIZE_MIN) {
+			index = kmalloc_index(size);
+			return __kmalloc_cache_node_noprof(
 				kmalloc_caches[kmalloc_type(flags, token)][index],
 				flags, node, size);
+		}
 	}
 	return __kmalloc_node_noprof(PASS_KMALLOC_PARAMS(size, NULL, token), flags, node);
 }
diff --git a/include/linux/swap.h b/include/linux/swap.h
index 4f686709d71f..4d6f00c2b7ac 100644
--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -117,10 +117,16 @@
  * bootbits...
  */
 union swap_header {
-	struct {
-		char reserved[PAGE_SIZE - 10];
-		char magic[10];			/* SWAP-SPACE or SWAPSPACE2 */
-	} magic;
+	/*
+	 * Exists conceptually, but since PAGE_SIZE may not be known at compile
+	 * time, we must access through pointer arithmetic at run time.
+	 *
+	 * struct {
+	 * 	char reserved[PAGE_SIZE - 10];
+	 * 	char magic[10];			   SWAP-SPACE or SWAPSPACE2
+	 * } magic;
+	 */
+#define SWAP_HEADER_MAGIC	(PAGE_SIZE - 10)
 	struct {
 		char		bootbits[1024];	/* Space for disklabel etc. */
 		__u32		version;
@@ -185,7 +191,7 @@ struct swap_extent {
  * Max bad pages in the new format..
  */
 #define MAX_SWAP_BADPAGES \
-	((offsetof(union swap_header, magic.magic) - \
+	((SWAP_HEADER_MAGIC - \
 	  offsetof(union swap_header, info.badpages)) / sizeof(int))
 
 enum {
diff --git a/include/linux/swapops.h b/include/linux/swapops.h
index 603f9e3f909c..a5cdb7baa830 100644
--- a/include/linux/swapops.h
+++ b/include/linux/swapops.h
@@ -35,10 +35,14 @@
  */
 #ifdef MAX_PHYSMEM_BITS
 #define SWP_PFN_BITS		(MAX_PHYSMEM_BITS - PAGE_SHIFT)
+#define SWP_PFN_BITS_MAX	(MAX_PHYSMEM_BITS - PAGE_SHIFT_MIN)
 #else  /* MAX_PHYSMEM_BITS */
 #define SWP_PFN_BITS		min_t(int, \
 				      sizeof(phys_addr_t) * 8 - PAGE_SHIFT, \
 				      SWP_TYPE_SHIFT)
+#define SWP_PFN_BITS_MAX	min_t(int, \
+				      sizeof(phys_addr_t) * 8 - PAGE_SHIFT_MIN, \
+				      SWP_TYPE_SHIFT)
 #endif	/* MAX_PHYSMEM_BITS */
 #define SWP_PFN_MASK		(BIT(SWP_PFN_BITS) - 1)
 
diff --git a/mm/huge_memory.c b/mm/huge_memory.c
index d065b26a94df..5d60c15af51f 100644
--- a/mm/huge_memory.c
+++ b/mm/huge_memory.c
@@ -1169,7 +1169,7 @@ static int __init setup_transparent_hugepage(char *str)
 }
 __setup("transparent_hugepage=", setup_transparent_hugepage);
 
-static char str_dup[PAGE_SIZE] __initdata;
+static char str_dup[SZ_4K] __initdata;
 static int __init setup_thp_anon(char *str)
 {
 	char *token, *range, *policy, *subtoken;
@@ -1178,7 +1178,7 @@ static int __init setup_thp_anon(char *str)
 	int start, end, nr;
 	char *p;
 
-	if (!str || strlen(str) + 1 > PAGE_SIZE)
+	if (!str || strlen(str) + 1 > SZ_4K)
 		goto err;
 	strscpy(str_dup, str);
 
diff --git a/mm/memcontrol.c b/mm/memcontrol.c
index afbb638e7e1c..7dd9405ea50e 100644
--- a/mm/memcontrol.c
+++ b/mm/memcontrol.c
@@ -2115,7 +2115,7 @@ struct obj_stock_pcp {
 	int16_t node_id;
 	int16_t nr_slab_reclaimable_b;
 	int16_t nr_slab_unreclaimable_b;
-#if PAGE_SHIFT > 16
+#if PAGE_SHIFT_MAX > 16
 	/*
 	 * On rare archs with 256KiB base page size (hexagon and powerpc 44x)
 	 * keep nr_bytes to unsigned int as uint16_t cannot represent the full
@@ -5973,7 +5973,7 @@ int __init mem_cgroup_init(void)
 	 * to work fine, we should make sure that the overfill threshold can't
 	 * exceed S32_MAX / PAGE_SIZE.
 	 */
-	BUILD_BUG_ON(MEMCG_CHARGE_BATCH > S32_MAX / PAGE_SIZE);
+	BUILD_BUG_ON(MEMCG_CHARGE_BATCH > S32_MAX / PAGE_SIZE_MAX);
 
 	memcg_struct_check();
 
diff --git a/mm/memory.c b/mm/memory.c
index 05d350efc84b..9c149ba3b492 100644
--- a/mm/memory.c
+++ b/mm/memory.c
@@ -6015,8 +6015,8 @@ vm_fault_t finish_fault(struct vm_fault *vmf)
 	return ret;
 }
 
-static unsigned long fault_around_pages __read_mostly =
-	65536 >> PAGE_SHIFT;
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_ATTR(unsigned long, fault_around_pages,
+					__read_mostly, 65536 >> PAGE_SHIFT);
 
 #ifdef CONFIG_DEBUG_FS
 static int fault_around_bytes_get(void *data, u64 *val)
diff --git a/mm/mmap.c b/mm/mmap.c
index 7618e72766a5..39663beeb2b1 100644
--- a/mm/mmap.c
+++ b/mm/mmap.c
@@ -952,7 +952,7 @@ find_vma_prev(struct mm_struct *mm, unsigned long addr,
 }
 
 /* enforced gap between the expanding stack and other mappings. */
-unsigned long stack_guard_gap = 256UL<<PAGE_SHIFT;
+DEFINE_GLOBAL_PAGE_SIZE_VAR(unsigned long, stack_guard_gap, 256UL<<PAGE_SHIFT);
 
 static int __init cmdline_parse_stack_guard_gap(char *p)
 {
diff --git a/mm/page-writeback.c b/mm/page-writeback.c
index 0694ec4098f6..562b26710b9c 100644
--- a/mm/page-writeback.c
+++ b/mm/page-writeback.c
@@ -2228,7 +2228,7 @@ static int laptop_mode_handler(const struct ctl_table *table, int write,
 }
 
 /* this is needed for the proc_doulongvec_minmax of vm_dirty_bytes */
-static const unsigned long dirty_bytes_min = 2 * PAGE_SIZE;
+static DEFINE_GLOBAL_PAGE_SIZE_VAR_CONST(unsigned long, dirty_bytes_min, 2 * PAGE_SIZE);
 
 static const struct ctl_table vm_page_writeback_sysctls[] = {
 	{
diff --git a/mm/slub.c b/mm/slub.c
index 5c33d1247060..0ab0532b9255 100644
--- a/mm/slub.c
+++ b/mm/slub.c
@@ -7821,7 +7821,7 @@ init_kmem_cache_node(struct kmem_cache_node *n)
 static inline int alloc_kmem_cache_stats(struct kmem_cache *s)
 {
 	BUILD_BUG_ON(PERCPU_DYNAMIC_EARLY_SIZE <
-			NR_KMALLOC_TYPES * KMALLOC_SHIFT_HIGH *
+			NR_KMALLOC_TYPES * KMALLOC_SHIFT_HIGH_MAX *
 			sizeof(struct kmem_cache_stats));
 
 	s->cpu_stats = alloc_percpu(struct kmem_cache_stats);
diff --git a/mm/sparse.h b/mm/sparse.h
index fdbc4cacf91d..ff243ea4d71c 100644
--- a/mm/sparse.h
+++ b/mm/sparse.h
@@ -25,7 +25,7 @@ static inline void sparse_init_one_section(struct mem_section *ms,
 {
 	unsigned long coded_mem_map;
 
-	BUILD_BUG_ON(SECTION_MAP_LAST_BIT > PFN_SECTION_SHIFT);
+	BUILD_BUG_ON(SECTION_MAP_LAST_BIT > PFN_SECTION_SHIFT_MIN);
 	VM_WARN_ON_ONCE(section_nr > __highest_used_section_nr);
 
 	/*
diff --git a/mm/swapfile.c b/mm/swapfile.c
index 226230dda0aa..b46867a0c294 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -3639,7 +3639,7 @@ static unsigned long read_swap_header(struct swap_info_struct *si,
 	unsigned long swapfilepages;
 	unsigned long last_page;
 
-	if (memcmp("SWAPSPACE2", swap_header->magic.magic, 10)) {
+	if (memcmp("SWAPSPACE2", (char *)swap_header + SWAP_HEADER_MAGIC, 10)) {
 		pr_err("Unable to find swap-space signature\n");
 		return 0;
 	}
diff --git a/mm/vmalloc.c b/mm/vmalloc.c
index a4c22c569b1d..79985cfdf884 100644
--- a/mm/vmalloc.c
+++ b/mm/vmalloc.c
@@ -2655,12 +2655,12 @@ struct vmap_block {
 	spinlock_t lock;
 	struct vmap_area *va;
 	unsigned long free, dirty;
-	DECLARE_BITMAP(used_map, VMAP_BBMAP_BITS);
 	unsigned long dirty_min, dirty_max; /*< dirty range */
 	struct list_head free_list;
 	struct rcu_head rcu_head;
 	struct list_head purge;
 	unsigned int cpu;
+	unsigned long used_map[];
 };
 
 /* Queue of free and dirty vmap blocks, for allocation and flushing purposes */
@@ -2758,10 +2758,12 @@ static void *new_vmap_block(unsigned int order, gfp_t gfp_mask)
 	unsigned long vb_idx;
 	int node, err;
 	void *vaddr;
+	size_t size;
 
 	node = numa_node_id();
 
-	vb = kmalloc_node(sizeof(struct vmap_block), gfp_mask, node);
+	size = struct_size(vb, used_map, BITS_TO_LONGS(VMAP_BBMAP_BITS));
+	vb = kmalloc_node(size, gfp_mask, node);
 	if (unlikely(!vb))
 		return ERR_PTR(-ENOMEM);
 

