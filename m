Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC743606A31A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 02:29:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=THtaqELA
Received: by kanga.kvack.org (Postfix)
	id AC39A6B05B4; Thu, 10 Dec 2026 21:29:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A99F76B05B5; Thu, 10 Dec 2026 21:29:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9D72B6B05B6; Thu, 10 Dec 2026 21:29:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 743B46B05B4
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 21:29:12 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id CC3021C413A
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:29:11 +0000 (UTC)
X-FDA: 85530120102.27.6798456
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 2ADCE40011
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 02:29:10 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=THtaqELA;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796956150;
	b=nZj8Kz1gtsGHcWhFCyYnXkfqrpQpUNGjv0LGF9uDeY+GBXE/fBVEk+Mfl1IeAMwl0i9VCi
	OAwedYLtzYnMuIjfKvdyDT2Vi6BGApI4VMtLBFHkcoD/XyOHxtHPIf7TgASuakCSBIx72w
	4dp2D1AlzujYrEtF0DeddHkEBZkPhws=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796956150;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ua0XyIcCRkRU+RZMJXW8rWBHaOPPYvZsI50pmUAVp9M=;
	b=vqZ46esshOEHkp/5kiPhFaW1ZCR/3FoV63ZZm293gbC4964u5u69/znhye9qOSndrj/JEI
	nTM3c/fqTkblP1yOvicanVdsLDr1kOD3ZicRNszS8wHf9fb+OEIblDWNTx+zHO8wjlMBjQ
	c9VuPqZMUg8L2crteKBzYh8D3NtJeRA=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=THtaqELA;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B0F68614A1;
	Fri, 11 Dec 2026 02:29:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9480D1F00A04;
	Fri, 11 Dec 2026 02:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796956149;
	bh=Ua0XyIcCRkRU+RZMJXW8rWBHaOPPYvZsI50pmUAVp9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=THtaqELAUaC+JMpvXxvAIDNHv2AXM/wDqpqDmfd/7DaNSEPhh3Qw9QNnmZJsffKlA
	 wy7hSqteSlT4N77GELjrpkMX77vg1Sfdq1xx697VnhvuW6trYRbPuJSIdiTcnYTY3I
	 huO/7rEWk5bnFSMLzey8cGJjjXFJpNZx0LnGnZeEvALX1Z5MEj20YhWr3+E9kBXVIL
	 7V9k6ikXfX+Lq4n+FDNYjb2xpDhtpIOWClV7Bd/93KFzo0Q14GbD/eUGMxPw+9wsVB
	 dqs2HB1iMh9lZP6SWETXBP9LXj/cBCZVZMYv3u32BLZojUp+DnHa7jNEgQs3R4MagU
	 Ir/YUUwyAItGg==
Message-ID: <sashiko-outbox-262374@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/8] sched/numa: scan read-only file mappings in
 tiering mode
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, linux-mm@kvack.org
Cc: kernel-team@meta.com, david@kernel.org, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, vincent.guittot@linaro.org, dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, ziy@nvidia.com, baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com, dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev, usama.arif@linux.dev, kas@kernel.org, akpm@linux-foundation.org, joshua.hahnjy@gmail.com, rakie.kim@sk.com, ying.huang@linux.alibaba.com, matthew.brost@intel.com, byungchul@sk.com, apopple@nvidia.com, ljs@kernel.org, surenb@google.com, shakeel.butt@linux.dev, pfalcato@suse.de, jannh@google.com, shy828301@gmail.com, hannes@cmpxchg.org, yu.c.chen@intel.com, yujie.liu@intel.com, raghavendra.kt@amd.com
In-Reply-To: <20261210022805.3519876-4-gourry@gourry.net>
References: <20261210022805.3519876-1-gourry@gourry.net>
 <20261210022805.3519876-4-gourry@gourry.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 02:29:07 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 2ADCE40011
