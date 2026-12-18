Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 16F9E606A681
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 22:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L1Cmj/jo
Received: by kanga.kvack.org (Postfix)
	id B63676B0642; Fri, 18 Dec 2026 17:31:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B3B8E6B0644; Fri, 18 Dec 2026 17:31:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A51896B0645; Fri, 18 Dec 2026 17:31:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 831566B0642
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:31:56 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AE3151609BF
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:31:55 +0000 (UTC)
X-FDA: 85558552590.06.82AEEEC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 09EBB120006
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:31:53 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="L1Cmj/jo";
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797633114;
	b=gTm/lAb/V5XREm8YayCa3LXgT/Naryk6OPxH7Rsnxy04VmoTdm4rIdnNf+tHNCQEkRd+P3
	a8aZl/9rp51PWFSnxyiJ1Rscoki9wlp+jNFDtpkdB6h55osCWtvgPhgoD3HLMGXtHa1p5U
	omtQMW3LJ2EwsZ94EkZXPT6h1zhAMX4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797633114;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IN4I/zospQKe3x42Ma63Hw6LTIerNZCfFgbQ8VTVI3k=;
	b=nx9XCStYGcCxfjomQ/5rXNkGFt3fZgTFaskjmiFiIqUkIGNzhEcOE5PLyDpEPzWOYGYsoO
	P2WV4aZYkPeaVkbz7P67Ieqv3iiQ0UcDFCJ/5DhJYduUUaC+bThkbI7c4PxtQIYFFDJiHQ
	FUbOw/yMX0XOBgxoMMfFyW9Lcb5YxaE=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="L1Cmj/jo";
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9AD0F60D16;
	Fri, 18 Dec 2026 22:31:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 615701F000D9;
	Fri, 18 Dec 2026 22:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797633113;
	bh=IN4I/zospQKe3x42Ma63Hw6LTIerNZCfFgbQ8VTVI3k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=L1Cmj/jowS964uQ0nA/DD0ySPv1kYgUOserT1c3F45dIhPk6ZwEG1pyQ2B/5YQ6jq
	 p77jignznCZDFw8s6+0Ej4O00ggjuGBnHA0Rwtv74XKV2B9s2cP4jakwvY8NpCijnz
	 NBMFUDq7aHU4IOh5BNVQwrdeK6b8nE+NL1bc1T3HfST4rDfkbZuUh6Hfr0qINSl6p2
	 lMOa0LJdbH8CxPigezzUt1KFQ5OiCbR2DTXBw/l2r3xxcWJ1o/c3YjZGUra4i+0tTR
	 8YAivaH+at06XGw8JRuHQI2sNjVY6P44MjqNaxzABYjRbbC+n4evaDDi+l+4PbCf+q
	 yxO1t9Ohqq2vA==
Message-ID: <sashiko-outbox-278737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 5/9] sched/numa: separate VMA placement from scan
 continuation
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "David
 Hildenbrand" <david@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Ingo Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Zi
 Yan" <ziy@nvidia.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Rakie
 Kim" <rakie.kim@sk.com>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Suren Baghdasaryan" <surenb@google.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Pedro Falcato" <pfalcato@suse.de>, "Jann
 Horn" <jannh@google.com>, "Yang Shi" <shy828301@gmail.com>, "Johannes
 Weiner" <hannes@cmpxchg.org>, "Matthew Brost" <matthew.brost@intel.com>, "Byungchul
 Park" <byungchul@sk.com>, "Alistair Popple" <apopple@nvidia.com>, "Yujie
 Liu" <yujie.liu@intel.com>, "Chen Yu" <yu.c.chen@intel.com>, "Raghavendra K
 T" <raghavendra.kt@amd.com>
Cc: "Oscar Salvador" <osalvador@suse.de>, linux-mm@kvack.org
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-5-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
 <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-5-73f0f321026d@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 22:31:51 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 09EBB120006
