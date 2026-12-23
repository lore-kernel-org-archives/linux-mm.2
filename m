Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 46973606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 13:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=WXMH6y/0
Received: by kanga.kvack.org (Postfix)
	id 1ECB16B05B8; Wed, 23 Dec 2026 08:21:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 19B4A6B05B9; Wed, 23 Dec 2026 08:21:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B0B66B05BA; Wed, 23 Dec 2026 08:21:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D78716B05B8
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 08:21:52 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5D0391606A0
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:21:52 +0000 (UTC)
X-FDA: 85575310464.11.57DED03
Received: from mail3-smtp-sop.national.inria.fr (mail3-smtp-sop.national.inria.fr [192.134.164.98])
	by imf06.hostedemail.com (Postfix) with ESMTP id 19572180002
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 13:21:49 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b="WXMH6y/0";
	spf=pass (imf06.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.98 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr;
	dmarc=pass (policy=none) header.from=inria.fr
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798032110;
	b=h51GAVxj98isd1A8/Q5rdVILAxDAWLucuLSih6t2TcGnK5vm5o2Rlv7c5brHiE7SAb6AVV
	9B6a1GiCgvir8p/+WCNVB0J6HrmT3etXOOf35LIcnWbm75uafB+Bh81ZHlod3oazybkhTX
	LMyyGWb43SvVDK29tm7h0rvePFybxm4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798032110;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=JxMOtBL+l6egLiQceUQRpakPBlKeYy9K3BJmkZPQd8k=;
	b=t0iAalF7O5BnnkruSd1HmDxrw7CZjDTJMmmFNv6OWOGhW4HhXsWOsrw9fPvfsCeewWJjM4
	N6Ea5IQ+V8DewWR24uRbwPHshQsrCbML0uKjjwd6fkxt+hVeo7ta2KQwRJST6h4iXZi50u
	JUZdpc8VLzpAZms09ZsriySpiZlEbD0=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=inria.fr header.s=dc header.b="WXMH6y/0";
	spf=pass (imf06.hostedemail.com: domain of keisuke.nishimura@inria.fr designates 192.134.164.98 as permitted sender) smtp.mailfrom=keisuke.nishimura@inria.fr;
	dmarc=pass (policy=none) header.from=inria.fr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:subject:to:cc:references:
   from:in-reply-to:content-transfer-encoding;
  bh=JxMOtBL+l6egLiQceUQRpakPBlKeYy9K3BJmkZPQd8k=;
  b=WXMH6y/0reIA7yZeotZPEtRTrlQJton7ENuMBOs4XgHtLzHDGqN2h0In
   A594KzwVlrYhbfe/GLno4DW7EohJ1Cq5trf2o5SLh2Zia7C4rZQg9hRav
   lZpqhhQPn9YX7uIajWiuVm1vGP2yIjljPPZaD6/96oq9SKAQr/wCIJuH2
   A=;
X-CSE-ConnectionGUID: 4FW0N9uFTz6ORVJebuw3VA==
X-CSE-MsgGUID: 8LqYrmEcRxaDu6TmQzhjWQ==
X-IronPort-AV: E=Sophos;i="6.29,122,1794870000"; 
   d="scan'208";a="166399643"
Received: from unknown (HELO [10.20.176.145]) ([193.52.24.23])
  by mail3-relais-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 14:21:47 +0100
Message-ID: <1ca9e7bd-4dbd-43df-922e-e7bddb278483@inria.fr>
Date: Wed, 23 Dec 2026 14:21:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] sched/cputime: Fix leaked and duplicated vtime at switch
 and fork
To: Frederic Weisbecker <frederic@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Peter Zijlstra <peterz@infradead.org>,
 Juri Lelli <juri.lelli@redhat.com>,
 Vincent Guittot <vincent.guittot@linaro.org>,
 Dietmar Eggemann <dietmar.eggemann@arm.com>,
 Steven Rostedt <rostedt@goodmis.org>, Ben Segall <bsegall@google.com>,
 Mel Gorman <mgorman@suse.de>, Valentin Schneider <vschneid@redhat.com>,
 K Prateek Nayak <kprateek.nayak@amd.com>, Wanpeng Li
 <wanpeng.li@hotmail.com>, Thomas Gleixner <tglx@kernel.org>,
 Rik van Riel <riel@redhat.com>, Frederic Weisbecker <fweisbec@gmail.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261210144948.361872-1-keisuke.nishimura@inria.fr>
 <ayE9zh6vO4_Kd-4l@localhost.localdomain>
