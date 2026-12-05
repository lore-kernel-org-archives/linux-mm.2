Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80851606A696
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 02:19:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=R3ebBWAT
Received: by kanga.kvack.org (Postfix)
	id 7637E6B00EF; Fri,  4 Dec 2026 21:19:25 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 714736B05B1; Fri,  4 Dec 2026 21:19:25 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 62B1E6B05B2; Fri,  4 Dec 2026 21:19:25 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id DD6006B00EF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:19:24 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 54F5B1C3F1B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:19:24 +0000 (UTC)
X-FDA: 85508322648.19.997DF40
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.7])
	by imf04.hostedemail.com (Postfix) with ESMTP id D278440004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:19:20 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b=R3ebBWAT;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine);
	spf=pass (imf04.hostedemail.com: domain of nzzhao@126.com designates 220.197.31.7 as permitted sender) smtp.mailfrom=nzzhao@126.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796437162;
	b=lfvST0AgHFNNbOvVdxe1mDJon0LSG/HSWdNkE2bm+6N22BetU7ZKj4eISc4EdOS8mdyU6z
	3AywScGjwYH/41dOtkNbqhOOQeedNmRwIUTuG3vJ8POI/vN0YzqgW69N50Ie+wWw7nsZNq
	AYgT3h/WJOse06m7Bbr6aAxPRx6KAQc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796437162;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=S/gaAMkLDSZdsEs8hJ8kWHsPqbfGv3CL3If3XWbazYw=;
	b=ayD0MzpQ/KwvR8qlhwAetlsA1iMz+hGEqYWyotpI184qeZdZRYLLt67yWB/dcHt949+FJQ
	HBnyai20DUyIscOs+5qTw1Q8BGmujJXoWzcHWbjG6dp7Qw4YbwLkox6qy0qHKXFRXBQxNZ
	bvMmXF4ZmDniti5BkjZT4XjycH4MPig=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b=R3ebBWAT;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine);
	spf=pass (imf04.hostedemail.com: domain of nzzhao@126.com designates 220.197.31.7 as permitted sender) smtp.mailfrom=nzzhao@126.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=S/
	gaAMkLDSZdsEs8hJ8kWHsPqbfGv3CL3If3XWbazYw=; b=R3ebBWATur78yGSkdQ
	mDzs45zms1CQiUTEvgCX3RdBzimLK6sjTjuLXHbu/P843Xvk3GsL/aLyoKp9yt8T
	N9KCyi3U1gNBDKfe4MLWMw9Upts5Q80HqgGA0rekX0hrl0rDN40mta6oIIE9qHbC
	Yg/T7ha+T1W7jdKTrIO0sXpcA=
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSkvCgBXVuhbdBNrmzPXDw--.49035S2;
	Sat, 05 Dec 2026 10:18:05 +0800 (CST)
From: Nanzhe Zhao <zhaonanzhe@xiaomi.com>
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
	Ying Huang <ying.huang@intel.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kanchana P Sridhar <kanchana.p.sridhar@intel.com>,
	Wajdi K Feghali <wajdi.k.feghali@intel.com>,
	Bala Seshasayee <bala.seshasayee@linux.intel.com>,
	Nick Terrell <terrelln@fb.com>,
	Barry Song <baohua@kernel.org>,
	Tangquan Zheng <zhengtangquan@oppo.com>,
	Bo Zhang <zhangbo56@xiaomi.com>
Subject: [RFC PATCH v5 0/4] zram/zsmalloc: multi-page compression for large folios
Date: Sat,  5 Dec 2026 10:17:59 +0800
Message-ID: <20261205021803.3704464-1-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PSkvCgBXVuhbdBNrmzPXDw--.49035S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3WF1xGrW8Zr13GF15ur17ZFb_yoW7KrWfpF
	W5K34fCr1kWFyxJr4kZws2kF1rKayrWFW5Ga45G348Ca4rGF97ZFyDKF15Ja4UCrnxWFWD
	ZFs0qr1Dur1jvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jIMKZUUUUU=
