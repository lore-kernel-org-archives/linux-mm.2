Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0A6A1606A691
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 00:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=cV1q4cxj
Received: by kanga.kvack.org (Postfix)
	id AE2606B09C1; Thu, 10 Dec 2026 19:20:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A920A6B09C3; Thu, 10 Dec 2026 19:20:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9816D6B09C4; Thu, 10 Dec 2026 19:20:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 2A16F6B09C1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 19:20:39 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 89D4BC08A3
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:20:38 +0000 (UTC)
X-FDA: 85529796156.25.5144356
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	by imf09.hostedemail.com (Postfix) with ESMTP id A3048140003
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 00:20:36 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=cV1q4cxj;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf09.hostedemail.com: domain of jeffxu@chromium.org designates 209.85.214.172 as permitted sender) smtp.mailfrom=jeffxu@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796948436;
	b=Wuh8rF9V045LRfXfxMgpCSqlDT1w87OJ11DvKQ8IqzGXF+Ecp2tZlWR76MyThg9vD4v7KA
	+wZwxVc3aIkpJNb85cbbi9h9767xQoB2HMv5OystzidAXCs3EVZ5gro9B+TnZokmcbIDE5
	pS8nD8rOT3K4BGJCANgVB9ErjO+R+hQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796948436;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
	b=RT8fi4TVJKKTb474i5+N8KJSNNbsyLeKjc4DNu7rmBv/voYtkoX6d07cG9Ie4tE5JjjTwz
	J+rszu1qQFV4gI+aheZ1MkSOECEuwDb42YfmGZnbbiTdD360gZnTrcU01eMPzg/n3/ANla
	Izj3vgS7cV2peuGIu/67WMP42jwiK6w=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=cV1q4cxj;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf09.hostedemail.com: domain of jeffxu@chromium.org designates 209.85.214.172 as permitted sender) smtp.mailfrom=jeffxu@chromium.org
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0d6a9e664so509985ad.1
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:20:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796948435; x=1797553235; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
        b=cV1q4cxjqHMzgUwa8lOT4jcoMjQSoQW6ckdGySqKT8nSK+kptkffogS+G/Kc331RVi
         mObqFqJzx10LOlcheOTt0DicgmQca1ZrQ6UvcAgbZTWV3wR6H1quGmQyz3gyO56TZURp
         2J/DYgTkdz8oRhS0VxM8ZXH96eK2sSr6zitxo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948435; x=1797553235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cXSKNU9760GAWrkRmmkvNqUHZBGSAFhfEqfuUmW3BzM=;
        b=v6uZXa36bwfwyFnk9ioJ0YhHbo6MOZhqZhmS1/idKr0peQFGuS54OByS/v9m052DaW
         9vu2RPORnZsTp5cLiAHqcqfVQn2iuDDplZ6oAylh8Wc59wt0xqT1DPyvoz9UozpupoVM
         Wf4Me+3WgaSlSPrFsW73/xPa5L470FOKOx+a3+eaafdt9fwGkg/JmO7/2eQt9Ac8Tz+J
         sp5WTwQuv5qR2Fb0w685mVFSbfhz/vEyUpSq0gLwS6SOhG2bDys01CxkAPVgkFIR/Imo
         K+wGUY5k4pxyrZDbCkS89i9s306pmDyvGVRXoKVXUCwlPHhUQwwqz7XY+gE95gTgc+QL
         db7w==
X-Forwarded-Encrypted: i=1; AL+hErFteFH3pUpJ3/MdPwcey46eqpiBFo6fjgoi9DgNT4V0OrkBPXm2gzL3VLqxevkauEVWHUKbC0MdNg==@kvack.org
X-Gm-Message-State: AB4q+uFqeKMXBokPr3aukA4tr5AshSRDCDaGoKKZWekEtpnf/ZcrashJ
	W7l2E0MV5uDY2FHZZ371UOBeQe+9PSiV4X/AdXXVUN8JvK2h17Mwo0opif1CMpJLCQ==
