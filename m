Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 26418606A32C
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 13:17:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HsQGnQx7
Received: by kanga.kvack.org (Postfix)
	id 438396B05BC; Tue, 15 Dec 2026 08:17:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3C1A86B05BE; Tue, 15 Dec 2026 08:17:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 264AF6B05BF; Tue, 15 Dec 2026 08:17:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B51E96B05BC
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:17:08 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3949AC06FA
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:17:08 +0000 (UTC)
X-FDA: 85546268136.18.7216EA7
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 862B6180016
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:17:06 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HsQGnQx7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of frederic@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=frederic@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797340626;
	b=qozhl76Ws1froFGJrTmpo7RsyQRND9/uSGouYAYJWublSgEBia/s7Zfkwkf9P1hhEFirxT
	3YbtceXNRxNvWdSQpZSJ/AFOSRmJh4alVgCnRNDOYzi8/WRZUDYuvI5Z/hgSwTcE/Y3gAS
	LY/sDWqtrR8DKzvTQBcxUHDZDJ3XUf0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797340626;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WRbh0o/+UkeB6iUebF3/5nsVK4/Vy5Je7WwwM4/FMQI=;
	b=7TALRG3JbP1qV3p4BXHFPBXQ+qXZtyWGpqX95cF3p2Tw7MI1ObHlxlj4i78R4E+nVRtpK9
	7F/WyMJjiG08PPTL7ScvlBaTqfVUd5xDddfIPKmX8f40fR6axatxqgNQ0Sg9MEUpT2d+c5
	hLrYMOoXejc1kUAC7ijBXKvpN0W9nfc=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HsQGnQx7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of frederic@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=frederic@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8B6A345719;
	Tue, 15 Dec 2026 13:17:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAE3D1F0156C;
	Tue, 15 Dec 2026 13:17:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797340625;
	bh=WRbh0o/+UkeB6iUebF3/5nsVK4/Vy5Je7WwwM4/FMQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HsQGnQx7PUjQaN8atNzKHvYQT+VvE+N/b2sEckpR5wjHj29gVKjyT38ezJszEd53k
	 1McpCkm7EGfPcYMtamF6y00xiJe4Gks22DaF+wSgFtUVKI/hfthxSpTmWQaJMMLTiW
	 YQACYrJTLAzR1q8GPyi3leF0BZiYQVoTJ0DMRVvGW8qaD1xo5Az+r2a+CpbR6UFuZA
	 NVodCc59cYTJi/AQ4+uhrz4L0nj+ho90nvk8b9oDaziLvdujQPUitjZFmOFRv4x+5k
	 WAUKKHKQWt2oHk3NtHk8LOlWmEE/iMXVlZy18c4C8WL1UI3EkzLfkX48+EElf4DqpF
	 WqMieveye2nBg==
Date: Tue, 15 Dec 2026 14:17:02 +0100
From: Frederic Weisbecker <frederic@kernel.org>
To: Keisuke Nishimura <keisuke.nishimura@inria.fr>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>, Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Wanpeng Li <wanpeng.li@hotmail.com>,
	Thomas Gleixner <tglx@kernel.org>, Rik van Riel <riel@redhat.com>,
	Frederic Weisbecker <fweisbec@gmail.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] sched/cputime: Fix leaked and duplicated vtime at switch
 and fork