X-CM-SenderInfo: xq22xtbr6rjloofrz/xtbBsB3To2sTdF2t9gAA3X
X-Rspamd-Server: rspam02
X-Stat-Signature: 7kobb3izk1pdnftqe7repumjodbc8az9
X-Rspam-User:
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Rspamd-Queue-Id: D278440004
X-Rspam: Yes
X-HE-Tag: 1796437160-675557
X-HE-Meta: U2FsdGVkX199DvAqqbcnkRWhSKikCwmVvSgBAIEycoAn1ZQcw5lrVVEyTtEr90kitgNP9hgVIDo2x0QFd+y16OhnGLAc5U3ST3JnmNTes2ZPOlaYq1xfrc9tdVqjdHXV1NUKShSyBCNa6JqFwJ2cRxjMD7KfZT53senYTWTvrRBHc1u5/oQtwPNerNYamDdHNE1z5YgnAUbHj5CLETy9pfU7+sVQ1P/vGdGytv1ohDV8PNNHeX3drKcIlmwXfR477y1ev7bW6/iWmkzMpeFVl9z3i2SfsW5KAIJY7rbVN11M2SP8GS3c+/eZe39/LBl1eRDse41zQQpAFnfdYXtHx1vuvbMntWToJC1Hx1Nsli7TUFnTCaiIL8A/FTi+gYANXcgoZgl7vRQQmcI1LsPq2AWy2+M9GnxYiknmxPrZSJMu3vr50E+hwe+BUKcPWXOilSLsstWvzzKyqp6z9eZMUxmdtr4LYFK5K1ZAeS9fhseDH9Cn5pjwCxCIGcsmlHzVDnTAdgWtZnL72ZaeJAU46wRKz1Was4r/qED+xDH3zpQOrimmxHBeIv8BBwpvfVHVZGlu7KiQwbIk2Yc7pCBXOTx8aEyMJzUdfKns5/BWezW9PXhowDUVM1v9BzwWCzV8VH2sHwudK7ubAGKJPA6G2fUrqQjSKRJWn0uT8WHX+kfvUV8t7quDwopqCTyrz3e6DvgFh20mkbNLukx4iRRR9sK9cLQZ1EyMEWy0+nym7RlzqkrbeS2p+7IGwrgB9FAq7uMV5gcG0q7wz+/MdXZ4NmsmuTEJlpz6XZNFRPmoiS3DGHTosi+lfYg8RHXYebjQD3PLx1sOSyR85bs+rC0Cn5Ep1khBtle6j3e9wuVAHqvPGh2BbXweQIIVU2rbJeF5WBC5/6XfxnG/lB3qgDd+kIQ/YYSx8YFkZtVn471cGv3Tc3/jZVwNub8eVBcMKl9jy7scvpUWheF1fFD/ovE
 bfDJLDut
 ZKEH5rpz/enGGZuVkI6apHsL+OjCQjUXjbRqscddyQrEsFBLe6V/Oxc2AkMD3NzBInpqtWFV1d+lRpLdjdgzAJZVuIl8V8QcdcjPt0UfrG/g/JqaC7Giv2geDkkr4uyV7rzDi582wCqvN90auQNBVyQJDSO/2/OpA2EmKfOiIpqMjagZTSdKTpTDCBMCoFn5NPPXdMJsXlW70+OOcRD8PodFZkMG0vyeRDx8HVdq08mlL/s0kekbK1PimI1it7wOsOX1rAZKp7NWeEwcQJEQ/k/S587IBgW5hDfy8wYX/icKryI9vism47XCP1dCHLHsoELxv7+S8lEY1Q2Ydj1crmgBFwSmHo7WbV9BMrGgzvX6JebvTM8GC48HOq5HtCukNkz3gjqiBtLOH+ipSKUUbCkSnZMUM4EUcPXoyEFlNyl7dK2xz9/579hAArIttWeJNXN64/CaD3681fuczWxnIC5TSfn1wwKGGPTZlP8ODRA8VRB9zCz1DhOcTVxaIzXZtMSEkEs9QmKQPFKKTH7j69Ofd3mdk/NCG73cm4bxpdwp5kPc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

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
the entire 16 KiB block for a single 4 KiB fault. Allowing direct
reclaim (__GFP_RECLAIM) for order-2 swapin eliminated over 99.9% of
partial decompressions (from 235k down to 218 in our stress test),
speeding up swapin by 8.3% without observable stall regression.