X-Gm-Gg: AZFdTZeMV8zsHsJUmjyKS+VFsMlOcQ76SdJRVe808MhMeaRMXNpEHotWBGlZTaQL9lI
	LFWVoQvvyo++Jn/i+ve/X6xoEHvYtO+JqCSYLDI/orJUHCyI+uJG91gsb+bfmV4xg3Cj+CSOkI7
	5PsjssJhnpbTDn2s6iPhytLl3DibFrzsPpwn90Paezd2chotIGGzHIKtozbTsJjbOFHUtJcnZsT
	sinIari/pO4JIFzagY0mHOn8siIiUEraFwZmCbbSxnI3lBnETvK/c8L1AB4/tT0Gl0zKy/91W96
	Ufjeh6nidjSGCI0o4Xc0gITK4Cu+ajsyqJwG++P5c2ICiCcp3VDL0gzT7q+wj6wAqpHif0sTJOL
	vznWmnMK44fFWKLjPQqw88/8a8uPd0NXJP6FHCV82SO4+pJcm3dcpdxne3G08Kl6vYylOOCgoUA
	qvYfrUmRRaTknoWZE4EXxgGrPAeb2IUQRRllJxGC+xf3wEYR2QEbayd1DNRPPA8eakrKt3BT+e9
	pvT9kK8OIeuWaU5n7YQ/1WxfuWLm2Nt8QbnIyREDv4640JLQ5qNPpNL+qKiN6/84sG2NnEwsnVS
	JQQ9GRggowvoMJr11zaAIAtZdxkE7AcIHM1e1585f0aFNM9Amslx8YaQTcRolEZQdJZmeuoH7IW
	BZX53nZL0lbS+I8k=
X-Received: by 2002:a17:903:41cb:b0:2ef:c13f:5e78 with SMTP id d9443c01a7336-2f47d28632fmr12530575ad.4.1796948435379;
        Thu, 10 Dec 2026 16:20:35 -0800 (PST)
Received: from localhost (221.247.125.34.bc.googleusercontent.com. [34.125.247.221])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f47d99247bsm3259685ad.40.2026.12.10.16.20.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 16:20:34 -0800 (PST)
From: Jeff Xu <jeffxu@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>
Cc: Jeff Xu <jeffxu@chromium.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Marco Elver <elver@google.com>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Chia-I Wu <olvaffe@gmail.com>,
	Dev Jain <dev.jain@arm.com>,
	Ian Rickards <ian.rickards@arm.com>,
	Jann Horn <jannh@google.com>,
	Jeff Vander Stoep <jeffv@google.com>,
	Jeff Xu <jeffxu@google.com>,
	Kees Cook <kees@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Peter Collingbourne <peter@pcc.me.uk>,
	=?UTF-8?q?Pierre-Cl=C3=A9ment=20Tosi?= <ptosi@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Tomasz Figa <tfiga@chromium.org>,
	Will Deacon <will@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Miklos Szeredi <miklos@szeredi.hu>,
	Baoquan He <baoquan.he@linux.dev>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Allison Henderson <achender@kernel.org>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com,
	linux-arm-kernel@lists.infradead.org,
	linux-fsdevel@vger.kernel.org,
	fuse-devel@lists.linux.dev,
	kexec@lists.infradead.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	rds-devel@oss.oracle.com,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] mm: kasan: skip KASAN for GFP_HIGHUSER
