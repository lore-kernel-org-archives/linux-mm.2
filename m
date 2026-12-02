Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C18F6606A325
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:25:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=n3NDUazU
Received: by kanga.kvack.org (Postfix)
	id 8A0896B0607; Wed,  2 Dec 2026 09:25:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84FF96B060B; Wed,  2 Dec 2026 09:25:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 73FB26B060C; Wed,  2 Dec 2026 09:25:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 49F2C6B0607
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:25:27 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id CF18580319
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:25:26 +0000 (UTC)
X-FDA: 85499265852.08.B62E6C7
Received: from mta1.migadu.com (out-211.mta1.migadu.com [95.215.58.211])
	by imf26.hostedemail.com (Postfix) with ESMTP id 31A7B140013
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:25:21 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=n3NDUazU;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.211 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796221525;
	b=bENxOccJIeKqRUpDs21Oy5AwmsRnpVZQxKp736TC/NKSv/429zRDNbBTV0XrC+fizG6C5A
	TexUdr+U048ynF9iWh1YacIrlDNBvpwnMebW+CkNL5+uqsaRfCT6GbaIjwgvfo9fcbDNT9
	KEb0l+LFK1IfjbKoK2e10ekFgMvhj6c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796221525;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=YH1GTgYrowMgZTpSHZZYiSUqVfU/O8T6a/X5jB8OFos=;
	b=yvL33l3x4lB08ssVgFoo+b/WnYhOc/nJrOsDpesZaCBkRli/izOxnmNpTf0ntEgtaYKKcf
	0cwhxnFGvZMWH0+6a0JxQdGeK6yjBnpypJ3oCUESh7HbYYIwzhKof14EtP6AVUaimAiXRy
	oniaCgFHlX4MpKnvmkypCYWMv37UeMA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=n3NDUazU;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf26.hostedemail.com: domain of usama.arif@linux.dev designates 95.215.58.211 as permitted sender) smtp.mailfrom=usama.arif@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=762WJ5Js1QXCBon0iuRt6A27ZJKdp8J/riKNL+eUx+8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796221520; v=1; x=1796826320;
 b=n3NDUazUAm8vs78yhVNKcnQg9+YPzAgUbQci0yvR0pgzz7qwcOEWAYO4fTy93MS5UnI8NzRV
 +TIenUbf17I1pCLHHiEJUQ7KYq0k2F6jd7FnWWptUKCE+aiSflMPBMXU4lsjeUZFc7tXmJXeb0o
 FLf0gjzhwgewmvYrpsNG/k+k=
X-Envelope-To: linux-mm@kvack.org
Received: by mta12.migadu.com with ESMTPS id f0d41061f7862f98;
	Wed, 02 Dec 2026 14:25:15 +0000
