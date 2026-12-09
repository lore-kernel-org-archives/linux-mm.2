Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 82B84606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 17:55:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=uni-hamburg.de header.i=@uni-hamburg.de header.a=rsa-sha256 header.s=rrzs003 header.b=g1eRxUXw
Received: by kanga.kvack.org (Postfix)
	id A3DEB6B05B3; Wed,  9 Dec 2026 12:54:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9ED1D6B05B4; Wed,  9 Dec 2026 12:54:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 902E56B05B5; Wed,  9 Dec 2026 12:54:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 62DF46B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 12:54:59 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EE9C9404BE
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:54:58 +0000 (UTC)
X-FDA: 85525195476.07.1FE51C8
Received: from mailout.rrz.uni-hamburg.de (mxchg03.rrz.uni-hamburg.de [134.100.38.113])
	by imf23.hostedemail.com (Postfix) with ESMTP id 997D7140009
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 17:54:56 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=uni-hamburg.de header.s=rrzs003 header.b=g1eRxUXw;
	dmarc=pass (policy=reject) header.from=uni-hamburg.de;
	spf=pass (imf23.hostedemail.com: domain of thomas.orgis@uni-hamburg.de designates 134.100.38.113 as permitted sender) smtp.mailfrom=thomas.orgis@uni-hamburg.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796838897;
	b=fWMpxgD1ayXV1ygY8kXP8VDbdfsyPRWd3WF7C1d4Gd/7omEZ8nmyoZjkrTAyk6xxl3Kdl2
	RGoDoCcMSgnk2MYH+uacG58rqd3AtyHgyTaPMEUeQSxzsyth3TsQWjYXaRuRerGJmMxjPu
	WEAcnByzqZIqidNPnc1AGIddWQt/t8o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796838897;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Gg2QXvB48yUid6XFelB///EOrdgsHdfYreX6TT2c6bQ=;
	b=yDUz4ZvWL5+VxIhnxRzRun/cBBb4JTl5jnKYGkfEJJN/9wPBMHEB9lqxQ51ii+6L8UE9y3
	AFlMvHd/tohVMkS+ctzNMPHaod8TQlzz4luuFI/EX+k9i3CA65ZH/SlR8IIA1GI5DdVv85
	9WdAhYqojOAJuTUWnH0fx/2y64ayGuM=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=uni-hamburg.de header.s=rrzs003 header.b=g1eRxUXw;
	dmarc=pass (policy=reject) header.from=uni-hamburg.de;
	spf=pass (imf23.hostedemail.com: domain of thomas.orgis@uni-hamburg.de designates 134.100.38.113 as permitted sender) smtp.mailfrom=thomas.orgis@uni-hamburg.de
Received: from mailout.rrz.uni-hamburg.de (mxchg03.rrz.uni-hamburg.de [134.100.38.113])
	by mxchg03.rrz.uni-hamburg.de (Postfix) with ESMTPS id 4jl3Q36JwPz2xFb;
	Wed,  9 Dec 2026 18:54:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uni-hamburg.de;
	s=rrzs003; t=1796838891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Gg2QXvB48yUid6XFelB///EOrdgsHdfYreX6TT2c6bQ=;
	b=g1eRxUXw8mDDsrh1tT4VdUYhwpyf5LnOg51rJw3smy3pS2R9meVs79eNI+DlBiPOaCMIjH
	YM5QBK1yjUV33sIiIgU35k+ZF6QFlaeZdGx5scEqET/oLU1OFGnDx5fB8gzLugV8RTT7Db
	3Q40XUh7NN3WpFEZYcVDt4EjdqbWhwmSTQiWSJ1j2nRNG/p1pbEbkAMt7Mlg1sK3j7cVhJ
	J7OIscEdQwOKg8GLDyDyyn0ZXjLOpaOyi3eFv6LPJhm0W8YvY17tKrpm+pML3j9wkVsW+B
	ctDyUT/exYHPt1lNHUlHlp75Bh3oXvt13Nd94BXzwcNWOYOkrv/bO5185qoeHw==
Received: from exchange.uni-hamburg.de (EX-S-MR06.uni-hamburg.de [134.100.84.89])
	by mxchg03.rrz.uni-hamburg.de (Postfix) with ESMTPS id 4jl3Q33cTdz2xFY;
	Wed,  9 Dec 2026 18:54:51 +0100 (CET)
Received: from plasteblaster (134.100.32.91) by EX-S-MR06.uni-hamburg.de
 (134.100.84.89) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.58; Wed, 9 Dec
 2026 18:54:50 +0100
