Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C5017606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 23:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=USFZjI4D
Received: by kanga.kvack.org (Postfix)
	id D289F6B05B4; Sun,  6 Dec 2026 18:37:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD95E6B05B5; Sun,  6 Dec 2026 18:37:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BEF676B05B6; Sun,  6 Dec 2026 18:37:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8EFCC6B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 18:37:27 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 45259C0846
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:37:26 +0000 (UTC)
X-FDA: 85515172092.04.FAC50CB
Received: from mta1.migadu.com (out-64.mta1.migadu.com [95.215.58.64])
	by imf31.hostedemail.com (Postfix) with ESMTP id 518BC20006
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 23:37:22 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=USFZjI4D;
	spf=pass (imf31.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.64 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796600244;
	b=4RDoZf9mzcEldlrq4L3mMqjMzA/x5duoYk/YwAY+vaKVxUrU3WhzcxnS5Kwc1I6bBVdumW
	20rPC/W3rxT/aJJsZAA9avwk58r2gEsyDeXYUe11AF2GmtpdZyMZZQfu6uQfD6YLNJR1yT
	GuOl0SCAF77CCaAsO+0px97VSrZfiuo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796600244;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zPdOCKbufM8RTGxHGG87Kb/SGeym/MkxOIFg1V3SqQ8=;
	b=VWuufTwujSn6imQLGbPUNXhieCyvVmtVHdHUPy0kf4iLorhVO0GtSfyEaOCE7X5J+offmD
	Di5hKfsJhspAMk+yYa1ZoWOkLHVSesoCGlJLb2XyEWWRRUJI5jjSz0/l7Oq0Poh56eaq/s
	7hTt+z2qviKJJ2//PRlIHsPQmvZ3GBQ=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=USFZjI4D;
	spf=pass (imf31.hostedemail.com: domain of shakeel.butt@linux.dev designates 95.215.58.64 as permitted sender) smtp.mailfrom=shakeel.butt@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=f67LDzUJRTPxaVm0x0Vrms9TvbXFuIB1TiqSLg3E9L0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796600238; v=1; x=1797205038;
 b=USFZjI4DhWZHOxfHXlzAY7JpUWh6sYQisezbmDm0D8l0aVCqRbREdQafyNlrn6ZugcL2Lba8
 xvvvFNd58ieiWJoCkPEfpMdc5cu01FicBNu3V0cNPuCoBBs36PO23N+1MXbg9b7WDFRmf9ii16O
 9tNYuQspdB+AivE4zGnfb3Ao=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 959655b139f57dda;
	Sun, 06 Dec 2026 23:37:18 +0000
X-Mizu-Trace-ID: 959655b139f57dda
X-Migadu-Flow: FLOW_OUT
Date: Sun, 6 Dec 2026 15:37:16 -0800
From: Shakeel Butt <shakeel.butt@linux.dev>
To: Ben Gardon <bgardon@google.com>
Cc: Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Johannes Weiner <hannes@cmpxchg.org>, 
	Michal Hocko <mhocko@kernel.org>, Roman Gushchin <roman.gushchin@linux.dev>, 
	Tejun Heo <tj@kernel.org>, JP Kobryn <jp.kobryn@linux.dev>, 
	Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
	Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	David Rientjes <rientjes@google.com>, Suren Baghdasaryan <surenb@google.com>, 
	Josh Don <joshdon@google.com>, Sweet Tea Dorminy <sweettea-kernel@dorminy.me>, 
	Chuyi Zhou <zhouchuyi@bytedance.com>, Yafang Shao <laoar.shao@gmail.com>, benbwgardon@gmail.com, 
	bpf@vger.kernel.org, linux-mm@kvack.org, cgroups@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH bpf-next v4 00/17] mm: BPF OOM
