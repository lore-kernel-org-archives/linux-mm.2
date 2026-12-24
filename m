Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E0A8606A337
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 15:49:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DFPKm2nC
Received: by kanga.kvack.org (Postfix)
	id 59C3E6B00EF; Thu, 24 Dec 2026 10:49:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 54C976B05B0; Thu, 24 Dec 2026 10:49:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 43AE56B05B2; Thu, 24 Dec 2026 10:49:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 16FAE6B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 10:49:06 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 0C44140B7D
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 15:49:04 +0000 (UTC)
X-FDA: 85579310208.18.C513C5B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 46C48C0004
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 15:49:02 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DFPKm2nC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798127342;
	b=dCrAyQwcU9DyiRPDltQpDZQ2O90RYT/lpIr6vZ1P210G6DC2dAGuAoldn6HB3EaxrAohhI
	QQVYYrpzfcHdRLyhPFgJ8jUwljjIhGhmp8dLvJPIby2mDNHHeF5ByNOlwRMpxFGTSZ+7pE
	BA+uINPo1LO9q5PvIBBHLaoQQ6Hnbp4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798127342;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ymZQhvwtEbfHB8WWf1yZiyx5ezVS8JXXay6tqdFyYtY=;
	b=S5VhMthZ2Blw+D1od27D16R+INfbTXnEteSk6fjyr2rhvsvSAWlq0YKPjwhqugphlqwLk7
	EvrGBuFrsux99QMWYnciwB9R4oCQDLMCX4N7aZuxahfo6D+Ibe6ePMFO6sIwyw5afA6KE2
	GAMP6cR7/jAPm9uEK9V7BBUELRKnxFk=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DFPKm2nC;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0D94643D82;
	Thu, 24 Dec 2026 15:49:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 725FD1F000DB;
	Thu, 24 Dec 2026 15:49:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798127340;
	bh=ymZQhvwtEbfHB8WWf1yZiyx5ezVS8JXXay6tqdFyYtY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DFPKm2nCuZI010oB2TYB6q8XcII8eCOjWElfU4qpWQEvUfvhJTxaFNRGM+5Fp0Cr6
	 M0deRshZ1xncloZ07mRahwhr7kgiMtrTKO3DFIeT5SDbqBYAe09qlz4ev6184nNmCx
	 MCAtoqDIiNTIOtQCslge5I7FZiX/pBRJrNDzuquPmE3tRuhJsIVBMSepQ3hamvbvGu
	 e7WgfdYRV6SqPfsGQCrDdtN2057Ze8JfPP+mhRnZfCnmyPjdmteKjVnzWa1aYN6f0a
	 KCRxLD8ODX+AE+wSsp5HFKqDz9QqgAMQGnmmS3Lz+6z2MbepA9YIolqBE0njSKxNze
	 R8e0iEjeyCdaQ==
Message-ID: <sashiko-outbox-287473@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [BUG] fs/proc/task_mmu: clear_refs loses soft-dirty tracking of
 a page under migration Attachments: clear_refs_migrate.c, fix.diff
Reply-To: sashiko-reviews@lists.linux.dev
To: "Francesco Francesco" <francesco149@gmail.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Suren Baghdasaryan" <surenb@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Vlastimil Babka" <vbabka@kernel.org>, "Pedro Falcato" <pfalcato@suse.de>, "Tal
 Zussman" <tz2294@columbia.edu>, "Paul Gofman" <pgofman@codeweavers.com>, "Muhammad
 Usama Anjum" <usama.anjum@arm.com>, linux-mm@kvack.org
