Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1091A606A680
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 22:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MaTrviFJ
Received: by kanga.kvack.org (Postfix)
	id 34E856B0645; Fri, 18 Dec 2026 17:32:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 325406B0646; Fri, 18 Dec 2026 17:32:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1EDBB6B0647; Fri, 18 Dec 2026 17:32:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A064E6B0645
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:32:02 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D101980A27
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:32:01 +0000 (UTC)
X-FDA: 85558552842.15.E693AD5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 303931C0010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:32:00 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MaTrviFJ;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797633120;
	b=S1B+fBv//3OcMDkGao/cuxDC5L3IACWWb9BcyrIsb9qelxYwl+N/7iQOgrxH9ms5KEznP1
	+XAjYMDCLs/qqHDGZn0qPGwlemYvVuV5hLzRnaOl+l3QOB2VpgP8K+/IfftlQOGcKI427M
	DG9+sXhcpnjQtbvv/d6OT6cKsF5e6MY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797633120;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AbwZf2ZtqKk+93W2OMhHXk9DzQE30bHH6A3udqDd+2Y=;
	b=7Kz+dzlPZJ8mm/UaMN1Zuu7D6g6ZDbRufkR0LglOF/1yVm2HKjWdRm0+LW2UYmsr9ShyWp
	/wGdZ/iHh/zHAdBnSW38UOfBaHzzUzaAGxjDxYe/dA2pOyby550J/Fb0LrZ/N2PHrmGCgT
	EnBh5JPSbW/LYUlH82JOS/ONMkCVTIQ=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MaTrviFJ;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9CF806023E;
	Fri, 18 Dec 2026 22:31:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72FEC1F000D9;
	Fri, 18 Dec 2026 22:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797633119;
	bh=AbwZf2ZtqKk+93W2OMhHXk9DzQE30bHH6A3udqDd+2Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MaTrviFJaqhEGCU9vvJPuZTLElqban4Fah12KUTL+J8IxpYNaZwA9qhs8L+YducL1
	 jelUiWruBX6OCAM4JgS1fjGINzk2wuBd/KQh2Nb5nSiExA0MPpoVPSnba5omkE1Yo1
	 zwVeDVk3K8rRziK0msjgtOEniXEk2xyC/eMss+rhQPEOVBmWyOM7Hbf9LrwuD1nMFN
	 quhdEw5MmdJwIix9Cfx1C+iQkr7KEAX93SOQGJ9adZy34CHVRido49Ku2ElJBiXzlb
	 ZgA5sfYIBrtoiN95NelTfWFHGZxGUM2icf/MElho5B7IujW+z/WevCbkoLw0HSihiQ
	 jvGYa+f27MUqQ==
Message-ID: <sashiko-outbox-278739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 7/9] sched/numa: scan PID-inactive VMAs for promotion
 in combined mode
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
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-7-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
 <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-7-73f0f321026d@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 22:31:55 +0000
