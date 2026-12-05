Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A68C8606A68E
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 02:33:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=NRwY5ibG
Received: by kanga.kvack.org (Postfix)
	id 97DFC6B05B8; Fri,  4 Dec 2026 21:33:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9558C6B05B9; Fri,  4 Dec 2026 21:33:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 86C706B05BC; Fri,  4 Dec 2026 21:33:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id BCDDF6B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 21:33:13 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 31AD3A05B0
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:33:13 +0000 (UTC)
X-FDA: 85508357466.06.787234B
Received: from m16.mail.126.com (m16.mail.126.com [117.135.210.9])
	by imf03.hostedemail.com (Postfix) with ESMTP id B33722000B
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:33:05 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b=NRwY5ibG;
	spf=pass (imf03.hostedemail.com: domain of nzzhao@126.com designates 117.135.210.9 as permitted sender) smtp.mailfrom=nzzhao@126.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine)
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796437986;
	b=4mLPvbMrRE2wT5TuMxHsKoBbpIxo+05sb7TiwTsWF5HsNGWTmUhwCgrTVBFZvFiicxSpxM
	1F3FNYC6r6nPs6RAYdIBtmcqgh9f3/9EgwIP/1kXro7e4BSY3cdXZ3oqU2Cj/NGQcZYq8v
	fvQhESGSGRJ1UPQsmLuWVooNjy1uhD8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796437986;
	h=from:from:sender:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=Gqo+aYTsbYEYrCD68gLqkxR/IDC1wBjPSXDZZyNVM+M=;
	b=LNyO5Sz2jazIy37cc9neyQ1GlWSis85M4Si2o4j/oxZkvo+B55eVCu5v3DHjf43F+yivW3
	X4or/ivIaJTROBiHA4MgAo3VE9GHzNcDimWUBzvyIjN9yZGLeib0JRM3e/ACTtqvZuBqXY
	Q0qBsnVpTDKhDxJA/VV3Gsvo9vTfLQ0=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=126.com header.s=s110527 header.b=NRwY5ibG;
	spf=pass (imf03.hostedemail.com: domain of nzzhao@126.com designates 117.135.210.9 as permitted sender) smtp.mailfrom=nzzhao@126.com;
	dmarc=fail reason="SPF not aligned (relaxed)" header.from=xiaomi.com (policy=quarantine)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=Gq
	o+aYTsbYEYrCD68gLqkxR/IDC1wBjPSXDZZyNVM+M=; b=NRwY5ibGYRkK7hvXc5
	mh7YdZPNaVoUCkzTl11E8ioYtNVhTspLOyGxC0cijo61GZs+mBzjPsqA+F1T3jjA
	jPSzCnWcX5M8SH+h2HXIlRHwYIFm6qI3iZKrbKaMiJfaCn/MCCh2fjN4q2mY30fz
	qzfg4r+SWpBEbJATtx9iY3ZxI=
