Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4AD06606A330
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 04:06:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=KSg1Wk/T
Received: by kanga.kvack.org (Postfix)
	id 907206B05B2; Sat, 12 Dec 2026 23:06:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B7F86B05B3; Sat, 12 Dec 2026 23:06:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7CD9D6B05B4; Sat, 12 Dec 2026 23:06:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2D7516B05B2
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 23:06:51 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id A3573A8AF4
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:06:50 +0000 (UTC)
X-FDA: 85537623780.03.2B28821
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	by imf04.hostedemail.com (Postfix) with ESMTP id 3150F40006
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 04:06:48 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="KSg1Wk/T";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf04.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797134809;
	b=ES7fSbPm+J6awkZ/hCYlvCsENB0C4EL/+CSRI1mJNp2kClkWy5WzCZxOXT1TH7hpQTNrk7
	LY74Y3f6cKhkvqkQj7O1K6vsPeJAkW5tbZVvurw7V2VkWLMtDa/QuFV6+IcMATJxal+Hiw
	fyUbHDVvVxDmHk1zW5XInSNvjvT6f7o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797134809;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bKh9/Q1fIUNq6hudfLSJ+Be7m3UStKnPs+CYMxrTxf8=;
	b=cF2vxLhO6za+o06vnHRup+BiF47QGk9b+LOsAPOXbz6E7ubq9eJ873Q+JHGyqvtIl7x5FS
	LzN9epMdfSa79ybxDMxo6jXcAPzAoczBbdGzuo4p2v3RkHTf+68HvbjhL9swaeXXPYpCNa
	VgJkCoSF3twluGUb4eucqSP6iBsDsYc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b="KSg1Wk/T";
	dmarc=pass (policy=quarantine) header.from=bytedance.com;
	spf=pass (imf04.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.216.44 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b40f4d4b5dso888498a91.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 20:06:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797134807; x=1797739607; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKh9/Q1fIUNq6hudfLSJ+Be7m3UStKnPs+CYMxrTxf8=;
        b=KSg1Wk/TixKAR9IH0WHBv6vGAc6jne1d1LvyS9oJY6kDbA1mUZhLZ4KfWqbyY++Irn
         QqorJMD9Z4giYpWRxr9hi2/RSqea1epaW7yPFZ0vQ+QTaOvubT0u7bO7uByM+dC4SBq7
         I18ZMHIz9O6ESOsSElrwuEPL5ZmkP3ynSK+JRRzukKok1mjQJiGnTeKfDd4EoeJf1X47
         Wx55tOovBphdNKmZ4cwpv3Q+EPJdetYrFjkpX24xSSHF91cy1y+HLw7B3JlbGNH6+2j6
         74IiwAottE1HUEebTyBhnNZ9SjQvhQdDgxRLKssk8JbobAJnTucpm+qMlL5Sc82Cm6ti
         iBIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797134807; x=1797739607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bKh9/Q1fIUNq6hudfLSJ+Be7m3UStKnPs+CYMxrTxf8=;
        b=q0QH9AF4oEO3YKxidkL6hIvw2n8cHiHrAo42uQWEjHPWs1lHraw9G4LnqGe+Jh9I6/
         Vy6hvU+VyfRvk8yeITbJNpazwQvWCl1cKCXYNP5vDKHkrXjiVM99VfAXdGuqd48GK0eS
         w/tg6CErbYQcmfJGC/3DcBmhu7wxTvUSoTcYgq/EVRxQPdXwcLhfXBn553Cb+KEx/e2e
         PkHzvAW0K7xz1x+gr92uiyJIuTLYtdr8Gu3zV9ie+5KTOeyIe/0Q3O4eo6uN3uoCN7ch
         U+hwS6XMxQ9B15RBL5GlRVhfoOL95RNypSDMapO86JbZsUym6lzVXO0ZW8izLeBcf73d
         LUMA==
X-Gm-Message-State: AB4q+uHtzjBtB/MZ2fjAjNfCm7v+8W1A6yxaj9WuWppF+zTKESU1xHy9
	XLR1mh+niHE/GHfGcElWkC5fW41yiQ6fBIVOmGbViJRLNHqZk3d6FNElfs7yuuyzDKQ=
X-Gm-Gg: AZFdTZfAsAemvPEGkYeSw2+S+cbEmC0YRowYS0OeAZOeizvtIW0PXJfmGVTYcw46AdY
	xAJB/M7kqd7bgGrjcw9ZAXxxpr8FPbATL4ctH65KHLmtDkeXnbMy76tjSDmCH5+JStgD38xEjLf
	cvrEHg2NpOouiHEUWRzFIxMfxDaKP/9YZrsS4+YyYhzJwOBtcWBaE7l+eNvYsEaWxxQvidvYNga
	cpr6rY4QuiPx8K7LPi2bvSthggAFdJBBfxnukobJqGYXKI6eYtjZQUrEDtnxHgnBvrU9u0CBBjQ
	TUbjyGaBAiNRzfabokQcEXcIM4Owao2JLrv7km39Sus25S0p/I7ikJejOC3fCQdD9HG3fXl8w8N
	GD0XkwmfQkTJBFRM/qdTFhzx+b+dVhfhPSFfjtgM7vgBgSpjDCK7ueCk4UWklScPKoQLBUGdOlZ
	3VdYsLbzEmIUhjE+3nJNY5GqGC/dxIvaruW9dtygrn2XpOv0nEOGe325adecX5QrU8GtmJM141E
	ExcfMh6W2uf/c8XezvFvMhNFA1uPxEyy8gNAbREjQSou1bugpAkKBMGsS/sPVKL5LVmIYHfQPOp
	WbDn5b73wBfC9i13v0ETkAg/0AM2OWIDoPWsWlslRsJ9VjbNodFGbqNXVIK1
X-Received: by 2002:a17:90b:4f81:b0:3b8:4e7c:ad7c with SMTP id 98e67ed59e1d1-3b8e9fd50c7mr1503833a91.33.1797134806789;
        Sat, 12 Dec 2026 20:06:46 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71e28sm11525615ad.53.2026.12.12.20.06.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 20:06:46 -0800 (PST)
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
Subject: [PATCH 2/3] Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
Date: Sun, 13 Dec 2026 12:05:57 +0800
Message-ID: <20261213040601.93822-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213040601.93822-1-songmuchun@bytedance.com>
References: <20261213040601.93822-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: axuzap7ga8de6qm1qosnxqei8zwmta6k
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3150F40006
X-HE-Tag: 1797134808-552622
X-HE-Meta: U2FsdGVkX19RdMgBVysC706NCD/p8uWntR5hoSmBOsPNJsi8BK1z7pC3spNkbg0zp3CYUo7ASnOVGlyiMpySQ+N+BzNh3tb3/B2emnt0QvWNipbiwgqoI+ikoLFVsgnIuacJsdlOk4DffdAfLDOmTzYOQwWsCH720kz1i0zZ/IHkh7cEveFOf5OG9yWrDNB3JvjodkmBGg5UNSl4xC00xQe/BciXVBkeIx9ON6697FkCKNBaOAaI8xxlXjUQO6cRDf1y5xVh7LbwNMaW3mwnVaO+eLB3ynTU2vrTd//EU3crCtJF9CXXzhGCCwA/BhgA6ys1DhvnWwgTUFSkRARwyE/wAdS5AZcqn/gKnZjpoSQOCcrIDKrYOu48RM7DwgHUaO+w2veAyTeS7nadVkxukFOfXbu9vVtVZrxuYmJPFYQWvFwa/OFMOlXdgC6X6Yh1AhRDXFJv9rdne/ApUu7Tit5OygI83BUP44PvxdI2CbEtlGO56xNZnZtwy3x+cGHpLZyD4g0OkhHGIU3uGxGtGRPQYAm+tbeUk5MKb3shnW13CrpvRoj0Mr2NGHx6lQLElDJadMF5+CtNlmy9e3IqZ05jsW18x6kIGZT+NmILdMm8IgmYBilbqJm6+0gX5DCixoZ0QbXp/C/Y5SNSqh+wdkCgaBQ0aaO6h/BlPDlW/huPqgrwvGM6ffiSP1Y9AeukBRmwOw9olDC4pXmuCQEzgnktqLkGKc9yMWjRVcbMUVp74dzE/Nkd/eobckKcReaOrG8NnQ9NFCrXwdeUzdQl5t6oz37Zmp8ycAEG563tN/Lqxbi5/baD+pCLKv/VKp2pdooHSrJbCkwY+ryv9AoqApx9Uv0WklUtPGivS4QPIGihnbXnrnLCJkBczwmO8/5vKemn+7xhkpST6Zj0aSr4Gzin0qpdfdJdEYABgyXZ2XaHGpVxJef/toLAadTbMxCkUXhLjs5ZQst8PVMZ71a
 uT7INSQR
 opiA2gk6uP3aEdnBGNmQfH2sbA9sqMq9fm4qXgUAFK5lB3r3fryq7nwZEhebJIg9GHwABk8fdDLFzKIKwFqq1Lt3rLTZ/kccZ6p2aOeRhsGNs4O97/Q1/by3hBzrFifbV5yi0kFII442E2/MHajy+lazLu4zuRTsPrhaQTswtKDzxwKSvcatl41C87GrTMjPbidf2i89v2SBTPWyVNTeoHQoyR4jXFO7aaq7hc+3QYzZ98mbDjAC2mFGYdL/ePv9GlFiofqIw9BN81oyLIuym1aJlBIoVHi8KvZ8/R1giAB10E3sXoIHF1OuQV8pr8bqUaX5YQ/l54B06KB/EZ+In099JLyBsUh6Siyz3hrUPdfqYpTWO6MRDrjWzj7TaejTlM8j+cOATcpt13xE8FYM0ca/+2Yfg7SexA0YvnUXJTj1BHp/NRO0JBqcaO+p9+nBgenpw4nViEr5LnUkMcyewX8E/rYP9371uy8xhGkAe1hmr333S9KwlPF2g6LMh/xqRrWHNyJwb2COVsV9QAWMd6Osl1RzSpHTcXMPtoJMCITeBiAj4nrFw5TSvPo3xczIa7zCE8a4GMwkvUgBw6YEuTQdw/w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PowerPC now uses the generic vmemmap optimization interface, so its
architecture-specific document is redundant. Remove it.

Signed-off-by: Muchun Song <songmuchun@bytedance.com>
---
 Documentation/arch/powerpc/index.rst         |  1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst | 47 --------------------
 Documentation/mm/vmemmap_dedup.rst           |  1 -
 3 files changed, 49 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst

diff --git a/Documentation/arch/powerpc/index.rst b/Documentation/arch/powerpc/index.rst
index 40419bea8e10..4dcf6b0f218c 100644
--- a/Documentation/arch/powerpc/index.rst
+++ b/Documentation/arch/powerpc/index.rst
@@ -36,7 +36,6 @@ powerpc
     ultravisor
     vas-api
     vcpudispatch_stats
-    vmemmap_dedup
     vpa-dtl
 
     features
diff --git a/Documentation/arch/powerpc/vmemmap_dedup.rst b/Documentation/arch/powerpc/vmemmap_dedup.rst
deleted file mode 100644
index 8286acbca9bc..000000000000
--- a/Documentation/arch/powerpc/vmemmap_dedup.rst
+++ /dev/null
@@ -1,47 +0,0 @@
-.. SPDX-License-Identifier: GPL-2.0
-
-==========
-Device DAX
-==========
-
-The device-dax interface uses the tail deduplication technique explained in
-Documentation/mm/vmemmap_dedup.rst
-
-On powerpc, vmemmap deduplication is only used with radix MMU translation. Also
-with a 64K page size, only the devdax namespace with 1G alignment uses vmemmap
-deduplication.
-
-With 2M PMD level mapping, we require 32 struct pages and a single 64K vmemmap
-page can contain 1024 struct pages (64K/sizeof(struct page)). Hence there is no
-vmemmap deduplication possible.
-
-With 1G PUD level mapping, we require 16384 struct pages and a single 64K
-vmemmap page can contain 1024 struct pages (64K/sizeof(struct page)). Hence we
-require 16 64K pages in vmemmap to map the struct page for 1G PUD level mapping.
-
-With 4K page size, 2M PMD level mapping requires 512 struct pages and a single
-4K vmemmap page contains 64 struct pages(4K/sizeof(struct page)). Hence we
-require 8 4K pages in vmemmap to map the struct page for 2M pmd level mapping.
-
-Here's how things look on device-dax after vmemmap-optimized sections are
-populated. ``N`` is the number of vmemmap pages required by the DAX mapping
-above::
-
-  Device DAX                  vmemmap pages (N pages)         backing page frames
- +-----------+ ---virt_to_page---> +-----------+   mapping to   +-------------+
- |           |                     |     0     | -------------> |      0      |
- |           |                     +-----------+                +-------------+
- |           |                     |     1     | ------+
- |           |                     +-----------+       |
- |           |                     |     2     | ------+
- |           |                     +-----------+       |
- |           |                     |     .     | ------+        +-------------+
- |  PMD/PUD  |                     +-----------+       |        | A single,   |
- |   level   |                     |     .     | ------+------> | per-zone    |
- |  mapping  |                     +-----------+       |        | shared tail |
- |           |                     |   N - 1   | ------+        | page        |
- |           |                     +-----------+                +-------------+
- |           |
- |           |
- |           |
- +-----------+
diff --git a/Documentation/mm/vmemmap_dedup.rst b/Documentation/mm/vmemmap_dedup.rst
index 2e0e12b2f442..55af722b3607 100644
--- a/Documentation/mm/vmemmap_dedup.rst
+++ b/Documentation/mm/vmemmap_dedup.rst
@@ -194,7 +194,6 @@ the device (altmap).
 
 The following page sizes are supported in DAX: PAGE_SIZE (4K on x86_64),
 PMD_SIZE (2M on x86_64) and PUD_SIZE (1G on x86_64).
-For powerpc equivalent details see Documentation/arch/powerpc/vmemmap_dedup.rst
 
 The differences with HugeTLB are relatively minor.
 
-- 
2.54.0