X-Rspam-User:
X-Stat-Signature: 4x3wnut1phbdqaw639nfwqc9edz9fsdx
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796956150-843240
X-HE-Meta: U2FsdGVkX1/LUNjaC10L7FjiZi7vEe+rPEDqohFI8TCY7C0Az0tyayXStfZFraMpZrNNjHz1/psd2TYzPT7bz560vxEoyPTjvlkN1A2v42/8TnA2z8nxNGPTaXlJ89J0kNJZ4HvjeaGqiiaJSBp58iT6jIbZh0GkI+J4L+HSGw005VKUE1GCphTZyzgkQ89188mjT2ra7mK7ZKkAd9SkhIIpSMH+QJdTpuA/m+vPFLZPwhJJLHskO5bB/CYfv6ImpmsHiBkf4nxQyCOCwIOaHqyy0i6zSYrAWw7bLH/i0qMnFAWALiuO5EovobUaU1Zd9DmwpZR+FkGcny74o7trKpv61Ks8I/eaMUx+kvv8rSly7jdBB/BOsaTmXkDZMK0/jfHOPi0MDMo8jSCNRlnwRdBeeSvLn/54LyA0veKCIXSavDT1SGCxRLZ3lv9m2iGJikXxTniMBkV7oA0okqZ31Zdto9LfaIBtJJONLNNOYqTpA0B0yJlMgKJb838HWj+E8+898sdOuSk/qQ7GmDPcvvVBXm2+Y9p+rIw1jB8+/BVM9MCk8f68qklW4myUKNqy4cGoGof7Qify7guuBBOLMAwnTxSRZ7IFKdyQrG5fM/ShYY31NeXPSKm3sbZxwYlzz2pFj7jdb1FA2+bfrt38/smbG3gH8/w6dnxUyTfzuknqmpkQfmPVXqQn1tTPIW23n5SL84GcKJxpBGxOUsCA2W795q1LJOiWQYGf5bDLWD87az/edX/oE9hDur20jplzGUqdZbL+mrboagcaGfaKDScBVahz6HmfUMkk0cozrflL3vzsRyj0nh4W+DIGRo1CxBiPDIRie2oGbNlGUMn2RchZEmMst0fWuPJ6hwXH/7r3inybT1HwS8JFlbMFT/INwpuK/Px6bvJ4qwOhEKzyvGpROtr4HSa1Luprx25avUanw3pLBbD4Je7xak0DWF3fqt1iLPvReF99CPWbr8Y
 v/ZnS+gC
 1zgxKZDdkkOqvrWKNCnMCPTi7pOq7o5QO2KWpnx1mIO83pzhCK7g06QYgwEkJLN0rpr4SbfiyL6eTRv6UggjPGXbI5qRGO6ZrBVEE/9RmgCQKAp+ze8ylzs5dMGhpj5zkqvnlQt//+KuQLZsvzP40ju2l9p55CSRkReuWQIy/3cMcMuMRgVVFGdNsRpdO0JMcRODxW34EOHQfhRvOl56cCiYxteVIs4RrKO/SGAohg0OS7wzW9YX+ypIDyhnJXkh1Kyhvsou3ITH2944sGJFLnRczaGaULBFFjMHvqUwr1RFrLw53cyO8j3yZN5upn5vrfn2syKJLIm0h9k5ZnaxUYUGiAKa1iDzy0QhVjmHCAd4qQ54zCLP3s0QnNfnq7ZFA12ZjTC4dOuu5V1Jxxgrj0jE+4D6ljMJoTcrW5DOEVYL2jeH94ej8JK1X6Gr5F6OTQoXUmULmkSqC3UrnszpYOrNCbhI2sPXa1mWWYT6QPh+YxoKZfbieksQnnRxwKLMRGhbVXcKJYqF/XXQNrcbU037vRhoBIPce7zuhplVzm0iPZiz+xgqhWlkLjEinneKciohqxYFj6DTbVFOCCDFjunQi+cGyM3PvWgQwLTQZ4bHgab/vfc9UhuKLR7ioqvw2o9P16mgy+jOy46q4rAQBcFVi1M1hIgSIjZ2EgjDE29w293AAnhuP41I/X8q/Vx92WqixA7mjDRFi9rOIF2n23d1BEnN/sLtKslWGdWe6YZNg/nVSTBEJzCLxXsluK56CtyTBkTthxTkjdDHIY9otOb+uv1Wo2vD59BszcItE3A2Dtm5PppoyHa6VVsOSndEHcP5RLt29njzwxdFgzcEHVSSGcjDkIGVr0r6hJMJpCy+nrkxYSM2vz30yk6JCZj6jB6YCCn0dJVO9OrA8pbv1+Z/7p18Wg4qasbMX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] sched/numa: missing early return in task_numa_work() when no
  mode bits set