In v5, we would like to further discuss the compatibility of multi-page
compression with zram recompression and backing-device writeback.
Currently, zram recompression and backing-device writeback assume that
every slot corresponds to an independent PAGE_SIZE object. In v5, we
temporarily enforce mutual exclusion via Kconfig. We would like to
discuss the preferred architectural direction for full compatibility.

Regarding architecture support, on MIPS with D-cache aliasing,
flush_dcache_page() only flushes a single page. However, MIPS does not
support THP_SWAP, so multi-page swap-in cannot occur there. Non-swap
multi-page block I/O is left out of scope for now.

Changes since v4:
* Rebased onto akpm/mm-new (7.4-rc4).
* Patch 1 (zsmalloc):
  - Clamped the last base size class to PAGE_SIZE and offset multi-page
    classes by 1 to prevent class index collisions on 16K/64K kernels.
  - Converted obj_write() cross-page copying to kmap_local_zpdesc().
  - Updated set_first_obj_offset() assertion to check ZS_MAX_ALLOC_SIZE.
  - Added 'depends on 64BIT' to avoid handle index overflow on 32-bit LPAE.
* Patch 2 (zram):
  - Adopted the aligned head slot lock model: all slot operations (read,
    write, discard, notify) serialize on the head slot lock of the
    multi-page slots group.
  - slot_free() frees the multi-page object through the head slot, and also
    frees any single-page objects left behind on tail slots by failed
    zram_slot_free_notify trylocks to prevent leaks.
  - Fixed partial write RMW concurrency: recheck the multi-page flags under
    the head slot lock; if the multi-page slot was concurrently freed,
    return -EAGAIN to let the caller retry through the single-page path.
  - Corrected zram_bio_discard() to compute slot-relative offsets and
    re-lock the single-page slot if the multi-page slot was concurrently freed.
    Note that this series only supports swap-generated discard, which is
    issued in full swap-cluster units under CLUSTER_FLAG_DISCARD. Direct
    block-layer discard is currently not supported.
  - Enforced Kconfig mutual exclusion with ZRAM_WRITEBACK and ZRAM_MULTI_COMP.
* Patch 4 (swap):
  - Added __GFP_NORETRY to order-2 swapin direct reclaim to prevent premature
    OOM invocations on allocation failure.

[1] v3: https://lore.kernel.org/all/20241121222521.83458-1-21cnbao@gmail.com/
[2] v4: https://lore.kernel.org/all/20261115024455.1465726-1-zhaonanzhe@xiaomi.com/

Barry Song (1):
  zram: backend_zstd: use multi-page size for zstd parameter setup

Nanzhe Zhao (1):
  mm: swap: allow direct reclaim for synchronous multi-page swapin

Tangquan Zheng (2):
  mm: zsmalloc: support objects compressed based on multiple pages
  zram: support compression at the granularity of multi-pages

 Documentation/ABI/testing/sysfs-block-zram  |  13 +
 Documentation/admin-guide/blockdev/zram.rst |   3 +
 Documentation/mm/zsmalloc.rst               |  51 +-
 drivers/block/zram/Kconfig                  |  10 +
 drivers/block/zram/backend_zstd.c           |   4 +-
 drivers/block/zram/zcomp.c                  |  36 +-
 drivers/block/zram/zcomp.h                  |  18 +-
 drivers/block/zram/zram_drv.c               | 705 +++++++++++++++++---
 drivers/block/zram/zram_drv.h               |  43 ++
 include/linux/zsmalloc.h                    |  10 +-
 mm/Kconfig                                  |  41 +-
 mm/swap_state.c                             |   7 +
 mm/zsmalloc.c                               | 259 ++++---
 13 files changed, 1009 insertions(+), 191 deletions(-)

-- 
2.43.0


