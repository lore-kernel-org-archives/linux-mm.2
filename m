Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E772606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/n90E9o
Received: by kanga.kvack.org (Postfix)
	id 5A3896B08BD; Thu, 10 Dec 2026 11:25:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 57B956B08BF; Thu, 10 Dec 2026 11:25:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4915A6B08C0; Thu, 10 Dec 2026 11:25:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 24F806B08BD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:25:02 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B66201C415A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:25:01 +0000 (UTC)
X-FDA: 85528597602.03.D46B5BE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id 144DB20011
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:24:59 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="i/n90E9o";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796919900;
	b=51L695m0w16SvxFtquOtJnJ9vpNKlDtwMMcXZC76RLblgYUwCrc+V6/5A/pyHNXEIlqJBq
	TEvF4kb6cJwGLKr2EUshOzuyxUbmnUSu4xi+ehO12I7W5G1Q9bx2faoMCjcf21Id1B5AhK
	ewCxu6Dg0usQklzISnY40V1ezoBy990=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796919900;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rFfK+/OjpwcNrGCKEfx3vtkPVMBy6eRTD9HjKr/s5gU=;
	b=zfhdzZWvlbZI6rw0daEVkjNsvjmv8OcZId2lvYx72wiq6+arZciN+hIPVc2zznH+mxOEg/
	mGrNjEDddKgdl/pUcjRX7s12tPIgLXQnjflklFkDzBY1o1uu0mr+8Vk1xT61F+xCM7wOHg
	fPWwvu4Pq6zxf4Y8ePsCboEspGSPVYk=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="i/n90E9o";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 935FD61B7D;
	Thu, 10 Dec 2026 16:24:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4D901F0092B;
	Thu, 10 Dec 2026 16:24:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796919899;
	bh=rFfK+/OjpwcNrGCKEfx3vtkPVMBy6eRTD9HjKr/s5gU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=i/n90E9o5T/b5lP39Otbmn47lkMcUoGaxMZdL+WParbYCf3mD+7gDStosFfpxtZip
	 Y0vDNQdSCq1PQ/CZkVnovzXsqREnOzf5DjNaukYfKA+ldSxmjPk+H3zr/hdjXMXAji
	 3FdyK8zPw8l1ictT27ikxPBw4WFLOH9eSpYhbFE8XAtrvHO9yIg+d+k0Zp5Au6bsXr
	 UBoCWr+gcZw4vUchLBw6rd8JE11MNfxdY9ekm9mymm0KzlRLU8pa0XAQh2hnXaPXbe
	 FqahIQFQwvCFKX6z2PRU/8bpa9sU+hGcNJQSjKCaG3fT+5v1hjlbx9X8l+EsDCQ+OW
	 aIEYC6yxa30Ew==
Message-ID: <sashiko-outbox-261595@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/3] taskstats: fill missing fields in TGID
 accounting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bradley Morgan" <bradley.morgan@linux.dev>, akpm@linux-foundation.org
Cc: linux-mm@kvack.org, balbirs@nvidia.com, bsingharora@gmail.com, oleg@redhat.com, cyyzero16@gmail.com, thomas.orgis@uni-hamburg.de, shuah@kernel.org
In-Reply-To: <20261209162423.843454-3-bradley.morgan@linux.dev>
References: <20261209162423.843454-1-bradley.morgan@linux.dev>
 <20261209162423.843454-3-bradley.morgan@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:24:58 +0000