In-Reply-To: <CAKUCg-YXscUjKwuYsn53ue4ZYEvWAaS5yhDYdu5NUOp0NGLZYw@mail.gmail.com>
References: <CAKUCg-YXscUjKwuYsn53ue4ZYEvWAaS5yhDYdu5NUOp0NGLZYw@mail.gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 15:49:00 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 44dhzun851s1dinokgoqq37uokrs561o
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 46C48C0004
X-HE-Tag: 1798127342-934798
X-HE-Meta: U2FsdGVkX18jAiVvVuqGyWDA+ASl+rcKo2NfQNczeQuA3JeGqJ2fmbLDyajUCM22l5zoTme+D/iW3zRHR0WRtPTtq7ySau595kMsscII8PWW/AR2d2veDvh0t7qspgIYennNec3uPVDm8GqOh6FqaOdNt2rQ8D3JAKfAA20CcXKoNemfR8C0kEFIHP5VIuJ1VUJnLucPuu2jD0WqCS8KO4dJPRudMZ4ozTMXHHd3nu+iZePGjO4VJsEkDuWHezmezzkSgUqsKWzDgNQXs7lGImMhLvymwpNcSbyYn+4u79fpusBPjX/QGPQRmQR3O/T+uzgt7USuJ3PAAGYk3nSoNFTXrKcFLKkmFRxp85EMY/1WoIQdikqUYbc/S3B1W8L0Hx1rPdgLsQQz/kV+QhDhjL1xGr/fIFC+ddDDZTgMhYYIiE4tUonyxm84BnqyRJXeFDJP7Dwr3BwDomUePgxa6Zb3phtgezo61Q65Pm9anY9AQv4CRWhabFqM4aA6HcctnNJZVTGRlgK3wjpQzqmIj4/JRr6sg7zAl87I/vwUj8o27DaNq2MRJFIys14jXPdlUJCVfBy9W+4a5Gzv0A1jAEjaHeL8xo+wyT62+ij+Q0QtyXZjDugVk4og68npTO3u4CaXfrpPjB3cnIV+ZW+fybrPoMXwh/aYvE7fLpfjVOGzrUjeKhzHwohoBmP3n0z+A2fOBwXQwU+VhdsZup0eqGAuORWGQ0Yp3QhlgsfimAKkVBMxz1MRPumGhS5gvhE4kgmimvqWgjgdCZ1IwRYcOUZp8myPUoxJiXYwsfr8CX9eJqkLwdEGUq//G3MINtaPWQXaX506glf5N8Pyy1BYVSfgRQNubxRoeYXLe2nu5OxYGzvmrZg4F/RUn/s+PJQYsKqtStiCAzRu68qEykZaaBFFY6hGivVBSKg05rGjCHw9b1yjLiVesC39Bb7S6TqC78nh8Rbv122/+5r0Qaa
 AAx6MghU
 sSmSCJFK6IVhbV4ILibN/n2Czvm5yx/gQTHMCJj30BlufEe503hwSw7Gv6vWM3jOR/Ghx9JupVpplmWv25E9Bfy+h/H6PixhIH4nF3dF5fRmKdCpxqvmwya39VaDe502lveLKhBaI3n2nirZZ4jBx0s0oHx9/ePDHRm0SPIpRwjW6PU/0itqVwptZtts+rhJdFyO3UEOGPwRV94a8I7rFOart0NXC6UMn2Ych80ruBmrcvzSQqXEwDG6TYfTcZfG+fLpC4Jx7iSDT2+urRse8HKChMgG3hMBsnXfnNO4KqRSSJ85RMZN6ATuDluKAhVRVFC3eCU+y7RYU0/5jNCg7OyLDPGE4ubOoivmsWFb1fCk3kGrBY9YLx+rhXW7UdkTL8c+xuSKjYLeMAqYOM2HJ7h3M6Xs6mGLrUzNuBshA70uQ309qeargFh5GFDp7GjQ67nAd+yyhQd3LjggHwYvK8rijsXjgjoqnr/2rW9EcLzmu+9tCbCUM9codaSQ8kJi7W9tj/tqfIymfViELMFB8qOC8t1mwZeus6UIuSf2G5M/yh4R9RSAba4Z42ls1g0k8H9iaW6fkvot8hAsKKHtOsY4rTVV9+Ylwv7U/nQHQJdEl+/q3uVl/d3kc0yPRz0iJC9OICTdBBL8jYwcDxIq+Ts0xRmwlV+1naEgoLtNvVWVRcYHoaXe458NbFEaHpzEWAO1tiEWDH5al5fWhpa/0r7T66iLzWhGWM+nJ7A8o9riFiuZsd27zxtkR3Ffk+wT6TSANYIV5+TwgNpByc75MCTCuW+takxnCAUmLfHTDeNtzNny5K7hXu/wLIBHNBrq0BowT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] fs/proc: missing Signed-off-by trailer in commit message