X-Rspam-User:
X-Stat-Signature: a4s4wj784goyefur88q9x5gra8jkmctz
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797633113-765508
X-HE-Meta: U2FsdGVkX1+cYOhl9+klUF9SJXFj3aX1RpvHbyAycqGE5oFHh8jvAUs0VXy6Rwm4350keZRuPsjSdlioEtj8LaIXnr+ruwbjvQAj+7i8Nrl2sm754kmGwhnElSXQWvEpEhqmQusf+4SqfJjO7hMywnAFZiLh4llNpI5Ow1dmYdWIqpEPEpRv0RIbL2gDn3R6ijg8J5vIMeTOX0n5t/1oRSjpx5hGKBGFsFymzSY0EP+9XGHhnQXokaMriXwWUJZsTDGK2IcFfcgyeDU3eFQ4drS+FembH/Mj+4nQ6FRReNGOpgDmPfRSw6ccAg8wIRn+giTOhrjdVmNHzNLvu94Pmx72YpxLO4ECE/sSU7B4OeZlfafKf1I5n22MQXhh6A9z1xOdgkUAEtInVxCeN253WhuRDboiCiJsRiCZax3QT7sXF7VLpbec56j3q8G3lVzJepUL7tO9w10gsriFpDxI/sogZp2meJ/84ugQ9vFGbrkzt89rpf1zRKWq8h4z27QoFr40VijdN5+90/V8ynW+pjH96AOl402MtdvTGha2UmZ9GEh9oGSkWDQgCPKlGJq3WYK3aZVx1W4sBoXYrpPFZ8Y+LkJCCj/+OY5d96ya0j1rMXlAFSQpFJrYmvRWUovovMD127xGVKwpUi6Ty6e45lasI9+oCjnO36ZHSNlGsWFo2rWR3LiwCcS8ATd9hnCSyfEcF5eIAHZecb6KsY7WA5NjPml9L7pr00/x5UeYuLkebj1nqmBxpSTjlETYUKgRFjeoQEqsCDDK/oWjNe1GUvTBV70kOsjIJAuEFzyyLJCjJkyxyJeZDo+xH2vPnPPagXFEiJbD5sgdCksdsStJoBcTaDnBAYtcJzqXZYVgiVup6+g8nWpgK4j0kVcJACzmO4rXYUDC/XKz0/Y0Rd5CGhrTb3AfGZMTB7XVMz/jVcTzQ8sRaaQlPEi6PW6vSsTSNLsOpPpCEMBTaycEbeJ
 07mgejA+
 6IXCuVVXvCeUHC4aKDNb1NTx8u5PR/QTQJQS9OssT4utE8vQIqLNdmG7ZbsqNNKyjikHoL//qn/+KqLLZPNU1U6sPeasgPcx0qKZADQK8/mOe6LjGsU5WTSUGpUj+Nfz+fq6LG6FOSdU2RVMGJ+drhjeZQUu7V594keuS14HEro3y1jRPrYHkhEAeAFhUkWCX9hFV8XzANJxEWygVZJHvS6SPghGucuwEsRYo0lPYAf7Dm0xAIwT+q8KTcq0BUVA8L0zd2EPr7Hw9ulucCGPdtw84UCjYppRQAA1U4Lguu3ttbQx9NU6dz3XwQtpb2qVJMFn6gwWDplqKxdYGGRAsjBBfUt9aJ9m0FzxgFJnKsWL9JPbAN41nRqPm6fvSAsJkzXwdwmFUd18prF0xCScy6mY1fv1V8MKxNkc9htSKPCAARGUzvOcmvs//GqM1cEF3U3/KiKuwHUfay07pn3QIMX4skRGbDgL/kHx09AIqk21ocSu+CmlaYZ5jMnRk9bpihOptzIoPJjpRmn2EuZdxUdj3mDDxdMokAom9WoieA++SV3jeJGnLtEBGzZy55qPbJJGgxaIPPOu9N0sglMCt8bFccR/ZimnKZTt1mHF5mmhStnEkt5v8FXswbWvIf5JpScHh9ZxIVaR9fctWtst9bcoPvRHyl5Qmb2Aqs1juR8jmUrQE5qNUuR/iS4NKS2Pb1x9SrPZ65vMu59cwqKc2wtvB5qGSO+EeLhMHp3jLe3CK3Upw7glqbaWWP7+PCREanL8ugJIO7LMaXup0Mg+B27radvPT5IkjAdVqbgeYZYVySKwIfN2HghFu+nwJBJVCANELygsT2kjpXbaq7dhB8kgOjZq9G88lSulfOforoMdrerKTRj2/ePkoIHqFNdCnsCxcFRBAEvITylvUBmra5vcOoZuuasZARE5h
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] sched/numa: missing release/acquire ordering for promo_only via
  numa_scan_offset