X-Stat-Signature: c6f96143nwjikjzsqodhfw7jcbxbz678
X-Rspam-User:
X-Rspamd-Queue-Id: 303931C0010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797633119-639471
X-HE-Meta: U2FsdGVkX1+EUfYKlCVaSrr/cirXEaVSgf60xaLSyB0sLqZtaTL9Mi+rkKYfkBXFBPjPxmfiGnXPGYLKoswYH4FtM9Q2NzCbNhUgU8RUhOywtNXSD4JsLGaEq5rJszxdY/CYBs52Ap3y+W4ksE7sADaqdVqHJFYjA9IFfRc+8GtGa+9VM1iR6IxqcAAMbPOVBut8SkKrPASCi7bu23w7U2tcq7rhJ1CDFtV5txn1qTbuBpB3bFvViMDQqnUdB0+LI0UKN12nQmE5+3/kmUd6cuwAsZM/fAqbglXN8pOU2s/fW2ijhn5m+2ztjbFEZEut+UHz4F69MMUqvplyFsvqgK8uFrre3k5GYLpp+bfviKB7OezTaJdnoNdpTxaQZu5PnDCin2bFt1sAe6l/IvcXbCZWL4m93uLLor1v1bssiw+hJlqIy6tqNJPRxtaqjkqJkSkYxiJZK/InvfkxGsJe3WnA4yossNgVYX0ioJXY8jhLRziR3TJc9wRvRjD42oD3H1X/R11V+pui3r8kYbFU7kBEnm9SPDamxa8IhS3jHojoK+AKqc5uWvxh+kfyzmFHQpHw/SBUCeEYJ/glTzkFV/ReSVqV6SWu/4ToJN4F4dmTA/LMGLQwnqgMenotzJP5eSVb7NAH9d4UQkDOhGgZAIULExiYvY1PTueuECo28A06rcxoA2wvvpwlIFB5lQm4MEnTAs9MPBSUCn68FE6zb6lszOKSKsTxDwodkG44u2SPyMnzehCf0G9nfzy2DwUIuQp3u/BOoZQiKzfDPuaT3Qv9NeNlyIN7PE/eqJ6ZJs8H8Tzi4qKDj45IW+JMOwipAAYOXxOphieN6pKbJ0vFKq4jYUJQQQpzRjuaufW6cX4d+XnFTQA/OI9XCKpToJ+yVSgrx4UlRrctnkzQlOUiD+QFgmyKkxcuzjDpGHZLpCwcGEfLMW12A0hZLD0BH7exl5XAsonkeJFUeTwYDOH
 OYWmWDZS
 MZboZHlTrMOjpZvFCGF8IRJSLVUCWA1N4wbj6vtIGWecftTjZa/nMPESZdFlnLvd8t7Aup/8lGekqvDOXE7tNCzH+ah6Kq10rZuV4uvMVdvrVvhYj85VGefaAYVIb2TyLvao2N5ZiOA8gncxI6AwCkLLNSYhYwzL7IQ9Fzh+S+joPEeRYavvbaofHx+Rdt50WeOUrfMQ1SqykFXLImKgpLQ3wEXVpU1rB0aN1IggzWNnoff65t4IMwmHMK/sIeGY8elHouteCaxPJSWmvhV3An1tuEx4sj6cHjBGmXZQ3Up17v9pSrvbfikgS3BbMRadMijt8jSDOnyp37ppoKk87qEnuRpQ0ju4YYdJCSVAj4gT2WjBU3kPB5q6L6Dfn2C3Gv/YpmBaYVbVkMbqOhxXZAbiZW4aCUjBwBL9eeV4Id/iisMVRjwgng62PdAbV/z1VaUxdj6Srz2O/SfNRAi4FpOgcOfm1fdvd31bwvhrUVzXe8kloKxg3ZePnvbqkL+D5ziak/9RnYxIKXUz9fpu0TzLeQ9RmSK8KbAWDPkoXPndwc04EQuKg82b4RwWGJnDknwpy7EpaRKIcGdZ0xJgBGQNI/bW7MQWxDY4OTNES23Ufj3qzxYb+KGNyTiAMqwnv/zuEnGBsgqA3tsJmCc7UYKANPC09G6PVhO4WNLRuZlumqy+7RE4ktpCxQ7iPyS+V3XJvXYz/T+gxF82JynO2tHlLCJFVoakTQdEsbrR6VzJmLokQe0M+m3i/kG0c8fGTwy2k121YaGTrzeIb0sc7jK3D2rS6MwCyT1B2N9X7iGg665rRd38+Z4XpWznQ38gBuMvb8c7SIwCC6uD68NuZfupmyOw163GkgXsSAcqtSPGCAAuEAI2B3CC2YTAN/aw3Ce8PkTAz+OOthl2RiwxL1VMYr4yfl6uKYhHk/I0j8nXMY2gW/FO15MpmnA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] sched/numa: deferred promo scans advance scan offset past
  retry_pids
- [Medium] sched/numa: resumed deferred scan skips retry_pids or scans
  only tail
- [Medium] sched/numa: read-only file VMAs spuriously set
  vma_pids_skipped
- [Medium] sched/numa: combined-mode promo scans walk and zap inactive
  top-tier VMAs
- [Low] sched/numa: overlapping scan race on promo_only in
  task_numa_work()
- [Low] sched/numa: unmarked prev_promo_scan_seq and numa_scan_seq
  accesses
--

commit 61ef7a9d13a46c92333ddf521e539e02fdc947b1
Author: Gregory Price (Meta) <gourry@gourry.net>

sched/numa: scan PID-inactive VMAs for promotion in combined mode

This commit gives PID-inactive VMAs in combined NUMA balancing and memory
tiering mode one promotion-only scan per sequence, recording completion in
vma->numab_state->prev_promo_scan_seq so placement scanning stays deferred
to the forced pass.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index b097772ab6799..de2de79003f09 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c

[ ... ]

