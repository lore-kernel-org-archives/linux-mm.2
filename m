Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66D23606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 11:06:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ksSnwYtL
Received: by kanga.kvack.org (Postfix)
	id 23B996B00EF; Sat, 12 Dec 2026 06:06:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1ED246B05B1; Sat, 12 Dec 2026 06:06:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0DBCD6B05B2; Sat, 12 Dec 2026 06:06:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 949596B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 06:06:00 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7F34D40C83
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:05:59 +0000 (UTC)
X-FDA: 85535051238.13.624895E
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	by imf23.hostedemail.com (Postfix) with ESMTP id B31B614000E
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 11:05:57 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ksSnwYtL;
	spf=pass (imf23.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797073557;
	b=t9Hj35gsWSUUur5AoTsnhZe+qPXeAlQVhlnAcpARNuMxbTXzo75ODmPtZSPm6O5pwD2Uuf
	yvcgW+NyLiuUYCc6CxNwSLKwDcuZ+Pcq7YkiumEpJQpM5YTbuP8JelitLjZYyImVnAd/3y
	VQZrHyhYknPF8HkP17aSEYWgPTFsJ0E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797073557;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=t8iP2qAw+rD5TuQLVNdo4l9tKeHjroZde7fISiLfqJo=;
	b=IlBVq818nACJeXHv03dKVWnf30fEJMR1HtRJUon0L0+kU+tSM+uDVIoGl3w3HeWvML+Z5X
	+byA3HZ4J+xL8TEA5uKy422KqU94Iv2JPNl2PHbU+eDy2lFVXTV4UET7ht+XRV/YKf/FuP
	scxwXeOPfCTeAMszIlkx2366j4TdwzE=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=ksSnwYtL;
	spf=pass (imf23.hostedemail.com: domain of nzzhao.sigma@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=nzzhao.sigma@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pj2-f1.google.com with SMTP id d9443c01a7336-2f1a3901066so6859595ad.1
        for <linux-mm@kvack.org>; Sat, 12 Dec 2026 03:05:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797073556; x=1797678356; darn=kvack.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t8iP2qAw+rD5TuQLVNdo4l9tKeHjroZde7fISiLfqJo=;
        b=ksSnwYtL7NLQxOlOxZCt2piw1X9drMpqmw5IhuxPny7LzbQOl8/gPxbaVKUfAmRx4h
         vIkMMB+DBGXjucHkyHbEjaWH+2YM2SX/dsheNQbW1TJiudKP4/HCKKJiwMXuLkAD9b0u
         gAODOEbFBfU7/tdVEaht19/WfXbMSggHx+zhyT0nZN21vEsOzIUYOIqDKPi4le36oB3w
         BPS+9nSihbW/okcnGR9bkhZLlEf3AYgIB3zAD/k21AbgHAB57osEklmq68F1S8UqtrrM
         7pfvJQDgnMTQciW5vSTjAuazT07t8oEkdjCObUwnZ8nLEBLg8GAOgDsmypucH3X4rrPo
         cWAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073556; x=1797678356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t8iP2qAw+rD5TuQLVNdo4l9tKeHjroZde7fISiLfqJo=;
        b=UnSoz/zxTzIusYkCRyPIj47NkvDzhaajwOLvEk/S1aoR0OAqxmci3/8dBUvlXPMPOC
         YY8KcTxFyQzl1DiMILXNCaoVaz+OvRhrJhsxXiuwRtonh0lQjA/L6P1D4LrjKJn6I/C2
         ycgv4tb9juSnzO7Rh4cKWtnIB/Iz70bOGc+klCGl/v5Kk50hxQJ5MdFaPFal1QYX9R99
         VFJxBLsYAqxV6RrpQzzkhRsBpYer3Hc8J1vguVAY2fvCmKDbn8vdDUTjngT+lRpF/qSr
         G3Km0er0JozfPmWKP+41HIef831uUOXQP6JZZ3bKSJSTDVLwRlLjmxsAuNOZ+5SKjIN7
         gB8g==
X-Forwarded-Encrypted: i=1; AL+hErGGyAIun6dSTY6NTfXyKGoJHvEVo3qweD24Nf0H2QfRQl7l+4stKeKHunOp3O18m8zH3UIyfyFNTg==@kvack.org
X-Gm-Message-State: AB4q+uECcrJExVo5UrfBFyEwGa4yzfLdQbfX1BxhyP7O9xz1gge8byhN
	GsffSXTDi9FFwS7/jL6F3agomPNego8nE/uaVEnlU4K4kCzed+rHLmRh
X-Gm-Gg: AZFdTZe3SPhSO48msloGin+0e7sdUhrQGYpO9n38WZFqEkaLBYUijGj9IlKY3qrrMBt
	jN35VCSx8PJZuWkivcyp8uyIjt4IvhaznsNO+rEfBjNMrBI0kaLodMN8tqtaHEOoP4z6XufFVTI
	ZBt9HJUVSDjNAirONL3H8IKjgKEAAImIB87/O2qZxzUMT4mGh7YqoEhOIR+W1qjBqgFu/fpo30K
	l3Z24mXOLNXqZRvlObdeOXcLu84z0vBVOym3WTUa6H6T9eEhRiBZGbfC2q+tSZZbcueB60es3rB
	MkLmvxUrRp1OWoVxyFIx0jCn8mr8x6ua7xFFzF9hEm8odRTOFHINlY7zWgKEUcmseWoXrs1xbJr
	2KZWLNKBMOmNBTZJVOBJvBSTvzaK1DQKgC1EcU3ZF8zon4l8+hV9qTg9k4shI95mpeQub/1qEkO
	hZwE+PAdknIl92R/RYyzDDwGeeZPVyvY74EOTQiOrO9BLQv85IKesVN80RePMuUX7RZqb2oeybD
	jjBqHIEU0ltyiZr70GCYYtPn91+VGvHRZQIROr8Z5KMBDpdwa9i7KQSSYiAMmgISfrrBmSzcsim
	VGG+2FrFdIye6qtTOA110nGr1n9gXw0uTA1u2AcM0ZoYH9zpYPifzIEwR5wDLCJKDn2X
X-Received: by 2002:a17:903:38c3:b0:2e8:6ae2:75db with SMTP id d9443c01a7336-2f4a92d005bmr5231665ad.41.1797073556461;
        Sat, 12 Dec 2026 03:05:56 -0800 (PST)
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn ([43.224.245.179])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71a0esm964145ad.51.2026.12.12.03.05.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:05:55 -0800 (PST)
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Nanzhe Zhao <zhaonanzhe@xiaomi.com>,
	linux-mm@kvack.org,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jens Axboe <axboe@kernel.dk>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Minchan Kim <minchan@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Usama Arif <usama.arif@linux.dev>,
	Yosry Ahmed <yosry@kernel.org>,
	Chengming Zhou <chengming.zhou@linux.dev>,
	Chris Li <chrisl@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [RFC PATCH v6 0/4] zram/zsmalloc: multi-page compression for large folios
Date: Sat, 12 Dec 2026 19:05:44 +0800
Message-ID: <20261212110548.2540976-1-nzzhao.sigma@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: B31B614000E
X-Rspam-User:
X-Stat-Signature: qr3b67jwofwnhs7y4qhnisktrdfcgs3a
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797073557-43641
X-HE-Meta: U2FsdGVkX19bvopncpq5z0TQ5XUuW3AkAALcbmjBOcvKneU2gGXnyxwjLCtk2lIbF+k9oPgiBu8uEWbDcSJP05OCaPVg3bQma/q2gB74uYFPfyq2HKUzR2WbYQq5+8KqZ1ukfh6SZGYy/q0TF2eLAll8zmIHNeBurgN7miVPrbZqeajbCBfs8Nw/gbc5ZuOtuorrjWfIfNHEex5s8hzkOzVVpVP9tXSPflZ2UYy0H/E8YEYYh/vo7GTNWv0rXZLVNeQIs4A6df8hpWz7GmTSRlMoWKVSv6SIvPiReVhvHaq6igfBMzGwmOJyiydzbo28uBWppPZmq0JObChBSfMkXItwviA7QVEWNpwKd5cTOmKjnWuHxWqvpj2ioyT4MLIkXWL9Ki9BRny+cgXu73Y1Wc0HbH1yzHn+pbULJIrlhTF/2o7TbBPC/AIGk3lc0jwfHRj69jMNsm/hak6QLi/7u412uRPmcwIEco+1RuITXPrLGlNabJM9m4QCDlRD1SGBEqUFrJaprHLlaeNtDuFToB51vvtWO4cV7e9E93U1vAZPvvnZLaSSXVg/y5k+cbK5Nu0HvMetMlurgM6nCJthzy6u8mSQzRQDAj5hOk67upf+l+Ht54Q3D4X8eXp3BEo44XjrbWAQLLn3KhcOPG1dWMLU29pz3x71FU+Ahep2BDa0bTsN5BpXf06TcIvtoAJYY5XhFulSQZ7NkNbCAhh1zRc+peEvRLorhbkmuOslEDbqOZbQysCTabO46a7alMDipWgEsuK97ZYf4o3VosnJJlQ7so2+qsopkVauQCmw7xZXtWlurm1tjjnWZ8qu8h89EmzHhGIK9/+/tuRogBZ9Mynfe22rC3xYI93t4CEsAxvIoWJZ/CDTJIERIGthETgNisSxDSHwRg5YchdHu9F/pc/NMHg8XhSYcY/7WU/BA5CSXbSLpVepX5VbLxn6I66fIR4PwsWLqVg7FnUtdwD
 UFjrO1qk
 xLqM2A3ftoGNAp716QvFGbuRBONB8ydQywUgmSX+zx2JPyhciFsOflB7KLpz2N7XpLdU+Uk1IqDYEa+JBUDjT+xjdx2hzhqyV7rdRD1eWC5aPL50SXjgGNyJaMfBMF206lmY/0ELa6PT7uslqAN/czbuEhUm6qijQGbhn1rhoGhtlCglprlYdrNG5eOVF22euAcyN0sMY96sWm7mls+IHZz0ru3sMIwLlJK1zZK92AYJb6MVnxlefQ4Bfs5CcWFxp8T8tUN5ehR9/vV9ejjN8bY0/mO96azUnUPyAh7OT547m76NzTUNd3S6mN6dGRr2FH2JE39rmvq1YHPn0h/ROBiUe/8oCFmzfUsMnZDLYGmh2A6C9zYZFqHToukIej0QXSBTd3b/nigBY3AQuVPjjMAJ0LVbpuwYZJ1xl5I/XW/lggP9gQrE68hwyuFVw0ryVPfHRje7Hpxa8d2n7eM4DGpt1Ihpq0GEWEIc4Qz8mtZIjg3sadXv8QARYTN60ZvLtbsD2RyAi1IF3mam9QxYtqGxNQK/sjCrIT175AtDoC2PPvlMz6BpMU6wfzt/VCHdnUkNi/8g3lmFywyfTM2VUTQHgzm5RbKcQ7N1XZJQF93XiLVrZ2CFKWSPsxdLpKKBXwUgDCBuu/9wTrX5+Ff4vOeUtbRDB5RwFyeZH4JpwtqkW+Xc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>

When large folios are compressed at a larger granularity, we observe
a notable reduction in CPU usage and a significant improvement in
compression ratios.

mTHP's ability to be swapped out without splitting and swapped back in
as a whole allows compression and decompression at larger granularities.

This patchset enhances zsmalloc and zram by adding support for dividing
large folios into multi-page blocks, typically configured with a
2-order granularity. Without this patchset, a large folio is always
divided into nr_pages 4KiB blocks.

The granularity can be set using the ZSMALLOC_MULTI_PAGES_ORDER
setting, where the default of 2 allows all anonymous THP to benefit.

Examples include:
* A 16KiB large folio will be compressed and stored as a single 16KiB
  block.
* A 64KiB large folio will be compressed and stored as four 16KiB
  blocks.

This patchset introduces a new compound slot, formed by
ZCOMP_MULTI_PAGES_NR (default 4) naturally aligned consecutive slots,
which we refer to as a multi-page group. The head slot owns the bit-lock
and the object handle in zsmalloc, while member slots carry the
ZRAM_COMP_MULTI_PAGES flag.

We captured anonymous pages from four Android applications on a Pixel 6.
To evaluate throughput, we allocate a buffer via mmap(MAP_PRIVATE |
MAP_ANONYMOUS), populate it with the captured pages, and invoke
madvise(MADV_PAGEOUT) to swap the buffer out to zram, measuring the
pageout duration. We then sequentially touch every 4 KiB page to fault
them back in from zram, measuring the swapin duration.

For example, testing the 143 MiB WeChat corpus (times in seconds;
w/o: without the patch, w/: with the patch):

Algorithm  pageout w/o (s)  pageout w/            swapin w/o (s)  swapin w/
lz4        0.247            0.210 (-14.8%)        0.137           0.113 (-17.6%)
lzo-rle    0.240            0.207 (-13.7%)        0.149           0.123 (-17.5%)
zstd       0.567            0.452 (-20.4%)        0.258           0.192 (-25.6%)

In v4 [2], we discussed and tested the two design issues left from v3:

The first issue is internal fragmentation in zsmalloc. Multi-page
compression increases the class gap between adjacent size classes,
and unused memory in partially filled zspages grows by ~1.8 to 2.4 MiB
across our tested apps. However, because the object count drops by
~74%, combined with better compression ratios, total memory
consumption actually decreases. For a synthetic extreme case
constructed to maximize class padding, memory overhead can increase
by up to 5.0% under the default chain size.

The second issue is partial read. When order-2 swapin allocation fails
under memory pressure, falling back to order-0 requires decompressing
the entire 16 KiB block for a single 4 KiB fault. Allowing reclaim
(__GFP_RECLAIM) for order-2 swapin eliminated over 99.9% of
partial decompressions (from 235k down to 218 in our stress test),
speeding up swapin by 8.3% without observable stall regression.

In v5 [3], we discussed the compatibility of multi-page compression with
zram recompression and backing-device writeback. Currently, zram
recompression and backing-device writeback assume that every slot
corresponds to an independent PAGE_SIZE object. In v5, we temporarily
enforced mutual exclusion via Kconfig. We would like to continue
discussing the preferred architectural direction for full compatibility.

Regarding architecture support, on MIPS with D-cache aliasing,
flush_dcache_page() only flushes a single page. However, MIPS does not
support THP_SWAP, so multi-page swap-in cannot occur there.

This series only supports swap; non-swap usages (raw block device or
filesystem) are not supported.

Changes since v5:
* Patch 1 (zsmalloc):
  - Documentation update: clarify higher order allocation behavior and
    describe multi-page classes in zsmalloc.rst.
* Patch 2 (zram):
  - Adopted the aligned-head lock model: every slot operation unconditionally
    resolves @index to the naturally aligned head (index & ~(ZCOMP_MULTI_PAGES_NR - 1))
    and serializes on that head slot's bit-lock.
  - Rewrote the bio read and write loops: check the multi-page flag
    inside the bio loop to dynamically dispatch each segment to either
    the group path or the single-page path.
  - Fix write-path lock-holding regressions: compress single pages
    outside slot_lock, and allocate the temporary high-order page and
    acquire the compression stream before taking the lock in partial writes.
  - Make overwrites in write_compressed_page() and write_incompressible_page()
    atomic: store into a temporary handle first so a failed zs_store()
    preserves the existing object.
  - Disable REQ_OP_WRITE_ZEROES support when multi-page compression is enabled.
* Patch 4 (swap):
  - Allow reclaim up to PAGE_ALLOC_COSTLY_ORDER instead of
    hard-coding order-2, and leave shmem unchanged.

[1] v3: https://lore.kernel.org/all/20241121222521.83458-1-21cnbao@gmail.com/
[2] v4: https://lore.kernel.org/all/20261115024455.1465726-1-zhaonanzhe@xiaomi.com/
[3] v5: https://lore.kernel.org/all/20261205023024.3718932-1-zhaonanzhe@xiaomi.com/

Barry Song (1):
  zram: backend_zstd: use multi-page size for zstd parameter setup

Nanzhe Zhao (1):
  mm: swap: allow reclaim for synchronous multi-page swapin

Tangquan Zheng (2):
  mm: zsmalloc: support objects compressed based on multiple pages
  zram: support compression at the granularity of multi-pages

 Documentation/ABI/testing/sysfs-block-zram  |  13 +
 Documentation/admin-guide/blockdev/zram.rst |   8 +
 Documentation/mm/zsmalloc.rst               | 161 +++--
 drivers/block/zram/Kconfig                  |  14 +
 drivers/block/zram/backend_zstd.c           |   4 +-
 drivers/block/zram/zcomp.c                  |  40 +-
 drivers/block/zram/zcomp.h                  |  18 +-
 drivers/block/zram/zram_drv.c               | 889 +++++++++++++++++++++++-----
 drivers/block/zram/zram_drv.h               |  45 ++
 include/linux/zsmalloc.h                    |  10 +-
 mm/Kconfig                                  |  50 +-
 mm/swap_state.c                             |  11 +
 mm/zsmalloc.c                               | 263 +++++---
 13 files changed, 1232 insertions(+), 294 deletions(-)

-- 
2.43.0

