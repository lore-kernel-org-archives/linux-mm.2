Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52187606A332
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 07:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DsYtNeoO
Received: by kanga.kvack.org (Postfix)
	id 5DADD6B00EF; Mon,  7 Dec 2026 02:13:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 58BF66B05B0; Mon,  7 Dec 2026 02:13:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4A2CC6B05B1; Mon,  7 Dec 2026 02:13:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id E29136B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:13:47 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 72E601C3AF9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:13:47 +0000 (UTC)
X-FDA: 85516322094.21.32AE9A9
Received: from mta1.migadu.com (out-162.mta1.migadu.com [95.215.58.162])
	by imf22.hostedemail.com (Postfix) with ESMTP id 568C1C0003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:13:45 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DsYtNeoO;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.162 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796627625;
	b=DTIzt/xaKyeT4Uadrm8x2e1A3WJ2qPnnFohJKf2h4T2RaeP2qNThIQ0A5QMwzGi+OzM1F0
	yczx/R0y+wROYZLH7aMg3eCGDdL8FAsCOLfBxiNrH2YoTJoxzbxWCWBO/qdiIgq4IQ7zdQ
	+Vl3is5M4I12c220QGszbhhdIpFZL+U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796627625;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=zc4qZFUfKtVmOLM+mCn1M0esvXs7n7OV1zNiohbaKWE=;
	b=u9JiwSF0OBbeIjfhtS9oxarPNoOYPN9jVw4KpDbl/S761rkw8PDm/BnKk1d3rROTpyaINp
	+2VIJkDIIrQenJlnz+mPHAv7AMLhuDqVFbe5sL/7Sw5DF4XScmOT5u7A1MuThVjPfRBhqk
	eZ2DC6Bb7SVDu8ju3LaQb8lS1CBUTYs=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DsYtNeoO;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.162 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=azbUfNUaP16/Q30y4q5WLfh9bui8spff1/fRnVsLROY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796627623; v=1; x=1797232423;
 b=DsYtNeoOhKjm3yyaYg+gjwnJjjFBK8z50T+8eXTgMYydW/jDXOxqzcPnKfS7Qbv1WTemI7/6
 k6EShWL51pYkMhQk3woCv24VqWFEqRgMRptX/ABrVuYw9Ao7Xd5nTI55L3GbK1hElP6DAx5yZ/K
 yXJblZ2aVE6KAKapKXCGhUt0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 316164481207ab14;
	Mon, 07 Dec 2026 07:13:43 +0000
X-Mizu-Trace-ID: 316164481207ab14
X-Migadu-Flow: FLOW_OUT
From: Ridong Chen <ridong.chen@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	Johannes Weiner <hannes@cmpxchg.org>
Cc: David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Ridong Chen <ridong.chen@linux.dev>,
	Ridong Chen <chenridong@xiaomi.com>
Subject: [PATCH] mm/mglru: prefetch the previous folio in scan_folios()
Date: Mon,  7 Dec 2026 15:13:21 +0800
Message-Id: <20261207071321.3788560-1-ridong.chen@linux.dev>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 568C1C0003
X-Stat-Signature: 5qjfutgmm91fr6yrbkqntqsagtrptd3p
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796627625-441495
X-HE-Meta: U2FsdGVkX182eN9kmlUZiAyr4iI62M7DPKRbpKiz5ZDAzVC0H5Ah23tjNvVDL0hr4q60LQkHUSiyWzdsKNpUBbOP8cVLYXsUxgTr21EhSkdZNohl53YhMqe4OQMjWb0z7FEyeyQUhaGKcVlWHwAoTZlHIRdR2vPxGxu7e777y1YJGLtoQeiUuHjNLjXTgaFspLCvzLZIAzUaybI6ADPRdqW1XwBeBNhoj55euApgBu5+D42R0PAV6tfG1jtg8+UahGWbs//Isz3gkDR4owARA5Pq/TZNIAA0tFF+RlVaP8H5KKbKp1CUCl3cE845TSYu0jGrTENKgW2aSUOfW1n7hpRqMDvqlwASfVL6p1kHm6JYK4bfqlp+1I3joay7KiRq62xMVTKE2VGGcngupkcL2kQh5ZsOZ0nwJQ86wQVKBmbyNuEaIxgXZNAKhmyXWZj6WuaCTM6C9AKYJFd6F2lgwQh+HAYybIphGVIh4WWiK0j5BHyQP+52a0wyP1V5H2GwASL3VQ5QxqiQ4+NV6VNmxfUyngc8FqhM37tqc4rxTjK8CK+leE2Cg0y5GB15MSzyRTJKusjkUF8RpmXcXqgVjW/VJ4mqhegTOEtJBWC3JoYDXdy/QchiiqNme/usLH6CVrl/NV1vaoDWc4gNrhuZe2MMkqhWFpEKaTa9dsNdY96KLVpAtDozqAW7HV7WshYAECpWB4toeBhybu00k/p+MoA7mjINKuX8R7p3Zc1t0XND9sdfx2EGukVcpBR8urx12eh5rXVy7uqWDbE7Eeg2jNElN3XN34ouwvXzupOHaRcmPkexSQUmdlZAFmvpGEwqizJJ+m28UhhpQ0C/h1DgQAN2tkxnbENX/6ytV86pgTf4fX/Y5xpJiSsRKYrxP+sFnUAIilMP/w9C6PY+qL+nMb7jZmUuR+bvdP3H6CRIz/Sne+mFbBSyLGyWkk6Wgnb30bUjrItr34RetOcm/Md
 MQLRB7xW
 dZHfIrD3b6pPVqOW6z8wgcpr7v3ITKJlI7dzn+CpmIRtBAIQsyb8D31OsJN36OOFYLewwDWOxmdM674pJOFK9YWDa7zEkBFm7cRbNc3Hz/jdVPm7liyfGJZCux5WrK3l+ic+oUXUcWQ9rQX/igHELSud+NUuSIhpjRcOsht4Y8B3PPt25wuAt10B5coBE2xzSiA9BPyt/zcCN8dREqNQUdhmps0yTlLIsfk1RkZZrxNY/IshbOHVgQSlmuE0NeaCmf7eNALmZE25ZhPW5L9PexQLPL4ngSJTqVNxKIGjLo0y5EBe+N7Fe8vpYqcgcz11OFa7vvJ+h7XosUc90OeJWaC+2ZX2B/rrqMARdD/NeB5eSbRSUOG7qQoHdLu9bf4fPxkjro1Kz5QtLtqNvJyQ4ougZi+ZcOD/RT9Z9Co6v0cmY0GLHivN68nfILDQuuM2SKZ5n8JmC3vpEwCWkSakV5N7lfVQRLOnXrqxEstiV2E6bR7oZ7Q7qxEU7I6sOp7c7h5i9cwnyhLEW61VvTy/lxdNNmw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ridong Chen <chenridong@xiaomi.com>