Received: from nzzhao-ThinkCentre-M760t.mioffice.cn (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3v6xHdxNrePtREQ--.51032S2;
	Sat, 05 Dec 2026 10:30:32 +0800 (CST)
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
Subject: [RESEND RFC PATCH v5 0/4] zram/zsmalloc: multi-page compression for large folios
Date: Sat,  5 Dec 2026 10:30:20 +0800
Message-ID: <20261205023024.3718932-1-zhaonanzhe@xiaomi.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3v6xHdxNrePtREQ--.51032S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxtF1DCr15KrWDAFWkKFy3urg_yoWxJF1rpF
	W5K34fCr1kWFyxJr4kZws2kF1rKayrWFW5Ga45K348Ca4rGF97ZFyDKF15Ja4UCrnxWFWD
	ZFs0qr1Dur1jvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jI7KxUUUUU=
X-CM-SenderInfo: xq22xtbr6rjloofrz/xtbBsAiPX2sTd0jM7wAA3M
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: B33722000B
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Pre-Result: action=add header;
	module=dmarc;
	Action set by DMARC
X-Stat-Signature: sdjs1sid8f4wosjest7wnf1unmnwr9qs
X-Rspam: Yes
X-HE-Tag: 1796437985-133945
X-HE-Meta: U2FsdGVkX190bOrMhvkEX/Rlh8gitNIRDyTmStv6nNkJYRNux4FFAxviul/YyF02eXZuMGeTd2bWxy50RrEZEO3jOUGC57+n+HaDKVCnIKrwAdGmDgEn/jigOuPfJZrkG56WHMP2OJktfBp6nKCFuIRJ7PifRT+RBSLCpO4Dw1Ufc7CAw6nXzkK/XYObipj591RO5wXnEVbu8uI6yWSKc8llHB4lnrjW/EUlEgnawBC6Duhb4gdzYUbk7342R9MypcE5jKj0TRafl3/kAcH16kXL1PBCw2pZ0KBlRpoWMMLDD6YBRqm9s0VqzA0is/6ErwCkr7fP4BSIaQRNe6q2Wy8isfjXLNulNYwdVWIrf6ieXRn1+nJ6dEW4tBwseA07+n1hWBXTK1wci3Je4peXIUPQz/94n9/udFjtjKI4voQR92VYSs6+58Ge6claMc069L37ouG4fwDsxp2gODwmkucTfEZNcZMfp0EzLmIqF5U8tLzEDfLuSRXPOx0H5b36AM1ZjJBjGAfieyKYQ4EOBm20rIPtculTCdeX32bNWaz+IbJf7bHkWf7iwkss0adagLK1E0mepXzwDFKWnZSMh8y7YD+OwD+YOBOl1g45QhfvFlif1OfdyvqljErHTFQ8XMWhMiYBApuSmz+B4BAIYDm5CLbUqCvZdEkw6xeshCduDD7Fml7JscQEH5OYDVcsej9cf/tVv9BRnIrQIfEh7cypEDW/Uo49SyVnAbqyEWhCWlsLa7Ik9lYn+wR1BEpiUqHRFBxzxdtGz271E2zX83QYpYlAGUbP7D+l+C8HQ/uqxZ3K2rb8QGGuIAMT+ELMNhmPjpwj1iP2e6gQ0qCxhEeS+pGE2sEKbGNa7uol0no4AV51gUme8oxS8u2txB3jtaoW/wqNGKSixfhL9d0lz84zGscjFCxZWZomCiQywCfxUEUzj3WhsTJM+2wfIoU5atA53na2YRWbdCSbrAZ
 9gmJnJ97
 lSxZY540TkyokgtHQd6TUk6AWh5SRWx/EUKUjtHRfi6ugOv5Geakmd6yOwnszj5EFWEMPiTsxJT0O5x2eYgJ7iEeDTuXXrobxEv21gY6qNzSKl8GuvbH5ekr9XLzXDNFVxkejYju6tHdfjWI66t+zNS8oRJcw/5+/3oBa2TsuW0SKpe5UyNo5NBbstrvVyk2OzzS6TlRgIBUpxPmoKY/gwXPDlBE2tF97iD4N7gnpkpuUEY0HV42+02nBZKJnG0G2s9XmzlDZZx+wGrF+hLLRHXf1iFd6T9PTjYqZmnGns4tlNC06EC7tIoRLLHDINVT/hkFTzOjbqDjVDOauvn+B2kRagR3Ky02vRGwyEl6gEonv8Gg5U82LHzQA+1T+9iSMN75VdqeCk2INysYIOVnwCzIq5UX0pBoxNUgWlqf1bwNsakq2HqSG/ub9RU2Qhcz9eDZ3wdlaBwSiGd0dGnyQCK6HQeuB83yFKWzT58eOzBK+CMoPJ/PS1+dCpxtWAgctUGeIRvjOl3yzUC7ypzHFUdXVjwrbqeFamNRJz72zeaUbELE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

[Resend note: Resending to fix the missing "RFC PATCH v5" prefix tags on
 patches 1-4 in the previous posting. No code changes.]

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


