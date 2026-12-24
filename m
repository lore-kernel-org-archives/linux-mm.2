Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 597DD606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 13:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gOFC9Nk3
Received: by kanga.kvack.org (Postfix)
	id 0A3626B05B3; Thu, 24 Dec 2026 08:20:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 005A26B05B4; Thu, 24 Dec 2026 08:20:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE8376B05B5; Thu, 24 Dec 2026 08:20:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B060E6B05B3
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:20:10 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2C9CC160B4D
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:20:10 +0000 (UTC)
X-FDA: 85578934980.17.4E02EA2
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 698AA140008
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:20:08 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gOFC9Nk3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798118408;
	b=nvFHDswyp6tyAa1UqaYLk2T+UhhZWsvQ0GsytbR8bND3kbHv54DLacYVU7zcmZbwCCQG5h
	5sS5pKaOU+I8LjyITWfs8K40/WXKAqfDUdaZ1Mco8BIyO9r8WhGISM4bqi6JzSo5DjMjwl
	XOpP3SLryBufqu2eXIgwYCoHdhf7i3U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798118408;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=QRDxxqC713POUMzMnAGwJ298m8xwDosNA3F9xoCGWiM=;
	b=vUawu/f9FH2Qp8HOlcoEBZSkXLe9KYt6OOwRiDMaq6Eg1riB4cGPKSW45JzaSM3wKID/g8
	qq14Zyqrjhrj8WhD09Kmj+bsftfCKe3/WnlNqFL2RKLRMzLCkgZQCSuGBnjzH/lGOCL69y
	qZO1EuR+Q8llRv9IWZXBzXYU6KzaGCA=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gOFC9Nk3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9A57D41A1A;
	Thu, 24 Dec 2026 13:20:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 694601F000D9;
	Thu, 24 Dec 2026 13:20:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798118407;
	bh=QRDxxqC713POUMzMnAGwJ298m8xwDosNA3F9xoCGWiM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gOFC9Nk34Nz6FLFAfCBiZh7qLv/o0BuBdhDPJn2o0EhnHdQ0Tg+E9D/CiKnFbznnt
	 Tkmwb6kGRLDVjU3qx/i8H1rZmLdPakCpI+622VNZCk6e+MvOZ3v1QaEugWkFhgg7fF
	 m84TK+0wBPPpTT53gmPSVg+OEeRhwsBW0xdzZc5oYakTDcL1XfjvrAYKibZZazCIlh
	 /j+iNv3PJ66WB8q/LXH3NEvHIUgYoSixOPwl++lZQjmKTQID6DlHfnBgE8/Wtksk3w
	 4HKQDEGnpXl5rRXampOz+7wO5E1AJ75xLWsucym8H5a9TmpMKqTMOgFnRzsIBTTh4R
	 ACuO71gQ4HivQ==
Message-ID: <sashiko-outbox-287367@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] sched/cputime: Flush pending user and guest
 vtime at exit
Reply-To: sashiko-reviews@lists.linux.dev
To: "Keisuke Nishimura" <keisuke.nishimura@inria.fr>, "Frederic Weisbecker" <frederic@kernel.org>, "Kees
 Cook" <kees@kernel.org>, "Ingo Molnar" <mingo@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "Juri
 Lelli" <juri.lelli@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "David
 Hildenbrand" <david@kernel.org>, "Rik van Riel" <riel@redhat.com>, "Thomas
 Gleixner" <tglx@kernel.org>, "Frederic Weisbecker" <fweisbec@gmail.com>, "Wanpeng
 Li" <wanpeng.li@hotmail.com>
Cc: "Dietmar Eggemann" <dietmar.eggemann@arm.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Ben
 Segall" <bsegall@google.com>, "Mel Gorman" <mgorman@suse.de>, "Valentin
 Schneider" <vschneid@redhat.com>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Michal Hocko" <mhocko@suse.com>, "Ingo
 Molnar" <mingo@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261223131830.478701-3-keisuke.nishimura@inria.fr>