Date: Thu, 10 Dec 2026 16:20:26 -0800
Message-ID: <20261211002027.1385448-2-jeffxu@chromium.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211002027.1385448-1-jeffxu@chromium.org>
References: <20261211002027.1385448-1-jeffxu@chromium.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A3048140003
X-Stat-Signature: xyh5ops7b6hwqxb86759bmqrm4xhdagz
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796948436-618547
X-HE-Meta: U2FsdGVkX1/zNoWxnl6gQkFNj+bHpaJNjNw6yEu8IDHeVtpiGoO9yBTqCp2Qxd4zepXUcN5h4e6/fszjTj1ua/06Uv6EHpIRLnjQ/Y/MCJIMaWlV+zRhJ4dyOzCRvBEWfoUCD+pbm6dfWDZ8ToLcXE7o1dMjW361uFr/nqGuPRNlwXzqL4SiLpEa+CYhRM5A8TbUGJcO1pQ09zztz2sVTPiTEr7ju+MmzK7XG/5ytmxVC3Q81qV5rnWjNVGDBO4+zW1yKo/lJqIPIQhTpj1o2GUg7tth4w0L+l/gYOLucb0nsg+if4KaB+XN+uo2ELz7J5BJ6yPJJwfZvFtpnhMZDYQ0OYf+PXS30NdD7c5+uOPkbRjDKZc+iFGjjjtMAflN0xyWN3FtFr0otI0cWPeM6IVFS9QzOxB2mI9rEB1wE6XfNPlPUwCK4Kh7k86lXCtidRn8WS7cFejma86B2sGIFtUi9i7PMmsVj7oK9zA6HAu4lMkoMmtrEqsMsH1XwCTgLnKDjEo3QKXg9X6M2Z/LvFRn3BvG8FkIleyZulmutnjWnSxKoEdTl1ktH3knOQp+v06/04vZwJPUhfzkt6On2+9quSBgQizPdQtaiTqsKgpq6oNd8heq+i/7hyDG7HS7yWMBJdxhTAxEIF5L3Bl9ECbn4S2r5SnIYE5roQfDWi+37ESOZNgtFhmteT5ASwJ+uWQ1o8yDS4Bcuk5ebQ1ogdU5Xc7eUGFJsHwmvKnKydIngvuuSGf0FKhsdpDupSUf3V7Rn9C4ODkDey8yCvBsQI+Cs+TjCH+upxhQxfkB4nHlD+dtD5D3u3vsNFUzcH69Mi0YbFb7OpK0hVRtfiVpDW3sMWP46RnJTkdWoKkwNwsWBwcfpxmqMEkofMffxZhAExiQPHlFYSNONsX+yZK/jdm6/zxfuhJGUjlAy4oIcrFNhMThe5K/s4k+wom8YEz0cYS10codRBsuXNNlNTe
 v9Uln8Aj
 NygTj5VrvCnf13DkKBLf9OXmouG/DWr/Ro0/03/GpQ0vcxENXJHsVZarZ20WtSLF0ew7nl7RoPW+IfBsDFpIqg+Is6Q8r/H3fqmHXLHnP0MfQ2bFUe12N6JSlKdjvibnBJc+8H3d5/YPtD9gqXC4unyxVPsMCcLLBCAeQoqXZj+2tYuZ+URixAqkikTMWAfWXizaIXL6i5mczuiEsciBhDzruqM3+KLGTLr6ZzkQvA1DqSNIpQe97uW+ECwqm4SJ5sNbNYpSzXR8KF09BhccqpRMVeQgm7sIeV9z23dPm3Rp18DmFgcZYUC2Gt9UYJmNz3axFIEicdctQf9GFphgbZ4wmI+VNoh9ombC6aVe+Ya9ynueIoXFBNcGsWSFvbVSGeywaYkY/x+YyDFVl0fYRi+re8xJxo3ukvynM+i5Fm3cR94tCN10QPtQv3PGR5rFD0WESthHa4DnARFcP/HoqpshhhMU2RnHks2rQizB7VvAYYDldgviBtGaruRfjgAJcI25JWuhPAZNeUNimYWgApn0aY1+GN/Pct9hANFRYUgaCoSeJZpDBxVzBfXJG5fF5gh0lrF0TT7cwk0jCyajhAKqWB4/zUw5wlB0yensZot8HGBrqb47V2OUwkwhdcwc7iCeLh47OweJey9g9FOryWHw5uIxW8ZsD0rvioC4nwAzF0li9HmEdOSyFtdG5BT3djjSM7h0dKmGbKyEb6+Erv39rVd4HLn4S1f+o
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Move __GFP_SKIP_KASAN from GFP_HIGHUSER_MOVABLE to GFP_HIGHUSER so
non-movable user pages also skip tagging on allocation and poisoning on
free under CONFIG_KASAN_HW_TAGS.

