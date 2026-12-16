Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5ED0606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 11:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D2daEpFN
Received: by kanga.kvack.org (Postfix)
	id 1D60E6B05B1; Wed, 16 Dec 2026 06:21:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 160AC6B05B2; Wed, 16 Dec 2026 06:21:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 050006B05B4; Wed, 16 Dec 2026 06:21:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 944866B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 06:21:34 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 2C76080F7D
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:21:34 +0000 (UTC)
X-FDA: 85549605708.07.D09135F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id 759241C0013
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:21:32 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D2daEpFN;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797420092;
	b=LYrlpODsO2OJkHfJY4vIFJ4YefaAli4KOkGVQvlNTjpCgNw0h1SOAvt51oNkBB0I873uB3
	tvwibMouULykXlJe0fjWgCn9vQGTiO19M+yguI35ckNMzAhJw+JrQ6CsBc0vhY8V/iVSbL
	1zqeebpabIKxEOaIznOAro0dtAiI9Ek=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797420092;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T9jNF8kOMEoH6Hs56pCaMGNLW4b70TcTYXK+dQK2m+A=;
	b=x6zZz/mgjBop+rugzIdWwSXrtjT+eIGR09593KUkxxwzZHu2MnNGrnQS5EH5/aOs/ZX8LQ
	jcZxe/4F0+BUpqlnUN/Cwr9o4+7p5+PNdXFLrdyU9bCvXeOA/eQcbaV8GxPYxp4c7MvqQY
	IXo1dsmNN+Xe0Si5jnFul4jpTusqxlo=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D2daEpFN;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id ECCA161273;
	Wed, 16 Dec 2026 11:21:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 464CB1F00936;
	Wed, 16 Dec 2026 11:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797420091;
	bh=T9jNF8kOMEoH6Hs56pCaMGNLW4b70TcTYXK+dQK2m+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D2daEpFN45b9pPyRWMBD6tY6UJhEeJQv9CfSyl7JSYzhoXhIB9tX6NncacdTw6oe+
	 aV4DQne/6Mn5/M+gczDFDr9SwummzsWm3g4anqDrCvDds1MefORUIVVFMGU2jNL7WJ
	 vWtUykYv+i+Z9MdxQ0YbjDoiJKgOU/Un9xyBgptnZfSQZUsLIvC6dQyhmOua5pF94P
	 /ioCcztPoEpeGP3UogJxdBp2IEWZ8kgcU09mHwEClmbAeSp3K4IkprOyByTzKS35Kj
	 hDrPVnAiKRpNQ9o/2HG5b0/NxL4AHCYepcqgyMObbs1DCFudUDJ5CC0YnWm1o+FBv2
	 HSfSJiJNIsepw==
Message-ID: <sashiko-outbox-272880@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/3] taskstats: fill missing fields in TGID
 accounting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bradley Morgan" <bradley.morgan@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Balbir Singh" <balbirs@nvidia.com>, "Balbir Singh" <bsingharora@gmail.com>, "Oleg
 Nesterov" <oleg@redhat.com>, "Yiyang Chen" <cyyzero16@gmail.com>, "Dr .
 Thomas Orgis" <thomas.orgis@uni-hamburg.de>, "Shuah Khan" <shuah@kernel.org>
In-Reply-To: <20261215112109.2101048-3-bradley.morgan@linux.dev>
References: <20261215112109.2101048-1-bradley.morgan@linux.dev>
 <20261215112109.2101048-3-bradley.morgan@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 11:21:30 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 759241C0013