X-Mizu-Trace-ID: f0d41061f7862f98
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
Subject: [PATCH 0/4] mm: drop folios under writeback on POSIX_FADV_DONTNEED
Date: Wed,  2 Dec 2026 06:24:35 -0800
Message-ID: <20261202142513.2951661-1-usama.arif@linux.dev>
X-Mailer: git-send-email 2.53.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 4fam6p1qwbixzbpj3wdq85pxafxc3o1u
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 31A7B140013
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796221521-516317
X-HE-Meta: U2FsdGVkX1/Ln18VxRC9SwMok3ad1LRv3KKKSQf0vMetRulP0VAMfW5Hg1zce/vvM9jyTISgk1UQTQH8ExuFenSw9fehZHT0oogIo/9XHz6EZJsttjPjXKvDKW9O70xVtXdcXW+XmEz2m0g2qgnSW8LIdoyfZnwYiGQlIVz4XghRuba/qiTK4R2f7tf3XkzAFuvi1NX69ZzI6cJPQrzE1JdmXMAJCMG2+4UqLXnB/cw6uY8e9D+uc83mPSgF8/i1fhvO0wtIvv4DQycNiPuzWjDKTT3zxZ2UlHkY7TZkDVbAmQuBFMpdUV8cUtF16760bVxhgCUhWfiTi4ij51IV3sYMLhL9TuEVBT660YEDHDwbeKk4xL4lUOaR+6FOEq+LTGrCycW96Dh60bA8J1m2kp7wYFWpE0vhIOweRTMmwoZwv2bkmGkeUhSIdCoRUGhus1orKx2NW2jxdxlO4fr8vLYzWMxPSm88O9C/EHuvdyrYRs7nAkeDyGDVDYEkfOm4IIGdxtPZR7aDpU8CgB1A6RC5woHnrSkwKDBebjqGRy4h6BDbND1hn8Xj8Nj/DRJHYc67PluwaPFuLmetyxfnkzvO20lSdqGqvYHSCFITeqYWPOCo+7DlDd0nKxHZvwvrv0/oncDQEbcRNyXKBfEDIxxZGdzX1Ev9VrV0BF1mCOEMJ59CH0qYKW99oZUPT/KRfMA7CaXtdAyxg5RFSIrY/FmzTZed03dtEH//u29ErwXwbUUuAF2cpR1OZhXFqMPf0twsaZgi2FszCSz64leSxPqQ77rNKh2v4qJb4Mr0bl2RvcrnTfxMhzLwBSPtqKIwM+iDWRW0q5V8bKzwPNTgOt0j8otPJt1IxK9aIOFNe7mtNKgNwcClUEPNdprl1bGy5xgp8TOTH1gKl/aT1Jo3JT7UTA/tzGzCI20S0mCMjAqKm/uhVHoK8t/7epaQXP+241st/03Hqf0mvb7iIy2
 PxSN4AJC
 9zKiGWoIu3m5F0Sy87+VP+f+7Qjz952sRRlul6wPdxSBvKfhx43ONveY0cEyQo2U0RnWQl+vtQvGu7tV7MQXNALra8f47lwA4Rz1tgDQ+ztPVOgBSz65fm0WwcWwOMvRG9o0Kd4bmp+5M6E5a6xPnukidC3O5q9ZLetL0aas8LWpmFUtWJWJydoMq8VrpbALoO/VlLU9Y8f4fK9kYv4XhlBJ3y8AEnzF7pR88jwBu3XMttsIRro38buuBnVUAYXniQD7rOIIgJiim82HqOziJ92+bxXhdsvLovajUu/36oTuoQcQ9Ox6hpiTDRHTeK0yDibXjhf5HmctoGzBb3X/WwRh/SSPvWPHrKtuUQdq8E3E/DdrWBXOz6G+j73z+vCAezcGk+yjwzmIHfl5zSwUyBIdw+Vt0rXnl1mA2gHdE+Qrkj+ua7BJxtLl0nGn0fN6upMwlk8BfueSa4k6qHDKYtCpitp4akijIWySw4U9AQb5XYFxHbInxMXDb+TjN6gHOBeNFqpbVVBRmLnOcJrLiEyFLL2Za48xvItc+8pvQio2QvyMgvrT3+T7ssg==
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

Patch 4 marks the unmapped dirty folios in the range dropbehind before
starting writeback, and the unmapped folios still under writeback after
it, so that writeback completion drops them as it does for RWF_DONTCACHE
writes. Only regular files on filesystems that support RWF_DONTCACHE are
marked, and not the folio extending past EOF, which an appender calling
DONTNEED after each write would have to read back.

Patches 1-3 fix dropbehind bugs that patch 4 makes easier to hit:

1. Migration does not copy PG_dropbehind, so WB_DONTCACHE_DIRTY leaks.
2. Lookups clear PG_dropbehind without the folio lock, racing with
   dirtying and cleaning, so WB_DONTCACHE_DIRTY drifts.
3. folio_end_dropbehind() can invalidate with interrupts disabled in a
   forced-threaded handler, as ext4 RWF_DONTCACHE overwrites did with
   threadirqs from v6.17 until commit 7d7c9c83c822.

Patches 1-3 are stable candidates.

With the series, new files and overwrites on XFS and ext4 were dropped within
a second of DONTNEED apart from the folio at EOF; without the series
most of them stayed cached.

Alternatives considered:
- fdatasync() before DONTNEED works, but blocks the caller and needs
  every application changed.
- Restoring the PG_reclaim that DONTNEED set on these folios until
  commit 5c211ba29deb ("mm: add and use find_lock_entries") only moves
  them to the tail of the inactive list, still cached and charged.
- Calling bio_complete_in_task() for every bio with a dropbehind folio
  would also catch folios marked after submission, but needs a pass
  over every write bio's folios before completing it.

Limitations:
- Folios already under writeback that complete in interrupt context
  stay cached.

base-commit: 872ceec1e3caf227655a58f7407a9c8493dcf56f
 
Usama Arif (4):
  mm/migrate: preserve PG_dropbehind across folio migration
  mm/filemap: clear PG_dropbehind on lookup under the folio lock
  mm/filemap: don't drop dropbehind folios with interrupts disabled
  mm/fadvise: drop folios under writeback on POSIX_FADV_DONTNEED

 mm/fadvise.c        | 60 +++++++++++++++++++++++++++++++++++++++++----
 mm/filemap.c        | 30 +++++++++++++++++------
 mm/internal.h       |  1 +
 mm/migrate.c        |  3 +++
 mm/page-writeback.c | 23 +++++++++++++++++
 5 files changed, 104 insertions(+), 13 deletions(-)

-- 
2.53.1-Meta


