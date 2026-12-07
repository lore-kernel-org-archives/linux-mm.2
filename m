Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79A74606A33C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 18:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=A9gp/kIi
Received: by kanga.kvack.org (Postfix)
	id 95C8A6B05B3; Mon,  7 Dec 2026 13:30:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 933D66B05B4; Mon,  7 Dec 2026 13:30:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 876F66B05BF; Mon,  7 Dec 2026 13:30:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 635C16B05B3
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 13:30:55 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id F11CF1A0652
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:30:54 +0000 (UTC)
X-FDA: 85518028428.13.475CE82
Received: from mta1.migadu.com (out-217.mta1.migadu.com [95.215.58.217])
	by imf10.hostedemail.com (Postfix) with ESMTP id 9136BC000D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 18:30:52 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="A9gp/kIi";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.217 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796668253;
	b=FvN3lcCxPZGHSCNe5M8jhfySJnk0Jx62hFeLmnEAQtpNrfhe8rShjU4s5pDTjRt+9n4gS8
	459FJ2RTnta1RLogBfSVPGWAfLM8bykx/8hPagrql1Pk1nx4ZuEuDbjQbKfVSvvdvGmqul
	czH3IWwGLYkUIDc4dCkuQ3/VLTuppoI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796668253;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=MaiE7QxTHPttWuhIZaQyp43I+8cyHk/F6OGczQkwr54=;
	b=2z2gjIbEBFR9BYZAmWsl8/3J9UnERWAC0zeesE59eT6lOZ3LZNafryXfGVCRvWag7T5BeM
	AHeYokGSySQAnpi6ja3VCm4oC0nDkIgfygZiJ1RGIrqZrZQNXxO93BLVrhYC1YqJ++71Yr
	XGd7njNqu6IrGbeXZXI7/IHXRudAnHE=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="A9gp/kIi";
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf10.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.217 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=8usaQfI2VtVuEKloUIBkza8tLdTrp+f7pzhQTPrn5ak=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796668251; v=1; x=1797273051;
 b=A9gp/kIiEywgFrDtTPvVjd31vHd1jO3lCx2mK3VBVRJET9FBFRyVvCE0odqRy0elT/HeJuLP
 0y8AsrkrHmAeHwC5uAGJbPcxmI6XX2Wi/I3yOdS+q9aiXYzvOIko9c7n1/1bnzSErn/wsAQQqou
 vMQBXRPGgnW1/yVLktxQNCuI=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d8897aebd6078a23;
	Mon, 07 Dec 2026 18:30:43 +0000
X-Mizu-Trace-ID: d8897aebd6078a23
X-Migadu-Flow: FLOW_OUT
Message-ID: <2c336bb5-b497-4b1c-8ed3-1e1847fd5fc6@linux.dev>
Date: Mon, 7 Dec 2026 10:30:37 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next 0/9] uprobes: Don't stall fork() when mmap_lock
 is busy
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, oleg@redhat.com, peterz@infradead.org,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, ljs@kernel.org, surenb@google.com, david@kernel.org,
 vbabka@kernel.org, jannh@google.com, hughd@google.com, kees@kernel.org,
 mingo@redhat.com, tglx@kernel.org, x86@kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org,
 Martin Kelly <martin.kelly@crowdstrike.com>,
 Andrey Grodzovsky <andrey.grodzovsky@crowdstrike.com>