Message-ID: <ayE9zh6vO4_Kd-4l@localhost.localdomain>
References: <20261210144948.361872-1-keisuke.nishimura@inria.fr>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210144948.361872-1-keisuke.nishimura@inria.fr>
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: d5dpcoxqj7ot8phpaw61t5z3jsyi9714
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 862B6180016
X-HE-Tag: 1797340626-536078
X-HE-Meta: U2FsdGVkX19+ai4tzrny1nMoVXW88r1+ljUj5aK8/33IypS7KSx78d6VWIduM8uVDDZugr4o7rIEThNK+IMzvzGVbkmOBRzESPRrHhksXrckdE8EmTp4X2lthqwQQwsOCpxwsi1QPz2PIEhfpRyePYZGnnx+aRstUXUVko1l9WRJCPMLQSNaIVgaA3nHDmzchB5k9xY8/7+jWnxTeSPRmfU5qr/iORyIr5V/xFV+RPMc1Jo/T93FIrXGTsMJpEYMrARfEwHGiGfpYwsTWYj8VS3DGUbCXPa+HFm4e7tryB8yFB3saNtxL0755FP2kbX/yVROVLcjjJexlBCW4Q0DfDM6A+LWdQRHxkYaYhjgdZBNk4ogcaa2eOqQno3NTDLFajsHq6cfh2/LPiakQzaLFht6t3VlUoWa6kGrHZRmYnM/ezBTTdiohPAh2qvILfoISRDIy9DwMZxls7qmH7XsiGcY+z4GJJBhgVjIaskX58r2FwEkhvLq9U5YRtaV0Rvr3Ukj0eSLheUnhj7K1fBaXcIPTLK/jWXWBcUuSYKFhqm/whV82R0RKtLO9Zk3tCdQFb0L14lGsTcxQRxndb+LwbHxxNjQf5R1JBBlkwdLnUWCRXvoKb0ryRn7gpUfmyRKlpbHr0zzsQKx4VcyZ+obIeJOvBl0Qm944nGHYQsexU3FoU8L+QH0I+kDu5AyiRFEcJp0gSYF7LQdqwftrzmP13Jz5vHM7R7laTISQYyWra8PMQtocVYoc2OQQlD0L4YUbRjc02OewsRzG3m1eeFLDelV6y0lNDjZUG8wRu67SOsaIVuoOAVEIVcA7lRqyD5vXZTZUj6YwEIFXqp53wf6lxISfAN8RGdWR8QfeY7p3xX9EEJq1yjjVJEmmGTaKMwM1BzvPw4+/3rr9NM5zIYQpqWa/YjTreyXnfccWFyKXeSOJr+wGXr2taLQM3pzEO/C2OcOpl4/dvcBcXDXtQT
 7AVtW4Hb
 9/iPqRg7uDZv/vCriHoea+THNzd2WlvMKmEEpCIic7YR16gbad4F6uZpB+Mwyf5ay8rJTWlkXAeNcCwzbTggV2mQhWrzsuc59zJaDmiteHd6rF6/FIr19IVdGL79KUhanNQ46KJ/pIl2txjZiKZrT3AUGd7xnvopC1JN1Qg5+EnbVL97UDw1NIareoloiQhyeu8uTMLCeREdSsWyYjouxuvbtQzcEoJ85P0nXKVjFgDBiKpTUrbc4yZw6qn4FcltMKdW4aWVPzu2/3PdyBhbvPug3gFjgb6LRaGdvNEOpJp0voSFLhNo1d4nRuUIc3b6/KKie8w41nRhH9yYCPs2+Ia+B4RQ9k5uKxrSnVt0xUzgyG3TVRDB7Y0hdRxQohg9eccbbpB6k7wjxh2YQux4+/S/ZIuHKDRKZjzCxIDi5NXcHzLP6X68lwAeKZDsKCSETqwPONMWs3HjOFvG2KUAt3l+p0gS9FQlpYuxZW7h4JBHdKkMb18YL9ObIqTCTC7B0kh//6pKa6AAirMjI42KPlSuyyP58JxAmU/hR4P35U8SZHhY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Keisuke,

Le Thu, Dec 10, 2026 at 03:49:49PM +0100, Keisuke Nishimura a écrit :
> With generic vtime, CPU time below TICK_NSEC stays pending in
> task_struct->vtime. A forked child inherits the parent's pending vtime,
> which is then accounted twice. As pointed out in a previous discussion
> [1], prev's pending vtime is not accounted to the CPU's kcpustat at
> context switch, and it is discarded at exit. The duplication at fork and
> the loss at exit have opposite effects and can partly cancel out.