X-Stat-Signature: sp48jrcpd7emcfcdxbfubyt1zo6gp6iu
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 144DB20011
X-Rspamd-Server: rspam07
X-HE-Tag: 1796919899-352491
X-HE-Meta: U2FsdGVkX1/kC4beFLheRIm7chnPbfSvNBmGK3F4yyiMPYyemdRGKwol0Apcf0ZSpKBY9o1B73YViKkt3n/BlIX7b5yECmVzhtm0oVd6jXr6nZLet52DVohitktdz6NMn6JquasUCJgmia++FNcZ9/kiU5g9Y7new9lCa4aSnPZZdRw7qSEG2Mki2bWp5iXBu7/DOCn5nwpFDym/wphG4U+HVFtGV70p5R3Zea678fkVbCcUD7/sYuI7mAs08Da6LUAoo/97k3U+6UrWYEXKLRHVQcq6HopLce2w/5ovjMBzXo2c6FXHWLy+hFF3aWDFBfbZ0Znhe0asIBbv6bfHLAEocpfGDWwJQJTGeLb+tdEKm5GbKoeHEl4Cprbid7bqdqfL7NNgdYVvacIoRe8bRCckDOnpt2cdwDIefNviT15H3aKVKUhkSpik8NpLScrcJ1kjUX0MLna22qEzj7TKy+muI0rk70miB4Yts2iIu2d2rxuaGLIj/XRTm6wJCxFSM45uTx54Gmv1WPZyK+XLHXmKqChpCC+WWu6jZKuLUuX8wL+Tpjf2HGc0lSpS6ukRYZBQDVoJWdJu+hE7x9tnspJYor0YtMsVubYAG7wm97Fy3dxfWv9udRTFQglB0O/6gnUvtNZKCblagiTDXIl80kcFImA3daZjmZQ5lllwlm9NA9dSbU242O8Vh8B1TL8wCHOt0qIH/28T5inkOoiXkJHn9htdNE+5xDgbfb3yhp9j2VIsZJpBxKkPYTbhDXqFBVCMlYTGVZUA475tyaz+LhwBO9k0CbRs5BkHVplPsdesee6WgzVZ214ZDmhswRGRGnZE0oY0xPMLSpo9CmUGXwmi85/LWO6oXpElpUoFAwVxv3X5G3ECZNFIu2yw86bFg/L5Xx0oslVEwAJS2f+ThPbQoe+4ZKD7T0+dwymnVu1tsZCqPNHQNa5dL7FITDuMdFsi6BBm1CZEefZKBFg
 QkQ2f4cJ
 6NLOlurC6Gv9x0KzD0qwB9gjDBoPbeteFaqWU5yfsEpI6bgdjN79mObQQTTu1Xv41a7r4GuHJEnU+qLCDX7+YHskXmk2nW/k2LtSHKp//edXp6mjkpPVghFIOoR5ZGJfHWtsP0yfeAb56+gUK4510yb7KywXt7tcRW+zE0QbiIwlZIkJAp7uModm0XJ3uiF4ZahPyuU8jcYD/U8sQboAJzXiVkyJ4+mJlEW1JyylEUZPEikNQcVoyBTvH3nrESYhd6oQSIMzUZN1YdVXn53mXMZtQwx2bkhZH54IBjgaHLhfnDQzkibcDdRIRPA/tOAfuG25wa8EVM2R+KzfEKUnko+UR2iUaEBvG2S9pPbsvFwEDhCRs7mF5VHheAjd1PeDW+9KSjZMJobGWBbsZ42FSad1jHbT892pg9vlb9f78Q/KAoBLkACHVqqb7oeewVAsUFZf3ptg7N/00YGTOEucF6OMM4pFa56z+6oTouyRFUSYtkTSSTAsHzz3Ia3ujQj2QYNKlN+F8aXDL/OqMwaScxPnKHC2Tpl0RdNVfvjdSEPltlD2VSHbDaN31x1uQLXEaDr9KWnNiDTSiCRem/iXaiPs8qvN0a2E9nyqQnK4AuxP6t3fZBsVVoGmssL2di/n4XQYPLAJMvTToKyW8K2tcF/XURyAwhQGxM4ulO+yn5M4MMqplS1smhO+RCqxPO9QIQcYjzO2ndZeM/YoupZcCqvKL8bPGQXR+mQ+X96m43ca/bFs73zwR2loMikQ18qZIEVmdHFb7ZfPh6cLGM9iIQrE6/GYUnMAicKHX0+lOTG6XmSDHl8tYnPa8pF/bMpUYsE9K
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] taskstats: lock inversion and hardirq deadlock via
  task_lock() under siglock
