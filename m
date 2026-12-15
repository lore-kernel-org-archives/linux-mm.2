Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 21222606A33B
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 14:24:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NknQIFlN
Received: by kanga.kvack.org (Postfix)
	id 2853A6B05C5; Tue, 15 Dec 2026 09:24:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 25D236B05C6; Tue, 15 Dec 2026 09:24:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1749D6B05C7; Tue, 15 Dec 2026 09:24:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 9AE4B6B05C5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 09:24:21 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 26ACF40704
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:24:21 +0000 (UTC)
X-FDA: 85546437522.02.159684D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 52BD91C0017
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 14:24:19 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NknQIFlN;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797344659;
	b=Cn69S+EekfrZmblPUN+SX70WiAAs7HoN3izmsJnPcN9B7xyh0cksP7EiUhV8B/Pm6xopqb
	GNDhnZ8pV+vv/PkKUDx7eKtoHFM3NJI0eTlodJgBIl1ex58UQoLMfAs4/7WUK+55MuIMC4
	zJwZzq5cLrHcQ77S22pQNafDjNSzw6g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797344659;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q3/5GSAEh19Cmb0aBXE6r60oVwGjR6PO0xNjcwKtGOM=;
	b=u+BLvaNtC9wBVVLVeNg9/teLNileW1KuZaplxK45vH4uiJqoLwqL4P2APDRUGlqWsO+vb/
	WzBcQQfOR7+nxdRbvPtT0OpDSD/HDd/6S1rH/XQWKZfLqMTBuPCaa0Zbn7ejz6/v14ksOg
	rX60WGh2AO9QcVpjKnqBbui9hJMzhLk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NknQIFlN;
	spf=pass (imf21.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A767F40088;
	Tue, 15 Dec 2026 14:24:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E86AF1F01564;
	Tue, 15 Dec 2026 14:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797344658;
	bh=q3/5GSAEh19Cmb0aBXE6r60oVwGjR6PO0xNjcwKtGOM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NknQIFlN2JbCnveEoNUWnWO3my0CJIggFlxagY/5h5QKYd+u7YJcv91vLcE4cYr/3
	 BQUk/EqWTsyCLTSdtOArovObW/npwQvqDtKfNvkL4YAwaWAunmu+JCshrLQj6nihd9
	 /3DuP2lbZyRHoRCWBoqbBhAwXNoml8dhnbkEtt5O/6yfAPo42Vd7krcTyURUcCzeek
	 Gb/3KBT0690ZZQGxdgu4QLbNySy6akJUAKFEnNRf7o9eM0EdW0NzPksX+MfCAOJOmh
	 pv2wm00O66vaFGQBHTfjNYsrpHA3kjgYpJLlyVA1A/0ArwiM6ktX+a7SiDaLJHpVSI
	 Rq+DSmmW1PhGA==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Date: Tue, 15 Dec 2026 14:22:49 +0000
Subject: [PATCH 3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on partial
 hugetlb page
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-sashiko-bug-fixups-v1-3-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
In-Reply-To: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-fsdevel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, 
 Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1948; i=ljs@kernel.org;
 h=from:subject:message-id; bh=Rb1NYV0aLsu7e2pMYazsegfniQLUhYDgq297Sp2GQq4=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVfUunr1/V+8n7+vuwiZ3XAnWdbxjL2/iKvss9Ne9Di
 QK/ttqZjlIWBjEuBlkxRZbnX8T3B4mEzeu84O8GM4eVCWQIAxenAEwkzJORYbve/wmdWz3zov1W
 WzP5XJXu38fzNvXKjykdmi8sXhS0lTP89+76eeHNO56Ir5MNJbUNjpo9uFlkKz4t8bHFLdZHVSH
 szAA=
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 52BD91C0017
X-Rspam-User:
X-Stat-Signature: atuc5krku1c8bttep8ctx5r6dqeharr1
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797344659-122822
X-HE-Meta: U2FsdGVkX1/MlixjohWTIOOjB+ovP5UDd64YMqB7QqO4cmx5a+ce9bhcZJACG4ojhBp8MLzyBz65MCYB5J/pJ4x6Ys8mg3whAmkvDhs1tAmRGry699NwCuVTbPeGAHUrinj4ZB+kVLIbYOHqVoQtR26Jp9FhfdW3SHIAeP148NrKOR0RL5aoMKA1O6Cq58DzztNAX3Wj/tzSXHPlywT6tAQ0QGyqlANTEa6BIDS/xj90eVnmNxYdMmLHH0wHkgWm04JEWD2s2BK+PU1zOFgRFqzIcmua9Yehgm1BaToNFCj9dZeU2Cu1UgQxj17wP5Djielu9oiGjd+nKyTPi/MVKV/IbW9CWhJJ2w+MEdH0epSFCSWFQ/e8I/waNJ5fZTxJGGugm45Q8iClDP2Wu752Rn8wTJiZ3auy7oLh8FVdxT3GyO1p4E9Is/Iy4OPMctrIqlu7875QH47ooFn2Kjn9G6fBepKFxWJtBcpJ7DDl5v60ytFscmKEv110djb5r/6KMVTliJ53O4c1907d+mm1tUFxgoH6OXQOzxx/FTBmZXBae+VueKUEJRLyJ88xekKTpWhE2KCRx7rKi2mzQ/X1OeRxwQGNdwNoYtbBKVnPSK+igSzbVVt3QCHsqubG/FLL3InL92+ycp3GPtoQFkEFpYEMTT2ZG7j7L/GgHBInufMAaMyORh0HJUs9ts4b5eG+pqDssNfSIeQd2+oupJx15OO7MmaflFLyMSxn/DTsT+Sy+v8xHi8giA+NxlkU2wS3Ppx4LRsXN+qANgCgQdkVQG1oSzQ31AUmGcmPmnsppnK5UVPubYNNJLzjbbIcdcj6dsZEosw280fIygKgKkqvvAA0HcSQ3gpUGlxaHhZYHtlKXpK9EavCSgAF9guIz86oPu25+tCalnbJqqXWHdgUkI1iO7Y5xHJX7m4jemM2M3WDdLTYPU1YNQkDKZHkFftkOF63okElh3Cj51u285Z
 roEwFCsF
 C95w9WgfhyGrM4naq14W91Q0xtXoSM8zkguRGl0rHlbbcrx8pcxs6MZ2W4Lc2n/FO0BgDEXLsn5iwPLmXgz9pHFlR3kSiu5Xh4pojSX37Sg10I23Z5AZrbY4g4ipGFS014YIn1L+jijcoE+vpxto8EELYUWRKpcTcTZMKUiooTFhVYujL+02vj1v5SiB3OOV/iuKt1Nj0mYxJOtMo0+AyRWDC3hImDD65eTdALRmec/Ok1JFnx0xiAruPnszj2taK0+oRI5GLWa42858o52pSJJ5RjuTi2Yu5FmhP8BseML2SR8KN4PvNuSFuRvIGR2E/F9tK5lOH2BGcn5iCck9UFneC5MdAsPthM12IwXZfZXXyRC+yh2e3L/EmrTXFYJL2X7ux+36ltE1hMa1XGeQva1OlVB/Uf0t/m+gFTQyVAxMzI/pp2s0UoTR9WPOoSeMVBv237bL+jWgWOFyxe8KAubLy+TWf/sB6ov13R6TDBm7MFN8234buXb+uf4l9kkBpAaeyRVUmSATtb1ODrhSVZLYkD4TlDb0MUl9A5sTUBSh6dHPSUlII/UwDmEGgLQAfOaQZZZTbmBje7WE00hScfB2WGg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When using the PAGEMAP_SCAN ioctl specifying PM_SCAN_WP_MATCHING, hugetlb
pages cause a bit of a headache in do_pagemap_scan().

This ultimately calls (via the pagewalk API) pagemap_scan_hugetlb_entry(),
and if a written hugetlb page does not fit within the remaining
max_pages budget (i.e. a partial hugetlb page), it skips the range by
resetting walk_end to the start of the page.

However, when it does this, it still returns 0, so the walk continues.

Subsequent smaller entries may still fit, meaning that pages beyond
walk_end are reported and write-protected, and walk_end may then be
overwritten such that the hugetlb page is skipped altogether.

Fix this by returning -ENOSPC to stop the walk.

Since the range was reset, do_pagemap_scan() would then retry from the
same hugetlb page indefinitely, so also terminate the loop there if the
walk made no progress.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
 fs/proc/task_mmu.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/fs/proc/task_mmu.c b/fs/proc/task_mmu.c
index e3d894ed2b91..4fb8f26985d2 100644
--- a/fs/proc/task_mmu.c
+++ b/fs/proc/task_mmu.c
@@ -2896,7 +2896,7 @@ static int pagemap_scan_hugetlb_entry(pte_t *ptep, unsigned long hmask,
 		/* Partial HugeTLB page WP isn't possible. */
 		pagemap_scan_backout_range(p, start, end);
 		p->arg.walk_end = start;
-		ret = 0;
+		ret = -ENOSPC;
 		goto out_unlock;
 	}
 
@@ -3178,7 +3178,8 @@ static long do_pagemap_scan(struct mm_struct *mm, unsigned long uarg)
 		if (ret != -ENOSPC)
 			break;
 
-		if (p.arg.vec_len == 0 || p.found_pages == p.arg.max_pages)
+		if (p.arg.vec_len == 0 || p.found_pages == p.arg.max_pages ||
+		    p.arg.walk_end == walk_start)
 			break;
 	}
 

-- 
2.56.1