References: <20261022015712.1297331-1-alexei.starovoitov@gmail.com>
Content-Language: en-US
From: JP Kobryn <jp.kobryn@linux.dev>
In-Reply-To: <20261022015712.1297331-1-alexei.starovoitov@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ixjchpysq8no9ndkrcj4dxuqiz3ypjmu
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 9136BC000D
X-HE-Tag: 1796668252-14673
X-HE-Meta: U2FsdGVkX1/3YboE9O/M4ptw+O4mvpdsFgVN4EInQSSfhBiKNclkM8R7FcYiiDoime3oSI93AQstMTXcE15Ig3fhYm8YfEjDxndXeKKryOWf5XejSTatH8aUyMZrVRVyNo3SeplQVl7QVtBv/Cpj3Cp0jCK6DpJguTX7dTcY9InOeWBCj1NbEfcQE3WG/KzDSeYrjMeZiaK9/zjLCc6JqL+lhxMrw2TMEyWtbK4D6gyC8T/5VK1JJODeG8rx3lQ643+ftUdGyxqte/oH4m6uCaWUKH4/uuCZs6nUjJZW6Y92xaZpeEw4cIxtD7Xl/C9uDE5N1OwO8qp+ZD2NKOBdAJ4UV5lJNOfo3xc2qytI5zNYEs0U1KBkmPjJ5k7sb0yVNYL0PccBn1Wmf8BUPkHj3+ORgW8v9WeayBb8Ry2j+zVwoirq/W3w1JEyCsMjv9m1PI0wSU2krTE9qWdirTkxFM/1eqwfxDDvtvq4VJ8v62L6hvzp68TZ8bOB7qkVqRAn2VFO6C9sl3TalJZyOCu7JxlTrmoaseU59wsppGZJnS5w5uBKj/fTRbBbEzWYM/R8UGrv86fOPczPvvFi+Ej+94VBc71rhv3P5ldv1mSo4+hGR1CpPlJ2NSWsa/9vCk2vfBiASssBrSg6exx/OLdeBRDkLwCZtNZJ5iTvSuoqf1LBs55A/PK7BNp2KPacWvx+R8psQQufWZG49RPhxtQj9S5i/vnEXMijieQLObEAFa4jwWNO/lVZ1Z3Jk+/QNBmpNFLHA5g8U6JzS5UjW3+Ys5AxAZHjazkAcbLNo2F+/NXafRjp26NpMZcM7gnTu07I1pbx1feG+Nnlf3Q0gFzf3oHG3jigodJn+2YaAamP+FKnH7ORIWI23/3zxj0hPcmPXxOlePK3FwApkwDI/uBWfC2dQcnMC6eVQ32WGEFEwRC3+cPDZzIgM/+fD7gmJWkdsQBZIHW4CUDd9U8s3Xh
 TrLkJXSJ
 qRk7Ory8sRQA6N9q1ZlBXiP+cd7ivKuq0jz5s8nOsgluZtiAtenTGZthnwu2It73rs9HuZkuLJ+tjjSIa5ndX89B3ozXKPrk3H9/zSDpllBCTcNhww8HW7glZyfvEHbTNVtfyzXhuhpHq6DVZvHJ2HsMEfIzucKm+oAFwozbxWlCcXfPagaA1FJ+01/YZmlw1oA4Pejc9uxMMINA994X7TIJKtLxaI6uhj4EtzDVRpD9HXDDC8NY6r4L0tgwQ9jmz9FZFIKxg1ktaT7DJ1HWuHYQhTR/XXXlGVKVnhnHjuaO7YGwRBDYC860t5/H6ZcLlUha2Y/cSUCvR9+MKLow3jYxoVq3bt9xC/18bSz5G32nCfEZ8YxlzpzShsPffaPGQJ8a5s2xRAwlIhjnrwyODdBhXFobzz7HkbsKP1QuwiKG7Wt5ZxxIZT1JfHXqfescC+j8tU6uNK3I7phyk2TeneE9BYh/7dbPmRBbt5k2ejSyzCCCDBM/jmaq3Ef6BdGVeD7w31WByjklGP1H1xAndbhA7V6X58fKUIxzIwlj3Gx1VgxgBNI7we0uilh3FhkuLx/HxO1FvYAq63r1pQgcaXZvexlvm32z/L4DbxVRuZUcyF7WDivQvxgEOPGWBbUiFPL5s1V42ZTSkoDE27n1qi2DfZw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Alexei,
