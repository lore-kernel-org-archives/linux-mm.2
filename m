Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BAA87606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 02:29:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EJX25AZA
Received: by kanga.kvack.org (Postfix)
	id AC2446B05B5; Thu, 10 Dec 2026 21:29:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A9A6D6B05B6; Thu, 10 Dec 2026 21:29:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D7586B05B7; Thu, 10 Dec 2026 21:29:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 052C26B05B5
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:29:14 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 7933C1208AE
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:29:14 +0000 (UTC)
X-FDA: 85530120228.18.B8670A4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id BE51D100009
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:29:12 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EJX25AZA;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796956152;
	b=JTUkiuKHOf+CTjRWvGcBSaA6zL7wwlIBKjoDsOZlqaPLuG7xrHWxtHdTysKVoMVDQJPyCQ
	qSGLPYExo0g3mMr/QTlklJAG1cFnmFaYm2QUWssZcRCR1Z2feFQ8h9G+O01I4gIdSW47cq
	AwzYAg9Udv47q+eNEJ1m32I3sQOSz/Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796956152;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=03TcthrPTqREjm/NSgV4Hd0Tl1ZrrRMAAHFr6Fxp13o=;
	b=FH/fIY9uUuvLvi58Wj2ttawWQCj1tWpt7Uj0wxjFjPqJqnzfthur6QlMe6D8gkh/VBrsIg
	4FysPANVHwXXqNoSU1+wh+d3CnHKMIQg8eAbVpzpiXbEnm4JD0mERmR2SAAmeQ8y/YXj0Y
	w5qIK0DJr6235qBeeiShuCAqs6kL1ms=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EJX25AZA;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D60334073B;
	Fri, 11 Dec 2026 02:29:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA4361F0092B;
	Fri, 11 Dec 2026 02:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796956151;
	bh=03TcthrPTqREjm/NSgV4Hd0Tl1ZrrRMAAHFr6Fxp13o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EJX25AZASFrdz1wc8iCgsCzbzqDsEr0khgJjsONrzgA/9TxECxRvCARt3uTkIN3mm
	 T8lZhWiH6ImYWmiKc5aI1AGrtZNOvNCyrxasIr8KGz2oinKR3W9vOCJeY+WSMs1BFM
	 fZQPznNFfTwx7mjL/hWO5cAoiIsQt3Mqh/8q9aLdnjpo5Mpf5Zn3/8ytDrVYV116FZ
	 ko79bnNQmffdFY10VGCvr8wrINnWu/cGEJv+Q+9y38ULdKXWivNgPnYdVb0ftMeUWK
	 4nZVCegyWbGGkcKwsjTcOqCiZoVot6P0SiUyf2mbXPGyZlnM2987G22W3mxB1OXkdV
	 TQyPBflctmPTA==