Content-Language: en-US
From: Keisuke Nishimura <keisuke.nishimura@inria.fr>
In-Reply-To: <ayE9zh6vO4_Kd-4l@localhost.localdomain>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Stat-Signature: tg6gafidcj5nya7ask5zpwikk7ju7r1o
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: 19572180002
X-Rspamd-Server: rspam01
X-HE-Tag: 1798032109-45876
X-HE-Meta: U2FsdGVkX18F5SZOAXpF2Ir4SDhm6BKddNI8gCOR3Q7dwStBFTTq+xe36uXQQ0X07+hulpb23rPNl7cKbiYAUFhqVCxvCeSGtvw+Kn6xUoyxwXDCACTAhNh1cqVKRXnIAgsvTdDUGjFn8/bZR/vh4i/6wFG3vw3u0fIxUMY17Xsz/fag36p781Gcy6GSspzD2A8RdkA8bhIKkO30bouyJC3DCzeicoAbHVC20jOdD4r4oSSJFtRxgsTnA2G2es6xWrHW22RLjYol386QLCRTK5ivaoVjRG94rR2SMkO6XTK6cidTbn8G5Hp1MRzl2ua63l2Gv5SZIRVYjr0yvxFCbJ1eIVBKQ05jjta3SXR9Al43xcduk7fDsv9NDCjmcDc0AlwCMPq2jaAZuawVnQRr5l1N+U5eUZMUXMEyrlX5ks5pN8/JdWc/cAkX7H8WsB1r1bqLTCz59wIZU9+bb28KVYSu4Z2lJdoCeVbq7nq+YBPngxgWGQnw2OsEHzQLjhrzgEDtV4/VK5wW4PABZIknZh0LjwUd7NwuXqOafrIUcQTe5W34PwTONnOasZnXI/fb9oaryQOJcN1R0EjLJjosQM2zjMoJ6hFKVXDf0he6GiBRzCqz1yqdFIenO5R0s3lR6OfPTTq8DoVPJuqvs+bFNtYhD1FX4tX/JjX4ZTmRBhbvOIdsMxgUFg1kAgOzStn/Vj26hzXrlsOW45neIT7xDZiXtFoClNRaInwvsObfFY+ORIxNr8Y6bVfQXuXYniqvh3TI659vUXCqPoW9uZT01gWfKdv1elwnGAdkTAyY6rZu0jLu2eYm5VHPqyzy0DobMyN+PwietuXSbC1xbRudSk91bMTqglYZnGc0H5n2BgTUhWWa8vn7ZSkQoH9lkD/9uIGLVplVwZzTcJ37LGlYzrcfBF7iBU7az1hAu1/TUYCEOzBDdFIcX8JWheZyxc38ATVcBSXikOG5qErhSm7
 lLZQkmBo
 UpzLwBlf+T/iqYGSRgZRzPcRe4dY1aqw+jpg//tLk2ykIII5L0KC4kaHgklpMyMr4HNylVOQiVKFdZYnb0LS14RiEbGLnAGr5zwFGMN/JvMEdYgRWi2AlGPQhu1pUCRcvymj8WMf6KHFcZdH3DLzhTOMvyUKy46/Y+lFCpVIFs1UnOgklAvisxi1H1l9YyoNJrh9asxBFv2fQz1qtHwHY2IP9lLH0XqCWBKCpqL1JzMKLHcjpNW9CgjrhjPzfG1l6ei+R5MNiwpBr9kQVbbGdAdgZ4Z7oQ9M6arTViWDoAQdB7rU8Bb80NMoxXNFbNwUMqRGWkGCk2Ml0duifrc6laD7QyZwE0iqs2OLIkZEP5lUfey8KbnDE4nxFcFQNIgcB121ovkoxgooPL951YlPHUvKBuyi1xPhjWdhOEmWOklItjH6V+8jLS/QSzLXJPcSAz26aup5W+gusdHT8dlL0ySBFC4Ymco8CG0t7MmbKw6OQsfvoB8aUgIfAAoPN1feUFSE3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Frederic,

I sent v2, where pending vtime is flushed only when prev is TASK_DEAD.

I also included the other two patches about pending vtime. Patch 4 uses 
your 2022 proposal as a reference
  https://lore.kernel.org/all/20220928121134.GA233658@lothringen/

Best,
Keisuke