Pages that userspace can map with PROT_MTE must not carry an in-kernel
KASAN tag. Otherwise, tags cleared or written for userspace mismatch
page->flags and trigger false positives when the kernel accesses the
page through page_address().

GFP_HIGHUSER_MOVABLE already sets __GFP_SKIP_KASAN, and arm64's PROT_MTE
paths rely on it. However, since commit 25c17c4b55de ("hugetlb: arm64:
add mte support"), HugeTLB pages can also be mapped with PROT_MTE while
htlb_alloc_mask() still uses GFP_HIGHUSER for non-movable hugepages
(runtime gigantic hugepages by default, or any buddy hugepage when
CONFIG_MIGRATION=n). Moving __GFP_SKIP_KASAN to GFP_HIGHUSER fixes those
false positives, as well as the same mismatch on GFP_HIGHUSER shmem
mappings.

This also speeds up non-movable user buffers such as DMA-BUF and DRM/GPU
allocations by skipping per-granule tagging and poisoning. On an
Armv9.2-A device (6.12 kernel, kasan.mode=sync), 32 MB
/dev/dma_heap/system alloc+free latency drops by ~80% (~59% alloc, ~98%
close), and an app-loading OpenGL benchmark improves by 15-23%.

Trade-off: callers that access GFP_HIGHUSER pages through
kmap_local_page() or page_address() (such as ramfs, pipe/FUSE buffers,
kexec, and RDS) lose HW_TAGS checking on those pages. None store kernel
structs there, matching the existing trade-off for GFP_HIGHUSER_MOVABLE.
Generic and SW_TAGS KASAN are unaffected.

Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
Cc: stable@vger.kernel.org
Reviewed-by: Ryan Roberts <ryan.roberts@arm.com>
Signed-off-by: Jeff Xu <jeffxu@chromium.org>
---
 include/linux/gfp_types.h | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/include/linux/gfp_types.h b/include/linux/gfp_types.h
index c1331bf0b239..f4c2a9f9cd89 100644
--- a/include/linux/gfp_types.h
+++ b/include/linux/gfp_types.h
@@ -376,8 +376,23 @@ enum {
 #define GFP_USER	(__GFP_RECLAIM | __GFP_IO | __GFP_FS | __GFP_HARDWALL)
 #define GFP_DMA		__GFP_DMA
 #define GFP_DMA32	__GFP_DMA32
-#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM)
-#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE | __GFP_SKIP_KASAN)
+/*
+ * GFP_HIGHUSER (and GFP_HIGHUSER_MOVABLE derived from it) sets
+ * __GFP_SKIP_KASAN to skip HW_TAGS tagging on allocation and poisoning on
+ * free. Pages that userspace can map with PROT_MTE (such as anonymous,
+ * shmem, and HugeTLB pages) must not carry an in-kernel KASAN tag,
+ * otherwise userspace tags will mismatch page->flags and cause KASAN false
+ * positives; __GFP_SKIP_KASAN guarantees the match-all tag (0xff) for these
+ * allocations.
+ *
+ * Security impact: under CONFIG_KASAN_HW_TAGS, kernel accesses to these
+ * pages via page_address() or kmap_local_page() use the match-all tag
+ * (0xff) and lose HW_TAGS out-of-bounds and use-after-free detection.
+ * Callers that store kernel data structures in these pages should not use
+ * GFP_HIGHUSER. Generic and SW_TAGS KASAN are unaffected.
+ */
+#define GFP_HIGHUSER	(GFP_USER | __GFP_HIGHMEM | __GFP_SKIP_KASAN)
+#define GFP_HIGHUSER_MOVABLE	(GFP_HIGHUSER | __GFP_MOVABLE)
 #define GFP_TRANSHUGE_LIGHT	((GFP_HIGHUSER_MOVABLE | __GFP_COMP | \
 			 __GFP_NOMEMALLOC | __GFP_NOWARN) & ~__GFP_RECLAIM)
 #define GFP_TRANSHUGE	(GFP_TRANSHUGE_LIGHT | __GFP_DIRECT_RECLAIM)

base-commit: bdfd830645466a1dce3e4e628132e6d3476bda08
-- 
2.56.1.987.g2ec0ab4260-goog


