Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91EA860A260B
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 16:42:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=fIpciO7Z
Received: by kanga.kvack.org (Postfix)
	id 9E0F06B05B1; Mon, 14 Dec 2026 11:42:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9B73C6B05B2; Mon, 14 Dec 2026 11:42:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8F43B6B05B3; Mon, 14 Dec 2026 11:42:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6D5C26B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 11:42:15 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 11B541A0449
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:15 +0000 (UTC)
X-FDA: 85543156230.15.1C3AD4E
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf28.hostedemail.com (Postfix) with ESMTP id 113A7C0018
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 16:42:12 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=fIpciO7Z;
	spf=pass (imf28.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797266533;
	b=mYcxpgDRgGFhONoWV04zHwlFzH5q3QEW4w90TdvtNHC8NMFNdUM1z/5q6SPR17tC6ytbny
	zPFd0tveUnATCcHYyREkIeqxYXrJbdGbJkD73Pzml4OcqX7JQ8yarib10C2irU7h4Qk+Ua
	dJojZCzkHw3aj84O9IXZza0btacnGvA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797266533;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=5Pg71PXyOuBv6TDJlTwIe1GhI+NYLJtCPC4EY902Je0=;
	b=wvFWCU4peSsGVCoViu2ZDcY1aOvizCfbhKunPTS9ZxcFF4cato71xbOKcIPq8T3trZd7xq
	LJOh6G5x5ItjhN6C4/UfvGzvWXm5qVIbEVmV7Ff3YzIAb0iXsBvtunjyZoI410m/RZExb9
	vqVuhM87vW4tCAcgcY4fLx9kSeIydw8=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=fIpciO7Z;
	spf=pass (imf28.hostedemail.com: domain of ryan.roberts@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=ryan.roberts@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 23AA51476;
	Mon, 14 Dec 2026 08:42:09 -0800 (PST)
Received: from e144440.cambridge.arm.com (e144440.arm.com [10.2.199.104])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 649B83F628;
	Mon, 14 Dec 2026 08:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797266531; bh=kSqs0Mf2uJQzHnSx6nrecdxev56AJOS7rzfTzT/fyM0=;
	h=From:To:Cc:Subject:Date:From;
	b=fIpciO7Z5Fqyf1RIsOsihJnPgQsDhQvrvBCWMg5tzKr3nqZ908YtZlhwhcdazEYwR
	 OYJNUc9Yq6rtxuYk51FB4fsWeQko9mJPLXCkEA1ouyoUVoQa1lmeSpiwAOZEF8eT4s
	 wYw4SJ3K3u1d4Y0Z7hDZ7FgTPtG4miKtnJPpx3K4=
From: Ryan Roberts <ryan.roberts@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	Linu Cherian <linu.cherian@arm.com>
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org
Subject: [PATCH v1 00/14] arm64 BBM Violation Fixes
Date: Mon, 14 Dec 2026 16:41:40 +0000
Message-ID: <20261214164156.176202-1-ryan.roberts@arm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: 1crjj7z9msdxgdk7euxkzd9qfiaoaxge
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 113A7C0018
X-Rspamd-Server: rspam01
X-HE-Tag: 1797266532-362054
X-HE-Meta: U2FsdGVkX19JTGlo3rLysQD9sntrj8MzF6XylwYqgZt/I1Sa3kiLoiDBLPNVFp4HS3iRjsYnGwRp9H7lBIc3Idn+YyRdWbS61Q0sgoEk/CkakK54C39ZsGIWEZtgO2MhqhD1Ufqt3QldZKs+j8rf2RyvJH9pCjNrGV3nv/Up87cFmrx0tNdysFMIyKcRg5l82oGCjvnjuWVFFosKZIEm2dMrAczpM6B3b8Ck0/j2vLv9won+lVa9oSS7aNMkWv0zSYgQzN8UpB0GHcwIO8VtMHhCA6VgUY2chlxxxbxIYvzqRa88qFMMc1QB1sIMzWmeTIymuBeGxTY7iHsBh2izFOxQXMHbqY+3hLXZ2iRt/jaUKvo7xYtOlEzTcW/+MAMMyY73D5xACfEsjLuARaEUXQJEwGKV632OC9x7KxGDHed2LMXEjwEVXr3AYau6yqIO2dVXZYSHMvvL5qODtqfDx8ypkpv7H1ZFBPINRjqpYsfwU4EzkX0EEwG/aHPeePjxK66vGWIvUFS9praMT2CRaRpctz1tnrjD8Le5ZWuenKcvHNv+YDL03F632NEpLg3nfiXghvXBnNwivGPTYvsTZu7qrL55oyaO4CjmYp5jRrHcIin9322XE/khfGWXfAr8ToR6LH474BIDgNqe2iPVw9cDIcoWCh4+Hm1u6TLYmDvkvUA8YXjph6IFgVcIX9E56VaawHL40SOriTLIC/kQc3Fh2Xp9+8VukgoSr0K4bWO9ZClriXk9Ck8zj16ZIRcMrW8gZlSN/JbXh1Et4mANanzX8Xwl04xB6NSg/0t5sm3ktlIMr5Md7TCPbaI7NX76cC8lJZIpV7cB3Ly4eHxdvZ6UsH+ThKul6ydU5dbg6mBQ2wCbBjGrBW0zpDUsuBnK5UOvP+SezeXX6aGXMpI1XaCPYFHMyZBi0lL3Lm5sSyqxx5AZyoAn8uDD7VNwQ5rW4gTaX/rqIat3uRinx4B
 ah0++N+X
 WRA0Ig9EHM9JgO6/BcZjyZVWG7ye8v/+lFnCYSN7obc/qLB0pFwxK5M/GNLxlMeY6jPfMz/7aZxCza7/e5w8sG+PxFbA1kHXhqr1+2GMKSVwqYX+8rYgRqdRQ700hYhCgHrD6p93QyhwNLGw+GWHOOrMzmr87dy6DZOdxLETpcey0+2VfBGS+uc4/0FyO9aWgPi5ZBwEC6mYZq/RHmIffm5UrGOxTBdNk5fsUcP8x+6CBLnaboVYEsi7/Unh7iDymkgS7oUwHmmk1NV6ihfDEqkh2i2r4bqXbxQiU8CaJop4KrB473WWrYZbqHCxmGjZIydoDdyK0r/gHa3YPbBkUCEB52w==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi All,

This series fixes some races where arm64 break-before-make requirements could be
violated. The first 2 patches are also relevant for other architectures.

Patches 1-2:
  Fix races that could lead to different CPUs concurrently having a translation
  for a VA to different PAs for a transient period. This could cause writes to
  "get lost" if an older write in program order goes to the new address, and a
  newer write goes to the old address. I expect all arches are affected.

Patches 3-9:
  Due to mmu_gather, a TLB invalidation may be deferred until after the
  corresponding PTL has been released. This enables various races where a PTE
  can be repopulated before the old translation was invalidated. But arm64
  requires break-before-make (BBM) if the OA of the old and new mappings differ
  - even when the old and new mappings are the same size. (see R_WHZWS, Arm ARM
  DDI 0487 M.c, D8.17.1). These patches defeat these various races by
  synchronizing against pending flushes at opportune points, if the architecture
  requires it.

  I initially tried burying this in arm64's set_ptes(), but it introduces
  circular dependencies since there are a number of cases where set_ptes() is
  called while inside a mmu_gather section. I tried working around that but
  didn't manage to resolve all the performance regressions.

  So I ended up introducing sync_tlb_flush_for_bbm[_range](). The upside is that
  it removes the circular dependencies, we only do the check (and conditional
  flush) on paths where it really is needed, and since it takes a vma, we can
  optimize by tracking pending flushes per-vma. The downside is that the calls
  need to be sprinkled through the core-mm.

Patches 10-14:
  Fix races that could lead to both a page translation and a contpte translation
  being present in the TLB at the same time, which is not allowed for HW that
  does not support BBML3.

I've tried to make the actual fixes as small as I could to ease backporting,
then I'm introducing extra patches for upstream only, to reduce performance
impact.

mm kselftests all run and pass. I've run it through our Fastpath performance
system and I don't see any regressions.

Applies on top of today's MM integration tree's for-next branch.

Thanks,
Ryan


Ryan Roberts (14):
  mm/migrate_device: flush the TLB before dropping the PTL to split a
    folio
  mm/userfaultfd: flush pending reclaim batch before filling private
    shmem PTEs
  mm: synchronize pending TLB flushes before installing page tables
  mm: synchronize pending TLB flushes before installing fault mappings
  mm/hugetlb: synchronize pending TLB flushes before filling huge PTEs
  mm/userfaultfd: synchronize pending TLB flushes at fill and move
    destinations
  mm/migrate_device: synchronize pending TLB flushes before filling an
    empty entry
  arm64: enable TLB flush synchronization for break-before-make
  mm: Track pending mmu_gather flushes per-VMA for break-before-make
  mm: Introduce restore_ptes() for reclaim rollback
  arm64/mm: Preserve contiguous PTE layout on reclaim rollback
  arm64/mm: Preserve contiguous PTE layout across protection changes
  mm: Document the TLB invalidation requirement for set_ptes()
  arm64: Skip redundant BBM flushes for full-range protection commits

 arch/Kconfig                      | 11 ++++++
 arch/arm64/Kconfig                |  1 +
 arch/arm64/include/asm/pgtable.h  | 38 +++++++++++++++-----
 arch/arm64/mm/contpte.c           | 34 +++++++++++++-----
 arch/arm64/mm/mmu.c               | 40 +++++++++++++++++++--
 include/asm-generic/tlb.h         | 25 +++++++++++++
 include/linux/mm_inline.h         | 60 +++++++++++++++++++++++++++++++
 include/linux/mm_types.h          |  3 ++
 include/linux/pgtable.h           | 34 ++++++++++++++++--
 mm/huge_memory.c                  |  5 +++
 mm/hugetlb.c                      |  4 ++-
 mm/internal.h                     |  5 +--
 mm/memory.c                       | 19 ++++++----
 mm/migrate_device.c               | 31 ++++++++--------
 mm/mmu_gather.c                   | 11 ++++++
 mm/mprotect.c                     | 18 ++++++----
 mm/rmap.c                         | 13 +++++--
 mm/userfaultfd.c                  | 25 +++++++++++--
 mm/vma_exec.c                     |  2 +-
 mm/vma_init.c                     |  3 ++
 tools/testing/vma/include/stubs.h |  4 +++
 21 files changed, 325 insertions(+), 61 deletions(-)

--
2.43.0


