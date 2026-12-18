Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8DB2606A686
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 22:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NP1Da7kh
Received: by kanga.kvack.org (Postfix)
	id 71DEB6B0644; Fri, 18 Dec 2026 17:31:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6A8CC6B0645; Fri, 18 Dec 2026 17:31:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 597556B0646; Fri, 18 Dec 2026 17:31:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 2F2CF6B0644
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 17:31:59 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 718A41209EB
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:31:58 +0000 (UTC)
X-FDA: 85558552716.09.EAE6181
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf09.hostedemail.com (Postfix) with ESMTP id BDFC6140013
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 22:31:56 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NP1Da7kh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797633116;
	b=dufe5OsrPxJB+/6kPCgC0a6oS4M9PNzSK3po++NGcnw/Ta3wDesyOoeCwMRfq83X79/Bmv
	retLu4+Ab6U408he8uiXMsOYh8dsz3kvRheXkONjbPkXVl/lorMMfDK98Izc8w6roPk55X
	fHsFcIZucAriGaWrqNx6dQrN7wZKe6Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797633116;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z6cGimrI9FyeasUfdTFOhUoShyZgn6v6tefgUfgj5MI=;
	b=F1/ZLQlyyUGtIR1k7cDJOdvJ64HVbRdhV0FIcqTF6TT0NrmMCCkRqcVUbsIhnMBfv5Zg0R
	/jhQBfl2y60SMmo4SuaQ6RsvY8oXymgRUAL2bLHqW+P+4kKrKetQ20DIik3ewbeXtn/qnJ
	U6knQ2pJSPRZWT/xWGuMyK4HDLd7C/A=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NP1Da7kh;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id CE9F241B4A;
	Fri, 18 Dec 2026 22:31:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC9E71F000D9;
	Fri, 18 Dec 2026 22:31:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797633115;
	bh=Z6cGimrI9FyeasUfdTFOhUoShyZgn6v6tefgUfgj5MI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NP1Da7khzidYyHiCNBObC8tA/TGLv0pSlKxj/wKIGLsVp2xw6GUU8kGea2Yt9eSEu
	 1IOtbiL6ZImZuUbfDFVRzeR6pgVqhWtJrnO+mLboUHB23f2Luz2KM2DScguW1KVJRa
	 vdlhqRHsiwBmxyUI8PiFockDVJW8c5NjFJU3NW1qq+hJrStRiB7nfZUBniBiSo6qZU
	 qopsW+aDJObZkE0nJW3aAjHYhohQSe72c6BjsEhKCpo39MywjPfeCMcCotAcSqoDX6
	 BtA8MTjVA+D0JZ7BiSap+iZg91GZhPTPGqVqJK5SSNr37s49Fas0/TNaUqOP0y6Q+4
	 vlkR/HdKRInpg==
Message-ID: <sashiko-outbox-278738@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 6/9] sched/numa: scan PID-inactive VMAs for promotion
 in tiering mode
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
In-Reply-To: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-6-73f0f321026d@gourry.net>
References: <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net>
 <20261217-sched-numa-stop-vma-scan-filters-from-ga-v7-6-73f0f321026d@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 18 Dec 2026 22:31:53 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: BDFC6140013