Message-ID: <sashiko-outbox-262376@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 5/8] sched/numa: separate VMA placement from scan
 continuation
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, linux-mm@kvack.org
Cc: kernel-team@meta.com, david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org, joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com, matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com, ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org, yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com
In-Reply-To: <20261210022805.3519876-6-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-6-gourry@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:29:09 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: BE51D100009
X-Stat-Signature: kouqbeszhn1zjrtfd7ixxbudjr84um1d
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796956152-48080
X-HE-Meta: U2FsdGVkX19hDnaiELjvtJto/aBz5+sGcdD1XFsMTkaq+T/2Dw4Gpbt1ZFg9Hr0CaBdnpASInF9QXqp9P7kM7+4yGHd49m/BRiXxfcD5fd2/N3f8RrTqeI/CnwK/IQbhtzikkB3mJ/QaSIafAclUACXroigTrwjCzqQJ5z5LlEWbgfIJg+dG7K21pRezL5MCbuc0t4QtAgDtrXuvCnhiceZd26mAGjCeRw+CD9WYjzEHLhG4jLmUJMsTsHqwccVgNNCI3MDNG1/iXmn/v35blq8ARgp6S3ctvrm3nXJtayuIJZyfwNP29+N61sR8NXNjPqRu4HjjeRTsb77JmyGYMHI2Gr1cPeSxS8eZGgLRyL8EvCCYCc1MgH7SbWkNDKDHFQNkf+8GfhTVBym2himis6F1+T3XoF4j6xfsyHcBnftP65uQbI89gTzA9gZ4BxaFoEU9B95Z3hoOTT32VVpEVGctHLW09b8Z0URbH5V92u7gdd5exmAOUcKYJ/ns3Q7H198EyGF3peJwj6SKq2WEkU+MFeBqLshZOQbFDi4SpVjSGrkkkqDcth7r2FtdOCi8RYHaH9hVrPFZKGFKGLPeYr+3UkF3P5kjUkT81eKYLUwkTyakeEXL33hUbuafsh9ZsBYpull3VpRi2mXPXU+ILD9becbm4uucjFgMvwrrvbGjEb523/ZObJ+L+GVsYg5PXPTLarIyH7HOJgtIuvmvliHcIbNh/4c5JJF9DjF5VZ38T1Q9f3/W3gPKdKlNQbwR9RYsuHmW1yTznOEExkyHaosx72Tgnk7HNOb05BNuW3yFS08HLuh4zqgRL4DFGBsGkmeABQ4lRAuFFXDNw5+WGgttELg0z/YBao/MvNRWay6ZTU7XGt+HsexxMQIgAed2Zx9u3kLiP5u+rMnxNkiacGsLqKcWh7jgrGiZ0ekF8Srz2w+MiQktmZhcSQjgpNQiR6CLpffMCpDMKhXNPyL
 hZS+TJpK
 wnAq5CPx4bw/lE0Xo5U4yuYRoBxd47Ultp02o7NZJ1z+TgDUWBUzKVMhF0eMYzSAfir4SgXNM97V+K3qqTu1J853z2SbNEwf7I8zrwaPm1P5CrvGa2QIa2kZ/y1Rxj/RaSu9Q+46/II3KEHQz/95KLTVMgVTtiwwsQcjlD3Bf3RtaSJH5aZVLAWoki0gnxKGgGvPoqo7pA9VeIfzYbK0InYstvEVh1lCJ3p7ZJ/rCjNIW6iat2Ksb373tE87gs2eWMN4oOOeI3ewwoDvJwqePGWJ3/lpMxz5brQMZr8UKCLvpucjZyuWSPYeK/Enm3IyNNf/dxcDH1iB3B0fciX9VBX0OHD8I5OlqSuMJbCkIT6ZHmjdmwmLHOL20WWxUB+MjKqpmuF+/QZ+60/eh8WJqjqAyyLksOyeXzuPE24v5F8/CIfYlvwee/Jivwwt8pjWpgNs5U23TD5E8TrM4CtwYKm4J7tO8pnrq3o9K+YZENlqxfONPxRnD2qj0LaF3u2AphvZG0tsVutmteVM2CL64AmUHMa+5INisNhFJpCmL7n2Db83B8yoJJ3mbOwsiACq5JQzZRA8Wr1sSZqo5Z5F5PhwKCRxe/oxAeZH/Wi0Rid1M2Vwg5yPk5b0p84Qb0b7A0xmnyvRp1JVgY5IqUsJX6zYo7FbRvqKj68U+J4MktVtmaXOo59qkdRAgWipVdbQY93Pmc86cPkVk1i5STFZ5CkhkFQL08Na8Vbrw+lvHws1wkIy2bLfMVtj95PzblU7WOjWKkDBHQHSWdVI2z6U6V6BfTFsr2fddlQwmIsGqMPZfVRm50R1xTvFPuTpwV/HjuwjC+o8k1bI5CyLwm3ngxUCb2s8n2f85gB5iK8nKQWnXBSgsL7h484x9IpWoZHSmEEOjTPdZRvlN1GBArgdKPhGf3XlcEeYME8T9s/GF1sZmC7w=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched/numa: data race on promo_only and scan_started in
  task_numa_work()
--

commit 75a060b5e7e849d6a68aeaf90f1dc90b679a7953
Author: Gregory Price (Meta) <gourry@gourry.net>

sched/numa: separate VMA placement from scan continuation