Message-ID: <axXpDb8UmPWEXZAm@linux.dev>
References: <20261202210415.517651-1-bgardon@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202210415.517651-1-bgardon@google.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 518BC20006
X-Rspamd-Server: rspam03
X-Stat-Signature: hw5gq3pqoe8uueqd68bx6tnggp6mknzx
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796600242-433712
X-HE-Meta: U2FsdGVkX18bxAcu60b4ymGLIw+1O0JQVmF99wyL0+yOrjA2DdkYah3v7xsGHeIb3i+73//287TBbkmRYdArrErWaJyR0HDVJYRVzKRnRrFyjbSIKsLq8gz5Yye955IXUxqhuZztYnWpSdPVqKhh3bz9YRNwNlxudBmzxm33cgFzXMBYNRXbJbhnkonpCia0ly6FPcgvv6uZ86Ygw4Gihwee45drxPDMoDjX556nV1FiHSCQMa9akJVtczUKWsAZicTU1zgtp4gN7G1SRCHKbicmi5yw2UfVfynMgPBpKFJHyDJ/2JCZEEGhhc8XyVmFB2usGTetoWhib1jObGmkhOBlyCgv1CSZ/KtA2zLN5Qug1C3XSH8H3ry9g5iya5gmyOftI+enNof3PdLQQX0t74gmp6mywi6d9xtMMrJN8M7b2pT7Yjh4xJ5QDy/pipxr+s+SeIcIO467sZcuZa10XrX/UnF1hJUQ+Jkdy2N1Owbfv47shrZFjY2vexxFv3Fgbvt/Hk6J50y+zi9xUJVxpYhTA19XI8Zrr4wVRmKuzKzZnS3uFSoWa1EB9NPuN/ebbaUcSJaZGxPmKmBwssH+oBrZ4pZItvQE2AVVH7/ROvzl4tcxLkGWVj/q5EttbtwUHHsCuVHnnEkGbjsrpmamKZB/4r48mSuBFP9TePwDJQqYQiiEjcr2/XsPztrJdVr+19i2+8N7tUgKYaSRFeWnHwdcaZiMNzQ7ATWKUUGVsHVd7kh6cjCTlvrKhdYGR24U/e4UKveoOmt//t2JnYyc3TazBMPZJGrnhj1f27lIooiOdDSjg99W8GxhVTaxxB8F/DZmDZEqiSmUNdAcJAhVQ26TVPS3XoY0p5uHFYRp+L/TviPFK44QJIcDVB7leCtXy9qIoaB1nF9pIatNeUwVj3k8nPtTtXyJYSe2UDjd1Taoxbl8Flp4U7xlXRka4EQ/DMLUF08tegodwipQZKI
 k8lAAUb6
 Vf/GIL6O35cFAz86pgFXRwRy2z2RA/gs3uQOluk0cIzitzIorw8rBO0QfOKRL+3YtdtzPo7aoSv2+r/7FapYPqWTRuwm864Lm4LkK33PqJfpEaNh9hThzFlotxwtws1bbJ0ieAVrwnSDOoU+Ca+x8waoo40dvajBmgJ1AvsUeQhcL9kHEu23cq9be6fpdR46swWQV30SUW5A6oqqVBBlQLgC6h1GcD81Ev4A2uIfchGI0PkU2QJQzWnmkZVxobk2mO9Dt1n37rPsQiJOdZmT5uFA2EKfJTksSrWZVxTZ/zW0o/VX+alb5JJkxAWtvssdW0fsXj15/9Zuwi6e/0t6rTNbrkUiHMmNLZx2Thg0cMjGV2iBeQPQXoLgGp0Rp2H/TgY/ZC/ans94/oH+mjZxrnZffhFr2qcjWG/GocJ7d5143utKdhf/3WeZfif0gNgAH2fraWe5mhjSAgyeWRVtckLDRfdTe0WLCPfUq3pCF5Ovw/oPiwQignmleZClEphVueeVKj+FTpqIuR0lF9MdBSd/NU18zBX7DcnmikFZt2YwVmNRr5AXQEEJ8oA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 01:03:50PM -0800, Ben Gardon wrote:
> Note: I am taking over this patch series from Roman Gushchin.
> 
> This series adds support for BPF OOM handling and proactive OOM prevention.
> 
> One might want this to:
> 1) Implement custom reactive OOM handling policies with smarter,
>    application-specific victim selection.
> 2) Add greater NUMA awareness to task selection.
> 3) Create proactive OOM prevention policies, which terminate tasks before a
>    kernel OOM is invoked, to preserve memory QoS.
> 

Hi Ben,

Thanks for taking this over. I have been thinking about OOM problems for the
last couple of months, as we at Meta are seeing new challenges with userspace
OOM killers. Let me share how I think this whole problem should be solved. At
the moment, the motivation of this proposal seems very wishy-washy, i.e. "one
might want...". I believe there is a real problem for which a modified
version of this proposal is the right answer. Let me define the problem and
the modified proposal.

The current kernel OOM killer is conservative by design. It acts only when
reclaim fails, and then it only knows processes, not workloads. This can keep
the system in an unusable state for hours and may kill a random process of a
potentially higher-priority workload. To cater to that, many users like Meta
and Android moved to userspace OOM killers (oomd, lmkd). These userspace OOM
killers can act earlier, and they know the workloads and cgroups on the
system. For a few years they have worked well enough.

With the push for aggressive overcommit, they are reaching a breaking
point. At Meta, we see oomd stuck in memory reclaim in syscalls and heap
allocations, and stuck behind global locks like cgroup_mutex and
kernfs_rwsem. It gets stuck exactly when it is needed. Today we need a
reliable OOM killer with the same flexibility and high-level knowledge as
userspace OOM killers.

More specifically, a reliable OOM killer needs a CPU guarantee and a memory
guarantee, and it must never block on sleeping locks or other shared
resources. Only the kernel can give this; giving it to a userspace daemon
would be hard and messy. So we think we need to go back to an in-kernel OOM
killer, but a new one:

1. A dedicated context. Today's OOM killer runs in whatever task hit
   the OOM, which may be a low-priority or CPU-throttled task. The new
   killer should have its own context, a kernel thread or maybe a
   workqueue, with high priority and access to the memory reserves,
   and it should never block while it decides and kills. Today's OOM
   killer stays as the last resort.

2. BPF for the decisions, to keep the flexibility of the userspace
   killers:
   - when to act: how aggressive the trigger to kill or release memory
     should be;
   - whom to act on: BPF describes the workloads on the system and
     picks the victim.

3. Workload-defined actions. A picked workload can say what should
   happen: a cache can shrink itself, a build or test workload can kill
   some of its jobs. Killing a process is not the only answer.

This series moves the policy into BPF, but it still runs in the old
contexts: handle_out_of_memory() runs under oom_lock in the task that
hit the OOM, and the proactive path runs from PSI's averaging work,
then from a bpf_wq or task_work callback, and then has to take
oom_lock. Under heavy pressure these are exactly the contexts that get
delayed. The watermark policy you mentioned is the kind of policy that
should run in the dedicated context.

I am working on a prototype of this. The BPF side will most probably remain
same as this work. I would like us to build this together rather than in
parallel. Would you be interested?

thanks,
Shakeel