X-Stat-Signature: oko6zu8h4pzjd5e84qprqpxwtm1a8hah
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797633116-749584
X-HE-Meta: U2FsdGVkX1/gOLG1sWAvyrRaqT1XW/dD1NQy3A4xErGKyh+Lgrzk32fJPffTSxhbo4VGMyeZToZlJUvo2ysISJwFsCGdWvGPb0EIuPR4UO6wCFfz7fBj+hFCNYGQU9aL0VdBr3VynH3Rqu9LPLIGMnYRGCIeUwmHEgQd8bWvb246DKvV3mIc7BL58/LVBpmeimIINHemvgcJH5lrdYBa7EHdtdeM6Xc5Y3CwwJIzUOhpao17Xu4a93H9vxaqEKJz8Vj9FubXa9MX7q+RnSdyeemjSbyo/AnF6zPzy48ow42gTIMpLF4k3Ovdm7cGlCNnpdCHSxLT70gaZ4KOTEC0/wD2l5yE90meRtaA+Yyk4zl/RbcaNR4Cxm14dHX2SHkGVx/7+KVdr4VhBV5dz+fpfh/+NDdQ/22Ma1Ryi06NmwvGaRVzFJO4RbuUxLYjBn/CyPicTDUFyGWO4J7do9SP/badJcxpX70tKmNHsSxrTF956keiRtL/Ae95we/1ebJQUHFPuHDrG0qbadng4/gLtsSy7fchfhBqDws9soyMlOzXMh/5EQ4UaShqAF1jJi46Sd7sdiZa8ChXEw3Aflgpkkyq7RZHiOHwFtvD5NG5DjM0avbp1OW5stAO3lgffpk8peU81CCnIDdq63ihmDUiO7166si0JYBQvSCOvfF7L9ZyMvAwPeobllqL4yT4+1RcAa3ICm09+vjBCdLglLrc30Deas2fkQzOW0NpRIbB0B3X79ADMo+Ka0Dmb7Nua6FW9WWzucQPL4rXfzBnKC0KfCEnv7Fg6+WUZaZF74z0VD2qBkfkL1SBYXjqUeXbn9xEJpc8bQ8J415SXc9SuvhfjaFwRIk/esh6fZHkWotWW9vA2/eDUPhD7uG/ZW2BBygY52TKYvTidvEk7/IwAaCb6aNoSEMDSXxozgAcoIcYTWH/au6BnxfQV7f8/rhK3JguGI6eSu/Bon2IOBaSFHa
 p5XTOxWO
 kRx3as6IXRss/k9jRZMQSxjgaXz4QVmwaDjXgrRLEZKyjQ9gAY7j3J2YWBl5c9tFGSlNtDJjqgrgA7jWNk+qy2EjdA/rachiynNdiB8hKJfYefPMGEKnM1Ka2W5jRt9jvVXVJQgcuPwnaT/E628WShTJ7Q2ntnTTDQJYtP8t6mZr/CV3nDmY1v74VLvvHqiJjC/V6IdiZ0oVkw8G8ddDDRdtMcRsP7UwZm0u1XYsQS8SLgwNIa6Z5m8J4fhcN5yPGHcXoNZeNlDtFyM42S+OFxSRx+05k5UclSGR6dLdutC/8pSBmMb4b/gTnL88W6vGS6urGxY84kcy1llMi97vt0/JgNAlJh107tA/Xfb1Y/IiJkR2cxkUX7VmGCSuDOVZZnPH3lKq7TCKOXEHpqAVjaxQRr9UWJLKyNxsAXxUs5YwWCS6UfsYr6uSff4zgElZfIWBjF4oAy/mabe54e70IKWx3QmcSlJ8aQrSOF1+7IgcL6BJNHT9JhL5SNCyWrKrLhJ406inPCQ0sZxyjXLEatAOSlU340md8ABA/4hrkgqJbNxHTgnMyLEe9QiLJhr+bydRAMa94v19u6lUlqvqSfKpkxR+P4A+7T3xxCLpC1p0PS9bWYNYIdgPrr+oThvT02aOyOOtdxuEwWDy3KlYzcnDEEjGQ2bk5LUdTPiC9zTu6cmcioplMp/qrzokE4nrSsz5tmg3cF5gRQBSsCLvyTNX+a4tUn1fs1zTadgjO3G+BeVidSWjajsxAA1CJnQ18EvRC1P6EGjdP/sF6ycSQ9y56QNZZbeCpPOMSg0jzNP9yLm1RXp8NB/Oib84SzPb9NEgO07uvtbjSpo0UDmoMb1kwWJ5hkTWLJl0bi+4putRuSx0AFPeq20cjbjrXeiojpFB+xTsUxDTYardZWK80n66GdiLHx5Gz8A9FaRbSdRzj0+k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched/numa: task_numa_work() gates PID-filter bypass on
  tiering-only mode
--

commit b8c18a8a2d8b57412aa5043c32d614d7fdd27f55
Author: Gregory Price (Meta) <gourry@gourry.net>

sched/numa: scan PID-inactive VMAs for promotion in tiering mode

This commit bypasses the PID-activity filter in task_numa_work() when
memory tiering is enabled without normal NUMA balancing, so promotion-only
scans do not skip PID-inactive VMAs.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 35819f566534e..b097772ab6799 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -4482,9 +4482,13 @@ static void task_numa_work(struct callback_head *w=
ork)
>  		 * Do not scan the VMA if a task has not accessed it, unless no other
>  		 * VMA candidate exists. If a scan is already in-progress, finish it,
>  		 * but track continuation separately from starting a new one.
> +		 *
> +		 * The PID filter must not gate promotion. Tiering-only scans are
> +		 * promotion-only, so do not apply it to them.
>  		 */
>  		placement_due =3D vma_needs_placement_scan(vma);
> -		pid_scan_allowed =3D vma_pids_forced || placement_due;
> +		pid_scan_allowed =3D (tiering && !balancing) || vma_pids_forced ||
> +				   placement_due;
> =20
>  		if (!pid_scan_allowed) {
>  			if (scan_started) {

[Severity: Low]
Should pid_scan_allowed check !placement_scan instead of
(tiering && !balancing)?

Earlier in task_numa_work(), placement_scan is cleared for read-only
file-backed VMAs in combined mode, and (!placement_scan && !tiering) VMAs
are already skipped.  So !placement_scan holds if and only if the VMA is
promotion-only under tiering.

With (tiering && !balancing), PID-inactive read-only file VMAs in combined
mode still enter the !pid_scan_allowed branch and set
vma_pids_skipped =3D true, even though they are never eligible for placement
scans.

Even after commit "sched/numa: scan PID-inactive VMAs for promotion in
combined mode" scans them immediately, vma_pids_skipped =3D true still stops
mm->numa_scan_offset from advancing past completed VMAs and triggers an
unnecessary retry_pids re-walk under mmap_read_lock.

Resumed multi-window scans of these VMAs also emit spurious
NUMAB_SKIP_IGNORE_PID trace events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-sched-numa=
-stop-vma-scan-filters-from-ga-v7-0-73f0f321026d@gourry.net?part=3D6