isolate_lru_folios() and inc_min_seq() prefetch the next folio on the
list while walking it, but scan_folios() does not. scan_folios() runs
under the lruvec lock, so the cache miss on each folio's flags and lru
fields is paid while the lock is held.

Prefetch the next folio, like isolate_lru_folios() does. scan_folios()
takes folios from the tail, so the next one is the previous entry on
the list.

When many tasks reclaim from the same memcg, they serialize on the
lruvec lock, so shortening the critical section also shortens the wait
of the other reclaimers. That is why the gain grows with the number of
threads.

Test: random 4K pread() on files 3x the memcg limit, one thread per CPU,
all threads in one memcg, base and patched interleaved in one boot.

On an arm64 tablet with 8 CPUs, reads per second per thread (5 rounds):

  threads    base     prefetch
     1     180688      +1.5%
     2     189663      +2.0%
     4     181787      +3.2%
     6     168018      +3.8%
     8     146523      +6.1%

On x86 (i7-13700HX), 3 rounds:

1. Single thread, toplev:

                  base    prefetch
  Memory_Bound    37.0%   35.8%
    DRAM_Bound    14.1%   13.6%

The difference is within noise. perf stat shows the prefetch does cut
misses, per 1000 reads:

                      base      prefetch
  L2 miss loads        9621       9151    -4.9%
  L3 miss loads        3512       3201    -8.8%
  stalls_l2_miss    1005849     949796    -5.6%
  stalls_l3_miss     721517     671991    -6.9%
  cycles            5171345    5155932    -0.3%

The saved cycles are only about 1% of the total, so single-thread
throughput doesn't change.

2. Multiple threads, perf lock contention on the lruvec lock:

  threads   avg wait            max wait
     8      17.7 -> 15.7us      76 ->  68us
    16      52.0 -> 39.5us     200 -> 163us
    24     116.4 -> 87.9us     332 -> 252us

The number of contentions stays about the same, but each wait gets
shorter, so the gain comes from the lock being held for less time.

3. Throughput:

  threads     1      8      16      24
            +0.6%  +1.9%  +8.4%  +15.5%

Signed-off-by: Ridong Chen <chenridong@xiaomi.com>
---
This was patch 2/2 of the RFC series "mm/mglru: shorten the lru_lock
hold time in scan_folios()" [1]. As Barry suggested, it is now sent on
its own, with the topdown and lock contention data added.

[1] https://lore.kernel.org/linux-mm/ac71b91d-22ed-4209-abcf-1476dd0837d6@linux.dev/

 mm/vmscan.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/mm/vmscan.c b/mm/vmscan.c
index 3db55735b862..9ab20368df2d 100644
--- a/mm/vmscan.c
+++ b/mm/vmscan.c
@@ -5146,6 +5146,8 @@ static int scan_folios(unsigned long nr_to_scan, struct lruvec *lruvec,
 			struct folio *folio = lru_to_folio(head);
 			int delta = folio_nr_pages(folio);
 
+			prefetchw_prev_lru_folio(folio, head);
+
 			VM_WARN_ON_ONCE_FOLIO(folio_test_unevictable(folio), folio);
 			VM_WARN_ON_ONCE_FOLIO(folio_test_active(folio), folio);
 			VM_WARN_ON_ONCE_FOLIO(folio_is_file_lru(folio) != type, folio);

base-commit: 7591a647c7f31081a71c7092c2529b0dd36cd016
-- 
2.34.1


