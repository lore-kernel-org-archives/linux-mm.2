Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 65D34606A691
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 02:46:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OOxfLwfI
Received: by kanga.kvack.org (Postfix)
	id 1B1C66B05B1; Mon, 21 Dec 2026 21:46:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 114006B05B2; Mon, 21 Dec 2026 21:46:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F1E306B05B3; Mon, 21 Dec 2026 21:46:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 78A6E6B05B1
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 21:46:36 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id E75B71C53DE
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:46:35 +0000 (UTC)
X-FDA: 85570080750.01.B66567B
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	by imf29.hostedemail.com (Postfix) with ESMTP id 9466F12000E
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 02:46:33 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=OOxfLwfI;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf29.hostedemail.com: domain of wangyang.guo@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=wangyang.guo@intel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797907594;
	b=SBuL2Qa563dTurjroW1QVi77wlxN37pOQjxfkbpATeZs1D6y7BLMDdcuawzGyRLqn1dd02
	7ezlx2ONk6+M3kPhBD6bpkMPa/R9Apg0Bmk8rij95YhQY2DbY5kSX0kk9SggJ0dTTHSEJB
	5OAZsuj7jBSiTH5HvxMysVdYr7AZcsc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797907594;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=0qsk/6V44MdxwUJzhCKv2s3bXSmRgbcY6B3mjXnVWjY=;
	b=VhK7SifQWrxQBEYWBaN8QGy/uwvnV7c+A5b3Pdn/bvhIECk0Nu+XzcE1C2f1eKzjJb6999
	VV/clT7F3avyO/ssU5EWyFoAlb7JBQTYg4tjffD/ddehrB4h0ogP7YRIoQ0u8rISV01bwJ
	m1gsaUhqs+7Vs4mczbsf3uIEFQQVees=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=intel.com header.s=Intel header.b=OOxfLwfI;
	dmarc=pass (policy=none) header.from=intel.com;
	spf=pass (imf29.hostedemail.com: domain of wangyang.guo@intel.com designates 192.198.163.14 as permitted sender) smtp.mailfrom=wangyang.guo@intel.com
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797907594; x=1829443594;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0qsk/6V44MdxwUJzhCKv2s3bXSmRgbcY6B3mjXnVWjY=;
  b=OOxfLwfIMKCJ/Un4X/8Thz153EgOCSIWaaFb/Un6ULgB93FKbqC4HvHF
   f33u0Lv5NqH2FbEv3CB7OeIIabLdkdXeCHtZvs57nmC/pIoNhqqcxt/Og
   odOvQEs2Y+Xr/WWWhktXSI4+ji9oibnUfm50wpOC+AemjCRkUkY3Aayt8
   nM4Bsckcmr1H600dE5O7NYfUld2BtGAe5Njk0L7xfoCPEHGB0Z3JKM5lL
   l2fdkBOhlYWbO11pxQmhfu1rc5Anff8CeMly6xuLikDxznE0jbL7or1om
   +i+1ByzrVtAnX9cO6yFcjBYaTg+lwGRolKJTJu5noUaygAoTouyHHUhVw
   A==;
X-CSE-ConnectionGUID: mVgRXFBWQ7Oo6A7DVIeSIw==
X-CSE-MsgGUID: DfNRYtTTT66xGdTQgkF5Xw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6981031"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6981031"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 18:46:33 -0800
X-CSE-ConnectionGUID: lS4DgzDUROKH5WrWDXCpGQ==
X-CSE-MsgGUID: vhlENOkAQmGBbXKc37iZCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18816334"
Received: from linux-pnp-server-11.sh.intel.com ([10.239.176.178])
  by orviesa003.jf.intel.com with ESMTP; 21 Dec 2026 18:46:29 -0800
