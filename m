Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6ED7606A32A
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IH9FSWTd
Received: by kanga.kvack.org (Postfix)
	id CC82F6B0645; Tue,  1 Dec 2026 12:23:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C9F6D6B0647; Tue,  1 Dec 2026 12:23:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB4DE6B064B; Tue,  1 Dec 2026 12:23:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 902086B0645
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:23:04 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 8F9C01204F1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:23:02 +0000 (UTC)
X-FDA: 85496084604.19.6131A0F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id D90CD8000C
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:23:00 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IH9FSWTd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796145781;
	b=MsThG3vQwKK3/Gwan+ALTl5NVqHBApCJaFO+B8E/vUBkU8WT2JlsAfMFUKZqQRcQP1C1GJ
	IewCg/ncI9DoYlqabZPQnzz4KV1fo3bTWkWrdL3I05hscdfm9WhG6IAFhrJ2ZJUYKvQMl+
	djP5af4941OmgVEHS3CoV5xgo1Qq1YY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796145781;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nfTIdXlmosdXjEVY+OiGg4fO49hGpPKlTG3itMK2ojI=;
	b=6oPURKgXojksPCEI/bqtXkqDRyTrzEU6kKEif5s10/yF1QiBrkvPFwCI0Q/lERYrlqSE2C
	Y4TKpXJRY1W2K7sOzGz6j21dH4owVMZnNiez8GckS7lVNDd40utT2vUVr22RhSZlTQXpHQ
	zTL4CCiP3GJMhA5Ot8VW7AjK/mQscME=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IH9FSWTd;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4A4436262D;
	Tue,  1 Dec 2026 17:23:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34A251F00898;
	Tue,  1 Dec 2026 17:22:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796145779;
	bh=nfTIdXlmosdXjEVY+OiGg4fO49hGpPKlTG3itMK2ojI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IH9FSWTdTdl2XsqB+X5DTb69E0OylzY8OkdBmTn6woHgG8++9YV1A8uX7o2iwylPc
	 ogTbE4GNWkTF9z8gxm/N0vXzf26SnepmP73cBjFwthpnJPtQECYF82GDYYAQ7OaEKI
	 cDFkAFz4de2zC9qRgyMol7cNmzHdGPuHxXOdbZ51LcYwdFhk6A3kuCi3WngVFNWwiC
	 FctuUgOZ3J/F7f7MiR0BSCKN2Swd5r8GvzjkvwTj3zSEtSmYT5VaSsVzuFIbkLRAby
	 5la5MCcisrUXEVVLBrHKL2ttO1BCOEPyJnlOYs/e9OsPM9gNCmu1g1YBfqcNfqs5Cp
	 8maJiM4j5zYFA==
Message-ID: <sashiko-outbox-243813@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 01/20] mm/pgtable: define
 (pgd|p4d|pud)_offset_lockless() for folded page tables
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yeoreum Yun" <yeoreum.yun@arm.com>, "Russell King" <linux@armlinux.org.uk>, "Huacai
 Chen" <chenhuacai@kernel.org>, "WANG Xuerui" <kernel@xen0n.name>, "Thomas
 Bogendoerfer" <tsbogend@alpha.franken.de>, "Catalin Marinas" <catalin.marinas@arm.com>, "Will
 Deacon" <will@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Andrew Morton" <akpm@linux-foundation.org>, "Kairui
 Song" <kasong@tencent.com>, "Qi Zheng" <qi.zheng@linux.dev>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Barry
 Song" <baohua@kernel.org>, "Axel Rasmussen" <axelrasmussen@google.com>, "Yuanchu
 Xie" <yuanchu@google.com>, "Wei Xu" <weixugc@google.com>, "Johannes Weiner" <hannes@cmpxchg.org>, "David
 Hildenbrand" <david@kernel.org>, "Michal Hocko" <mhocko@kernel.org>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Tianrui Zhao" <zhaotianrui@loongson.cn>, "Bibo
 Mao" <maobibo@loongson.cn>, "Anup Patel" <anup@brainfault.org>, "Atish
 Patra" <atish.patra@linux.dev>, "Paul Walmsley" <pjw@kernel.org>, "Palmer
 Dabbelt" <palmer@dabbelt.com>, "Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre
 Ghiti" <alex@ghiti.fr>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Andy
 Lutomirski" <luto@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Thomas
 Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Borislav
 Petkov" <bp@alien8.de>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Michal
 Hocko" <mhocko@suse.com>, "Jonas Bonn" <jonas@southpole.se>, "Stefan
 Kristiansson" <stefan.kristiansson@saunalahti.fi>, "Stafford Horne" <shorne@gmail.com>
