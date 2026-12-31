Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 84135606A31F
	for <linux-mm@archiver.kernel.org>; Thu, 31 Dec 2026 16:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hitmux.com header.i=@hitmux.com header.a=rsa-sha256 header.s=default header.b=NgmhfsV8
Received: by kanga.kvack.org (Postfix)
	id E72256B05B0; Thu, 31 Dec 2026 11:05:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E225E6B05B1; Thu, 31 Dec 2026 11:05:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D60766B05B4; Thu, 31 Dec 2026 11:05:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6FBCF6B05B0
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 11:05:43 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id C464940D55
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 16:05:42 +0000 (UTC)
X-FDA: 85604753724.30.C8BB6BC
Received: from out28-79.mail.aliyun.com (out28-79.mail.aliyun.com [115.124.28.79])
	by imf06.hostedemail.com (Postfix) with ESMTP id 60CAE180005
	for <linux-mm@kvack.org>; Thu, 31 Dec 2026 16:05:40 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b=NgmhfsV8;
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.79 as permitted sender) smtp.mailfrom=ck@hitmux.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798733141;
	b=opR3BdpukXTPUKR8Wq+Mj7dCETCs0DhxOWaqe0ry6Ywb1Xdnol9KVmdigdj3JM12PalnVi
	Am99mhBLkoyLekip1Gqtbsi1GIaxQVy3wfZIL00pxpKvw5P3KVSniYcTgDL+QaLn5EMIW4
	U4D1lGt5ms2jqlT6bmf18org5rcKj38=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798733141;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=fBzUoPhNwJtiqwrspZBhqflLUbmscthOV1b3BLsedq4=;
	b=dTfJ+jctC7HgakulvBteMaO59KkqC7Jc/tSKJkUUcMav73bqyrVoqWSBT5KUfAHyU8jJEi
	JssUFfXm1p4o/QwNk8aKYEKFCZo4WK2eDDfQTIUCaSuI2ARpdYlClqM/2SqVkuV84W8QA3
	HkoDYmVwg1QfvcUVpyTgjaerdfjt59o=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=hitmux.com header.s=default header.b=NgmhfsV8;
	dmarc=none;
	spf=pass (imf06.hostedemail.com: domain of ck@hitmux.com designates 115.124.28.79 as permitted sender) smtp.mailfrom=ck@hitmux.com
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=hitmux.com; s=default;
	t=1798733137; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=fBzUoPhNwJtiqwrspZBhqflLUbmscthOV1b3BLsedq4=;
	b=NgmhfsV8nqxXAbCw7d2Ma+1x6cRiv0yql3AhPFvI6cKTa7yavgL3T1cID2THWbsHSzqKPfbAl9uveI1iMwGe4FKaI1InkFiB7bPGv5wJv537O0rYdMdrCWqg1V9wXY8JjQpzbCJqcLvRpHj6JcE6iZcZi2YBYZTNDlJtN8v3ulnxHibcIxPpemiuMCfPngciZaGan08RNmurII2kQ24TX/URAWlp+x2D19J8cMPm8bxF1MdHq/LVY9Mvu5xoBG6c8M6RxZTmUYW5PIFZb+UKuup85f/jINb5QCYY5oxvDSC5eb0FpvTmJf7VGDJN9UG82UWVA+0vHIqwMKp7VL/mwA==
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.0743664|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.510381-0.00773459-0.481885;FP=13686894662839462115|3|1|12|0|-1|-1|-1;HT=maildocker-contentspam033037034017;MF=ck@hitmux.com;NM=1;PH=DS;RN=7;RT=7;SR=0;TI=SMTPD_---.kabSu2j_1798733132;
Received: from hitmux.org(mailfrom:ck@hitmux.com fp:SMTPD_---.kabSu2j_1798733132 cluster:ay29)
          by smtp.aliyun-inc.com;
          Fri, 01 Jan 2027 00:05:35 +0800
From: Cao Kai <ck@hitmux.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Michal Hocko <mhocko@suse.com>,
	Zi Yan <ziy@nvidia.com>,
	Hui Zhu <zhuhui@kylinos.cn>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Cao Kai <ck@hitmux.com>