> @@ -4435,7 +4435,8 @@ static void task_numa_work(struct callback_head *wo=
rk)
>  			 * to prevent VMAs being skipped prematurely on the
>  			 * first scan:
>  			 */
> -			 vma->numab_state->prev_scan_seq =3D mm->numa_scan_seq - 1;
> +			vma->numab_state->prev_scan_seq =3D mm->numa_scan_seq - 1;
> +			vma->numab_state->prev_promo_scan_seq =3D mm->numa_scan_seq - 1;
>  		}

[Severity: Low]
Should the accesses to prev_promo_scan_seq and mm->numa_scan_seq here (and
in the check and completion writes below) use READ_ONCE()/WRITE_ONCE()?

task_numa_work() holds only mmap_read_trylock(mm), so concurrent threads can
overlap here and in reset_ptenuma_scan(), which updates mm->numa_scan_seq
with WRITE_ONCE().  This initialization also runs after cmpxchg() has
already published vma->numab_state to other threads, so the unmarked
accesses form data races under KCSAN.

Initializing ptr->prev_promo_scan_seq before cmpxchg() and annotating the
concurrent accesses with READ_ONCE()/WRITE_ONCE() would match promo_only
and reset_ptenuma_scan().

[ ... ]

> @@ -4484,25 +4485,35 @@ static void task_numa_work(struct callback_head *=
work)
>  		 * but track continuation separately from starting a new one.
>  		 *
>  		 * The PID filter must not gate promotion. Tiering-only scans are
> -		 * promotion-only, so do not apply it to them.
> +		 * promotion-only, so do not apply it to them. In combined mode a
> +		 * skipped VMA still gets one promotion-only scan per sequence,
> +		 * and its placement scan is deferred to the forced pass.
>  		 */
>  		placement_due =3D vma_needs_placement_scan(vma);
>  		pid_scan_allowed =3D (tiering && !balancing) || vma_pids_forced ||
>  				   placement_due;
> +		deferred =3D false;
> =20
>  		if (!pid_scan_allowed) {
>  			if (scan_started) {
>  				trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_IGNORE_PID);
>  			} else {
>  				vma_pids_skipped =3D true;
> -				trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_PID_INACTIVE);
> -				continue;
> +				if (!tiering || vma->numab_state->prev_promo_scan_seq =3D=3D
> +						mm->numa_scan_seq) {
> +					trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_PID_INACTIVE);
> +					continue;
> +				}
> +				deferred =3D placement_scan;
> +				placement_scan =3D false;
>  			}
>  		}

[Severity: Medium]
Can read-only file-backed VMAs in combined mode spuriously set
vma_pids_skipped here?

Read-only file VMAs set placement_scan =3D false earlier in task_numa_work(=
),
and their top-tier pages never take NUMA hint faults so placement_due stays
false after the first two sequences.  In combined mode, pid_scan_allowed is
false and the else branch sets vma_pids_skipped =3D true before setting
deferred =3D false and completing prev_scan_seq =3D mm->numa_scan_seq.

That freezes mm->numa_scan_offset advancement past later completed VMAs and
triggers a redundant retry_pids VMA-tree re-walk under mmap_read_lock even
when no VMA was skipped or deferred.  On mid-VMA resumes it also emits a
misleading NUMAB_SKIP_IGNORE_PID trace event.

Checking !placement_scan in pid_scan_allowed would avoid treating
non-deferred read-only file VMAs as skipped.

[Severity: Medium]
Does sending every PID-inactive VMA through change_prot_numa() once per
sequence cause excessive page-table walk and secondary-MMU invalidation
overhead on top-tier DRAM VMAs?

In mm/mprotect.c:change_pud_range(), MMU_NOTIFY_PROTECTION_VMA fires on
every populated PUD before folio_can_map_prot_numa() filters out top-tier
folios, which makes KVM zap guest EPT/NPT entries and flush remote TLBs via
kvm_mmu_notifier_invalidate_range_start() while updating zero host PTEs.
change_pte_range() also takes per-PMD page-table locks and flushes batched
TLB invalidations across every populated PMD.

Because nr_pte_updates =3D=3D 0 does not decrement pages, task_numa_work() =
can
burn the virtpages budget and incur the 32x node_stamp penalty on
PID-inactive top-tier VMAs before reaching the thread's own PID-active
VMAs, and any VMA later picked by retry_pids is walked a second time in the
same sequence.