X-Rspamd-Server: rspam03
X-Stat-Signature: rbgqrbukfa5qp9ptm15xk586pbauit47
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797420092-889346
X-HE-Meta: U2FsdGVkX1/b0rn2D9C2M0LS/Ih5lzz5Qpysh+5xz5oYiAcGz2mykJrKop/8WDTSdIOOMPLvgk5fhwAPATODNu/Dk0/J47eS7HOih83mcwvYWOid0JeETr28Bl9SkBOyTQirUeX0i6kgs+v6DnokBGAHGOx7C11ZEkld9kQoZaaEyXoDx+F/XQV/6PAD9z7kTVPPA0Eal3gzjrVEbwWjbRkfhymnPIO5g0clawR0KReMGPRoG+L+RLPQgzwqdQAqd7ejyKF2GMEGQA1KKp0CQz35Dy3Rrp69hjjaqr9hFlGIu1DEsD0Dc+vmXCb/aVQicF/mtjyXfTIPpWM83gWMIeOBV9TYOsMqyTLZw1c7tEPAd+yVDMI1URS9B8kgPoOdi5dXaXOSYVcwCRYnieCsygXpU1hXSl0fZJTkAfi6n7oUvzV6FFCCm4vUs8wH5eIXQXKFAogW02W5aUv6JdmM0By9KPq2HyJBzVR/E41hhQN9HDQ8nxjycMXk1dZjfpDuMaP/M8fubud5MsglcoDHe67xj/bUSSSnxU5EjgsGRwQfXkMPlY613TCNIzVeuKdaxRmtvrAfQ/zt0NcSjRyw79DCkTosfKmOyyJuLCkRdXlJ+qWT2XdXCG95saRsy3kMNB8HFQZZl67imdkC9MA2msC1VYQZ8hM5ailq2+nEYYo3R7Osid+BOXHaWknzS6/Lfy+hq9gfJNBEZ6jlihJXVgehwjpue2THKiDQ+TA3CloGtrZp/YQR0Mu/TIgAFqN6jOgKYzf4mX+VWyPXit5jJ5F7c+ZKQ+A7AGSVoHQ5GIXa0dc/KcCkVgaUJz0I+AkZQr4Yco+z37SXYljumWxAHJV2zS8S3T1RphipgtCuhkyeDcsq+t51NAJNtAED7TIzfkyf0NP4keFoQte/NViGMWRbiXlcdofDQzedpL5hKp6FyiUbJZx52+JztuJgp+uV/0EpCzctnnONx58dIEY
 s8j5VN9d
 DA80dTDDPwRBwKzFNGHpyHgSzsxv6IZiuLKQeidmlr4R2LkZHn8W8yjzuf1MIW5U26olI5unm0PAW4H9vmetXXOdGDrNYD+6KIhoaupPxohqSyvajWlRXCZNurDofbAjB047mTHBCDf3azhyCKzZ3079umAbPEPfAqPZa+F8k+XR6fBB7dakdHVnnqb9Mib63ZBWjry/crl2lIJbszlImNl4MGdgLSv3tBrUM8Cu902SF1iGbi3POukBLvHuhoQY7z/3axh8oM02ecq9q40N7wxuJAeU6oL93+puWGGncXqJtNhDieCkQ6ufZeg7waPCnoRJwZtNsY9l2ReEsY652ObeZ9zdTWeKLpWIM0oaVB1vXRuFHIlMC9iYX6Vsr+b8kRp+bMHr/9m/CWb68LhI4YuFTw40+16O/BgoHhcbMN3LED4zXhrrQnbkl9jZXAEOae0sAH4AfGz9YTLBMaKi7+gWzrSogBw48hSHpJRuGEDX98FSQ2LhMiTibQmPR3NMPtUDqWlybQsAMrBFLyPbECbKJ95Ip5mKZ0PcU4wot0tr/x5BpP/jDw1yD/AWUYFvYAYx9yHqRH3hliGycHkhthHCliZpao285F4h5vpFnVhHNQBJ/9nYUraxaKZOnmLe/VoGpUaB8S/NNgClp5HJX2gysbPzmdUZFriQVQ0QJexE4Y3auH4hgdHnvHgrdb2Rz0HnUuz8Hpq3QjM7OowTIG9rwVzpvMLcO7OnX5WYTnBL24VChx1bb6aVBjkX2MC9vUuaB+9SeFeh/+g81J7WwL0yEaxJ1eRRow+EZMPG6Op0qQKTWLSzs4q+gmH7pMr+M1SZW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] taskstats: sleeping mmput() inside rcu_read_lock() in
  fill_stats_for_tgid()
- [Medium] taskstats: fill_stats_for_tgid() can pick exiting mm-less
  thread for sample_tgid_mm()
- [Medium] taskstats: sample_tgid_mm() ignores CONFIG_TASK_XACCT for
  hiwater fields
- [Medium] tsacct: per-thread KB_MASK in xacct_add_tgid_tsk() drops I/O
  counts
- [Medium] taskstats: per-exit sample_tgid_mm() bounces mm_users and
  exe_file refcounts
- [Medium] taskstats: redundant per-thread work under siglock in
  tgid_stats_add_task()
--

commit bedafb13c4604ac34e894c1f184f1b4c9157da7a
Author: Bradley Morgan <bradley.morgan@linux.dev>

