Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8BBC606A32F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:59:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ab9Ga9LX
Received: by kanga.kvack.org (Postfix)
	id D38986B05B1; Mon,  7 Dec 2026 14:59:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CE97A6B05B4; Mon,  7 Dec 2026 14:59:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BD82C6B05B5; Mon,  7 Dec 2026 14:59:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 936E76B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:59:04 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 903271C4222
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:59:02 +0000 (UTC)
X-FDA: 85518250524.25.748415A
Received: from mta0.migadu.com (out-108.mta0.migadu.com [91.218.175.108])
	by imf23.hostedemail.com (Postfix) with ESMTP id 8870F140006
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:59:00 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ab9Ga9LX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.108 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796673541;
	b=SeOLHz7NWFj4qxKdzdaU1c30XSENG+KZqGFPT8U3qizx+Y799z6hfzhEQhbCZz5kqE/434
	7Cm0tSebbSBsWswhVHxORfJ4+vKnlF5iuljLv+poVRv/AFll/vW0f2FQOOT/ls0+RGusay
	bKqAxiTmfRrNjXfAEfLkBJYp4GP4D3c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796673541;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=LvolpUc+68opddgobXf2RaUx3qlpN+TZFmkq9AP+QLE=;
	b=tZwvb7mOOqxYIc7LbUWgyiMpbH/Q9hqDJwOSIBdwhFrQfJCnI1m2HFxy3qdExSlh13jdvb
	36NTzmk4z25eIxnQQ9xEMGmpA0R9bRNUyMJlcRiUP7Xk40tuk/7FaAZi/5ZAptRjB9+EzH
	wabxgGVVeJpxlpeFrPDqrYif04EebW4=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=ab9Ga9LX;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf23.hostedemail.com: domain of usama.arif@linux.dev designates 91.218.175.108 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=NnENGE0KvxIE7+n4YywQmNiZsPNrH4aJ5cP85lfHKKw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796673538; v=1; x=1797278338;
 b=ab9Ga9LXx8kAU9J+5B1UtymWklseBgJiK5VnxmbFJsPDO1EClC0qgc8psTSPlyLTnBj852h/
 lXCiwU8Bl0380xBe82vFx9m9NN4uqZOB0qqGV00YSgvOixCgbmK3tPmengHBovsXiLtPbQewO2z
 s3ePFXeVY3B62JZkgcmHySHI=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id 4e9c6e8421f82ab4;
	Mon, 07 Dec 2026 19:58:58 +0000
X-Mizu-Trace-ID: 4e9c6e8421f82ab4
X-Migadu-Flow: FLOW_OUT
From: Usama Arif <usama.arif@linux.dev>
To: Andrew Morton <akpm@linux-foundation.org>,
	willy@infradead.org,
	jack@suse.cz,
	david@kernel.org,
	axboe@kernel.dk,
	Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org,
	jlayton@kernel.org,
	brauner@kernel.org,
	tz2294@columbia.edu,
	ritesh.list@gmail.com,
	chentaotao@didiglobal.com,
	ziy@nvidia.com,
	bigeasy@linutronix.de,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	apopple@nvidia.com,
	byungchul@sk.com,
	gourry@gourry.net,
	joshua.hahnjy@gmail.com,
	matthew.brost@intel.com,
	ying.huang@linux.alibaba.com,
	clrkwllms@kernel.org,
	rostedt@goodmis.org,
	linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org,
	linux-rt-devel@lists.linux.dev,
	kas@kernel.org,
	riel@surriel.com,
	shakeel.butt@linux.dev,
	kernel-team@meta.com