On 10/21/26 6:57 PM, Alexei Starovoitov wrote:
> From: Alexei Starovoitov <ast@kernel.org>
> 
> uprobe_register() and uprobe_unregister() stall every fork() in the system
> when some process keeps its mmap_lock busy:
> - register_for_each_vma() sleeps on that mmap_lock with dup_mmap_sem held
>   for writing.
> - fork() of that process sleeps on that mmap_lock with dup_mmap_sem held
>   for reading. The next register_for_each_vma() waits for it, and other
>   forks wait for the writer. The process doesn't have to map the file.
> 
> We found it the hard way by using uprobes in production. uprobes were
> attached to libraries and binaries that many processes map, on a large
> number of hosts. On some of them every fork() was stuck for minutes while
> uprobe was being registered.
> 
> Patch 5 fixes the first one. Patch 6 fixes the second one. Patch 1 is
> a helper for them and patch 9 is the selftest.
> 
> The rest fix old bugs that patches 5 and 6 make easier to hit:
> - Patch 2: exit_mmap() runs under dup_mmap_sem.
> - Patches 3, 4: x86. The removal of optimized uprobe that failed half-way
>   is never finished, and SIGKILL triggers WARN_ON_ONCE().
> - Patch 7: the child loses the breakpoint of an inherited perf event.
> - Patch 8: the tracer that is killed leaves its breakpoints behind.
> 
> A process loops over mmap(4G, MAP_POPULATE) and munmap(). Another process
> calls fork() in a loop. The longest fork() while uprobes are being attached
> and the time to attach, in msec. 32 cpu VM, HZ=1000, no debug options,
> median of 15-45 runs:
> 
>                                        fork()          attach
>                                     before  after   before  after
> the busy process maps the file
>   uprobe_multi, 1 uprobe               201   0.25      217    232
>   uprobe_multi, 4 uprobes              422   0.34     1483   1558
>   perf_event, 4 uprobes                421   0.47     3150   3322
> it forks and doesn't map the file
>   uprobe_multi, 1 uprobe               198   0.07      212    9.6
>   uprobe_multi, 4 uprobes              203   0.08      213   13.4
>   perf_event, 4 uprobes                419   0.08      630   12.3
> nobody keeps mmap_lock busy
>   uprobe_multi, 1000 processes        1.93   1.83     4.24   4.49
>   uprobe_multi, 5000 processes        8.88   8.60     8.33   9.23
> 
> I don't care which tree it goes through. It targets bpf-next only because
> BPF CI will run the patches, including the new selftest.
> 
> Signed-off-by: Alexei Starovoitov <ast@kernel.org>
> 
> Alexei Starovoitov (9):
>   mm: Bring back mmap_write_trylock()
>   uprobes: Don't run exit_mmap() under dup_mmap_sem
>   uprobes/x86: Finish an unoptimization which failed half-way
>   uprobes/x86: Don't WARN if an optimized probe can't be written
>   uprobes: Don't sleep on mmap_lock under dup_mmap_sem
>   uprobes: Don't sleep on mmap_lock with dup_mmap_sem held in dup_mmap()
>   fork: Let the new task point to its mm before uprobes can find it
>   uprobes: Don't leak the breakpoints if the unregistering task is
>     killed
>   selftests/bpf: Test uprobes and fork() with busy mmap_lock
> 
>  arch/x86/kernel/uprobes.c                     |  23 +-
>  include/linux/mmap_lock.h                     |  12 +
>  include/linux/uprobes.h                       |   5 +
>  kernel/events/uprobes.c                       | 260 ++++++++--
>  kernel/fork.c                                 |  13 +-
>  mm/internal.h                                 |   3 +-
>  mm/mmap.c                                     |  33 +-
>  mm/nommu.c                                    |   3 +-
>  .../selftests/bpf/prog_tests/uprobe_busy_mm.c | 447 ++++++++++++++++++
>  .../selftests/bpf/progs/uprobe_busy_mm.c      |  22 +
>  10 files changed, 766 insertions(+), 55 deletions(-)
>  create mode 100644 tools/testing/selftests/bpf/prog_tests/uprobe_busy_mm.c
>  create mode 100644 tools/testing/selftests/bpf/progs/uprobe_busy_mm.c
> 