>  		/* Keep scan policy stable while processing a VMA in chunks. */
> -		if (scan_started && READ_ONCE(vma->numab_state->promo_only))
> +		if (scan_started && READ_ONCE(vma->numab_state->promo_only)) {
> +			deferred =3D placement_scan;
>  			placement_scan =3D false;
> +		}
> =20
>  		WRITE_ONCE(vma->numab_state->promo_only, !placement_scan);

[Severity: Medium]
What happens when a deferred promotion-only scan of a large VMA resumes in a
second scan window?

Window 1 scans [vm_start, mid) promotion-only and saves
mm->numa_scan_offset =3D mid.  When Window 2 resumes with scan_started =3D=
=3D
true, neither the if (scan_started) branch under !pid_scan_allowed nor
this block sets vma_pids_skipped =3D true, and finishing [mid, vm_end)
records prev_promo_scan_seq and clears promo_only while leaving
mm->numa_scan_offset at mid.

If no later VMA sets vma_pids_skipped, retry_pids never runs and the VMA is
starved of placement scans until vma_needs_placement_scan()'s thread-count
fallback.  If a later VMA does trigger retry_pids, the forced pass restarts
from mm->numa_scan_offset (mid), placement-scans only [mid, vm_end), and
marks prev_scan_seq complete for the whole VMA without ever scanning
[vm_start, mid).

[ ... ]

> @@ -4539,8 +4550,15 @@ static void task_numa_work(struct callback_head *w=
ork)
>  		if (end !=3D vma->vm_end)
>  			goto out;
> =20
> -		/* VMA scan is complete, do not scan until next sequence. */
> -		vma->numab_state->prev_scan_seq =3D mm->numa_scan_seq;
> +		/*
> +		 * VMA scan is complete, do not scan until next sequence. A
> +		 * deferred VMA has only been scanned for promotion and stays
> +		 * eligible for the forced pass.
> +		 */
> +		if (deferred)
> +			vma->numab_state->prev_promo_scan_seq =3D mm->numa_scan_seq;
> +		else
> +			vma->numab_state->prev_scan_seq =3D mm->numa_scan_seq;
>  		WRITE_ONCE(vma->numab_state->promo_only, false);

[Severity: Medium]
As reported by Chris Down on v6 [1], can deferred promotion-only scans
still starve east-west placement scans by advancing mm->numa_scan_offset
past retry_pids?

Previously, PID-inactive VMAs executed continue without consuming budget or
advancing start.  Now a deferred VMA runs change_prot_numa(), advancing
start and deducting virtpages (and pages on slow-tier updates); when the
budget runs out mid-VMA (at if (end !=3D vma->vm_end) goto out) or at the e=
nd
of a deferred VMA (the pages <=3D 0 || virtpages <=3D 0 check right below),
task_numa_work() jumps straight to out: without entering retry_pids.

At out:, mm->numa_scan_offset is overwritten with start and local
vma_pids_skipped is discarded.  Because retry_pids and subsequent windows
start from mm->numa_scan_offset, all earlier deferred VMAs become
unreachable for forced placement scans for the rest of the sequence, and
repeat the same behavior on later sequences until mm->numa_scan_seq passes
prev_scan_seq + get_nr_threads(current).

[Severity: Low]
Can overlapping task_numa_work() threads race on vma->numab_state->promo_on=
ly
and prematurely mark prev_scan_seq complete?

Because task_numa_work() holds only mmap_read_trylock(mm), two threads of
the same mm can scan the same VMA concurrently.  Clearing promo_only on
deferred completion without advancing prev_scan_seq lets an overlapping
thread resuming mid-VMA treat the trailing chunk as a full placement scan:

CPU0 (deferred finish)            CPU1 (overlapping resume)
task_numa_work()                  task_numa_work()
  finish [mid, vm_end)              start =3D mid; scan_started =3D true
  prev_promo_scan_seq =3D seq         prev_scan_seq !=3D seq
  promo_only =3D false                promo_only is false -> deferred =3D f=
alse
                                    scan [mid, vm_end) for placement
                                    prev_scan_seq =3D seq  <-- skips head

That locks [vm_start, mid) out of placement scanning for the sequence.
Similarly, overlapping PID-active and PID-inactive threads can overwrite
each other's promo_only flag and either downgrade the rest of an active
placement scan to promotion-only or complete prev_scan_seq after a
promotion-only leading half.

[1] https://lore.kernel.org/r/axovhvtE9jShNrCm@chrisdown.name

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sched-numa=
-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net?part=3D7