Those are two different issues, can you split fork/exit fixes in two patches?

> 
> If the accounted system time is zero (e.g., the pending vtime was
> discarded), cputime_adjust() counts all runtime as user time. With many
> short-lived children, this biases the children's times towards user
> time.
> 
> Flush pending vtime when switching a task out. All CPU time accumulated
> during its execution is accounted before it becomes inactive. Also,
> clear the pending vtime of a new task.
> 
> To measure the effect, I ran UnixBench (spawn and shell1) and the GNU
> coreutils 9.5 test suite ("make -j1 check-TESTS") on tmpfs in a QEMU/KVM
> guest. The workloads ran on a nohz_full vCPU in an isolated cgroup v2
> cpuset partition. UnixBench throughput is in loops per second (lps) for
> spawn and loops per minute (lpm) for shell1. For coreutils, the last
> column is the wall time of the test suite. The table shows the mean of
> five runs.
> 
>                     GNU time        cgroup v2 cpu.stat
> Workload  Kernel    user      sys      user    system   Throughput/Wall
> spawn     Before  21.30s    8.69s     6.91s    23.09s         12701 lps
>           Patch    6.85s   23.14s     6.84s    23.16s         12391 lps
> shell1    Before  46.84s   13.15s    30.06s    29.94s         13166 lpm
>           Patch   29.93s   30.06s    29.93s    30.07s         13248 lpm
> coreutils Before  36.48s   16.72s    24.55s    29.64s            88.22s
>           Patch   24.27s   28.67s    24.66s    29.26s            87.99s
> 
> In GNU time, user+sys is about the same on both kernels. Before the
> patch, much of the system time is counted as user time. With the patch,
> GNU time matches cgroup v2.
> 
> This bug was found with the help of verification and random testing. I
> used coding agents to help write this patch.
> 
> Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
> Link: https://lore.kernel.org/all/YzQB8afi2rCPvuC1@hirez.programming.kicks-ass.net/ [1]
> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
> ---
>  kernel/fork.c          |  1 +
>  kernel/sched/cputime.c | 12 ++++++++++++
>  2 files changed, 13 insertions(+)
> 
> diff --git a/kernel/fork.c b/kernel/fork.c
> index 5efceb8d58a7..ebf5efa58423 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -2229,6 +2229,7 @@ __latent_entropy struct task_struct *copy_process(
>  	seqcount_init(&p->vtime.seqcount);
>  	p->vtime.starttime = 0;
>  	p->vtime.state = VTIME_INACTIVE;
> +	p->vtime.utime = p->vtime.stime = p->vtime.gtime = 0;
>  #endif
>  
>  #ifdef CONFIG_IO_URING
> diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
> index 17f3cbd5d403..035b483d44f7 100644
> --- a/kernel/sched/cputime.c
> +++ b/kernel/sched/cputime.c
> @@ -1001,6 +1001,18 @@ void vtime_task_switch_generic(struct task_struct *prev)
>  		__vtime_account_idle(vtime);
>  	else
>  		__vtime_account_kernel(prev, vtime);
> +	if (vtime->utime) {
> +		account_user_time(prev, vtime->utime);
> +		vtime->utime = 0;
> +	}
> +	if (vtime->stime) {
> +		account_system_index_time(prev, vtime->stime, CPUTIME_SYSTEM);
> +		vtime->stime = 0;
> +	}
> +	if (vtime->gtime) {
> +		account_guest_time(prev, vtime->gtime);
> +		vtime->gtime = 0;
> +	}

task_cputime()/task_gtime() already handles the pending utime/stime/gtime
that is fed to cputime_adjusted(). It seems that we only lose the pending
time on exit. So how about doing the above flush only when prev->state ==
TASK_DEAD ?

Thanks.

>  	vtime->state = VTIME_INACTIVE;
>  	vtime->cpu = -1;
>  	write_seqcount_end(&vtime->seqcount);
> -- 
> 2.34.1
> 

-- 
Frederic Weisbecker
SUSE Labs