From: Wangyang Guo <wangyang.guo@intel.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>
Cc: Michal Hocko <mhocko@suse.com>,
	Suren Baghdasaryan <surenb@google.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Tianyou Li <tianyou.li@intel.com>,
	Pan Deng <pan.deng@intel.com>,
	linux-mm@kvack.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wangyang Guo <wangyang.guo@intel.com>
Subject: [PATCH 1/2] mm/compaction: defer update_cached_migrate() in isolate_migratepages()
Date: Tue, 22 Dec 2026 10:39:31 +0800
Message-ID: <20261222023932.2685672-2-wangyang.guo@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261222023932.2685672-1-wangyang.guo@intel.com>
References: <20261222023932.2685672-1-wangyang.guo@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: eojnxbati9mugh7z33yopwego8mjn6oi
X-Rspamd-Queue-Id: 9466F12000E
X-HE-Tag: 1797907593-159898
X-HE-Meta: U2FsdGVkX19eLaV7fxE3Jhi/gDUm1PC35c0stf54/9cdDdyiSDHZLF/6b3dfnjnPKzxLWiFD61E1VRkNjSJy7Fn4DgMEM7znouF7FwleANcOTGsPdtrvHp4MftzlZeZRGDiVVORoV2EUOPs+rw0PkjdJ3SP9rA2mTBEDOvmtgtyPHNoLrcr5+TyEtZbLceniCUK3d8eqEagBgEPIi8HZ2PmPzpjB8F007fAHETu+1fFchDM0ieQWKh+TzcLgzP0nZ1QgtzKdAmxdhu5yjdsD/1Q0CDtUPWw9QYuwjskBx4HzyNt5DpCPfzHy8IUUWksR8/X8U/wp0LasdofrmytLqA8O1Bo4LBmV8R6zBooy4I0eL7oWAE1J+uUqHY2gJskNWBbOcBVRpLCBxDIvgSDpJRBa8t2TTVjiHHsiwdAvFLFY6NUHbcK45zIr04KruFol/haZzxIC1OCtGch38VL5ubah3YK9t1KgNhhLiUF0Q7XpvmlaNWEZ7q3XZuI2h+ocDYfVt5aQM0n6qfnNxitjtEGmOI2jUKjX0GsaC592QfKHwCIcXD9yHbhgddnBW3g0bKyvl/x08Vx+vnfTDhlU5fBhDHENdJzpBVLb1OCfb05JpF61/Mw1NNoIDjaQ1cjbXFcyPLXrM0tc7qc9jV80jrTLH+xwjaNCkoYsJvF2sNKMXSWbd9Z++CJ4ChHn0n+t9Vw/WId26Rra7cDYdPZioV6+ZS/gBbeJLTr4mCRZmuncz7ApAnLtTAeE3vsnHbILWRufM5CsmtwZuB2cKsHBVj4hPnOQTjgzwduTkmobfr12GNKxftb8Smf75tkf99moe9INfCE2FKub6HL6CqNaJ2bF6jGw7/1wereQyV9hRy6t5wmLUw1TAsohJXvL3Lnm1wc53pmyXbntzN5UwVrVsXfiDhwR87ghT/yGErqE2ZVwkwzac9fndmxkDhs6J2Fl1umDKyAtVS7yBufKdLz
 dhLeAz2H
 HqmXOk7JAYQrNJABvWEtG//NA7caqaRTPt6eMaOioxWJ/9/lLGsx2COfC0/MVhKYTcZk2joyquu0InSXASXTNMuUrrz/eGD1uCUnaBmjgAYRs/w/cF5yfkR23MIZAWZOjf2GPY1AR+X0xAad2IWlAJA7NTu1HsLbAeQVKSHc5JUppUP3FwrnoKHdFvoNGNa7Ztd0xkUu/khjR6VAdIzdERuWjAwUgGx68TnQogWUuVeK8JYyvDWsOpG0+WfDGRO4ycfJx2y+YJH+r3zRJPoAi5rizfbTJ/Vj7QQNmjvIRzNjt2H6OF1UJ0ePyoUdobw0/B4sF25YU0z6wl6L4BbKyuQbrPf9yBSajirJXdgUaTWf6anP/2CbUZmrGhmE9bKLsd3hucV3IT7j3SzNmG0nTX8rDBmsxz69C3hRq4Z90LlpFxBM2xKCU53DD++2z3x2dP2NX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