- [Low] fs/proc: missing Fixes trailer for clear_soft_dirty() bug fix
--

commit fa9c8cdea53bc866df8ff3ac2b08afa8518a95bd
Author: Francesco Francesco <francesco149@gmail.com>

> fs/proc/task_mmu: clear_refs loses soft-dirty tracking of a page under mi=
gration Attachments: clear_refs_migrate.c, fix.diff
>
> Hi,
>
> writing 4 to /proc/PID/clear_refs while a page is under migration can
> lose all later writes to that page: the soft-dirty bit stays clear,
> until the next clear_refs. A user of soft-dirty then misses changed
> memory without any sign of it.
>
> Cause, as far as I can tell: clear_soft_dirty() write-protects a present
> PTE, but for a migration entry it only clears the soft-dirty bit. The
> entry stays a writable one, so remove_migration_pte() installs a PTE
> that is writable and not soft-dirty. The next write does not fault, and
> nothing sets the bit.
>
> It is the same problem that 0bd74db2c585 ("fs/proc/task_mmu: downgrade
> writable migration entries in PAGEMAP_SCAN write-protect") fixed for
> PAGEMAP_SCAN. The clear_refs path still has it in mainline.
>
> From reading the code, it became visible with 055267feaecc ("mm/migrate:
> preserve exact soft-dirty state", v6.9). Before that, pte_mkdirty() in
> remove_migration_pte() set the bit again on x86. I have not tested older
> kernels.
>
> Reproducer attached: one thread moves a buffer between two NUMA nodes
> with move_pages(), another repeats clear_refs, write to every page, read
> pagemap. In a two-node QEMU VM, x86-64, 20 seconds each:
>
>   7.3.6 (Arch)                  684709 of 20193280 writes not marked
>   mainline 204d9a62039b        1038076 of 23494656 writes not marked
>   mainline + attached fix.diff       0 of  7909376 writes not marked
>   any of them, no page moves         0
>
> I first met it on a normal desktop, single node, while the kernel was
> compacting memory: about one lost page in 4 million writes.
>
> The attached diff makes the entry readable, as change_softleaf_pte()
> does. It was tested only with this reproducer, with CONFIG_DEBUG_VM and
> CONFIG_PAGE_TABLE_CHECK on and no warnings. clear_soft_dirty_pmd() has
> the same pattern, but I could not make it lose a write on x86:
> pmd_mkdirty() in remove_migration_pmd() sets the bit again. The diff
> leaves it alone. Feel free to use the diff in any way, or to fix it
> differently.
>
> Disclosure: an AI assistant (Claude Opus 5.6) found the cause and wrote
> the reproducer, the diff and most of this mail. It was hunting a random
> failure in a test tool of mine that uses soft-dirty.
>
> Thanks, Francesco Noferi

[Severity: High]
This commit is missing a Signed-off-by: trailer.  Every kernel patch
needs a valid Signed-off-by: line from the author certifying the
Developer's Certificate of Origin per
Documentation/process/submitting-patches.rst before it can be merged.

[Severity: Low]
This fixes a bug in clear_soft_dirty() where non-present writable
migration entries had their soft-dirty bit cleared without being
downgraded to readable.  Should this include:

  Fixes: 179ef71cbc08 ("mm: save soft-dirty bits on swapped pages")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAKUCg-YXscUjKwuYsn=
53ue4ZYEvWAaS5yhDYdu5NUOp0NGLZYw@mail.gmail.com?part=3D1

