Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C24B606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 10:37:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OsusTHuF
Received: by kanga.kvack.org (Postfix)
	id 88AF56B05B0; Mon,  7 Dec 2026 05:37:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 862EC6B05B8; Mon,  7 Dec 2026 05:37:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7791A6B05B9; Mon,  7 Dec 2026 05:37:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 49BC66B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:37:42 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 3B7181208CD
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:37:41 +0000 (UTC)
X-FDA: 85516835922.27.01795F6
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf23.hostedemail.com (Postfix) with ESMTP id 9B8FC140009
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:37:39 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OsusTHuF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796639859;
	b=p65A5BYQyWEmi8HZNxUbBpA4B6ldqJiGiQd4jKYE5e+l0d6XT1mwXM0094lr/oHXjMjyv8
	5J2fspaaU+S8FUaThFSvSuawwnQ1RACMNdawWzFaOR1pA64zEcRypXvvzlMQzKnXAinI+m
	mm2yIZCwRwBnb1rjw+koOL+oTstsK/w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796639859;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EwbFVOTNQ1OiN1pvT+O4U0zYPUEndJO6ZhBaNgoS3Z0=;
	b=CDfIHat/KA3xz0x2Pl41HqwTrljfrb9sFdjznJ7356Nrxh5WSPkp2umiYdqo4DyXqIg5Ko
	cpXZ/GcSASJVy83ocmovg8q8WvRyD1qbPv6yFEBiOaL0+CC5+3zDqwDqedS7MO+YtGOFIY
	dQDHCxRwhDMvyJDTWQfCDhFaxolycU4=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OsusTHuF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 866C1614D3;
	Mon,  7 Dec 2026 10:37:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F23121F0093B;
	Mon,  7 Dec 2026 10:37:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639858;
	bh=EwbFVOTNQ1OiN1pvT+O4U0zYPUEndJO6ZhBaNgoS3Z0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OsusTHuFL/pfR4uEv0wjigNnM+o2X9JbcvtwcbzoAUyQppJAH/5v5b4iGo1qdL5+6
	 9x3BWooO+21BmLpW4g8QTHKXo+DaUqQakv6eCoPQ+4El4Xdq1TLfZ2l4OgqdUMAkap
	 zcNvvy/8350rNHUiTwj4/sCTsngJ9FYtFEvKNV2n8QNIGnQrV/3lMDwWk30EFtyiz7
	 jEbcZzh5f+lsEZ8vY7chu9MXy5FSm1HQ097Vh/40a7J+PBQFs483XceHmtU88oB+/O
	 EoTyUrp5dPidC/i5JjwvpnwwbhA2JIwRs9RHlCTt2DqQDd4T91BkxMv0mj88PTzfpN
	 gofq+wB6g2RQQ==
Message-ID: <sashiko-outbox-253812@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 20/29] signal: Support run fds in
 pidfd_send_signal()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261207044042.3902629-21-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-21-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 10:37:35 +0000