Cc: Usama Arif <usama.arif@linux.dev>
Subject: [PATCH v2 0/3] mm: drop folios under writeback on POSIX_FADV_DONTNEED
Date: Mon,  7 Dec 2026 11:58:04 -0800
Message-ID: <20261207195856.2262491-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8870F140006
X-Stat-Signature: gz6ch4o66yrfzxsqr693mqth458c6f5b
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796673540-214101
X-HE-Meta: U2FsdGVkX1+wDgmil8eDSbLqGYgBGA2K5d06S18HEXRSRR7itN5piueOTiBQqlNRpWa0a/MG4fKeKzoL4zVHtKW6gmO4LqTIoewuDmITcEXtciyWMvpWx5HogCOF2pIpFxoqTMUE2K5sVjcFZi1BnsO8n7Eg7PlhtieG+FcMq0W9g/g88HhoWloIqrJTI/dICoH5QbbIbym2P9Sa13vcpUZLb8cNuvZ+QFphnKAdZMXn37Tyw8fs8MuZExEoMFX3wh+/VQgulyk0DhfnAweKd461xjVqy/uvVnGDh8el4z6yQEHiUsTu93ycO86qXIvoSWnWzKW6YQQMdFYFlfMKDPHEx0dMnhv0eb81Fcc0+Ubtz9mv8tWwuh9aYMsaDnCLrcie8UAe8OpqWpL2pW2wOtLQYn005B0THnjxw6z3/p4dfcOMENbqqslw7vJL0CjicW5ASEAlhvizEboMvaOVqLBNEmAKzM6AWxQ+Z02sBfifX6BAc7dXQJabG8ULFJLGeCT1AZbfZtKi/iSgTJzVyRNMR615EMTfyZ+MLtvz0wMVyUxyxwpZc0mFoDL6HlKoGqY4NJ6fIkJu0dzfizY6saXRmB1hpsAS5EHUJTXFSo/yu7IR8Xhi7gttl0aBSbz4uBsFJR5WSQNBkPG3ANEl5ipHHSPOdGlquPZBdpbxfAYKinM1mJfMZBvGW89JeVLV2zDiTzGJgHUIEhztCNY+f0rJU43Xf1MGAkCLC/yBdtpH0EJJV24jUp26v4nVGsfR//bJ0bQsqDqPbs9AX0ywLoZF0VMkf78d5Xv9X30l4NwV4YtYYyMAbp2jdNtqjhpNHRVmXTL8DyLB8pqyau9sn/oxaNIFTBpcgPG1G/U9OFHlJq609Qvjf300XyVKzEe8pmc+79fMUGxxPv3O9q5SlrwbWLnbswXx1uiuAMjbSKILNBKcqzcKr6YIGi72IZ9J1LOz9HDcJuLI4/LH2Zm
 f2iiLnRP
 c1x3ihKoLrh5aJFmQngaddp1tJZ3hxtLpSIJgxW/wD4d+72zwKsdOYsGrC1IyaYJZzSNnsZjchXy4C3DIQSo4wsS6ub61bHErZIubfZyQUs8Dh6SSqXikWbINaL3Bludknk+vI+M5l73TBP8xjZ5v/Lovd0AX6eEKGlk0/XnRXWQDt24dvfrNT2PaZF5V/RjTAKDR1Qj9q34lwRIqtKzbl9oQwJ0YdKPVNNtcWx8rVc/EfvWF8v+5dIiLTOpEmzLn/14rI2bmebyUvxo3xq8AqS1PFNekPaSgMDCxEEEvLhJw/qVfom+sU2HP0JHTEcV4eNXuUGDGyovwk8M1HtmVwqPgPSnMeok0suJpzYH8krwmTn6o8dxfO1pr1anGwfqAdzFQFiQUFMcrTQKPPkD6uOizAj+Ww6q5RCwNHajZUHbEogyGct/RE0C1Ey4B0+PwJ1r8VDz0cn4X6pjZbCjlAi7Zrh0lNybRaclDaVP1kdYQCxE7v/dEA0YHiODt7Iqr2mOabfToojvGQv8UyJ86VDg+41GLcOgfSyp4TgmzKFgwlNdtS/OX4ri+NSYWA8R7y9r8ukcIGYH/qbQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

POSIX_FADV_DONTNEED starts writeback on the dirty folios in the range
without waiting for it, then invalidates what it can and skips folios
under writeback. With small folios most bios complete while DONTNEED is
still invalidating. With large folios on XFS a single bio can carry
hundreds of megabytes, none of which leaves writeback until all of it
completes, so DONTNEED right after writing a new 256 MiB file leaves all
of it cached.