Are there any plans or would any help be needed to move this series along?
I wanted to share that I tested this series as of e34ea5098071 on
bpf-next/for-next.

Baseline results (with the single selftest patch 9 applied):
uprobe_busy_mm/fork_multi:OK
uprobe_busy_mm/fork_perf:OK
test_fork_not_blocked:FAIL:fork_not_blocked unexpected
fork_not_blocked: got FALSE
test_attach_not_blocked:FAIL:attach_not_blocked unexpected
attach_not_blocked: got FALSE

These waiting stacks were observed while the tests were running:

1. fork waiting on dup_mmap_sem for reading
schedule+0xb2/0x100
percpu_rwsem_wait+0x113/0x180
__percpu_down_read+0x70/0x90
uprobe_start_dup_mmap+0xb4/0xc0
copy_mm+0x97/0x2a0
copy_process+0xc9e/0x14e0
kernel_clone+0xa3/0x310
__x64_sys_clone+0xb8/0xd0

2. uprobe attach waiting on readers to drain on dup_mmap_sem
schedule+0xb2/0x100
percpu_down_write+0xf6/0x140
register_for_each_vma+0x2f/0x470
uprobe_register+0x32f/0x450
bpf_uprobe_multi_link_attach+0x4e6/0x5b0
link_create+0x453/0x4a0
__sys_bpf+0x5b4/0x600
__x64_sys_bpf+0x24/0x80

3. uprobe detach waiting on readers to drain on dup_mmap_sem
__schedule+0x8d0/0xf80
schedule+0xb2/0x100
percpu_down_write+0xf6/0x140
register_for_each_vma+0x2f/0x470
uprobe_unregister_nosync+0x5d/0x150
bpf_uprobe_multi_link_release+0x28/0x90
bpf_link_free+0x4e/0xe0
bpf_link_release+0x14/0x20
__fput+0x112/0x290
__x64_sys_close+0x39/0x70
do_syscall_64+0x122/0x400
entry_SYSCALL_64_after_hwframe+0x4b/0x53

patched results(full series applied. *see note below on rebase conflict):
uprobe_busy_mm/fork_multi:OK
uprobe_busy_mm/fork_perf:OK
uprobe_busy_mm/fork_not_blocked:OK
uprobe_busy_mm/attach_not_blocked:OK
uprobe_busy_mm:OK

There's now a rebase conflict. Some code in patch 6 had to be adjusted.
Between the time the series was submitted and now, a patch (ef694e2d2101)
landed that fixed a race between memcpy() (in dup_mm()) and a concurrent
brk(). Basically the source oldmm could mutate so the fix was acquiring
the mmap_lock before that memcpy(), moving the lock acquisition from
dup_mmap() to dup_mm(). The notable effect is the acquire/release
symmetry that existed in do_mmap() is now spread across dup_mm() and
dup_mmap().

At the time of original submission:
dup_mm()
	memcpy(mm, oldmm, sizeof(*mm)); <- oldmm vulnerable
	dup_mmap(mm, oldmm);

dup_mmap(mm, oldmm)
	uprobe_start_dup_mmap(); <- acquire dup_mmap_sem (read)
	mmap_write_lock_killable(oldmm); <- acquire mmap_lock (write)
	/* copy vma's */
	mmap_write_unlock(oldmm); <- release mmap_lock
	uprobe_end_dup_mmap(); <- rlease dup_mmap_sem

After rebase and fix-up:
dup_mm()
	uprobe_start_dup_mmap(); <- acquire dup_mmap_sem (read)
	mmap_write_lock_killable(oldmm); <- acquire mmap_lock (write)
	memcpy(mm, oldmm, sizeof(*mm)); <- oldmm no longer vulnerable
	dup_mmap(mm, oldmm);

dup_mmap(mm, oldmm)
	mmap_assert_write_locked(oldmm)
	/* copy vma's */
	mmap_write_unlock(oldmm); <- release mmap_lock
	uprobe_end_dup_mmap(); <- rlease dup_mmap_sem

Tested-by: JP Kobryn (CrowdStrike) <jp.kobryn@crowdstrike.com>