Subject: [PATCH v2 2/2] mm/compaction: check MIGRATE_MOVABLE freelist before taking zone->lock
Date: Fri,  1 Jan 2027 00:05:30 +0800
Message-ID: <20261231160531.639079-1-ck@hitmux.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261231131803.567383-1-ck@hitmux.com>
References: <20261231131803.567383-1-ck@hitmux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: giizufsoajpz4r9jnbz99jor88yb8tch
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 60CAE180005
X-HE-Tag: 1798733140-715413
X-HE-Meta: U2FsdGVkX18ecglP03DGXFgxiPpQwh/a/irWJywboc4nPZ7Li8/ZppkB4fsQhxX+i5YOMXlElnVjGihrlomwV9zVZU3Vhj9SkGJedYHkE7PtVXW4DJ4nVBOa54lYylBuN+ltxtXITgybgbz+do4Fqz54YvZwNnWSKInrCVokPhZhOtCvMPEG9YVmfzF6hJ+wOzOD1LuROmhLC8tTFCNYKhJiCmBPdTE3U+A+ivhUzJ9zZDFzvQf12p4BRtSho0bFbDWgDYtHMArM2+LoP1Ez0wZfUxjJHHTEI55InMOvFnC0e6t4x0z2xj6rXJq0sLryqNJqNDGRr7Up0oQivV9Q7nKdSo4Mh1T6nIJW70xZfSuDj8/vVYD0RqIUMXRsXFnmrvHBRDAMDjn7FdEUJ6GnlURvOwbWQYN+i1tVWQxfXikymysQGxczOg5zCmwUcGELub2b85dMhX1Om0TY+KQuLJi8pnse0cDRbIOT8c38M4B5Akw8mzCfZ0R7FBmVhlMV6CPBXT8FYPwoz+1RT+98GJ9z2MLtbujswSWQUg2ldh31WSpI2Wul6EkOuazcJpxtMTMrp3829LAb13xdkPi3k/EFu87YakGxre/A2+02mPstu4/S8a6nJlnRIO90JhxyCZHgx7mwkUA1wH5p0oTmzyj8YB1wABo/F5wDFqY2OCKC7JOBbLI/yMziIJ/StSsKNkUY0+/jBzoxr5Plkl4NhzJMpkXojogueC25Nm2wGQflFsuxic8tDsGi/l3/TbU77tRWelIDqvFRL0S4BQBOXji2WGg/23DnPbxpDG7xw9QqzDKX0HzqNXb69NHQBP/6dvc1MBbYMLvPViB6CcYs/hI4DPliFhnTlNUCxAqoslz9xLcqndJ5rX4Fij8SIazI5lLX4agtJz0gfLumSdUjxcye8NfBmaVhOvwMqwNOY8+9p2Jsb2GzR9rUkR75Zby5K82jfFc6CCZICntXzlG
 bHB5z0lf
 biGlY0Ijy0VkwGipCGnpFlLS+3qfFaWZwjAbSXdAxsEVoNWaK+OGu0zAL3stgOn4zo6FvVFpycPBaebnGW8kJLpe6LguaK4VplHYMcTnC4SvzdULhfV3ol4ppQN3+ZTNBZSjzO9c/sK86LWsqiEcA+B8w5Impa/DugwPGdNwGr1cRajg6OmZrp4qxBjjz8/3QigtlKin9W4QJTyArmZYUdeDddRdfWvJb0+7UcFslLnCo9vb2P8rLmPVVeC8+RIQj+OPHqUnGiwv1VCGtkYyCdafB5ww7hAwW8p7xyfEgiDO7oMkLsYqmxXkwrCVGYHtHdwz5wxfThx0eOYpjOj6ysKH9TuYQfU/T1FqJuih4D1FcmLXLDMfzppoTJ/3XmtqlpJuR6nzwnBKZGGsjIhya6utq6NLRV/kQzV9oR+jlcKhJQxiTZntPo/FuTN+fCuVnASRbFDzPb2XoFzWN+vIf216HECb0hvCDzHtYH4IJo19NHWf3E2G6LEhi0T0tuxJ3t76wLUAvCV+tkGsm5FboPJpylA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

fast_isolate_freepages() and fast_find_migrateblock() currently check
!data_race(area->nr_free) before acquiring zone->lock, even though both
functions only scan area->free_list[MIGRATE_MOVABLE]. When free pages at
a given order exist only in other migrate types (such as
MIGRATE_UNMOVABLE or MIGRATE_RECLAIMABLE), area->nr_free is non-zero and
compaction repeatedly acquires and releases zone->lock only to find the
MIGRATE_MOVABLE freelist empty.