Date: Wed, 9 Dec 2026 18:54:49 +0100
From: "Dr. Thomas Orgis" <thomas.orgis@uni-hamburg.de>
To: Bradley Morgan <bradley.morgan@linux.dev>
CC: <akpm@linux-foundation.org>, <linux-kernel@vger.kernel.org>,
	<linux-mm@kvack.org>, <linux-kselftest@vger.kernel.org>,
	<balbirs@nvidia.com>, <bsingharora@gmail.com>, <oleg@redhat.com>,
	<cyyzero16@gmail.com>, <shuah@kernel.org>
Subject: Re: [RFC PATCH 0/3] taskstats: complete TGID accounting and a
 lifetime task counter, v18
Message-ID: <20261209185449.40a36cf0@plasteblaster>
In-Reply-To: <20261209162423.843454-1-bradley.morgan@linux.dev>
References: <20261209162423.843454-1-bradley.morgan@linux.dev>
Organization: =?UTF-8?B?VW5pdmVyc2l0w6R0?= Hamburg
X-Mailer: Claws Mail 4.0.0 (GTK+ 3.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-ClientProxiedBy: EX-S-MR07.uni-hamburg.de (134.100.84.90) To
 EX-S-MR06.uni-hamburg.de (134.100.84.89)
X-Rspamd-UID: 7bec0c
X-Rspamd-UID: 315579
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 997D7140009
X-Stat-Signature: cu4r7bumyn59t5yta6qgjwchymbc91k5
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_2
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796838896-755376
X-HE-Meta: U2FsdGVkX18aK/RR6edjX0octnsiNsQD5D/Ej6MEaCbNedQtSZoSKAw9W1iaamk3oirqneFKH0j8ofxXuhhWLIYKT9IYdUIw7jacWmUJQPhE42soFGJCzWpjGFp4Iwm6L0QgOlGL0N2lF3uI4HU7qdFSnSB+bw12Bj2Yz924saMOLRwkN2vHg9wI7IJpDyri0bmvZGKU85SmdMNlJH2UWFYNM8EWSfeDAmZKrDus7jm9arm1XyOJhDcIjgq2z8HpeQ5KU6eBFYzWRiszhotzvDU83BHhvr/JYToedyfmtofsCj6ir1TFJJ+zoQTgKUlZxDGnXxdRgP0BsI62G/XzLzAe5UAyTyLUsfd/iHBbIEdiRTCmO9bI5r2TDnt/wF5ZT8lJnK1mnGwCX2gAHtchchhiBzs2B9w/vj7yQQa/vr7GcH6eF5dKI73aj5HlkdBmZ9RZg9bVkskW3tes8WCEMRD21G2UsGTLH8vyyWxeiAo5RU5QttaRbBZ0ZlanVwmfI4lUf7TQD29GDO8XZWR2UfmsKoWN1xO1aozDh1FldIs9iQHS/56qXE6wdV/SToDfk5/WHrzj4gXSd+C8/43Sn15iOI1W52xCvdqsKhZHglf4BBnIHrNhEZlHEwjnsAl1vuTN4qwJVHM2/ZVdO9vzR0O0H+LrkkX2egFWa5+72eB8y+anuLIO4UJO6r/V7LRboRTRPPcBhdSfrls1uEQ3TEPYh+NFII3X+BToyOfsM3v1NNSJtm5CwzdFdIF/OqGiGGpgb+6XGQvEzk3Cf8CzE3S+44x0HtVy4vyzgUwTpWTZ+vuYSuGoQxE1Hlv1KncqqJWhrEBFIpoYcWSmNq5k5S6bxOlyGf3gXwSpddirXapTU+Q2JGm0QPiaIJkCSF7GoydhAD6yJWHqyaGBoS26Q6H1DXYG+rKZzkeFEb3lVmJWgdS5HhCzZgLpxHwbtvSO3l8AcYIUaF8KqAgbBtE
 QMi1AqPu
 JB0bJ937YVYkRKBnd4IHAiUrvaMjPcpD58teiSe6JImg//GkaR4PPMpKMKRRp15jr9VxaGAStF/XOxkUkabarVqT4xrlp3YYcveF6Lpmqs+7f9wpklQv6eA9dG2NeqQtLKCGkZNMx3cc40HLJpuyA9hNkwiB2eGOTvyzLpXyqp6ve0a8jVTaTjLBOj99/qy3lkfb7uJbwTdKkErx0iG/oNJACRJa+HpThene7AEum/IvG3UDiOLVSJfZl4QSi6jKcyl5oRMCNB2RkVi4kFtEB+QBr+HQ5H9AiDu+Tuv0BIGnjtQuo90vbdZs7Eb7tpQVT6ymgpDyuR/UmHPpzq03tzDDaNlDy4mh28yrYWBUv0u/L4kikQGixrv46fN8CQJgqWlC8a0cpwxPmi/L+8RCuosoTmLelPxGLrW+S/Uru0QQzca+GKZzM2VkeDB1Cn1g4gA8SgvvWvNnlBK0QcZCqxggzGizzbIpx5pen
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Am Wed,  9 Dec 2026 16:24:20 +0000
schrieb Bradley Morgan <bradley.morgan@linux.dev>:

> It picks up the March thread from Thomas Orgis and Yiyang Chen.
> Thomas wants a counter for total tasks over the group lifetime,
> plus the missing fields filled, so he can get per process CPU,
> memory and IO from TGID exit datasets alone instead of counting
> every thread himself.
[=E2=80=A6]

Thanks for picking up this! I cannot promise to test the patches
anytime soon, as I'm too busy just keeping the pace of building and
distributing kernels to fix the most recent RCE CVE, among other
pressing tasks:-/

But once it is in a shape that ought to be good for the real world, I
really hope to be able to give this a spin and compare numbers with a
simplified process/task counter program that just uses tgid stats.

> The semantics, so you can shoot them down now. Counter counts
> threads ever created in the group, not threads exited. That is
> what Thomas asked for, and it is the number that lets him get
> tasks per process from a TGID exit dataset alone.

This sounds like something I want, right;-) The model is a simple
multithreaded computational program that starts n threads that
basically live the whole time until process end. But of course, modern
applications like to start millions of little short-lived threads and
it is good to see those easily in our batch job reports. Ideally,
people should then stop doing that and use worker pools, etc. =E2=80=A6