During concurrent direct compaction, isolate_migratepages() scans runs of
unsuitable pageblocks and calls update_cached_migrate() on every
iteration.  Repeatedly updating zone->compact_cached_migrate_pfn[] across
concurrent threads bounces its cacheline across CPUs.

Because block_end_pfn advances monotonically and update_cached_migrate()
only moves the cached pfn forward, defer the update in a local variable
and flush it before cond_resched(), before isolating a block, or when
exiting the loop.

Tested on a 2-socket Intel Xeon 6767P (128 CPUs/node, ~125 GiB/node),
mean of 3 cold boots.  Each boot fragments Node 1 with fio (32 threads,
numactl --cpunodebind=1 --membind=1, ~934k 128 KiB files) +
drop_caches=1, then runs 64-thread MMTests thpchallenge (numactl
--cpunodebind=1, defrag=always, 150 GiB THPs):

  fault-huge Amean:  -79.6%
  System CPU:        -82.4%
  Elapsed time:      -74.9%

In perf cycles profile, isolate_migratepages() takes 88.1% of total cycles
before this patch.  This change cuts its cycle count by 95.8%.

Signed-off-by: Wangyang Guo <wangyang.guo@intel.com>
---
 mm/compaction.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index f1b2060eb201..64edaf34ba4c 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -2093,6 +2093,7 @@ static isolate_migrate_t isolate_migratepages(struct compact_control *cc)
 	unsigned long block_start_pfn;
 	unsigned long block_end_pfn;
 	unsigned long low_pfn;
+	unsigned long cached_pfn = 0;
 	struct page *page;
 	const isolate_mode_t isolate_mode =
 		(sysctl_compact_unevictable_allowed ? ISOLATE_UNEVICTABLE : 0) |
@@ -2134,8 +2135,13 @@ static isolate_migrate_t isolate_migratepages(struct compact_control *cc)
 		 * many pageblocks unsuitable, so periodically check if we
 		 * need to schedule.
 		 */
-		if (!(low_pfn % (COMPACT_CLUSTER_MAX * pageblock_nr_pages)))
+		if (!(low_pfn % (COMPACT_CLUSTER_MAX * pageblock_nr_pages))) {
+			if (cached_pfn) {
+				update_cached_migrate(cc, cached_pfn);
+				cached_pfn = 0;
+			}
 			cond_resched();
+		}
 
 		page = pageblock_pfn_to_page(block_start_pfn,
 						block_end_pfn, cc->zone);
@@ -2169,10 +2175,15 @@ static isolate_migrate_t isolate_migratepages(struct compact_control *cc)
 		 * unsuitable and the compaction scanners fail to meet.
 		 */
 		if (!suitable_migration_source(cc, page)) {
-			update_cached_migrate(cc, block_end_pfn);
+			cached_pfn = block_end_pfn;
 			continue;
 		}
 
+		if (cached_pfn) {
+			update_cached_migrate(cc, cached_pfn);
+			cached_pfn = 0;
+		}
+
 		/* Perform the isolation */
 		if (isolate_migratepages_block(cc, low_pfn, block_end_pfn,
 						isolate_mode))
@@ -2186,6 +2197,9 @@ static isolate_migrate_t isolate_migratepages(struct compact_control *cc)
 		break;
 	}
 
+	if (cached_pfn)
+		update_cached_migrate(cc, cached_pfn);
+
 	return cc->nr_migratepages ? ISOLATE_SUCCESS : ISOLATE_NONE;
 }
 
-- 
2.52.0