X-Rspamd-Queue-Id: 9B8FC140009
X-Stat-Signature: sfntnc9zpf6e95jot5yezakjec8bumob
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796639859-99384
X-HE-Meta: U2FsdGVkX18c6nCT6keOSzLiAKP6dJOJrd8+3SqA8CEFSjs7CqZ5WgtIrHlPK9RjnD/Utof6+t+HR+l8NgoDfHaLoQemAJ+ABQ6LsqWSsUqDZUcDA2Oy3oDsnmlY6phxz/E8lGOeDevwR4iACvF83fVzF921KWIldjHi+LzreqtW6JWvdWdvg5KlYdCaFSwNvpCXd3DKsQsWmNqpMjIOLF67BKf37O53co+MA/qAVBv5MlVqMvhdUEAADbtaZ0BXWV/QUoeKhLu9YXdE3iyhLt81V6nM/U0XviAoVhOHOU2ogEhjWDfhBgzQ0ZTS53NQ28newV9Ykyk3RnoOW6Gn5OZsxQT8VVrgeS13VshXLMbgdtBk8mEv5Sxa3Y1we9iZ5IWSaK3Qxs/IfN2gPSNQ020GZ/54I4lrmqtEL8osmQNxDWTch9WZGxYTkMI5G5lUZh9jGkQo89PXTeIhglu84iJBgpMcuDw0kMOzp+E3NobnU3lZ2ZJkWk/P28n9AKiK3BBXtk7Nhfw4FhdGEzQnYRA8k05id3qczM15XP8C6+/K443isI5HdGH2AxrG3SnitmzZ9aCrpZNCHLKNdm/nKSKlXMt7d7mgzYiEBQRULnp30DZ5GpanGd2HgAM6fgkp1p77muR9HNQPSdhc2Vj2O92Oo0zFV9ruUGPqUAcpCnMUin9zmEEwSaXsbGhzkXVvDXOykXfBpD2tYOMe73E8cygRs7NEBUPWrTRxOAHoE3X7nHR+Bmxd5tt2pTs5rXclzbBo9coSEgPGTGJ7STT64+7TLOT5p63vE01xeR3EC8TtCpMv43YHjx35glQF1Uop/N2rwmSVnkyudofFwGW9Bpiu+HsYkDCSXbwaizUlMO/GcCbakc8fwOOnLR6kz0dVbfWwTwa+ssglfHVPrTV9UPYa8nnK/9yg4qzDrScqz0E9O0jiGbYpvOQzRDUM/+XKerqPZ4hTzQp/kBDcuIP
 exL+7I93
 OwVo7wq0tilDcsqTkdj72RsAw37WEuFe+Pn/09b7X7YDUVNxjIwRV1GNValRYK+meDMteL2woTRayOVNw6n4M98/pcEUQCUmOHl5gqZW9nPUzi6g1tsb0K6RUvUS4TiUoR+sLktdx1uMMkZt9Jp7OAKM2mvFOglIjuzadCMdU8URsGNmvQ8PY7+CCziSqAXfgwSH17RRKZCBdmDCCfpTHLXv1hZLpmR1KhFSZBT6sPce22yCjnqT8RdLg1WSYXHjyuqWE/uXoBDrvL729DG79HPIaUg0YzNUzNFyda8RABi2xyez3Ob/lchbTCfbby2Z9MzVSWKtPHitlDAfeUz1B99IMeQ3JeOHFXNadautTJlumAIoIR2YhZrgPb3d7oKYOlFu4E2vvU0V8zlKYCooVuOqMBTdUA9vB7GgbAKMT7Y/W75I84Hbf7WRH5Hvu6F5WEj0IrFC4Nj2JFtZdKUAvLbiuKNe7NBkzklCoQIKBw0R3aiknmUqiCWODH7wCWldaL4r421k7Vo4fDv+ZXWZydu1PxQ/6Qp57ZvIB0bxqS9CZk1qbdOsNJ37hCNJvkcAWsXsxyM1XSVvkxHiPg22HuhD+FpZIZkGPdG1h5r4EYcDjMasR9RfjksHZANE4gzqbJhc7NxtZ70dxqgJ38oBeU7qnvL39JaFNMlRaOtheq4MJgZoAn/Pv+EUnKwAxruXoRD09J9y4jJ4jm12bf2utcdSbKF50/AQ+YYVVv4t5vaj1o2i+WASGDEzXcLya+ZLaUAw8F+f3IkfrqshjAQHuQbEJhox4X/wmFveWxmUy9jaselZae/3+cw38GejW8FGnzG9TKNTa9VWYv6sRdB8rxNDAaX1UdrRM8pXLA81mTV7lQCVYiFpA+F02W9iLAcm56Zms+NR1fhjE5akoQ5FGH5Zw6uS3qDxclcz50hdaTVdOX1pfCXoIglkIsQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] runfd: missing early break on sig =3D=3D 0 probe success in
  runfd_send_signal()
- [Medium] runfd: in-flight forks by PID 1 miss signals in
  runfd_send_signal()
- [Low] runfd: missing linux/errno.h include in include/linux/runfd.h
- [Low] signal: runfd_send_signal() returns undocumented -EXDEV on pidns
  mismatch
--

commit bbec21f0cc073eb39e736be833c52cf75ea2e8ae
Author: Jarkko Sakkinen <jarkko@kernel.org>

signal: Support run fds in pidfd_send_signal()

This commit extends pidfd_send_signal() to accept run file descriptors and
dispatch them to runfd_send_signal(), which walks the run's PID namespace
IDR under tasklist_lock to signal each thread group.

> diff --git a/include/linux/runfd.h b/include/linux/runfd.h
> index 910cbcd07fed0..f5213dee4db71 100644
> --- a/include/linux/runfd.h
> +++ b/include/linux/runfd.h

[ ... ]

