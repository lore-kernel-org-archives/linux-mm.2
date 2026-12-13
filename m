Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3471A606A338
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 08:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=K3Lg0fBW
Received: by kanga.kvack.org (Postfix)
	id 518D56B05B5; Sun, 13 Dec 2026 03:54:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F0A36B05B6; Sun, 13 Dec 2026 03:54:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3E3A36B05B7; Sun, 13 Dec 2026 03:54:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 7972F6B05B5
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 03:54:40 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 146491C481D
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:54:40 +0000 (UTC)
X-FDA: 85538349120.07.0EA5739
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	by imf01.hostedemail.com (Postfix) with ESMTP id 3A1BF40003
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 08:54:36 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=K3Lg0fBW;
	spf=pass (imf01.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.178 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797152078;
	b=JmYpcK8/eydn1mtr+LldjVqyCzqZzQWOLoeZwt9XhADeB569VEfEWah7d1DPyrpNTG4O7P
	lP6N6p7mtSdlysV6CAoMhLf62t8CXkuntF484bvyYoCvnqTNR5lGkq1raTwqviwhdfhcsN
	eKtdbPiVWeR/QLT+lZEgoQDNrnHFNLs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797152078;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O+gpeMHvWS+3H9WNQ/9atb6f8F0HFVk20SQnbUMxjFg=;
	b=5CKoTVJp2xIUkmBmWsl4HK10MZhrnOGHPVpuKoU/kx2quqE06QtXEfilQAYEqXIlAJepos
	84Bm+Ln8oQXJc4+Yd0GPwuGDK0n/T7x939DjS3rtjI5vuCLZ1MaW3nplBfyh/xYW3hEjIf
	Yy1TlujzuBfSCsOSnEpeRC6sHiH9msE=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=bytedance.com header.s=google header.b=K3Lg0fBW;
	spf=pass (imf01.hostedemail.com: domain of songmuchun@bytedance.com designates 209.85.215.178 as permitted sender) smtp.mailfrom=songmuchun@bytedance.com;
	dmarc=pass (policy=quarantine) header.from=bytedance.com
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc758830601so1756953a12.2
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 00:54:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797152073; x=1797756873; darn=kvack.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+gpeMHvWS+3H9WNQ/9atb6f8F0HFVk20SQnbUMxjFg=;
        b=K3Lg0fBWJhCYAlU68ojDn1UNBGo5UX7KuuN14mUUuGo3j2mrGTdxkCRQdz0a8d5db4
         m/Vw/D06R5Pwf0/Q7yUYHGjD5DYtlelRnErvRMMX+5cwfFbj9SmI2KU6eHhIOcGPrO7h
         Wo1hAj/yiREBJS9560sBA8vpGW9H73ly/wRunS45sjtVlb6PWgi7tKLXzOd0zEr0SwSf
         1OvwU57VFASVyTjK4qwvmpO5PCgSkH2WknlsKuITSgNU6FCFZ4afsjVe2BLV03jtzZQi
         CAqM155h244lvE2rRHwt7kths204Omt6qEYrM8YO2AIWVxX+Em+ZBQF76WZyeBYaUBnh
         PEsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797152073; x=1797756873;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+gpeMHvWS+3H9WNQ/9atb6f8F0HFVk20SQnbUMxjFg=;
        b=iRlVNhETuExrt60YAAIOUV59o/WQoqUrHZmk5yahQ1EiW/KL2ahjhrNchhJhn3REwa
         QIqOvadqiN8E2tRBojWoGzjnlRPDeU22VcbyPc2Nwz9VPijYEHmnY+9643R2n3pti0jK
         dM8GwxHY3cY2OPZHHdc6MrE+yP7bnVuhXQRXbDRXAa7LJNgxhgSgJ5CmtAXOhvK+UgYL
         MoxRaaSeXag0DepUe+0h80TQuQ3xw7RsxNjxv9AGDpYZvZQw4Dh3VxT7FrVxFNKVBj0T
         veehEU+LK451YDAOkt6oNkyZ7gf/y2GkMUIQ+c+Kh6Vgs18RrhpOeboVr7oBtzAQyS4Q
         7nGg==
X-Gm-Message-State: APuU4Z9P9E+vKCqKp6tR2fnQ638gDTcxaqm3WFZRvfuJDeflRaRMdkCm
	5z5VTy38/hNkGQ3LOa73fPz5fl899gZmS4Dtm8vUHtqd+75yLBkedhWPr38smG88/58=
X-Gm-Gg: AZFdTZcZkjlH7pGAmUjZUMqVOhkfHwspE6qr+9axiTgubZC9udCEl2X67xzrJOUEGVV
	YRBOyiZGxwh6FojcjJG7xaq6V2rHs3quRLHuP8E+6BTruMpPNGgyqsfOK3UYtGbSAof7vxwtkZc
	znSc1GhzXVNW84T5UrqHuav82wnDuT2gdfGdMsn/2UWcEdJJaF/6N5XUy3ANBPA8scvJKROJBk1
	P7jyBTDq6VCP0LGXHWDt8+o5ZUaDfdkNN1QbhP52T/pBR+PH4kHazlgY/JsSgwkmw+CmBYrrocS
	1D8nBPIwwP04KMbw2KZIIIVFcBo/Oy4PSZax0hk2sA3XvmrNnq/K6xj2oj4mjxWQMcFtitbli9P
	txxqQI05jW4a+JQWZhMvKU9mrDiwg7qLEQ9DsMyf6JMOXMUL+iK4urxaRiwQYP1OQdhGc7SDa5x
	dKqAxTkfoKwOcfps9QCekn8jJvQA1E3xGqrEEzXtsi7XAOC3FGpV7UYPfvjE8M+7nncNsYOQ9VD
	Zs9toK/7Xxjsycax1G0po8u8AhA5yyTrwEhH1OjHMDG5/c5XWB0WbS1aWLU/MJRAaR9/8+bcj9e
	s0L90UxqHlgiwlTCV+4GHMewipwPbRdN56/0R7NIZ5gy1+DAw+ZPZILTBAOI
X-Received: by 2002:a05:6a21:328a:b0:424:ab04:7c64 with SMTP id adf61e73a8af0-424ab047d3bmr322559637.5.1797152073157;
        Sun, 13 Dec 2026 00:54:33 -0800 (PST)
Received: from G6L4RL2QG9 ([2409:8a00:1832:bc00:ad4b:597b:c231:2a99])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbc0064csm704374a12.28.2026.12.13.00.54.26
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 00:54:32 -0800 (PST)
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
Subject: [PATCH v2 2/3] Documentation/arch/powerpc: drop the vmemmap_dedup.rst document
Date: Sun, 13 Dec 2026 16:54:00 +0800
Message-ID: <20261213085404.18807-3-songmuchun@bytedance.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261213085404.18807-1-songmuchun@bytedance.com>
References: <20261213085404.18807-1-songmuchun@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3A1BF40003
X-Stat-Signature: 5qdzmzmeza1xxwj79e3o33ynogc4s81e
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797152076-299212
X-HE-Meta: U2FsdGVkX19Pl33B6/eLKTBfgQ618K9HarTwon+fUOS0zVbgv/yUDJDNUb7SHCGk2LNLYFoyRIKdjoMP0f0hobpWbV+agfQLjIQjOqKgGD0bpohQNo3RTF3JD0uU0vt8+v9XwvxhXBMV13/cSlziScmnRjsqP+XXXbkhrN9B9SSmV4Dic39ikxenJwyyiBn/VkA+0Tn2cs4EZAo/JuvD220mpNNIQPbwTyU6/NQUt4QzKwFElRvm4ej91TmTDKQmRu2f0C0Qyo2zQjUtavICB4hkpHAHoD9sbfNWMILJXY0ZhieBaIbkFwzXi6SsymE9MbbxZ4IzrDQIQK99CUXnimNTJWZAFmLvBTiCC9pplGm/UAvND1txJI4YL6DBaBoe2qqzPuvZ20fcggCSEIkKWofkdOCk/bofYzWOXGYByNVADTRpacPlWWQL8igPKJ3HAFRcZOQ15QX1AAdUXODJJLV2V/dIs+v8u1IyvFJPl9DN3ra3hC1axTgwUU9dned7rBa4pMqhW5xupjcRDsvixQUNGgCOTk9VV6aAyIrxcm+B8nmMf2WnghnF26j2qI9LxglOlECzIOAaoLsaSnUyHff1CVfn4s+c/plBROt+0+Uui3cRLtLZZRS7ceVqd5d3u60wEOofNdI0NnWHR4QABnXa6t9GFc7Jxd1FQwkSUpFWXWjeWXkhZfP99MutGhlaqB//91l7LsIVJtZ25GGvBWgsDFoEf/qAmaqxkcePrl8YLvMJgZWQRQC3ZeniBGDNpo36F30TTRxlU8W9NtjCNDEWBLHDSUwW1TNGB9B/yXxRgsRnlefu6N3N8k0IhihE8srGmchhGL/tSoe61Ki6Ycbxk+sP0neJjtCZ2M93uJk6DKgJsPnU00YHTQQL42tFxTiaPM+8ZNv9lkRjRQ8MeIgm1UYwWsYGZYaNLu46h3W974edUVskl2oCESIzZtmplPGM6U8VDV+Z2asYvGo
 Zk5FDAu+
 GsFUfk7GuUhRFGE6SHbpvt7gOIaE6FSyNMwX7sKFUfKSl5XS3xzZ+w+mrFNFTu6+1XDFa+KeZ/yW27ItJ1eb5ZtDMWaVH1fCsdw4QekJm6KD6gCB9p2gwcyNt9vjVbIt3WP27DRhWo+xazVNJFHDtTDdRJipScJEe/i4YeDRJ02e6QCI3R4DRj8nL0+5Lv9177d4Maat854JHHhPoI93ZStfVdoLIi6d4WIYLU5EZT4UIbzeju61WdOLt2q5dzdaENl4npwH8TiIgtOTVzLtTFvtgc4ZfGOM0THIaE/raLb2EIhKKhemc2QRFwg8KF8BHcqLhc/KvKTN+TMtVforZhIIpBX0ZWZw7/2VKpiWq4r9ZLvdWglpiRCiTWGxNxK9UHZp0BpLPeQ4zjLshvc9KZ/q+bE5+DbuBqJn4IWjiisCIktN9YvNnCKVXYr3Gf+pVKBingQw8YKreC+lA6zcGfdy7gi1NnO5HAu0sS/ahRUCjb5V6WNWfvX/6vOHEClEKAFqQcixIRHjDEWP6q+l2sbJpv2lfG+12dbBUgyryyZocxVudcDvn3MNiQC6hZjTGTYKWx8GbC9k+wCe2ugbODmFtzQ==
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
v2:
- Drop the stale powerpc/vmemmap_dedup entry from
  Documentation/.renames.txt (suggested by Sashiko)
---
 Documentation/.renames.txt                   |  1 -
 Documentation/arch/powerpc/index.rst         |  1 -
 Documentation/arch/powerpc/vmemmap_dedup.rst | 47 --------------------
 Documentation/mm/vmemmap_dedup.rst           |  1 -
 4 files changed, 50 deletions(-)
 delete mode 100644 Documentation/arch/powerpc/vmemmap_dedup.rst

diff --git a/Documentation/.renames.txt b/Documentation/.renames.txt
index aa7e5aa4a81b..d729cea34a70 100644
--- a/Documentation/.renames.txt
+++ b/Documentation/.renames.txt
@@ -901,7 +901,6 @@ powerpc/transactional_memory arch/powerpc/transactional_memory
 powerpc/ultravisor arch/powerpc/ultravisor
 powerpc/vas-api arch/powerpc/vas-api
 powerpc/vcpudispatch_stats arch/powerpc/vcpudispatch_stats
-powerpc/vmemmap_dedup arch/powerpc/vmemmap_dedup
 process/clang-format dev-tools/clang-format
 process/magic-number staging/magic-number
 process/unaligned-memory-access core-api/unaligned-memory-access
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