References: <20261223131830.478701-1-keisuke.nishimura@inria.fr>
 <20261223131830.478701-3-keisuke.nishimura@inria.fr>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 13:20:06 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: sc7f19juunut1nbdfizatt8b9r3n3jwo
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 698AA140008
X-HE-Tag: 1798118408-766983
X-HE-Meta: U2FsdGVkX19M9EdjNr9hA4aWgI9bx6EW8qnzh4JDhmoL118HMW4yntZ7LKl5sxTjCuFLYFxo9Sw9JSDK0b6R2BufO1keToXMzkjwCjPUDyG1mTQQR/biN7iwMLbdqxdsZZpIhHDd80jM1VzzPt62zwCyr/hOCy2E4RCmqzeRPACtMpbeQaOr1/X8su/07e69LuGzyzaIh1T403aAhR3UTfz7zKMs8jyU8ifkKNLPDlC4Piiw/XKMvgV0ZOZhcG9M9g5c9S2yoAZ8MwbeHuyQeTSxiHzNGUavBwjpJkgeh2H1E/tpkf9TrJeKIWkHZo8Nl9KJkuOPx/61IOrTZT7phJHrrUBaGNIwKSwUnrBnla0h6BasjcRCwKmlbkpBsqQUanRlMlKn+94SczTIfIzFiLnlzUTkl/KVwRQly9A494PW2tJYdoK6vCdd4ZfJxI2bO4x5y+BBZXQpDKBxoDTTyoyZKKyOK7C2sijbnILyAFINtT7sSZMPEJPj9y5aBxGO5ynxZpbm87eVyCLDYBTll9Mo3LcKjlmeIX9W5Dg5i+EQfGI1jTL6VzKkef9YYp3Q0sFJ4YtEC/qkSWrN0xfdtwudgP/rd5yHD39uHW2MOdW8AnACoZ6thazO7X9cJS2uuqyrfSjf4KykeUxOCAxSqshHNTjdrF2TAjbvoL+1HzwBhRnLR1wa2QEzPH6KWivTwNe4SW59AXqYa1inWc5sSaHw9b6v/dAO6ppL6uouHu3MK4NsJi7dNRgUfCf9ls0hfA/bKMuKJglnAMeglytLHQxBlPQYWLd2Y3dCYj9bbnJP5lwfm0zrtEAaqfS49+UtWQQGvyxGIBbfaCv8xChBu3r6KZFd0iPl/bZ+HXZaLo57hIVIOpdSg046AQLINrg1ypYLgkD4pQjzdwnhX24gxpRgkUJwuhWzSuulzM1CvYRnH9i7+6ycNyU93+mAeNDVZOzEZ9pJei+x/Lm8c22
 L4q5GEmt
 d4HLHgZuga1VJEy3J8D9kOwKpMJUOIOqdA25VefusI3J5RdYQJzc9tLXa+QmZcefDBkmoJ/cMylLlX994d1zUpYgOquPJiXEzmN/lpedVvWOJDWtOHdwNn4+k5/I7gcsMFsj7Qkh7LWgLZ1HxLkjdu13NZvRriKznuJKLTaYMLm1KpHWoYhVnGSmz3b9N9qECL0idEKxdi7sC5d4riG4513ijVkd811K6NPpS9lL3PNpe2onv2XJcVwPO2cjypK4X1nhgpG5mvGWsxCmvY0T3RsijPNw+Gc1zC38a8qrNlrekFI9sIob/GhtqYNh1qWjVjgdsCQMQ0fMe2H9FiURDpE/SVBpD7uvQnezDzut7uOTIZQGvyrgJhMjVtoEjbUtaar0ljTfM29U7q0XG8gRW3JBYskKInIFj7wO5a7q6nDUXVNd9xoC+J0mxZbcpTdBcSM8i9jpaYAfwL1Qei5WPNAUMkHxpOgYHcF0ChlXXZPHMNpqj/Fl8Y81fpphG0TFoGTNnb98Vr3RlfhyiigaCaN3TED40oYK0b7qTy+TCpxUZOA1LDAlj/8NRWlZIISdnKtGmo2/1dfBNYOA56I2KU6n9TQNJ9qt7gr7DIWtpWLsoLEEm4hgM3XC+AC5gy33fEQISyEtIgKVrgQLx09oGCtSX5oYIgmiTNQA0f1kcOxXDgGB5C2rB7nmAaDkUUiDEREGros47AmTNHuMc22wYzZGhWMGZYoygooQs1kh1NxhB/Rwnyr60ND7a+g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] sched/cputime: vtime_exit_task() omits vtime->stime, losing
  stime at exit
- [Medium] sched/cputime: vtime_exit_task() can underflow
  __acct_update_integrals()
- [Low] sched/cputime: vtime_exit_task() runs unconditionally on every
  task exit
--