This is affecting production workloads after a kernel upgrade that
started using large folios on XFS: an application that writes files
through a shared mapping, unmaps them and calls DONTNEED without syncing
now fills its memory limit with page cache that DONTNEED used to drop.

Patch 3 sets PG_dropbehind on the unmapped folios still under writeback
after the flush, so that writeback completion drops them as it does for
RWF_DONTCACHE writes. It marks only clean folios, under the i_pages
lock, so fadvise never touches WB_DONTCACHE_DIRTY. Only regular files on
filesystems that support RWF_DONTCACHE are marked, and not the folio
extending past EOF, which an appender calling DONTNEED after each write
would have to read back.

Patches 1-2 fix dropbehind bugs that patch 3 makes easier to hit, and
are for stable:

1. Lookups and filemap_end_dropbehind() clear PG_dropbehind on folios
   that are dirty or being dirtied, racing with dirtiers that set
   PG_dirty before accounting the folio, so WB_DONTCACHE_DIRTY drifts.
   They now clear it only on clean folios, under the i_pages lock.
2. folio_end_dropbehind() can invalidate with interrupts disabled in a
   forced-threaded handler, as RWF_DONTCACHE overwrites did with
   threadirqs on XFS in v6.15, and on ext4 from v6.17 until
   commit 7d7c9c83c822 ("ext4: complete dropbehind writeback in task
   context"). Folios marked by patch 3 would hit it again.

The migration fix from v1 is in mm/core.git migrate-7.5.misc as
commit 4ef0e9565d41 ("mm/migrate: preserve PG_dropbehind across folio
migration"). Patch 3 should go in after it: without it, migrating a
dirty dropbehind folio leaks WB_DONTCACHE_DIRTY, and patch 3 makes that
more likely.

Alternatives considered:
- fdatasync() before DONTNEED works, but blocks the caller and needs
  every application changed.
- Restoring the PG_reclaim that DONTNEED set on these folios until
  commit 5c211ba29deb ("mm: add and use find_lock_entries") only moves
  them to the tail of the inactive list, still cached and charged.
- Marking the dirty folios too, before the flush, as v1 did, lets
  overwrites complete in task context and be dropped, but a dirty folio
  can't be marked without racing with its accounting.

Limitations:
- Folios whose writeback completes in interrupt context, such as
  overwrites of allocated blocks, stay cached until they are next read
  or reclaimed.

Changes since v1: https://lore.kernel.org/all/20261202142513.2951661-1-usama.arif@linux.dev/
- Dropped v1 1/4, the migration fix, which David applied.
- Patch 1 (was 2/4): clear PG_dropbehind only on clean folios, under the
  i_pages lock, in filemap_end_dropbehind() too, as Jan Kara's race on
  v1 4/4 applies here as well, and move the lookup's part into a helper
  (Christoph Hellwig). Lookups no longer touch the counter, which also
  removes the 32-bit negation Sashiko reported, and a dirty dropbehind
  folio now stays marked when looked up. Dropped Jan's and Jeff's
  Reviewed-by as the patch has changed enough and I think should be
  reviewed again.
- Patch 2 (was 3/4): Fixes: fb7d3bc41493 instead of ae21c0c0ac56, as
  XFS overwrites hit this before ext4 supported RWF_DONTCACHE (Sashiko).
  Reworded the commit message, added Reviewed-by tags.
- Patch 3 (was 4/4): don't mark dirty folios before the flush, and mark
  the writeback ones only if clean, under the i_pages lock (Jan Kara).
  Reworded the XFS sentence (Christoph Hellwig). Dropped Jeff's
  Reviewed-by, as the patch changed significantly.
- Rebased on current mm-new.
 
Usama Arif (3):
  mm/filemap: clear PG_dropbehind only on clean folios
  mm/filemap: don't drop dropbehind folios with interrupts disabled
  mm/fadvise: drop folios under writeback on POSIX_FADV_DONTNEED

 mm/fadvise.c  | 42 ++++++++++++++++++++++++++++++
 mm/filemap.c  | 72 ++++++++++++++++++++++++++++++++++++++-------------
 mm/internal.h |  2 ++
 3 files changed, 98 insertions(+), 18 deletions(-)

-- 
2.53.1-Meta