> @@ -49,6 +52,13 @@ static inline long runfd_waitid(int upid, struct waiti=
d_info *infop,
>  {
>  	return -EINVAL;
>  }
> +
> +static inline int runfd_send_signal(struct file *file, int sig,
> +				    struct siginfo __user *info,
> +				    unsigned int flags)
> +{
> +	return -EBADF;
> +}
>  #endif /* CONFIG_RUNFD */

[Severity: Low]
Does include/linux/runfd.h need #include <linux/errno.h>?

The header only includes linux/types.h, so compiling with CONFIG_RUNFD=3Dn
fails with undeclared EBADF (and EINVAL in runfd_waitid()) if an includer
does not pull in linux/errno.h beforehand.

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> index 7650e2f04b571..a8df3d78534a8 100644
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c
> @@ -376,6 +376,68 @@ long runfd_waitid(int upid, struct waitid_info *info=
p, int options,
>  	return ret;
>  }
> =20
> +/**
> + * DOC: pidfd_send_signal
> + *
> + * ``pidfd_send_signal(run_fd, sig, NULL, 0)`` attempts delivery once per
> + * member thread group in a running run. Use ``sig =3D=3D 0`` to probe e=
xistence
> + * and permission without sending a signal. ``info`` must be ``NULL``,
> + * ``flags`` must be ``0``, and the caller must run in an ancestor active
> + * PID namespace.
> + *
> + * Permission is checked separately for each group. The call succeeds if
> + * at least one group accepts the operation; others may have been denied.
> + * If all attempts fail, the first error other than -ESRCH or -EPERM tak=
es
> + * precedence, then -EPERM if any group denied permission, otherwise -ES=
RCH.
> + */
> +int runfd_send_signal(struct file *file, int sig,
> +		      struct siginfo __user *info, unsigned int flags)
> +{
> +	struct run *run =3D file->private_data;
> +	struct pid_namespace *pid_ns =3D run->ns->pid_ns_for_children;
> +	bool any_success =3D false;
> +	bool any_perm =3D false;
> +	int other_err =3D 0;
> +	struct pid *pid;
> +	int nr;
> +
> +	if (info || flags || !valid_signal(sig))
> +		return -EINVAL;
> +	if (!pidns_is_ancestor(pid_ns, task_active_pid_ns(current)))
> +		return -EXDEV;

[Severity: Low]
Should this return -EINVAL to match pidfd_send_signal() on pidfds, or
document -EXDEV in DOC: pidfd_send_signal?

In kernel/signal.c, the pidfd path in pidfd_send_signal() returns -EINVAL
when !access_pidfd_pidns(pid) fails for the same ancestor PID namespace
check.  DOC: pidfd_send_signal describes the ancestor requirement and
-ESRCH/-EPERM semantics, but does not mention -EXDEV.

> +	if (READ_ONCE(run->state) !=3D RUNFD_RUNNING)
> +		return -ESRCH;
> +
> +	scoped_guard(rcu) {
> +		read_lock(&tasklist_lock);
> +		idr_for_each_entry(&pid_ns->idr, pid, nr) {
> +			struct task_struct *task =3D pid_task(pid, PIDTYPE_TGID);
> +			int err;
> +
> +			if (!task)
> +				continue;
> +
> +			err =3D group_send_sig_info(sig, SEND_SIG_NOINFO, task,
> +						  PIDTYPE_MAX);

[Severity: Medium]
Can in-flight forks by PID 1 miss signals here when PID 1 ignores them due
to SIGNAL_UNKILLABLE?

CPU0 (PID 1)                      CPU1 (caller)
copy_process()
  hlist_add_head(&delayed.node,
    &current->signal->multiprocess)
                                  runfd_send_signal()
                                    read_lock(&tasklist_lock)
                                    group_send_sig_info(SIGTERM, ...,
                                      pid1, PIDTYPE_MAX)
                                      __send_signal_locked()
                                        prepare_signal() -> false
                                        goto ret  <-- skips multiprocess
                                    read_unlock(&tasklist_lock)
  write_lock_irq(&tasklist_lock)
  shared_pending =3D delayed.signal <-- misses SIGTERM
  attach_pid(child, PIDTYPE_TGID)

Because PID 1 has SIGNAL_UNKILLABLE set, sig_task_ignored() returns true
for non-kernel-only signals with SIG_DFL even when force is true.  In
__send_signal_locked(), prepare_signal() then short-circuits to ret before
the type > PIDTYPE_TGID loop updates t->signal->multiprocess.

The forked child does not inherit SIGNAL_UNKILLABLE and is not yet
attached to PIDTYPE_TGID during the IDR walk, so it starts having missed
the signal.  When runfd_send_signal() is called from inside the run's own
PID namespace, force is false in send_signal_locked(), so even SIGKILL and
SIGSTOP are skipped on PID 1's multiprocess list.

> +			if (!err)
> +				any_success =3D true;

[Severity: Medium]
Can this break out of the loop early when !sig && !err?

When sig =3D=3D 0, group_send_sig_info() only runs check_kill_permission()
without delivering a signal, and once any_success is set the function
unconditionally returns 0.  Continuing the scan holds global
read_lock(&tasklist_lock) across every remaining PID in pid_ns->idr and
needlessly triggers LSM hooks and GFP_ATOMIC allocations in
audit_signal_info_syscall() when syscall auditing is active.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D20