- [Low] sched/numa: overlapping task_numa_work() windows can clobber
  promo_only flag
--

commit c640ba4eddb6ad59552f29611402c0718ce03079
Author: Gregory Price (Meta) <gourry@gourry.net>

sched/numa: separate VMA placement from scan continuation

This commit renames vma_is_accessed() to vma_needs_placement_scan(),
tracks VMA scan continuation in task_numa_work() against the local
cursor, and records a promo_only flag in struct vma_numab_state so
resumed scans keep their starting policy.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index cd16e2b07a981..35819f566534e 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c

[ ... ]

> @@ -4479,15 +4479,28 @@ static void task_numa_work(struct callback_head *=
work)

[ ... ]

> +		/* Keep scan policy stable while processing a VMA in chunks. */
> +		if (scan_started && READ_ONCE(vma->numab_state->promo_only))
> +			placement_scan =3D false;
> +
> +		WRITE_ONCE(vma->numab_state->promo_only, !placement_scan);

[Severity: Low]
Can a resuming task_numa_work() window observe the updated
mm->numa_scan_offset before vma->numab_state->promo_only becomes visible?

task_numa_work() holds mmap_lock only for read, so windows can overlap.
When a chunk covers unpopulated page tables, change_prot_numa() takes no
page-table locks or TLB flushes, and inc_tlb_flush_pending() /
dec_tlb_flush_pending() use relaxed atomics.  The cursor publication at
out: and the load at retry_pids: are plain accesses to
mm->numa_scan_offset:

CPU0                              CPU1
WRITE_ONCE(promo_only, true)
change_prot_numa() [unpopulated]
mm->numa_scan_offset =3D start
                                  start =3D mm->numa_scan_offset
                                  READ_ONCE(promo_only) <-- sees false

On weakly-ordered architectures, CPU1 can drop MM_CP_PROT_NUMA_PROMO_ONLY
and run a placement scan on the resumed chunk instead.  The unmarked
concurrent accesses to mm->numa_scan_offset are also a data race under
KCSAN.

Publishing mm->numa_scan_offset with smp_store_release() (with
WRITE_ONCE() on the other updates) and loading it with smp_load_acquire()
would order promo_only with the cursor and annotate the shared field.

[ ... ]

> @@ -4524,6 +4537,7 @@ static void task_numa_work(struct callback_head *wo=
rk)
> =20
>  		/* VMA scan is complete, do not scan until next sequence. */
>  		vma->numab_state->prev_scan_seq =3D mm->numa_scan_seq;
> +		WRITE_ONCE(vma->numab_state->promo_only, false);

[Severity: Low]
Can an overlapping task_numa_work() window clear or overwrite another
window's in-progress vma->numab_state->promo_only flag?

Because mmap_lock is held only for read, a straggler window finishing an
earlier scan sequence can run this unconditional clear after a newer
sequence has already started a promotion-only scan on the same VMA:

CPU0                              CPU1
prev_scan_seq =3D numa_scan_seq
  [preempted]
                                  reset_ptenuma_scan() [seq + 1]
                                  WRITE_ONCE(promo_only, true)
                                  mm->numa_scan_offset =3D mid
WRITE_ONCE(promo_only, false)  <-- clears seq + 1's flag

Similarly, a concurrent window that read start =3D=3D 0 (scan_started =3D=3D
false) before another window started a promotion-only scan and advanced
mm->numa_scan_offset mid-VMA can overwrite promo_only back to false at
WRITE_ONCE(vma->numab_state->promo_only, !placement_scan).

A later window resuming from the mid-VMA offset then sees promo_only as
false and runs a placement scan instead of preserving the promotion-only
policy.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sched-numa=
-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net?part=3D5