taskstats: fill missing fields in TGID accounting

This patch populates additional basic, extended, and memory/executable
fields in TGID taskstats records by accumulating per-thread stats in
tgid_stats_add_task() and xacct_add_tgid_tsk(), and sampling shared mm
hiwater and exe information outside sighand->siglock.

Link: https://lkml.indiana.edu/2603.3/10973.html
Link: https://lkml.indiana.edu/2603.3/13249.html

> diff --git a/kernel/taskstats.c b/kernel/taskstats.c
> index bf517788b8409..a5d5e88b83454 100644
> --- a/kernel/taskstats.c
> +++ b/kernel/taskstats.c

[ ... ]

> @@ -228,17 +230,88 @@ static void tgid_stats_add_task(struct taskstats *s=
tats,
>  	do_div(delta, NSEC_PER_USEC);
>  	stats->ac_etime +=3D delta;
> =20
> +	/* group walltime, same for every thread, set not summed */
> +	delta =3D now_ns - tsk->group_leader->start_time;
> +	do_div(delta, NSEC_PER_USEC);
> +	stats->ac_tgetime =3D delta;
> +
>  	task_cputime(tsk, &utime, &stime);
>  	stats->ac_utime +=3D div_u64(utime, NSEC_PER_USEC);
>  	stats->ac_stime +=3D div_u64(stime, NSEC_PER_USEC);
> =20
> +	task_cputime_scaled(tsk, &utimescaled, &stimescaled);
> +	stats->ac_utimescaled +=3D div_u64(utimescaled, NSEC_PER_USEC);
> +	stats->ac_stimescaled +=3D div_u64(stimescaled, NSEC_PER_USEC);

[Severity: Medium]
Does calling this per thread under sighand->siglock with IRQs disabled do
redundant work on large thread groups?

On architectures without CONFIG_ARCH_HAS_SCALED_CPUTIME (including x86_64
and arm64), task_cputime_scaled() just calls task_cputime() a second time,
repeating the vtime->seqcount retry loop and sched_clock() read under
CONFIG_VIRT_CPU_ACCOUNTING_GEN plus two 64-bit divisions for every thread.
Computing ac_tgetime once per group and avoiding the duplicate cputime read
and divisions when !CONFIG_ARCH_HAS_SCALED_CPUTIME would keep IRQ-disabled
siglock hold time down.

[ ... ]

> +/* Every thread shares one mm, sample it once, no siglock held. */
> +static void sample_tgid_mm(struct task_struct *tsk,
> +			   struct tgid_mm_sample *sample)
> +{
> +	struct file *exe_file;
> +	struct mm_struct *mm;
> +
> +	memset(sample, 0, sizeof(*sample));
> +	mm =3D get_task_mm(tsk);
> +	if (mm) {
> +		sample->hiwater_rss =3D
> +			get_mm_hiwater_rss(mm) * PAGE_SIZE / 1024;
> +		sample->hiwater_vm =3D
> +			get_mm_hiwater_vm(mm) * PAGE_SIZE / 1024;
> +		sample->have_mm =3D true;
> +		mmput(mm);
> +	}

[Severity: Medium]
Should sampling hiwater_rss and hiwater_vm be gated on CONFIG_TASK_XACCT?

hiwater_rss and hiwater_vm are documented extended accounting fields that
xacct_add_tsk() only populates when CONFIG_TASK_XACCT is enabled.  Sampling
and applying them unconditionally here makes TGID records diverge from
per-PID records and adds unnecessary get_task_mm()/mmput() work when
CONFIG_TASK_XACCT is disabled.

[ ... ]

> @@ -263,10 +336,19 @@ static int fill_stats_for_tgid(pid_t tgid, struct t=
askstats *stats)
>  		if (tsk->exit_state)
>  			continue;
> =20
> +		if (!live) {
> +			get_task_struct(tsk);
> +			live =3D tsk;
> +		}
>  		tgid_stats_add_task(stats, tsk, now_ns);
>  	}

[Severity: Medium]
Can this pick an exiting thread whose mm has already been cleared while
other threads in the group are still live?

In do_exit(), exit_mm() clears tsk->mm well before exit_notify() sets
tsk->exit_state.  If the group leader is in that window, it gets latched
into live and sample_tgid_mm() gets NULL from both get_task_mm() and
get_task_exe_file(), missing hiwater and exe updates from surviving
siblings.  Checking !(tsk->flags & PF_EXITING) or tsk->mm before latching
live would avoid this.

> =20
>  	unlock_task_sighand(first, &flags);
> +	if (live) {
> +		sample_tgid_mm(live, &sample);
> +		apply_tgid_mm_sample(stats, &sample);
> +		put_task_struct(live);
> +	}
>  	rc =3D 0;
>  out:
>  	rcu_read_unlock();

[Severity: High]
Can sample_tgid_mm() sleep inside the RCU read-side critical section here?

sample_tgid_mm() calls mmput(), which unconditionally calls might_sleep()
and synchronously tears down the mm in __mmput() if the target thread group
finishes exit_mm() concurrently.  That triggers a sleeping-in-atomic bug on
every live TGID query with CONFIG_DEBUG_ATOMIC_SLEEP and can schedule in an
RCU read-side section or stall RCU on production kernels.  Since live is
already pinned by get_task_struct(), rcu_read_unlock() can move before the
if (live) block.

[ ... ]

> @@ -281,15 +363,21 @@ static int fill_stats_for_tgid(pid_t tgid, struct t=
askstats *stats)
> =20
>  static void fill_tgid_exit(struct task_struct *tsk)
>  {
> +	struct tgid_mm_sample sample;
>  	unsigned long flags;
>  	u64 now_ns;
> =20
> +	if (!READ_ONCE(tsk->signal->stats))
> +		return;
> +
> +	sample_tgid_mm(tsk, &sample);

[Severity: Medium]
Does calling sample_tgid_mm() here run on every exiting thread of a
multi-threaded process, even when !group_dead and no taskstats listeners
are registered?

taskstats_exit() calls fill_tgid_exit() before checking whether
listener_array is empty.  Each call acquires task_lock() twice (calling
get_task_exe_file() instead of get_mm_exe_file(mm) while already holding
mm) and bounces shared mm->mm_users and exe_file->f_ref across CPUs on
every thread exit.

> diff --git a/kernel/tsacct.c b/kernel/tsacct.c
> index 48320684c7c01..8b8c4fac18f82 100644
> --- a/kernel/tsacct.c
> +++ b/kernel/tsacct.c
> @@ -119,6 +119,29 @@ void xacct_add_tsk(struct taskstats *stats, struct t=
ask_struct *p)
>  	stats->cancelled_write_bytes =3D 0;
>  #endif
>  }
> +
> +/* Same math as xacct_add_tsk(), summed. Hiwater is sampled once. */
> +void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
> +{
> +	u64 coremem, virtmem;
> +
> +	/* convert pages-nsec/1024 to Mbyte-usec, see __acct_update_integrals */
> +	coremem =3D p->acct_rss_mem1 * PAGE_SIZE;
> +	do_div(coremem, 1000 * KB);
> +	stats->coremem +=3D coremem;
> +	virtmem =3D p->acct_vm_mem1 * PAGE_SIZE;
> +	do_div(virtmem, 1000 * KB);
> +	stats->virtmem +=3D virtmem;
> +	stats->read_char +=3D p->ioac.rchar & KB_MASK;
> +	stats->write_char +=3D p->ioac.wchar & KB_MASK;
> +	stats->read_syscalls +=3D p->ioac.syscr & KB_MASK;
> +	stats->write_syscalls +=3D p->ioac.syscw & KB_MASK;
> +#ifdef CONFIG_TASK_IO_ACCOUNTING
> +	stats->read_bytes +=3D p->ioac.read_bytes & KB_MASK;
> +	stats->write_bytes +=3D p->ioac.write_bytes & KB_MASK;
> +	stats->cancelled_write_bytes +=3D p->ioac.cancelled_write_bytes & KB_MA=
SK;
> +#endif
> +}

[Severity: Medium]
Does applying KB_MASK per thread before summing drop I/O and syscall counts?

Masking each thread's ioac counters with KB_MASK discards up to 1023 bytes
or 1023 syscalls per thread (and do_div() similarly truncates coremem and
virtmem remainders per thread).  If a thread pool has many workers that
each issue fewer than 1024 syscalls or non-KiB-aligned I/O, every thread
contributes zero and the TGID record reports zero, unlike
do_io_accounting() in fs/proc/base.c which sums raw per-thread counters.
Accumulating unmasked totals and applying KB_MASK once when building the
reply would preserve the group totals.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215112109.2101=
048-1-bradley.morgan@linux.dev?part=3D2

