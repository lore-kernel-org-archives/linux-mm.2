Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFE86606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 06:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Oz7EAgjp
Received: by kanga.kvack.org (Postfix)
	id 6B53C6B05B2; Tue, 15 Dec 2026 01:57:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 666756B05B3; Tue, 15 Dec 2026 01:57:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 57AF76B05B4; Tue, 15 Dec 2026 01:57:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 37FC76B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 01:57:01 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id DD381C0E48
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:56:59 +0000 (UTC)
X-FDA: 85545310158.14.24CDBE4
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf28.hostedemail.com (Postfix) with ESMTP id 3E703C000B
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 06:56:58 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Oz7EAgjp;
	spf=pass (imf28.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797317818;
	b=N1RhKMJDqBvOQ8PyZ8IiikvzobIckLJvq0XEYw96u0d6I5Ee1o2EF5Uq/M3utvScQxQAUE
	CH9TOcoCEXHEBAms/KCHVvKMBKmw2iJjh3UH5NbI193fWC37VhBwPgDCQ/O8KThzzAD/yp
	YS6ijqp2RhK0EXDcPaUKIGUw5zo7uzw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797317818;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=1Bj16xb1cFACCrZSB8l3qRJQ4v/ZekTcTJj0QAijPLg=;
	b=0RI1phyDBY+xekfkGkqpBAfaYydw4P7TUY6wOvPUa1DkSFuKMdP9rxHtBmrriPztuwCqDV
	sgCUrdQn+hc1MYUBt2fUUGAAZjDmQMTvHFOzyevYGEOJgy88UL1fiXl00+tndgxgT85iKu
	4LOhfJOc0bq/dZfrin8uVCPBc9YJaTg=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=Oz7EAgjp;
	spf=pass (imf28.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com;
	dmarc=pass (policy=none) header.from=arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B53111477;
	Mon, 14 Dec 2026 22:56:54 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 9E97B3F86F;
	Mon, 14 Dec 2026 22:56:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797317817; bh=mAJrTWh+KA6TIZlKJkqeg2Uvqb//ppCfWYcVassMmUA=;
	h=From:To:Cc:Subject:Date:From;
	b=Oz7EAgjp09ua8QMQSH5sgCeoLlTfEp8B9ctvXjM+zLl5Qgy16GBc/mk9qGeepNwwm
	 raFfr9wMsU5CJYtkX11AXGhJJiGw4X9WBvllRTDbvg2TmzvDy7JxQUbXBfGh/r7nXy
	 wKR4YjH96PqCCQbtEs7IyquHyBu9COKN7D0XxYVk=
From: Linu Cherian <linu.cherian@arm.com>
To: David Hildenbrand <david@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	Vlastimil Babka <vbabka@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	"Jose A. Perez de Azpillaga" <azpijr@gmail.com>,
	Zi Yan <ziy@nvidia.com>,
	=?UTF-8?q?Cenk=20Y=C4=B1lmaz?= <cenk@deepfinresearch.com>,
	linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 0/2] mm: Fix stale TLB entries during file faults
Date: Tue, 15 Dec 2026 12:26:34 +0530
Message-ID: <20261215065636.3559103-1-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3E703C000B
X-Rspam-User:
X-Stat-Signature: 69c9pd1pxczzi9zan67mtmq8ppap6nun
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797317818-852874
X-HE-Meta: U2FsdGVkX1/Na53lllrIDaMXfKAmRPl3+Wznk70sI2uLDCz33N3leOI4Gp2fQvXoYNp3hrCe7CWJS7UOWg4VDv6/iaRdVoWsRNyAadKVFmFoxfjd1g03E7g7x6GY6t3QHrUebB5gmuP/oTYVyd35FbLjyZ9ciA5C6QfcT8j01DI4pXa8HLmNvL6i0Z9WbXbkyyiyuNDhb4FeOYu7w5mW6t0Ul9OuJyW+DST58YGLPsT4eTLJBmlfmWmUo3IROa04YRUq1giQ2Bnou0OWfqwX/vmXAycZiyQMfpjJVBd4xE9C8IDWKmewXNLEYreRwFTWh3oHFUUGVGERmo9VJYO2jYKN1pjzeAcR8NAKu1F68kfB1LsdFsoKGfVZzbqWIAGZC2sjz8+JOZ96Tsm9Jd4LkSPNvJZdb0Zv403ThG2DX5ZX1QAq6ETKxMudeNlnZvV+eDtsHbSDmiNS+DHUvZ4lxNZnnZ527BMuw7/JBzQNSs2VCceYqwPpf1bjPXAoGC2QunwUf7dMZ02vfOHoDnK0j6vW67d7Jb4vHK27Lomk/xwMDm3ahLjmoFhvibMgidsLpuXITRqdKgvaWbBgay8z4nEIW24CHNK6gV/ok/Qrac7UiFSRKCIkomMQtlCm+2Z04Vk4RrY65tnG1lrLYPxiiybi+5ZljPDRJBknQzv3XbEysAZMO+9XQrvFzLYEQHYJ+T86pahTiC0zDUgZXFowpbYj1Pa8OYWaC1FN8it5SpuycbfIq/DlybvW7jDDMOQ4Wmv2ckASmyY+txb1f5zv1S9C92TefQWsODy17gvqYf5B58zZXKwaZOxvPVbg8hEHPADlrdFXjM36bIbHlACwdgyQ0LdpVqZCDsi3v/cSFbi0IKg45/0FbyzIr53wgh55sLA2NiagCWUqfcz7NKvAT9zF17ZZQRfl2RhMtQB0JGJkSu45k+QcHAOT1E/SWDk/JPQeZX28sxm3Mg8vBoV
 grmwcVbM
 diKpx83GlBGcDVR6zPsy6d+8Ly685xYqBQdzTbSCcWluCw9IpKHVw3kSyveaj1cBAbgsyG5rGByeUKZhV+XET/GsSvFsCD8DujP80As/I/J9CP50eCvzSzM4z75bm9i7/WeTSaS+9OCCAG1fnSCOC1liKOJhsXImzCoDixR6TTPGBHVU7GD4lGHN8nhoKzlkQM+7gWZ3el23/pgqFiVzOwEUt/KPzQoKLNc6PokVVQV2afybvsYqylWmHh8DQDGTRN3SdYkAMBz7WUzkOvY+trTH8SHCwYN7OBoRAAHlOYhBhCoFIYiTKnk6efRo1uYJjZp8eZPG9xql9arfMrLrUjW53ghakrqgFeBKUN/XD8oMcjSKA5EsomnQezllVVNl2foYgQ2OWpTn4Yo5U1Qk6qSezcvCpxwuXETr0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

  Hi,

  This series addresses two gaps in flushing stale TLB entries before
  installing mappings during file faults.

  The first patch fixes the arm64 CoW fault path. flush_tlb_page() uses
  a level-3 TTL hint, which may leave a stale level-2 block translation
  uninvalidated. Introduce flush_tlb_page_any_level(), using
  flush_tlb_range() on arm64 and retaining flush_tlb_page() elsewhere.

  The second patch extends pending-flush checks to non-CoW file-backed
  PTE and PMD installation. Overlapping invalidations can remove an
  already-unmapped folio from the page cache before the first
  invalidation's TLB flush completes. A subsequent fault can then
  install a different folio while stale translations remain.

  Testing on arm64 found no additional MM self-test failures and no
  performance regressions detected by our Fastpath performance system
  relative to the reference kernel.

Linu Cherian (2):
  mm/memory: Use a level-agnostic TLB flush for arm64 CoW faults
  mm/memory: Flush stale TLB entries before installing file folios

 arch/arm64/include/asm/tlbflush.h |  3 +++
 include/linux/pgtable.h           |  4 ++++
 mm/memory.c                       | 11 ++++++++++-
 3 files changed, 17 insertions(+), 1 deletion(-)

-- 
2.43.0


