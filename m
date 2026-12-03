Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4543B606A32F
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 22:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=otlAGwvK
Received: by kanga.kvack.org (Postfix)
	id 74F4B6B05CA; Thu,  3 Dec 2026 17:01:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 701066B05CB; Thu,  3 Dec 2026 17:01:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5EE576B05CC; Thu,  3 Dec 2026 17:01:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2FA6D6B05CA
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 17:01:21 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D6571A0191
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:01:19 +0000 (UTC)
X-FDA: 85504043478.12.B596452
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id 0D3E01A0020
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 22:01:17 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=otlAGwvK;
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796335278;
	b=G2B9nbnQhO8rDHOhsXzOw3XL9Zw7mYduZDHrYLISzhBEvTBH/H8TNZiCXSOYijNM366Npf
	NjYwty4KsdGfnHt8xno7X9etonXxRAhMXzmNx3WRQtwHAb1sXrNJSY3WZKZlBq5fpsM0Tb
	Pm+0ApycNjCKmH9RSPbIfi6uBCxyefE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796335278;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=t9BW+hn1ShEStTt64l0G8QqmA+zLqFqWGNXarifyuis=;
	b=42zEmfN+zAQu+TWfnu+iHLomPn/P5z2lpeqlXi+B1f6DUPpLvgl7YrWcSQYU36vC5NOU7Q
	qPZyw2W4OK42BhmIYR/jRXpn2C3osRWyhWMLrkgTCsP41CBth7CP/gjO490hNIlNA9dpFq
	zMrdSITTeIILLjKKk5F2NPiwLXLwIPo=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=otlAGwvK;
	dmarc=none;
	spf=pass (imf19.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id ED4A745585;
	Thu,  3 Dec 2026 22:01:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3881F00A05;
	Thu,  3 Dec 2026 22:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796335276;
	bh=t9BW+hn1ShEStTt64l0G8QqmA+zLqFqWGNXarifyuis=;
	h=Date:From:To:Cc:Subject;
	b=otlAGwvKc4bhq6S761k5ItdWPeen4nFDoz8pcyaUKzANiZjqfECemzUjUnrxHgMwS
	 382iWDMKM5C+Xi2mAjxEnoNHOGBCN9pkJAcEST6cycj9PCXCp+QeTdl9aT4M9pWzNU
	 G4GCYrL5jTAkz7dxNm8PZiW6uEtFoMw5HMSfga/Q=
Date: Thu, 3 Dec 2026 14:01:16 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-mm@kvack.org, mm-commits@vger.kernel.org,
 linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>
Subject: [GIT PULL] MM  hotfixes for 7.4-rc6
Message-Id: <20261203140116.163f7c5d1373ef130e16eeed@linux-foundation.org>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 0D3E01A0020
X-Stat-Signature: dgkjhsnnade167o1ydr6j6qq8j46cw3w
X-Rspam-User:
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	INCLUDES_PULL_REQUEST,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796335277-676709
X-HE-Meta: U2FsdGVkX1/vlh4Ynzt/FVqqzLRJ53if+EaBQu0jHTGLKcY7htxC5EiG2j2tRknEK0J4Z4FaVxyJFF3Sp0W5HzCl7T5sixuWyeHD3/79jxSpYm2nj4feG9sBBwRexIVEewmv8MolTO9ZyCtFiwRq7hyI0tMNT6LBhJ0VtPIerjI04Ur7hadXBd+aHa0j7dWYm30NIqvPhbvidLfT7VnSwEEDjSfqintq1LhfFepFhZMcPkAfyX3KpeGZWapmrNqwDV1z8G9DNEQLpryBz49LlOsleOzTnpesu1QK0GINkM4kyu4cH28h9/TZvBkWCtMTnybOFnJ876EpblCpSCKMOHdBYEV1CRek/SqNkO1KrlYTE5tUNfAiyX6LSFt9MNjEBhHF9Epba4tlkScYUp/ziteHCdazHxyrkND7Y2mwzJDC5oftu3lsJqNpo4cFXegGRLxASxI/cOCEcgi4ZPsHd9MV5+yMY4Tl8Rs+e/FQnldwfAHipy6cFjkL9ME5PbNKUwjhaHHqQ5TUf59YK9TynZxCfWqYvQ/Ye01PRSS565V57hKfNKk7Ttjpkqrd84trwwpkEeyC36FkS4+4FvyoWxTKMNod9RrNweVFiooBs0qjP49hJGZwc40jHa0FM3PgaIFcKQw35OvQRuHe5iAUHEE5dxQZWia1zA+X2mjLoKJAyMIY7TzMCsbNb2CnfAIL1EJD3BNzpiJQP1D8X0meHZDF1R0FCxLd92weNs8pdNW+TWOTCyVKbeL0RGQBtda+O52mynfR3rbvLN/S0FBMH03eL807B8kc3BrQoQe5eNaAotWWL+IK524uygN9nujwmkd8uzidPG8FH1G/N6/l/vlqoBo8aVyBg5N1B6hedSo0dEWTjFxtwkBq/kz146xosKyByTFvUYDcU1pAEToNjPY+DYBQseMmhIB0yX+QsQtAy1kwILzkHHsR3NEplWXFR9bxojhWVHmAl1iYVMd
 h31tLK+j
 Yz3BsMccfb7rqa5cZ9UcBm/OomjzMI/hfNLuFYm7WkFYznfaUvfN7ImXE/XSI7zOQhEHh8ha1+j+BatXCGU8aFv7gJ0BQI1awpZP779yt547fmdDMlvrhWi6C7OuoHvZ0Muv5TaEHUbkYUyeH66UmEgT2ZY9E+Gz/WEEfppFCOTr2ZseA1uqjP0soWKDsiLviE/yo3X4HMDjM17K2XG41iRHrhxjLJ/315YhAOBQfKPCC9v6ReFzS+KeKcrmBjXfvVjVDBn/0MhVbjFOu+gY/2xkatOtaKZdKQMAj2pHzMANmirkFt6Fs2HzGWrH7SPYn+sMAeor1FHWanL611/KdUCkvqVWPOyt9P1WvRk/A/Jq0wMfePH/XL0wxSdbtjL2ZLivZRwX5dEpk4KgxWPB7yINlZr+TClkJQ9asBY5KUDo7yHm5pq7X3IEsUvRVsvZ5YvcZOyjiIde6kRs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Linus, please merge this batch of hotfixes, thanks.


The following changes since commit 6cce17ffe54a9fdcadbadfd59c00de7ac2cba25d:

  Merge tag 'staging-7.4-rc5' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/staging (2026-11-27 11:36:48 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-hotfixes-stable-2026-12-03-13-49

for you to fetch changes up to 858187069c7923cadd022db0fdbc563a57720287:

  mm/hugetlb: charge the copy made at fork to the parent (2026-12-01 19:47:12 -0800)

----------------------------------------------------------------
mm.git review status for linus..mm-hotfixes-stable

Everything:

Total patches:       15
Fixes: tags:         14
cc:stable patches:   13
Reviews/patch:       1.87
Reviewed rate:       80%

Excluding DAMON:

Total patches:       9
Fixes: tags:         8
cc:stable patches:   7
Reviews/patch:       2.78
Reviewed rate:       100%

Summary of patch series in this merge:

- "mm/damon: three fixes for idle_time overflow and damos_walk()
  hang" (SJ Park):

  Fix a DAMOS walk which can wait forever when watermarks disable all
  schemes. Preserve watermark activation state across scheme commits
  and fix 32-bit idle-time statistics after about 36 minutes.

Summary of the 12 singletons in this merge:

Swapoff now drops a large swap-in folio which was never mapped, instead
of leaving it for a later fault to trip a kernel BUG. cachestat() returns
zeros for DAX files rather than mistaking DAX entries for workingset
shadows and crashing. HMM returns the right subpage of a device-private
PMD; the old offset could give a GPU the wrong application data, and
Nouveau could select a page before the folio.

Dropping an mm from the VMA read path is deferred so a BPF VMA iterator
cannot deadlock while a page-table lock is held. Hugetlb folios copied
at fork are charged to the parent's memcg, which is the one the child
belongs to at that point. A swap header with multiple bad pages no
longer trips UBSAN bounds checking during swapon. Failed cgroup creation
no longer permanently consumes one of memcg's private IDs.

Make kdamond freezable so DAMOS cannot reclaim or migrate memory while
a hibernation image is copied. Fix incomplete DAMOS walk results after
a cancelled walk, and avoid counting regions rejected by core filters
as failed quota attempts. Move lengthy vmap drain work to dedicated
unbound workqueues. An overflowing page-aligned msync() length now
returns -ENOMEM instead of reporting success.

----------------------------------------------------------------
Aveline Noir (1):
      mm/hmm: account for subpage offsets in device-private PMDs

David Carlier (1):
      mm/damon/stat: avoid 32-bit overflow in idle time milliseconds

David Hildenbrand (Arm) (1):
      mm/hugetlb: charge the copy made at fork to the parent

Henry Martin (1):
      mm: report all-zero cachestat for DAX mappings

Kalesh Singh (1):
      mm: swap: make swap_header badpages a flexible array

Lorenzo Stoakes (ARM) (2):
      mm/msync: return -ENOMEM if page-aligned length overflows
      mm/vma: drop mm asynchronously in vma_start_read()

Mani Tofigh (1):
      mm/swapfile: drop a large unmapped swap-in folio in unuse_pte()

SJ Park (3):
      mm/damon/core: make kdamond freezable
      mm/damon/core: cleanup damos->walk_completed in damos_walk_cancel()
      mm/damon/core: do not update stat for core filter rejecting region

Shakeel Butt (1):
      memcg: free the private ID of a memcg that never comes online

Uladzislau Rezki (Sony) (1):
      mm/vmalloc: use dedicated unbound workqueues for vmap drain

Yifan Feng (2):
      mm/damon/core: fix damos_walk() hang with zero watermarks interval
      mm/damon/core: do not overwrite wmarks.activated in damos_commit()

 include/linux/cgroup.h |  5 ++++
 include/linux/swap.h   |  2 +-
 kernel/fork.c          | 16 ----------
 mm/damon/core.c        | 26 ++++++++++++++---
 mm/damon/stat.c        |  4 +--
 mm/filemap.c           |  8 +++--
 mm/hmm.c               |  3 +-
 mm/hugetlb.c           | 26 ++++++++++++++---
 mm/internal.h          |  3 ++
 mm/memcontrol.c        |  7 +++++
 mm/memory.c            | 13 +++------
 mm/mmap_lock.c         | 25 ++++++++++++----
 mm/msync.c             | 10 +++----
 mm/swap.h              | 10 +++++++
 mm/swapfile.c          |  9 ++++++
 mm/vmalloc.c           | 79 +++++++++++++++++++++++++++++++++-----------------
 16 files changed, 169 insertions(+), 77 deletions(-)