--

commit fb9ec921b685ab31d6b9cbf0499005ba820a2deb
Author: Gregory Price (Meta) <gourry@gourry.net>

sched/numa: scan read-only file mappings in tiering mode

This commit allows task_numa_work() to perform promotion-only NUMA hinting
scans on read-only file-backed VMAs when memory tiering is enabled, while
keeping east-west placement scans disabled for those mappings.

> diff --git a/kernel/sched/fair.c b/kernel/sched/fair.c
> index e859b4e5a78be..18b77a31c1bef 100644
> --- a/kernel/sched/fair.c
> +++ b/kernel/sched/fair.c
> @@ -4280,22 +4280,21 @@ static bool vma_is_accessed(struct mm_struct *mm,=
 struct vm_area_struct *vma)
>  static void task_numa_work(struct callback_head *work)
>  {
>  	const unsigned int numab_mode =3D READ_ONCE(sysctl_numa_balancing_mode);
> +	const bool tiering =3D numab_mode & NUMA_BALANCING_MEMORY_TIERING;
>  	const bool balancing =3D numab_mode & NUMA_BALANCING_NORMAL;

[ ... ]

> @@ -4383,13 +4382,22 @@ static void task_numa_work(struct callback_head *=
work)
>  		}
> =20
>  		/*
> -		 * Shared library pages mapped by multiple processes are not
> -		 * migrated as it is expected they are cache replicated. Avoid
> -		 * hinting faults in read-only file-backed mappings or the vDSO
> -		 * as migrating the pages will be of marginal benefit.
> +		 * Shared library pages mapped by multiple processes are limited
> +		 * to south->north migrations as it is expected they are cache
> +		 * replicated. The benefit of east-west migration in this case
> +		 * is at best marginal and may be harmful due to TLB/cache
> +		 * invalidation.
> +		 *
> +		 * Allow promotion as a cold page incurring many cache-misses
> +		 * under cache pressure can drive considerable bandwidth.
>  		 */
> -		if (!vma->vm_mm ||
> -		    (vma->vm_file && (vma->vm_flags & (VM_READ|VM_WRITE)) =3D=3D (VM_R=
EAD))) {
> +		placement_scan =3D balancing;
> +		if (placement_scan && vma->vm_file) {
> +			if ((vma->vm_flags & (VM_READ | VM_WRITE)) =3D=3D VM_READ)
> +				placement_scan =3D false;
> +		}
> +
> +		if (!vma->vm_mm || (!placement_scan && !tiering)) {
>  			trace_sched_skip_vma_numa(mm, vma, NUMAB_SKIP_SHARED_RO);
>  			continue;
>  		}

[Severity: Low]
Can task_numa_work() reach this loop with both balancing and tiering false?

This happens if kernel.numa_balancing is disabled after task_tick_numa()
queues numa_work.  task_numa_work() then still takes mmap_read_trylock(mm),
walks every VMA, emits false NUMAB_SKIP_SHARED_RO trace events for writable
and anonymous VMAs, and calls reset_ptenuma_scan(p) at the end.

Returning early when !balancing && !tiering right after resetting
work->next =3D work would avoid the extra VMA walk and bogus trace events.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210022805.3519=
876-1-gourry@gourry.net?part=3D3