commit a9decb1d4886c8ecad8cdf952ba29bdf48b32f57
Author: Keisuke Nishimura <keisuke.nishimura@inria.fr>

sched/cputime: Flush pending user and guest vtime at exit

This commit adds vtime_exit_task() and calls it from do_exit() to flush
pending user and guest vtime before the task exits.

> diff --git a/include/linux/vtime.h b/include/linux/vtime.h
> index 82825e7754993..82a27f9d951a2 100644
> --- a/include/linux/vtime.h
> +++ b/include/linux/vtime.h
> @@ -18,12 +18,14 @@ extern void vtime_user_exit(struct task_struct *tsk);
>  extern void vtime_guest_enter(struct task_struct *tsk);
>  extern void vtime_guest_exit(struct task_struct *tsk);
>  extern void vtime_init_idle(struct task_struct *tsk, int cpu);
> +extern void vtime_exit_task(struct task_struct *tsk);

[Severity: Low]
Should vtime_exit_task() be an inline wrapper gated on
vtime_accounting_enabled(), like the other generic vtime hooks?

CONFIG_NO_HZ_FULL=3Dy forces CONFIG_VIRT_CPU_ACCOUNTING_GEN=3Dy even when
nohz_full=3D is not set at boot.  Calling vtime_exit_task() unconditionally
from do_exit() disables IRQs and bumps vtime->seqcount on every task exit,
even when generic vtime is inactive or vtime->utime and vtime->gtime are 0.

[ ... ]

> diff --git a/kernel/sched/cputime.c b/kernel/sched/cputime.c
> index 822c55a5e4a06..8241fb37df0d6 100644
> --- a/kernel/sched/cputime.c
> +++ b/kernel/sched/cputime.c
> @@ -1036,6 +1036,29 @@ void vtime_task_switch_generic(struct task_struct =
*prev)
>  	write_seqcount_end(&vtime->seqcount);
>  }
> =20
> +/*
> + * Flush the pending user and guest time of the exiting current task. It=
 does
> + * not return to userspace, so only system time can become pending after=
 this.
> + */
> +void vtime_exit_task(struct task_struct *tsk)
> +{
> +	struct vtime *vtime =3D &tsk->vtime;
> +	unsigned long flags;
> +
> +	local_irq_save(flags);
> +	write_seqcount_begin(&vtime->seqcount);
> +	if (vtime->utime) {
> +		account_user_time(tsk, vtime->utime);
> +		vtime->utime =3D 0;
> +	}

[Severity: Medium]
Can flushing sub-tick vtime->utime here without flushing vtime->stime
underflow delta in __acct_update_integrals()?

On a nohz_full CPU with CONFIG_TASK_XACCT, a task with pending vtime->utime
calling execve() runs acct_update_integrals() in bprm_execve().  That uses
task_cputime(), which includes unflushed vtime->stime + vtime_delta(vtime),
and advances tsk->acct_timexpd without updating tsk->stime.

If a fatal signal sends the task into do_exit() before returning to
userspace, vtime_exit_task() runs while tsk->mm is still non-NULL and
account_user_time() -> acct_account_cputime() passes raw
tsk->utime + tsk->stime < tsk->acct_timexpd.

In __acct_update_integrals(), the unsigned subtraction
delta =3D time - tsk->acct_timexpd then underflows, bypassing the TICK_NSEC
check and corrupting tsk->acct_rss_mem1 and tsk->acct_vm_mem1 reported by
taskstats.

> +	if (vtime->gtime) {
> +		account_guest_time(tsk, vtime->gtime);
> +		vtime->gtime =3D 0;
> +	}
> +	write_seqcount_end(&vtime->seqcount);
> +	local_irq_restore(flags);
> +}

[Severity: Medium]
Does omitting vtime->stime here lose pending system time when the exiting
task runs on a housekeeping CPU?

If a task accumulates sub-tick vtime->stime on a nohz_full CPU, is
switched out into VTIME_INACTIVE, and migrates to a housekeeping CPU
before or during do_exit(), vtime_accounting_enabled_this_cpu() is false
so vtime_task_switch() skips vtime_task_switch_generic().

With vtime->state left at VTIME_INACTIVE (< VTIME_SYS), task_cputime()
skips vtime->stime during exit accounting, and the TASK_DEAD flush in
vtime_task_switch_generic() never runs at do_task_dead().  The pending
vtime->stime is permanently lost from the task and thread group accounting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223131830.4787=
01-1-keisuke.nishimura@inria.fr?part=3D3