Cc: linux-mm@kvack.org, kvm@vger.kernel.org
In-Reply-To: <20261130-dummy_ptxp3-v3-1-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130-dummy_ptxp3-v3-1-456081a8ed0e@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:22:56 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: D90CD8000C
X-Stat-Signature: fa4qhbhw9tpfcgf718opmgkg38kepb8r
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796145780-758911
X-HE-Meta: U2FsdGVkX1/thGSiPSEMncf77ZKsYfB1/f6pBnZj9pbmMXYBZnvoBXsHSOqR2yHbrZk0k5qcHJc8MvFTLWO5OM1/IQxsukyDZehD5f4RKloKKSRYMDQt4E+HFPkbi4P8CEp3TrHN4Li+QfJ9GH0diSUoJ0cduvS2T4v3iGMU7NB3peO9jbJYvJn7Y240Fz9aQZOX1GNCkJOTB5cdPDU20ziUEJQQY/MQOijd4gRQd/wY4ZM3aF56UJYvuLK0Rx+lcjnl0NSLceib8UjbCYtJHngRMQMBEbbVnrZI4SbbgN1fSThLj39y06naR0lkFb2gO9oc04D2k9PuQxdIfpRPMMlZu+yfEo5HDU7zj5gXX+s8tlPLQvw1yV0SKhkwyXIIhnZvzJGZzq3Byq6hZiOZ/y+AHHHOrO5BOBjcksHyvnAyXnhJi5FYo6rNJyoTx//f7jSq0rqP+pYElX4PuWvgaMgOZQbBbPRmHrzXLTmc+k5iTzsgHhZJqoSh1SjJPKFHIGFVRO8LYrH157NAfCQo1u+V4PWBHedgONt0EkbqQ8evxKQcm5G9hMFKfyQSvSd8Nte7+TvbY0O+bKQK1FVvcP/GKms79zzEh9rl3STC9zcw+JfaKCAYch1nEAykBQ/8AkLwgxNJG4mS+nRXVVd5dO+p0D2osy+OPeY0Hht3xB82b5y2cqvD+lo3zod25UrjCZ42pPb1VpFSSKipcQ2yH2MV4fwQfd2AjaRlxsVdfEZioweV481snEVW9EGEwE9tBEaCKLS0zREs0g1JJ4lSbygNjy4E2YWocBXKpNOp5LG+YaAaidzS7JeJRtIEB8ijXorlD/qnL35zfoigvNc3w2qsC1o3yZJnEjtT0ytDXYER4eSgDcxnNyIFClkkBVED7jjmkzaFANWzrVucuYrXCFjIw79NQBttCRSqXG5n7soqqEWKTnRxObImZlCzEwn29/78I6TDf9j+jOh5ATx
 1JjCfinX
 yBBUYuqItA+e/Ev/oKkoUzKUUgeGtyVfLtI63LfrcRcwwGPOsnjc5y92m/ePWYN02OigUvbmqr2kPzo79SyyP+47hnXIp75bnSZhxboFoyk3+QcKB4ciiw2yTVYcRvx+D0WFySb7vLjCZSYqhg6XC4QluYn+y1IxDeVfiwkmOs3Rv5mqOdHHmU2Xw/MwWF8KhAz7KlgLobWHRALNPkWQNgTSJUqcZpuZxWtg3fFKD34cQs4tPBNS25SefkLqxOxzrZs+awrTTLvMN6QxJGsbsNRWCVgxRSR9FvfaxzO6/vZHc9H1swZt0wCH96gIPIs7B8AsbZL3h/j1wgMCVbCqmgomUKMRdJpw7BAR9fw9a2kjHYHgRKHSmjQgrf6cA5XjX2D9aHW9osqumc2pAv+XzTO3kvWx+9SmLwLy0/1y+oyuY8cIwJv28wdXy4COjOO2Hz6vCPujEMvZZ3CJ4kzI29AGuWjugobHKhWs959DmmScrq2MLl9RXOg3XQ3wq5b8hGwyP+xZdYEF3pe1THznlI8ebLbNJP1GixQMdlrSDm4PJi41wPHqFFIcA7CK2mkIwBb5u2mqcYivtjgl1ChHSBf+kG0CyWcl9hccgvSPm/kHLaqCmF+aX9RE3xpWj7O5FNnH24zW3BlgPUewJC05cg7BmiJ1tx/gz11HSfbMm6jBG7Px7obY+JMZlWkP6ZKSeq2Vd7N1OCPW5wqScupzDSEg2qOWWu2SML09SRzVgYYU/iq9lDftWrajSqCGSwM4yOWn32q1+LWd/X7qkx6v5VjgtK3E2eErYmBF/zlZjR8ZIMfWr+OQb4D128eLR3iGarfFbtsxgDBsQxFJ/0lHWVh+1F11y4YfPsYw/ex+InG75ato4+xBmkFth9J3iIeZJoINLSdJxPra0pqNKX2fOpD+YGGlYw3kFCh1m
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mm/pgtable: malformed Fixes trailer and invalid SHA in commit
  message
- [Low] mm/pgtable: commit message names pgd_offset_lockless() instead
  of pmd
--

commit 3558f8943a2ab5b3879ee12e7d219a0b5b608f31
Author: David Hildenbrand (Arm) <david@kernel.org>

> mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables
>
> The default helpers fallback to pud_offset(), passing a pointer to the
> stack value.
>
> Let's provide variants that do exactly what (pgd|p4d|pud)_offset() do,
> but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
> pointer to the stack value like the default handlers would.

[Severity: Low]
This patch defines p4d_offset_lockless(), pud_offset_lockless(), and
pmd_offset_lockless() in the folded page-table headers (there is no
pgd_offset_lockless()).  Should the subject and description refer to
(p4d|pud|pmd)_offset_lockless() and (p4d|pud|pmd)_offset() instead of
(pgd|p4d|pud)?

> With this patch, Drop the arm64 custom variant that did that. As it docum=
ents:
>
>         Note: reusing the original pointer means that it may be
>         dereferenced the same (live) page-table entry multiple times.
>         This is safe because it is still only loaded once in the
>         context of each level and the CPU guarantees same-address
>         read-after-read ordering.
>
> Do not document this, as the double read will be removed in the next patc=
h.
>
> Also, this patch fixes the pXd leaf recheck in fast GUP to read the live
> entry rather than a stack copy, ensuring that concurrent mapping changes
> are detected when the pXd level is folded.
>
> Fixes: Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table=
 folding")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

[Severity: Low]
The Fixes: tag has a duplicated prefix and a typo in the 12-character
commit hash (d3f7b1bb2049 does not exist in git history).  It should be:

  Fixes: d3f7b1bb2040 ("mm/gup: fix gup_fast with dynamic page table foldin=
g")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-dummy_ptxp=
3-v3-0-456081a8ed0e@arm.com?part=3D1