On 2026/12/15 14:17, Frederic Weisbecker wrote:
> Hi Keisuke,
> 
> Le Thu, Dec 10, 2026 at 03:49:49PM +0100, Keisuke Nishimura a écrit :
>> With generic vtime, CPU time below TICK_NSEC stays pending in
>> task_struct->vtime. A forked child inherits the parent's pending vtime,
>> which is then accounted twice. As pointed out in a previous discussion
>> [1], prev's pending vtime is not accounted to the CPU's kcpustat at
>> context switch, and it is discarded at exit. The duplication at fork and
>> the loss at exit have opposite effects and can partly cancel out.
> 
> Those are two different issues, can you split fork/exit fixes in two patches?
> 
>>
>> If the accounted system time is zero (e.g., the pending vtime was
>> discarded), cputime_adjust() counts all runtime as user time. With many
>> short-lived children, this biases the children's times towards user
>> time.
>>
>> Flush pending vtime when switching a task out. All CPU time accumulated
>> during its execution is accounted before it becomes inactive. Also,
>> clear the pending vtime of a new task.
>>
>> To measure the effect, I ran UnixBench (spawn and shell1) and the GNU
>> coreutils 9.5 test suite ("make -j1 check-TESTS") on tmpfs in a QEMU/KVM
>> guest. The workloads ran on a nohz_full vCPU in an isolated cgroup v2
>> cpuset partition. UnixBench throughput is in loops per second (lps) for
>> spawn and loops per minute (lpm) for shell1. For coreutils, the last
>> column is the wall time of the test suite. The table shows the mean of
>> five runs.
>>
>>                      GNU time        cgroup v2 cpu.stat
>> Workload  Kernel    user      sys      user    system   Throughput/Wall
>> spawn     Before  21.30s    8.69s     6.91s    23.09s         12701 lps
>>            Patch    6.85s   23.14s     6.84s    23.16s         12391 lps
>> shell1    Before  46.84s   13.15s    30.06s    29.94s         13166 lpm
>>            Patch   29.93s   30.06s    29.93s    30.07s         13248 lpm
>> coreutils Before  36.48s   16.72s    24.55s    29.64s            88.22s
>>            Patch   24.27s   28.67s    24.66s    29.26s            87.99s
>>
>> In GNU time, user+sys is about the same on both kernels. Before the
>> patch, much of the system time is counted as user time. With the patch,
>> GNU time matches cgroup v2.
>>
>> This bug was found with the help of verification and random testing. I
>> used coding agents to help write this patch.
>>
>> Fixes: 2a42eb9594a1 ("sched/cputime: Accumulate vtime on top of nsec clocksource")
>> Link: https://lore.kernel.org/all/YzQB8afi2rCPvuC1@hirez.programming.kicks-ass.net/ [1]
>> Signed-off-by: Keisuke Nishimura <keisuke.nishimura@inria.fr>
>> ---
>>   kernel/fork.c          |  1 +
>>   kernel/sched/cputime.c | 12 ++++++++++++
>>   2 files changed, 13 insertions(+)
>>
>> diff --git a/kernel/fork.c b/kernel/fork.c
>> index 5efceb8d58a7..ebf5efa58423 100644
>> --- a/kernel/fork.c
>> +++ b/kernel/fork.c
>> @@ -2229,6 +2229,7 @@ __latent_entropy struct task_struct *copy_process(
>>   	seqcount_init(&p->vtime.seqcount);
>>   	p->vtime.starttime = 0;
>>   	p->vtime.state = VTIME_INACTIVE;
>> +	p->vtime.utime = p->vtime.stime = p->vtime.gtime = 0;
>>   #endif
>>   
>>   #ifdef CONFIG_IO_URING
>> diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
>> index 17f3cbd5d403..035b483d44f7 100644
>> --- a/kernel/sched/cputime.c
>> +++ b/kernel/sched/cputime.c
>> @@ -1001,6 +1001,18 @@ void vtime_task_switch_generic(struct task_struct *prev)
>>   		__vtime_account_idle(vtime);
>>   	else
>>   		__vtime_account_kernel(prev, vtime);
>> +	if (vtime->utime) {
>> +		account_user_time(prev, vtime->utime);
>> +		vtime->utime = 0;
>> +	}
>> +	if (vtime->stime) {
>> +		account_system_index_time(prev, vtime->stime, CPUTIME_SYSTEM);
>> +		vtime->stime = 0;
>> +	}
>> +	if (vtime->gtime) {
>> +		account_guest_time(prev, vtime->gtime);
>> +		vtime->gtime = 0;
>> +	}
> 
> task_cputime()/task_gtime() already handles the pending utime/stime/gtime
> that is fed to cputime_adjusted(). It seems that we only lose the pending
> time on exit. So how about doing the above flush only when prev->state ==
> TASK_DEAD ?
> 
> Thanks.
> 
>>   	vtime->state = VTIME_INACTIVE;
>>   	vtime->cpu = -1;
>>   	write_seqcount_end(&vtime->seqcount);
>> -- 
>> 2.34.1
>>
> 