> max across the group, a sum would be nonsense here, and it
> matches how the 2007 code treated it. Coremem, virtmem and the
> IO stats are sums, same as the PID path does per task.

Makes sense to me.

> Exe dev
> and inode come from the group leader,

Yes.

> Group walltime in
> ac_tgetime is set from the group leader, not summed,

Yes.


> One thing I cant work out, and id rather ask than guess. The exe
> and highwater reads use get_task_mm() and get_task_exe_file()
> under the siglock in fill_tgid_exit() and under the sighand lock
> in fill_stats_for_tgid(). The mm is still alive at both points,
> taskstats runs before exit_mm() in do_exit(), and the exe file
> ref is held by the mm, so neither put should be the last one.
> But is that safe enough under those locks, or does the capture
> need a different point? If it needs to move, say so and I will
> move it.

I am tuned for someone with better kernel knowledge answering that.

> I left the identity fields out on purpose, so the series stays
> small. ac_uid, ac_gid, ac_pid, ac_ppid, ac_comm, ac_btime and the
> scaled delay max and min handling are not touched here. The delay
> max and min assignment in delayacct_add_tsk() is already being
> looked at separately. If you want any of the identity fields in
> the TGID record too, tell me and I will add them.

I have to revisit my own program =E2=80=A6 you can see the code here:

https://gitlab-ce.rrz.uni-hamburg.de/admintools/taskcounter/

(taskcounter.c and actlist.c, mainly)

Right now it collects all tasks and sums / max-norms their stats
according to the exe inode or comm string, resulting in a total task
count and process count for the given exe/comm, along with the other
accumulated metrics.

The huge simplification in the work the taskcounter does would come
when it would be able to only look for TASKSTATS_TYPE_AGGR_TGID and
then get all fields, including the identity fields, in one stats struct
produced at thread group exit, for single- or multithreaded processes.

Basically, if I can fill the following

struct procacct
{
	char key[KEYSIZE]; // either built from major+minor+inode or ac_comm
	uint64_t tasks;
	uint64_t procs;
	uint64_t wall_us;
	uint64_t cpu_us;
	uint64_t read_bytes;
	uint64_t write_bytes;
	uint64_t maxrss;
	uint64_t maxvirt;
	uint64_t coremem;
	uint64_t virtmem;
};

just from tgid exit stats without bothering with individual task
exists, that would be nice. Strictly, this avoids using ac_uid and
ac_gid, as I work in context where I either want to avoid collecting
personal data on users or where the counting is only in a cgroup for a
batch job where it is clear who is running tasks, anyway. But these
fields should be present in the task group exit struct, IMHO, for users
who would like to do general accounting also per uid/gid (and maybe
aren't interested in exe or comm, for that matter).

I personally do not use the delay stats, so cannot comment on them
being necessary in tgid exit stats.


Alrighty then,

Thomas

--=20
Dr. Thomas Orgis
HPC @ Universit=C3=A4t Hamburg