- [High] taskstats: sleeping mmput() under sighand->siglock in
  xacct_add_tgid_tsk()
- [Medium] taskstats: exe_add_tsk() in tgid_stats_add_task() clobbers or
  omits exe info
- [Medium] taskstats: redundant per-thread mm and group work in
  tgid_stats_add_task()
--

commit 1649ef50196ac89118172f091a53ed6301c6fb59
Author: Bradley Morgan <bradley.morgan@linux.dev>

taskstats: fill missing fields in TGID accounting

This commit populates the remaining TGID taskstats fields in
tgid_stats_add_task(), including group walltime, scaled CPU times, page
faults, task count, executable identity, and accumulated extended
accounting via a new xacct_add_tgid_tsk() helper.

Link: https://lkml.indiana.edu/2603.3/10973.html
Link: https://lkml.indiana.edu/2603.3/13249.html

> diff --git a/kernel/taskstats.c b/kernel/taskstats.c
> index bf517788b8409..d4d7a4aef4ede 100644
> --- a/kernel/taskstats.c
> +++ b/kernel/taskstats.c
> @@ -228,12 +228,34 @@ static void tgid_stats_add_task(struct taskstats *s=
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
Does doing group-wide work inside tgid_stats_add_task() add avoidable
overhead under sighand->siglock?

fill_stats_for_tgid() calls tgid_stats_add_task() for every live thread
while holding sighand->siglock with IRQs disabled.  All threads share one
group_leader->start_time and one mm_struct, yet each iteration recomputes
ac_tgetime, takes task_lock(), bounces mm->mm_users (next to hot
switch_mm() fields) via get_task_mm()/mmput(), and re-reads highwater
RSS/VM.

On architectures without CONFIG_ARCH_HAS_SCALED_CPUTIME,
task_cputime_scaled() also just repeats task_cputime() and two more
div_u64() calls per thread.  Because fill_tgid_exit() runs on every
multi-threaded thread exit even with no listeners registered, this adds
lock and cacheline contention to normal exits.

Group-wide fields (ac_tgetime, mm highwater, exe info) could be sampled
once per group outside sighand->siglock, and scaled cputime can reuse
utime/stime when CONFIG_ARCH_HAS_SCALED_CPUTIME is disabled.

>  	stats->nvcsw +=3D tsk->nvcsw;
>  	stats->nivcsw +=3D tsk->nivcsw;
> +
> +	stats->ac_minflt +=3D tsk->min_flt;
> +	stats->ac_majflt +=3D tsk->maj_flt;
> +
> +	/* total tasks over the group lifetime, one per thread */
> +	stats->ac_tgid_tasks++;
> +
> +	/* extended accounting, summed except highwater which is a max */
> +	xacct_add_tgid_tsk(stats, tsk);
> +
> +	/* exe info comes from the leader only, every thread shares it */
> +	if (tsk =3D=3D tsk->group_leader)
> +		exe_add_tsk(stats, tsk);
>  }

[Severity: Critical]
Can calling get_task_mm() and get_task_exe_file() from
tgid_stats_add_task() cause a hardirq lock-inversion deadlock?

Both fill_stats_for_tgid() and fill_tgid_exit() call tgid_stats_add_task()
with sighand->siglock held and IRQs disabled.  Both xacct_add_tgid_tsk()
(via get_task_mm()) and exe_add_tsk() (via get_task_exe_file()) acquire
task_lock() (p->alloc_lock) without disabling IRQs, establishing
sighand->siglock -> task->alloc_lock.

sighand->siglock is taken in hardirq context (for example by it_real_fn()
via kill_pid_info()), while task->alloc_lock is taken with IRQs enabled
across the kernel:

CPU0                              CPU1
----                              ----
lock(&p->alloc_lock)              lock(&sighand->siglock)
<hardirq>
  it_real_fn()
    lock(&sighand->siglock)
                                  lock(&p->alloc_lock)

 *** DEADLOCK ***

CPU0: /proc/<tid>/exe -> get_task_exe_file() -> <hardirq> -> it_real_fn()
CPU1: fill_tgid_exit() -> tgid_stats_add_task() -> get_task_mm()

Because fill_tgid_exit() runs unconditionally on every multi-threaded
thread exit, an unprivileged user with an armed ITIMER_REAL can lock up
two CPUs even with no taskstats listeners registered (and exe_add_tsk()
still hits this with CONFIG_TASK_XACCT disabled).  There is also a
process-context ABBA deadlock with __oom_kill_process() and __do_SAK(),
which acquire sighand->siglock while holding task->alloc_lock.

[Severity: Medium]
Can exe_add_tsk() here clobber saved ac_exe_dev and ac_exe_inode back to
zero when the group leader is exiting?

In do_exit(), taskstats_exit() records the leader's exe info into
signal->stats, then exit_mm() clears tsk->mm, while tsk->exit_state stays
0 until exit_notify().  If fill_stats_for_tgid() runs in that window, it
copies the saved values from signal->stats, then visits the leader again
because exit_state is still 0; get_task_exe_file() returns NULL and
exe_add_tsk() overwrites ac_exe_dev and ac_exe_inode with 0.

Gating exe_add_tsk() on tsk =3D=3D tsk->group_leader also leaves exe info a=
t 0
if the leader exited before signal->stats was allocated, or stale if a
surviving thread updates mm->exe_file via prctl(PR_SET_MM_EXE_FILE).

In the same window between taskstats_exit() and exit_notify(), any exiting
thread is counted both in signal->stats and again in the live thread scan,
double-counting ac_tgid_tasks and the newly summed counters.

> diff --git a/kernel/tsacct.c b/kernel/tsacct.c
> index 48320684c7c01..2c4eaefdefde2 100644
> --- a/kernel/tsacct.c
> +++ b/kernel/tsacct.c
> @@ -119,6 +119,41 @@ void xacct_add_tsk(struct taskstats *stats, struct t=
ask_struct *p)

[ ... ]

> +/* Same math as xacct_add_tsk(), summed, highwater is a max. */
> +void xacct_add_tgid_tsk(struct taskstats *stats, struct task_struct *p)
> +{

[ ... ]

> +	mm =3D get_task_mm(p);
> +	if (mm) {
> +		/* adjust to KB unit */
> +		hiwater_rss =3D get_mm_hiwater_rss(mm) * PAGE_SIZE / KB;
> +		hiwater_vm =3D get_mm_hiwater_vm(mm) * PAGE_SIZE / KB;
> +		if (hiwater_rss > stats->hiwater_rss)
> +			stats->hiwater_rss =3D hiwater_rss;
> +		if (hiwater_vm > stats->hiwater_vm)
> +			stats->hiwater_vm =3D hiwater_vm;
> +		mmput(mm);
> +	}

[Severity: High]
Is mmput() safe to call here while sighand->siglock is held with IRQs
disabled?

mmput() unconditionally calls might_sleep(), which triggers a
sleeping-in-atomic warning on every multi-threaded thread exit and TGID
query under CONFIG_DEBUG_ATOMIC_SLEEP.

On the fill_stats_for_tgid() path, exit_mm() clears current->mm and drops
its mm_users reference without taking sighand->siglock.  If the target
group drops its last mm_users reference right after get_task_mm()
increments it, this mmput() calls blocking __mmput() with sighand->siglock
held, IRQs disabled, and inside rcu_read_lock().

Moving the mm lookup outside sighand->siglock and rcu_read_lock() (or
using mmput_async() if released from atomic context) would avoid sleeping
here.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209162423.8434=
54-1-bradley.morgan@linux.dev?part=3D2