This commit renames vma_is_accessed() to vma_needs_placement_scan(),
moves scan-continuation handling into task_numa_work(), and adds
promo_only to struct vma_numab_state to keep an in-progress VMA scan's
policy stable across scan windows.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index 45c1e5990420d..7cd8a667f1948 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c

[ ... ]

> @@ -4468,15 +4461,29 @@ static void task_numa_work(struct callback_head *=
work)
>  		}
> =20
>  		/*
> -		 * Do not scan the VMA if task has not accessed it, unless no other
> -		 * VMA candidate exists.
> +		 * Do not scan the VMA if a task has not accessed it, unless no other
> +		 * VMA candidate exists. If a scan is already in-progress, finish it,
> +		 * but track continuation separately from starting a new one.
>  		 */
> -		if (!vma_pids_forced && !vma_is_accessed(mm, vma)) {
> -			vma_pids_skipped =3D true;
> -			trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_PID_INACTIVE);
> -			continue;
> +		placement_due =3D vma_needs_placement_scan(vma);
> +		scan_started =3D mm->numa_scan_offset > vma->vm_start;
> +		pid_scan_allowed =3D vma_pids_forced || placement_due;
> +
> +		if (!pid_scan_allowed) {
> +			if (scan_started) {
> +				trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_IGNORE_PID);
> +			} else {
> +				vma_pids_skipped =3D true;
> +				trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_PID_INACTIVE);
> +				continue;
> +			}
>  		}
> =20
> +		/* Keep scan policy stable while processing a VMA in chunks. */
> +		if (scan_started && vma->numab_state->promo_only)
> +			placement_scan =3D false;
> +
> +		vma->numab_state->promo_only =3D !placement_scan;
>  		cp_flags =3D MM_CP_PROT_NUMA;
>  		if (!placement_scan)
>  			cp_flags |=3D MM_CP_PROT_NUMA_PROMO_ONLY;
> @@ -4513,6 +4520,7 @@ static void task_numa_work(struct callback_head *wo=
rk)
> =20
>  		/* VMA scan is complete, do not scan until next sequence. */
>  		vma->numab_state->prev_scan_seq =3D mm->numa_scan_seq;
> +		vma->numab_state->promo_only =3D false;

[Severity: Low]
Can concurrent task_numa_work() threads race on vma->numab_state->promo_only
and mm->numa_scan_offset here?

task_numa_work() only holds mmap_read_trylock(mm), and
try_cmpxchg(&mm->numa_next_scan, ...) only spaces out scan starts by
p->numa_scan_period.  If one thread spends longer than p->numa_scan_period
in change_prot_numa() or cond_resched(), another thread of the same mm can
enter the VMA scan loop concurrently:

CPU0                                CPU1
task_numa_work()
  mmap_read_trylock(mm)
  ...
  cond_resched()
                                    task_numa_work()
                                      mmap_read_trylock(mm)
                                      /* skips VMA2, scans VMA3 */
                                      mm->numa_scan_offset =3D start
  /* visits VMA2 at vm_start */
  scan_started =3D
    mm->numa_scan_offset > vm_start  <-- spuriously true (past vm_end)
  vma->numab_state->promo_only       <-- data race on plain load/store

The unmarked loads and stores on vma->numab_state->promo_only (and
mm->numa_scan_offset) trigger KCSAN data races and can clobber an
in-progress scan's policy when one thread clears promo_only on completion
while another sets it.

In addition, checking shared mm->numa_scan_offset > vma->vm_start without
an upper bound makes scan_started spuriously true when a concurrent thread
has advanced mm->numa_scan_offset past vma->vm_end.  That bypasses PID
filtering, and in commit "sched/numa: scan PID-inactive VMAs for promotion"
it causes a PID-inactive VMA to take the scan_started branch and run a full
placement scan instead of a promotion-only scan.

Using READ_ONCE()/WRITE_ONCE() on promo_only and mm->numa_scan_offset, and
computing scan_started from the thread-local start cursor
(start > vma->vm_start), would avoid both the data races and the out-of-VMA
scan_started check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210022805.3519=
876-1-gourry@gourry.net?part=3D5