Pre-check data_race(free_area_empty(area, MIGRATE_MOVABLE)) instead so
empty MIGRATE_MOVABLE freelists are skipped without taking zone->lock
and without touching area->nr_free, which is updated for all
migratetypes and typically sits in a separate cacheline on 64-bit
systems (verified with pahole on x86_64 with MIGRATE_TYPES == 5:
free_list[MIGRATE_MOVABLE] sits at offset 16 within struct free_area,
while nr_free sits at offset 80, 64 bytes apart and thus in separate
64-byte cachelines).

Keep the data_race() annotation added by commit da6d4940b75e
("mm/compaction: annotate data race for zone->free_area[order].nr_free"):
although free_area_empty() uses READ_ONCE(head->next) via list_empty(),
locked freelist reorderers (list_cut_before(), __list_cut_position(),
and list_rotate_to_front()) update freelist->next with plain stores, so
data_race() remains necessary for KCSAN. Any transient false-empty or
false-non-empty reading remains benign: both helpers are opportunistic
fast paths where skipping an order simply tries other orders or falls
back to linear scanning, while a false non-empty read merely acquires
zone->lock and observes an empty list.

To measure how often zone->lock acquisitions are avoided, both helpers
were instrumented on linux-next (next-20261221) in a 16-vCPU 3 GiB KVM
VM (single ZONE_DMA32) under order-9 THP direct compaction. Each run
pre-allocates 48,000 tmpfs files and 1,024 pipes, drains high-order
MIGRATE_MOVABLE blocks by touching 2,500 MiB of MADV_NOHUGEPAGE
anonymous memory and punching alternating 4 KiB MADV_DONTNEED holes,
then unlinks half the tmpfs files and closes the pipes so non-movable
and reclaimable freelists remain populated while higher-order
MIGRATE_MOVABLE freelists are mostly empty. Across 5 runs per workload,
each ratio below reports (lockless pre-checks where area->nr_free != 0
and MIGRATE_MOVABLE is empty) / (all pre-checks where area->nr_free != 0),
i.e., the percentage of baseline zone->lock acquisitions skipped:

  12 THP threads (64 MiB each) + 4 concurrent slab/pipe churn threads:
    fast_find_migrateblock(): 1,297 /  4,678 (27.7% skipped)
    fast_isolate_freepages(): 2,611 / 53,953 ( 4.8% skipped)
  16 THP threads (48 MiB each, no background churn):
    fast_find_migrateblock(): 2,552 /  6,846 (37.3% skipped)
    fast_isolate_freepages(): 6,122 / 48,022 (12.7% skipped)

Signed-off-by: Cao Kai <ck@hitmux.com>
---
Changes since v1:
- Rewrite the benchmark/instrumentation description to remove shorthand
  labels ("720 MB frag", "5x 1T") and explicitly explain the workload
  setup and lock-avoidance percentage definition per Dev Jain's review.
- Update instrumentation counts to the 16-vCPU 3 GiB KVM setup.

 mm/compaction.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/mm/compaction.c b/mm/compaction.c
index 6cfc3e063..87966cc7d 100644
--- a/mm/compaction.c
+++ b/mm/compaction.c
@@ -1605,11 +1605,11 @@ static void fast_isolate_freepages(struct compact_control *cc)
 		unsigned long high_pfn = 0;
 
 		/*
-		 * Opportunistic lockless check.  A false non-zero is fine, we
-		 * inspect the freelist under the lock.  A false zero is fine,
+		 * Opportunistic lockless check.  A false non-empty is fine, we
+		 * inspect the freelist under the lock.  A false empty is fine,
 		 * we just miss this order.
 		 */
-		if (!data_race(area->nr_free))
+		if (data_race(free_area_empty(area, MIGRATE_MOVABLE)))
 			continue;
 
 		spin_lock_irqsave(&cc->zone->lock, flags);
@@ -2040,11 +2040,11 @@ static unsigned long fast_find_migrateblock(struct compact_control *cc)
 		struct page *freepage;
 
 		/*
-		 * Opportunistic lockless check.  A false non-zero is fine, we
-		 * inspect the freelist under the lock.  A false zero is fine,
+		 * Opportunistic lockless check.  A false non-empty is fine, we
+		 * inspect the freelist under the lock.  A false empty is fine,
 		 * we just miss this order.
 		 */
-		if (!data_race(area->nr_free))
+		if (data_race(free_area_empty(area, MIGRATE_MOVABLE)))
 			continue;
 
 		spin_lock_irqsave(&cc->zone->lock, flags);
-- 
2.47.3


