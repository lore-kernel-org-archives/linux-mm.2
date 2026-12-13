Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 39BB8606A327
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 04:07:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=hh5lH+1L
Received: by kanga.kvack.org (Postfix)
	id 7CEA36B05B6; Sat, 12 Dec 2026 23:06:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 758E06B05B7; Sat, 12 Dec 2026 23:06:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D22A6B05B8; Sat, 12 Dec 2026 23:06:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 296756B05B6
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 23:06:58 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 7BDECA8AE1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:06:57 +0000 (UTC)
X-FDA: 85537624074.05.8DCE9C4
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	by imf18.hostedemail.com (Postfix) with ESMTP id B8A391C0009
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:06:53 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=hh5lH+1L;
	spf=pass (imf18.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797134815;
	b=Ob0P15plxMgoz6Uv6d3OipjGgvggnDl6qFVCpFN+ysj3T8cs8+ogEVRtF9UL7bUhxPsv6t
	nISfxFVAvMb3jrztG6lo8l3Jc3d+XBbUxRKHZscmDcUiCdr7cLygCez1v38dEWcLH7GEfX
	L/vYMaAzI1o6ecEpa5GPSj1hQEsk5RM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797134815;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EwsdUn4OgTAf9kp3ochi3WTKMpJioLj57aSX6aSMBaQ=;
	b=U/20YOU+NwvrzGKVzoCjT09tu9Oe/dwM/FH3p2FY2Gdwok0lzimQBh4rShNwbnwdD8hlUf
	GAUa1iQCb1hYl/BCDnp3IiCi9fI4dycNk/jdcCgMHAvM+PDJwm2usCjU0ct0FMPwo8B0jM
	TOXKbq0H/FjLyUzwZLGRVBAl95qxFo0=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=hh5lH+1L;
	spf=pass (imf18.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.214.180 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f49818eafcso7321975ad.0
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:06:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797134812; x=1797739612; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EwsdUn4OgTAf9kp3ochi3WTKMpJioLj57aSX6aSMBaQ=;
        b=hh5lH+1LilB7z3Njs7YbkQ8SaJmM31XgUy7WiRN9bCHVgwT0ny9bD+H7diRiDonUtS
         ldGdHyi/SVlQ7Nz1izgpU9dwCNRuHJ///NiOs0zvKq22VP7yHQopSjMUjGsNz0k2vSF8
         26fb7QwQK58bh9h42l/jEIy4lQlttnh7DRI+A6nE9pir+zhsmIDA75jL0mvopsaifKI5
         ucaLcgmLlB9V23io9p0W1PfGfLYmjOG5W6e6/oVihJotEw+Xj3+BTeXiuANMR8yFCf5b
         V1kQpXUQNUZDcgb9m6p5FTGS6z9kZWkY+VXO6WS1dCOs0RuCImqK6wbX0s46O9IM8K13
         hNMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134812; x=1797739612;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EwsdUn4OgTAf9kp3ochi3WTKMpJioLj57aSX6aSMBaQ=;
        b=a4jY0WkU+8LZEnNsovul9M01GZchldxDcg1vKIOGvNnWRr/+BjKFrFBZlCU5ehezKT
         GgbQ6EEw5GovnQd0pH7xUtRQVVedPrxAYjS14Lpa+lzb0XvvjpOIDZ3TAigt1+XhrqPj
         9MWM4g6PP0aCS/MG7ClZR4ooR/f2hLTVF2jxFlrE1ZPCI9iKBqZFz4xbnCJR8KG0T2Tf
         SjXM63lpVwR2HRK04zmzLzgkMOi8HktPIy1oYRnO3IpxqyiSgyBxwEKC3eu1biADh+yl
         nBKlu5mzlpNlmagQbS27jyGTOnU4M+JHggoR1gSjWQZdC20xhSz402ryT9JzIg84xc3E
         PI1A==
X-Gm-Message-State: APuU4Z+WWoy1/w2O0aoHxr98+6Kh7bgYkbZ2oDT2BAPvBKNjbLAB/oLp
	GC3dQTnxFargrNRAlj8Tkb1eQGysTFueo809EtXyUlTFvC3dn4z0UP5W/dZKYoGE1KRWy2AMMXr
	72nkm
X-Gm-Gg: AZFdTZfx79IQwA/NRH/1Xs7Du3qOUb2Bcx+VE/t6IIRQQ7peEP+RNvtlGjZbmDK/hgQ
	5obgIpBqkVZ1NO64zczv9Xh/xecBbgtx5hpm2Sy+DN2mBpFcufdXN0W3MxG5ojpoxYx7vY5GacQ
	Xho1Jk3KSaKKSZj0NfuYXnYyc2KbFpH5z4+j3MHEzd6TYOGH3mYMyosgzyIn3WhGdGrcEb6n5fV
	5ZKi64IewiSxj+HQAaspPJGE6t/+TMjZZDXoNAc2FQ5MWFVZ5pJaI7aTFdkGnDs4iadLcJ7LUzw
	/a0fWj04zF4oHr+xg5twH0KJM95NAvIywO/ah0zZYRk89eQ8qnCJ7orZAYtjpC1gg750qm4pOpT
	bYqDmhAdfZjaJefsktdfcnLIb8kWw1webQZ2jtulHK3SC25FPLc0iEPulwJ4CHpySXOnNRdh/3M
	L1P5rbIIuGd5ZJgqkchIEa7GynGz8ADHEmaONfS7frdd4YWZANleLtLFxJ48GYxu4kwoEVelSh+
	zG5zQUxVE/N731JLQ4JAy5Mm6JQvDg1YODJJ8UGivueHhlaaZQ3vZe+ud1jB4Hoh8e4pf1oZbQB
	2QGtljxwXoM2eqgezRVCMlMMpha/iuVqp1KI7OUvxD67iPDNWOs/Re8iMW3C
X-Received: by 2002:a17:902:f60e:b0:2e8:18ca:5f46 with SMTP id d9443c01a7336-2f4a9296f3bmr17951495ad.14.1797134811885;
        Sat, 12 Dec 2026 20:06:51 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm11525615ad.53.2026.12.12.20.06.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 20:06:51 -0800 (PST)
From: Muchun Song <songmuchun@bytedance.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Muchun Song <muchun.song@linux.dev>,
	Oscar Salvador <osalvador@suse.de>
Cc: linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	Jonathan Corbet <corbet@lwn.net>,
	David Hildenbrand <david@kernel.org>,
	Lance Yang <lance.yang@linux.dev>,
	Qi Zheng <qi.zheng@linux.dev>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Muchun Song <songmuchun@bytedance.com>
Subject: [PATCH 3/3] Documentation/mm: generalize vmemmap optimization documentation
Date: Sun, 13 Dec 2026 12:05:58 +0800
Message-ID: <20261213040601.93822-4-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213040601.93822-1-songmuchun@bytedance.com>
References: <20261213040601.93822-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: B8A391C0009
X-Rspamd-Server: rspam03
X-Stat-Signature: u7h1j4aojyeki8poyyiixxzcegci6zdu
X-Spam-Status: No, score=-24.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797134813-906626
X-HE-Meta: U2FsdGVkX19T39sB9Q5MQ1qKhxTwuvBtJPwS/sWdV9LHFCx9E0e4wdW4ijVbUxFGq5me5sK8SjJkHUXS5PR2cxpbuzp9ryGnASeMrjs2v8/oEwYsnqSo74vD1MDzXabUy/FeQ+Hlw2TBXmhfOhP9MP/opTROLvMUZyFLk7I6erpiNKnMcTqiawRKbSt9W/+a8OmOTHngxIzeq24zgTspA55IzyBDFBPKFnjmoog2aOzjSNMJ06ns6hIvqlIa0em5laQsbmpH8yqvlAvOW0ypc4LFTrRUEA9QSGF4dOhthFPGFtriPe8I3qkEoiQp/OnEhVi9LvH/krpueWibz/xVhpCjZUAVP1qlyT+VbsgOfx7TR57PRws1mvoAo7JBemGJIVpJfsj5y0k6xSJAyKpCwL8Nxrnj9GKtaoR9gVkOD2kQgKSgbZA2q1yP0WOuMrSll9pcSbg4smlzJOl2OwkpWFotNP9hv8ChrHcmpl+pNwRMq/Cvol3z52lUOmhv+JwityIkfu+qUsAG6u/z0/wHajpjfWK1K+y4DqFPMRZS6IKNUbryyDqw4ob3CJ0PnzI85D1d7XxR+4smS7bOVrao2eMth8lXAXzcyI5NiiUD0boCp92NHNI/vElbe2dvVyVC6gj1y7lawMMEdAEhaNseG2mGiP6qHhJnclQkYOWcjNOmwd6JT0DzjYA9LfrwpEDIXpHmGOdF5fLrvUvnW9Iy1uYPfEbrqwU7sKvSxvM3U8B93vd0T9vuGbh1AC7v9vu9P7wHX6jGgWoUQUFfF/EOwFyEdgso1pg7pfCtCwxWYd6F4e5o3NLcd1eOW+hahTWH+eeHNAG0SlJh3kUejTML6BGEnr9qxuxT49bqGT5dLEhZUZdU0RKsuSyVJNr+YkSo66z8OB3e+c9vSMgmUQEjy0F7pPByhRoxi8BhAHIQeKV025O7hyz/yEHP/7U6DRIh0E6bT7JLLIMjVAlt2Gc
 hopvJG8V
 /Ki5sGyjxUVQa93/xLT10TSYhy9QX8F/OncDCdM0+xZW+1tx5ZvXlBfOCRvdyKNjBnnm7a3r+0law672o3Qy4RHlQKMAwvvxrYMFaDfOJKCqrK8f9kCClaBIM8FrxvtUxe+NxKX/NKJSF84wFjDcjif/oqnmZHQMEjOJGSEs3miOYfJWR55AN7hvlgWYm5Y0DMItG2bElbUM+XCg5XHS9oGgZYn6AEi5q+qG99/9SQXnHO8+IfCAlrgmxKPBAJWzvCCKW+l/QqqQLuWzQXwxsSPCs0cZ/VTRsKzRJ2BGRfApxp/cg8jMOTcrfd6hyr/gWJNZ5iOJu9VaccH3DA2/pZy+iSJG4VN3ToEadP3dvLgmaDOK0lp+g7YIR4LUJdZj3Ta68h6PxiRhpuKkkJx4CJGiEKvwKlAJsJ7uNl3mHI0A093oREf7yNLS3Kk9ANPWNaf5e5qgD1eAB635ntR2J1RsjpaJIrLzDwvZ9ofLeV2VjDlSL50O20xsb3l1t2rsl4tWAR3OhBUwMokzMGtN8bwy4KRAkyVFFQdEIKsKGc68cJnVpKy72zgSilIjyoAL2RKsHVJn2PK4ZANFOiMMkkD7z6dYX8gDf8vOpMfYRnF/BhYKv283KhbucbkvFmIweI23s9ahXkF70WMCQfpzBKZ7Mnc4ki6U0jChSwT7OIov255YCNxiraGxWbr2bx8eEzS9XzWI7TGCUymEs1Z44kCaP30y+iIyVyDh32WU+yu3lRyRUo2CeN1MlOw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

HVO is no longer specific to HugeTLB. The optimization is now shared by
large compound-page users, including device DAX, so the old
vmemmap_dedup.rst document is too tied to the original HugeTLB-focused
description.

Replace it with a common vmemmap optimization document. Describe the HVO
design: the shared vmemmap layout, the optimization threshold, and the
restore path. Document both HVO interfaces, section-based and folio-based,
including their locking and TLB-flush rules, and describe what
architectures and hardware must provide to enable HVO. Update the
references in MAINTAINERS and the code to the new file.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 Documentation/mm/index.rst                |   2 +-
 Documentation/mm/vmemmap-optimization.rst | 249 ++++++++++++++++++++++
 Documentation/mm/vmemmap_dedup.rst        | 207 ------------------
 MAINTAINERS                               |   2 +-
 mm/hugetlb_vmemmap.c                      |   2 +-
 mm/vmemmap-optimization.c                 |   2 +-
 6 files changed, 253 insertions(+), 211 deletions(-)
 create mode 100644 Documentation/mm/vmemmap-optimization.rst
 delete mode 100644 Documentation/mm/vmemmap_dedup.rst

diff --git a/Documentation/mm/index.rst b/Documentation/mm/index.rst
index e9ae5cd82163..211fcdcbef6e 100644
--- a/Documentation/mm/index.rst
+++ b/Documentation/mm/index.rst
@@ -76,5 +76,5 @@ documentation, or deleted if it has served its purpose.
    transhuge
    unevictable-lru
    vmalloced-kernel-stacks
-   vmemmap_dedup
+   vmemmap-optimization
    zsmalloc
diff --git a/Documentation/mm/vmemmap-optimization.rst b/Documentation/mm/vmemmap-optimization.rst
new file mode 100644
index 000000000000..6b51a7b6f6b2
--- /dev/null
+++ b/Documentation/mm/vmemmap-optimization.rst
@@ -0,0 +1,249 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+====================
+Vmemmap optimization
+====================
+
+The ``struct page`` structures are used to describe physical base page frames.
+By default, there is a one-to-one mapping from a page frame to its corresponding
+``struct page``.
+
+Vmemmap optimization reduces the memory used by this array. When several
+``struct page`` structures describe pages whose metadata is identical, the
+corresponding vmemmap entries can share a single backing page instead of
+keeping a private copy for each of them.
+
+This document describes the common vmemmap optimization framework. It currently
+covers hugepage vmemmap optimization (HVO), the only implemented optimization
+family.
+
+Hugepage Vmemmap Optimization (HVO)
+===================================
+
+When huge pages, or large compound pages, are used, they consist of multiple
+base-page-sized pages. For each base page, there is a corresponding
+``struct page``. However, only a few ``struct page`` structures contain unique
+information about the huge page.
+
+For the remaining tail ``struct page`` structures, the information that must be
+preserved is limited to fields such as ``->compound_info`` and ``->flags``. The
+former identifies the head page, while the latter carries information such as
+the zone/node. For huge pages of the same order in the same zone, these tail
+``struct page`` structures can be initialized identically.
+
+To save memory, HVO remaps redundant tail vmemmap entries for huge pages to a
+shared backing page. This optimization is referred to as Hugepage Vmemmap
+Optimization (HVO).
+
+HVO does not change the layout or contents of the huge page itself. It only
+changes the physical pages backing the vmemmap area that describes the huge
+page. The virtual addresses of the tail ``struct page`` objects still exist,
+but they are backed by a shared page.
+
+The optimization is only applied when the size of ``struct page`` is a power of
+two. In this case, ``compound_head()`` can derive the head page from a tail page
+using ``->compound_info`` and the tail page address. This allows us to remap the
+tail pages of the vmemmap to a shared page.
+
+The first vmemmap page of an optimized huge page stays private and writable.
+It contains the ``struct page`` structures that hold the unique information
+about the huge page. The remaining vmemmap pages describe tail pages only and
+can be replaced by the shared page.
+
+The shared page is mapped writable by the runtime remapping path. A lockless
+get of a page reference can read a non-zero refcount before the remap and
+attempt its atomic update after it. The refcount of a tail page is zero, so the
+update fails without changing the page. Nothing else may write to the shared
+page: it is shared by all huge pages of the same size in the zone, and a stray
+write would corrupt all of them.
+
+Mappings created by the section-based interface are read-only, to catch
+illegal writes. For pages optimized at boot, nothing can do a lockless get on
+them before they are handed to the huge page allocator.
+
+Before optimization
+-------------------
+
+Let's take a system with a 2 MB huge page, a base page size of 4 KB, and a
+64-byte ``struct page`` as an example. The 512 ``struct page`` structures for
+the huge page occupy eight base pages of vmemmap. In the diagrams below, pages
+0 to 7 in the vmemmap column are the base pages backing the vmemmap area, not
+the base pages that form the huge page. Here is how things look before
+optimization::
+
+ 2 MB huge page                 vmemmap pages (8 pages)      backing pages (8 pages)
+ +-----------+ ---virt_to_page---> +-----------+   mapping to   +-----------+
+ |           |                     |     0     | -------------> |     0     |
+ |           |                     +-----------+                +-----------+
+ |           |                     |     1     | -------------> |     1     |
+ |           |                     +-----------+                +-----------+
+ |           |                     |     2     | -------------> |     2     |
+ |           |                     +-----------+                +-----------+
+ |           |                     |     3     | -------------> |     3     |
+ |           |                     +-----------+                +-----------+
+ |           |                     |     4     | -------------> |     4     |
+ |           |                     +-----------+                +-----------+
+ |           |                     |     5     | -------------> |     5     |
+ |           |                     +-----------+                +-----------+
+ |           |                     |     6     | -------------> |     6     |
+ |           |                     +-----------+                +-----------+
+ |           |                     |     7     | -------------> |     7     |
+ |           |                     +-----------+                +-----------+
+ |           |
+ |           |
+ |           |
+ +-----------+
+
+After optimization
+------------------
+
+We remap the tail pages (page 1 to page 7) of the vmemmap to a shared page for
+that zone and huge page order.
+
+Here is how things look after remapping::
+
+ 2 MB huge page                 vmemmap pages (8 pages)      private backing page
+ +-----------+ ---virt_to_page---> +-----------+   mapping to   +-----------+
+ |           |                     |     0     | -------------> |     0     |
+ |           |                     +-----------+       RW       +-----------+
+ |           |                     |     1     | ------┐
+ |           |                     +-----------+       |
+ |           |                     |     2     | ------┼
+ |           |                     +-----------+       |
+ |           |                     |     3     | ------┼        +----------------------+
+ |           |                     +-----------+       |  RO    | A single page shared |
+ |           |                     |     4     | ------┼------> | by same-zone huge    |
+ |           |                     +-----------+       |        | pages of the same    |
+ |           |                     |     5     | ------┼        | order.               |
+ |           |                     +-----------+       |        +----------------------+
+ |           |                     |     6     | ------┼
+ |           |                     +-----------+       |
+ |           |                     |     7     | ------┘
+ |           |                     +-----------+
+ |           |
+ |           |
+ |           |
+ +-----------+
+
+The diagram shows a section-based mapping, where the shared page is read-only.
+The runtime remapping path maps the shared page writable instead, as described
+above.
+
+Optimization threshold
+----------------------
+
+HVO must keep one vmemmap page private and writable for each optimized huge
+page. A huge page is therefore potentially optimizable only when its ``struct
+page`` array occupies at least two base pages of vmemmap space. If the whole
+array fits in one vmemmap page, there is no extra vmemmap page that HVO can
+remap. The kernel expresses this threshold as
+``VMEMMAP_OPTIMIZATION_MIN_ORDER``.
+
+The threshold depends on the base page size and ``struct page`` size. In the
+4 KB base-page and 64-byte ``struct page`` example above, one vmemmap page
+contains 64 ``struct page`` structures and describes 64 base pages, or 256 KB
+of memory. The first size at which HVO can remap any vmemmap backing page is
+therefore 128 base pages, or 512 KB, because the corresponding ``struct page``
+array occupies two 4 KB vmemmap pages.
+
+For huge pages above this threshold, the memory saved is roughly the number of
+vmemmap pages used by the ``struct page`` array minus the one private page. In
+the 2 MB example above, the 512 ``struct page`` structures occupy eight 4 KB
+vmemmap pages, so HVO can remap seven vmemmap backing pages to the shared page.
+
+Whether such a huge page is actually optimized also depends on kernel
+configuration, architecture support, runtime enablement, and whether the
+vmemmap backing pages can be safely remapped.
+
+Restoring vmemmap
+-----------------
+
+When an HVO-optimized huge page is returned to the buddy allocator, the full
+vmemmap coverage has to be restored because the individual base pages may later
+be used independently. This restoration requires allocating vmemmap backing
+pages again, so HVO trades memory savings for additional work on some huge page
+allocation and free paths.
+
+HVO interfaces
+--------------
+
+HVO has two interfaces. They differ in when the vmemmap is remapped: while the
+vmemmap is being populated, or at runtime on an existing folio. Both interfaces
+establish the state reported by ``folio_test_vmemmap_optimized()``.
+
+Section-based vmemmap optimization
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Section-based optimization decides whether a memory section is optimizable
+before its vmemmap is populated. The compound page order is recorded in
+``struct mem_section`` (``compound_page_order``) and set with
+``section_set_compound_order_range()``.
+
+Subsequent vmemmap population then maps the optimizable tail entries to the
+per-zone shared page, so no private metadata is allocated for them.
+
+Folio-based vmemmap optimization
+~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+
+Folio-based optimization remaps the vmemmap of an existing folio at runtime.
+
+* ``vmemmap_optimize_folio()`` remaps the tail vmemmap entries of a folio to
+  the shared page and returns the displaced backing pages to the caller for
+  freeing.
+* ``vmemmap_restore_folio()`` allocates private backing pages and remaps the
+  shared tail entries back.
+* ``vmemmap_pteify_folio()`` converts PMD mappings covering the folio's vmemmap
+  into PTE mappings before a remap.
+
+Remap operations are serialized with ``vmemmap_remap_rwsem``.
+``vmemmap_pteify_folio()`` requires the write lock,
+``vmemmap_optimize_folio()`` requires the lock to be held, and
+``vmemmap_restore_folio()`` takes the lock internally. TLB flushing can be
+deferred with ``VMEMMAP_DEFER_TLB_FLUSH``; in that case the caller must flush
+the TLB after all remap operations are complete and before releasing the lock.
+
+Code outside the vmemmap optimization code that modifies the ``struct page``
+contents of a frozen folio with a zero refcount must serialize with these remaps
+as well. It must hold ``vmemmap_remap_rwsem`` for write, for example with
+``guard(vmemmap_remap)()``. ``vmemmap_optimize_folio()`` copies the vmemmap
+page containing the head ``struct page`` of a folio whose refcount is zero, so
+an unsynchronized write could be lost.
+
+Architecture support
+--------------------
+
+An architecture enables HVO by:
+
+* Using the ``SPARSEMEM_VMEMMAP`` memory model (``select
+  SPARSEMEM_VMEMMAP_ENABLE``). HVO requires the virtually mapped memmap
+  because it remaps vmemmap pages.
+* Selecting ``ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP`` to enable HVO for HugeTLB,
+  and/or ``ARCH_WANT_OPTIMIZE_DAX_VMEMMAP`` to enable it for ZONE_DEVICE
+  memory. These opt-ins enable ``CONFIG_VMEMMAP_OPTIMIZATION``, which provides
+  the generic vmemmap remapping code.
+* Implementing ``vmemmap_populate()`` on top of the generic
+  ``vmemmap_populate_basepages()`` and ``vmemmap_populate_hugepages()``
+  helpers, or handling optimizable sections equivalently in its own population
+  path. The generic helpers route optimizable PFNs to
+  ``vmemmap_optimizable_pte_populate()``; a PMD-mapped vmemmap range falls back
+  to base pages for an optimizable section.
+* Placing the vmemmap base so that ``pfn_to_page(0)`` is aligned to
+  ``MAX_FOLIO_VMEMMAP_ALIGN``. Architectures that choose the vmemmap virtual
+  address themselves can use ``MAX_FOLIO_VMEMMAP_ALIGN`` to align it.
+
+Section-based optimization has no special hardware requirement. It installs
+the vmemmap PTEs while the vmemmap is being populated, before the section is
+exposed to concurrent access.
+
+Folio-based optimization replaces a valid vmemmap page-table entry with another
+valid entry at runtime, while the vmemmap may be accessed concurrently. The
+hardware must allow such a direct replacement, including a changed output
+address and possibly changed permissions, without a break-before-make sequence.
+Architectures that require a break-before-make sequence for such changes cannot
+use the folio-based interface, because the vmemmap cannot be made temporarily
+invalid while it is in use.
+
+Consequently, ``ARCH_WANT_OPTIMIZE_HUGETLB_VMEMMAP`` requires the direct
+replacement capability, because HugeTLB uses the folio-based interface at
+runtime. ``ARCH_WANT_OPTIMIZE_DAX_VMEMMAP`` only uses the section-based
+interface and does not require it.
diff --git a/Documentation/mm/vmemmap_dedup.rst b/Documentation/mm/vmemmap_dedup.rst
deleted file mode 100644
index 55af722b3607..000000000000
--- a/Documentation/mm/vmemmap_dedup.rst
+++ /dev/null
@@ -1,207 +0,0 @@
-.. SPDX-License-Identifier: GPL-2.0
-
-=========================================
-A vmemmap diet for HugeTLB and Device DAX
-=========================================
-
-HugeTLB
-=======
-
-This section is to explain how Hugepage Vmemmap Optimization (HVO) for HugeTLB
-works.
-
-The ``struct page`` structures are used to describe a physical page frame. By
-default, there is a one-to-one mapping from a page frame to its corresponding
-``struct page``.
-
-HugeTLB pages consist of multiple base page size pages and is supported by many
-architectures. See Documentation/admin-guide/mm/hugetlbpage.rst for more
-details. On the x86-64 architecture, HugeTLB pages of size 2MB and 1GB are
-currently supported. Since the base page size on x86 is 4KB, a 2MB HugeTLB page
-consists of 512 base pages and a 1GB HugeTLB page consists of 262144 base pages.
-For each base page, there is a corresponding ``struct page``.
-
-Within the HugeTLB subsystem, only the first 4 ``struct page`` are used to
-contain unique information about a HugeTLB page. ``__NR_USED_SUBPAGE`` provides
-this upper limit. The only 'useful' information in the remaining ``struct page``
-is the compound_info field, and this field is the same for all tail pages.
-
-By removing redundant ``struct page`` for HugeTLB pages, memory can be returned
-to the buddy allocator for other uses.
-
-Different architectures support different HugeTLB pages. For example, the
-following table is the HugeTLB page size supported by x86 and arm64
-architectures. Because arm64 supports 4k, 16k, and 64k base pages and
-supports contiguous entries, so it supports many kinds of sizes of HugeTLB
-page.
-
-+--------------+-----------+-----------------------------------------------+
-| Architecture | Page Size |                HugeTLB Page Size              |
-+--------------+-----------+-----------+-----------+-----------+-----------+
-|    x86-64    |    4KB    |    2MB    |    1GB    |           |           |
-+--------------+-----------+-----------+-----------+-----------+-----------+
-|              |    4KB    |   64KB    |    2MB    |    32MB   |    1GB    |
-|              +-----------+-----------+-----------+-----------+-----------+
-|    arm64     |   16KB    |    2MB    |   32MB    |     1GB   |           |
-|              +-----------+-----------+-----------+-----------+-----------+
-|              |   64KB    |    2MB    |  512MB    |    16GB   |           |
-+--------------+-----------+-----------+-----------+-----------+-----------+
-
-When the system boot up, every HugeTLB page has more than one ``struct page``
-structs which size is (unit: pages)::
-
-   struct_size = HugeTLB_Size / PAGE_SIZE * sizeof(struct page) / PAGE_SIZE
-
-Where HugeTLB_Size is the size of the HugeTLB page. We know that the size
-of the HugeTLB page is always n times PAGE_SIZE. So we can get the following
-relationship::
-
-   HugeTLB_Size = n * PAGE_SIZE
-
-Then::
-
-   struct_size = n * PAGE_SIZE / PAGE_SIZE * sizeof(struct page) / PAGE_SIZE
-               = n * sizeof(struct page) / PAGE_SIZE
-
-We can use huge mapping at the pud/pmd level for the HugeTLB page.
-
-For the HugeTLB page of the pmd level mapping, then::
-
-   struct_size = n * sizeof(struct page) / PAGE_SIZE
-               = PAGE_SIZE / sizeof(pte_t) * sizeof(struct page) / PAGE_SIZE
-               = sizeof(struct page) / sizeof(pte_t)
-               = 64 / 8
-               = 8 (pages)
-
-Where n is how many pte entries which one page can contains. So the value of
-n is (PAGE_SIZE / sizeof(pte_t)).
-
-This optimization only supports 64-bit system, so the value of sizeof(pte_t)
-is 8. And this optimization also applicable only when the size of ``struct page``
-is a power of two. In most cases, the size of ``struct page`` is 64 bytes (e.g.
-x86-64 and arm64). So if we use pmd level mapping for a HugeTLB page, the
-size of ``struct page`` structs of it is 8 page frames which size depends on the
-size of the base page.
-
-For the HugeTLB page of the pud level mapping, then::
-
-   struct_size = PAGE_SIZE / sizeof(pmd_t) * struct_size(pmd)
-               = PAGE_SIZE / 8 * 8 (pages)
-               = PAGE_SIZE (pages)
-
-Where the struct_size(pmd) is the size of the ``struct page`` structs of a
-HugeTLB page of the pmd level mapping.
-
-E.g.: A 2MB HugeTLB page on x86_64 consists in 8 page frames while 1GB
-HugeTLB page consists in 4096.
-
-Next, we take the pmd level mapping of the HugeTLB page as an example to
-show the internal implementation of this optimization. There are 8 pages
-``struct page`` structs associated with a HugeTLB page which is pmd mapped.
-
-Here is how things look before optimization::
-
-    HugeTLB                  struct pages(8 pages)         page frame(8 pages)
- +-----------+ ---virt_to_page---> +-----------+   mapping to   +-----------+
- |           |                     |     0     | -------------> |     0     |
- |           |                     +-----------+                +-----------+
- |           |                     |     1     | -------------> |     1     |
- |           |                     +-----------+                +-----------+
- |           |                     |     2     | -------------> |     2     |
- |           |                     +-----------+                +-----------+
- |           |                     |     3     | -------------> |     3     |
- |           |                     +-----------+                +-----------+
- |           |                     |     4     | -------------> |     4     |
- |    PMD    |                     +-----------+                +-----------+
- |   level   |                     |     5     | -------------> |     5     |
- |  mapping  |                     +-----------+                +-----------+
- |           |                     |     6     | -------------> |     6     |
- |           |                     +-----------+                +-----------+
- |           |                     |     7     | -------------> |     7     |
- |           |                     +-----------+                +-----------+
- |           |
- |           |
- |           |
- +-----------+
-
-The first page of ``struct page`` (page 0) associated with the HugeTLB page
-contains the 4 ``struct page`` necessary to describe the HugeTLB. The remaining
-pages of ``struct page`` (page 1 to page 7) are tail pages.
-
-The optimization is only applied when the size of the struct page is a power
-of 2. In this case, all tail pages of the same order are identical. See
-compound_head(). This allows us to remap the tail pages of the vmemmap to a
-shared page. The head page is also remapped to a new page. This allows the
-original vmemmap pages to be freed.
-
-The shared page is mapped writable. A lockless get of a page reference can
-read a non-zero refcount before the remap and attempt its atomic update
-after it. The refcount of a tail page is zero, so the update fails without
-changing the page. Nothing else may write to the shared page: it is shared
-by all HugeTLB pages of the same size in the zone, and a stray write would
-corrupt all of them.
-
-HugeTLB pages whose vmemmap is optimized when the memmap is first set up at
-boot keep a read-only mapping of the shared page. Nothing can do a lockless
-get on them before they are handed to HugeTLB.
-
-Here is how things look after remapping::
-
-    HugeTLB                  struct pages(8 pages)                 page frame (new)
- +-----------+ ---virt_to_page---> +-----------+   mapping to   +----------------+
- |           |                     |     0     | -------------> |       0        |
- |           |                     +-----------+                +----------------+
- |           |                     |     1     | ------┐
- |           |                     +-----------+       |
- |           |                     |     2     | ------┼        +----------------------------+
- |           |                     +-----------+       |        | A single, per-zone page    |
- |           |                     |     3     | ------┼------> | frame shared among all     |
- |           |                     +-----------+       |        | hugepages of the same size |
- |           |                     |     4     | ------┼        +----------------------------+
- |           |                     +-----------+       |
- |           |                     |     5     | ------┼
- |    PMD    |                     +-----------+       |
- |   level   |                     |     6     | ------┼
- |  mapping  |                     +-----------+       |
- |           |                     |     7     | ------┘
- |           |                     +-----------+
- |           |
- |           |
- |           |
- +-----------+
-
-When a HugeTLB is freed to the buddy system, we should allocate 7 pages for
-vmemmap pages and restore the previous mapping relationship.
-
-For the HugeTLB page of the pud level mapping. It is similar to the former.
-We also can use this approach to free (PAGE_SIZE - 1) vmemmap pages.
-
-Apart from the HugeTLB page of the pmd/pud level mapping, some architectures
-(e.g. aarch64) provides a contiguous bit in the translation table entries
-that hints to the MMU to indicate that it is one of a contiguous set of
-entries that can be cached in a single TLB entry.
-
-The contiguous bit is used to increase the mapping size at the pmd and pte
-(last) level. So this type of HugeTLB page can be optimized only when its
-size of the ``struct page`` structs is greater than **1** page.
-
-Device DAX
-==========
-
-The device-dax interface uses the same tail deduplication technique explained
-in the previous chapter, except when used with the vmemmap in
-the device (altmap).
-
-The following page sizes are supported in DAX: PAGE_SIZE (4K on x86_64),
-PMD_SIZE (2M on x86_64) and PUD_SIZE (1G on x86_64).
-
-The differences with HugeTLB are relatively minor.
-
-It only use 3 ``struct page`` for storing all information as opposed
-to 4 on HugeTLB pages.
-
-There's no remapping of vmemmap given that device-dax memory is not part of
-System RAM ranges initialized at boot. Thus the tail page deduplication
-happens at a later stage when we populate the sections.
-
-The mapping layout is the same as HugeTLB.
diff --git a/MAINTAINERS b/MAINTAINERS
index ff2c2118be79..b40ae4f070d0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -17622,7 +17622,7 @@ L:	linux-mm@kvack.org
 S:	Maintained
 T:	git git://git.kernel.org/pub/scm/linux/kernel/git/mm/core.git for-next
 F:	Documentation/mm/memory-model.rst
-F:	Documentation/mm/vmemmap_dedup.rst
+F:	Documentation/mm/vmemmap-optimization.rst
 F:	arch/*/include/asm/sparsemem.h
 F:	include/asm-generic/memory_model.h
 F:	include/linux/vmemmap-optimization.h
diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
index 5cf9c1ed970e..c5cbb9c3c0f7 100644
--- a/mm/hugetlb_vmemmap.c
+++ b/mm/hugetlb_vmemmap.c
@@ -6,7 +6,7 @@
  *
  *     Author: Muchun Song <songmuchun@bytedance.com>
  *
- * See Documentation/mm/vmemmap_dedup.rst
+ * See Documentation/mm/vmemmap-optimization.rst
  */
 #define pr_fmt(fmt)	"HugeTLB: " fmt
 
diff --git a/mm/vmemmap-optimization.c b/mm/vmemmap-optimization.c
index 7e9fae7707fc..934a4ffcf94d 100644
--- a/mm/vmemmap-optimization.c
+++ b/mm/vmemmap-optimization.c
@@ -4,7 +4,7 @@
  *
  * Author: Muchun Song <songmuchun@bytedance.com>
  *
- * See Documentation/mm/vmemmap_dedup.rst
+ * See Documentation/mm/vmemmap-optimization.rst
  */
 #include <linux/memblock.h>
 #include <linux/mmdebug.h>
-- 
2.54.0


