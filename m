Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BBC97606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 18:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dxrJ9r6w
Received: by kanga.kvack.org (Postfix)
	id 2551A6B05B5; Sat,  5 Dec 2026 13:42:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1DBA86B05B7; Sat,  5 Dec 2026 13:42:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0CC756B05B8; Sat,  5 Dec 2026 13:42:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 84C6F6B05B5
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 13:42:30 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 020901205FB
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:42:29 +0000 (UTC)
X-FDA: 85510800060.20.B719D2B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 4D7EB80010
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 18:42:28 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dxrJ9r6w;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796496148;
	b=EnDupDcNxzvAPNs/rdlmSrhSmEyx4COilu+JqOVmsVh8QNuSuMGZGSO/wrpvvy+5ztaxaL
	FJTO/P9+zZUEagC2DUM55Y4opG0/0a06pD3BvGfaUYcEJgHYgA27vnF9esMqHmZym3pNTK
	sMhuLJ46etr3fH8vRXLw1x8Z04bjzmI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796496148;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=U1TdTj70M4yNTuHKRSU47XnEm5gH+WkF8n6ocJ/FBuo=;
	b=NiVX9FfhbUkzywXuKZ56EjgX13VAEZ/Kx03MafjzEuDt9WRLAzsx4zdWRD19l60o26CVZ7
	QtUutwqqRy4AaAJt/W4dEvLCLd4k2IPYLoRSo4Aihvz0FeNL5uSCcaVTrsuePIXNubuc3U
	VBBuoGuKIY/tvK41dpgPN8GshD4GbHQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dxrJ9r6w;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9F19A414E7;
	Sat,  5 Dec 2026 18:42:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D32F81F0092B;
	Sat,  5 Dec 2026 18:42:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796496147;
	bh=U1TdTj70M4yNTuHKRSU47XnEm5gH+WkF8n6ocJ/FBuo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dxrJ9r6wYXqkrCzx2IE/6Um6H8Sbg0SQKRCwftepIk5y6cs/3KDOVBKln8isnqV/b
	 aMtiPeofP1JrApAtOtxBapMhJwZ6kp93JoYqPC0AaYBh2JKK4TEadY9xfcO3t8J/Vo
	 vz0WVtFRghKOZU3t0NBX8cUFgi5QdBUsVjuzMYjCLHWl5mbkrbPp/8sJPUdomt3FCp
	 k8NCGmkQLdVVLkFQMGc/8cH9cMOxS1BcSsOllfqccqYHLRj80+m5lU3hhjc6h5WY/u
	 IuiRDCMtG7YeT55N4NDvWpwSCMRg3jRvWGIe+QQ+fQhj53s6OEHIGWw7gUqi2hlgaD
	 XtwkYYpeYDtmA==
Message-ID: <sashiko-outbox-251809@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 12/12] cgroup/freezer: don't hold cgroup_mutex for
 cgroup.freeze
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261204184041.1489976-13-shakeel.butt@linux.dev>
References: <20261204184041.1489976-1-shakeel.butt@linux.dev>
 <20261204184041.1489976-13-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 18:42:26 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4D7EB80010
X-Rspam-User:
X-Stat-Signature: 4u9h14qxnxw7efobkzqpr58i1wgoyo3d
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796496148-969056
X-HE-Meta: U2FsdGVkX198Shgirf6ZWm5iYyCasDuRpoLPjGfny4+fq8BAWdQt7/iOwXBFHymvTs6f/jKE4qJE1LpqwfsLokmS8Qyo0WOopD6djSz/3zd+CLroRDJWoEr4qkFKBfIwKgwqdqA5QuBAfaKC7jVOBIhAGPyzJj30UR0hASklBQL+U4vaHC4Jwi0xX+wS6JKE5CfDlJ2C72/5ofvnLdqRgw9M/aXUsmdjSUM1SQ7Bb24FqSGcvWXUmL+fG8JNY8bmrwhPWMIOlwdUWDXUGx9iPT5iJhz8tSo/bqZvD2bSla+Bj4AvUvYn0T/GL6ZJPs66HXIvBHAIUUP5ap7i1CDq/HLp5dOzMvvqEVeIZLnxhwCa14ZDSLvQmxZ+eWtQjIuvn/ESjqkZfcUmxc/0Rx5yEYOYGhlQRyXJ8rpiQ7zlnyWGgRS/pHQ9BAHABfBS+1dqJuhOJYds6ENT5DWTJ5tH+CWFx66S2JxbIFLRX9Xi7dWEUksY2lNEA18NEfmAQxqPP3SEddY6GC+WUAW/7l81mCKjK0iSjjYPLPBMNugsjGwbSfjAgeeonEeTU88HlY/i2kptKMlH2/Xawkz/+q/sIwwWx0rKQtZcUlQTRNdrEh3rduWdZLW9nC6FhtEvmGJQZyCI/SX8nWMBDemX2r6gLpl33LCEhf2zYWEnXjOJyNjkrMAdm/YTJAmK4phwUqGg4NDBArRruU90XybBobIE1QSSmyFWTvaNaTARgsCMtHARRqK4IcQgFZr8izmX8ZduZTwJxNJSrJX9sewVPmzfiskVNLH3GjVTbuLL5YfG0exLsBHEPt5zfCOnjlmsPMjQeRpMbgcERBnQvEJHU8oo1GrT1tzWmG2TytcZPSFn+IbJBrHkLrS7c/sLFd8ouUxoWQ1/YlDUnSIGzpCazcMd9sjYJv/5o58LiA1VuI6j2I9cP4YaelwNKjLCWxhkdAsV9/avCBTZCMdbyeS5lao
 aGpr8IcB
 SP3xda47b2nstf9Kk92djtwpjaI1eZMhcWaJ66qSoatnx6QLKEYhLJHsB4Tl4cXkiiNS+96XWkWgaLUESVh1Md6G3eX4AXA/BaaLLysiT36hZSM/mTjXHO1QVWzZyyjGpga2rugOJwHTdbZQSnnmXzo+SGPezNVfwaiLQ1brWILBhmaiYcGGqVjeKayZVJ0C+SJOH/q0pTpwXS6cApPnt9Dirp1Xu1pNDK8i9JofRxIYi52ARNGNySqby86Y7KgX91fWvfpA1gP26DmUOQhobkGwScTgTn3ljnWtWdprA2NXqk8bfJrX6bbH+eVrZk9C2EVxu9RPO08WGY3wc3T/Y7IeX6SKj0Le0/+qUsNDmPUCKpQCBKWGNqnl11YjyaGerCEbMngcilwwHFh3UsamqYN3dPpDO3ImLjjZ8fX0Ak89l0xhvTJR1sJaWrMxoNfblD4Zd02GLpix86LMm1ArGsGM3h2hd0DJi6zI1ZvlT6bIYSukhu6LrGI/AwQjsPiOjiD06jV0GeB4w4oQXAzlieQKjThVlB1vbYW0NjxRQuPlX89eiA0t29+3PW84HXyPqSehMTW4Oo8pO5HYbGpuwAEIEgKwkdRzYitZ8n9RMSD33QVfnFY9GBSGiQAY9rGKIgVr58XYCiMhzNOTDhT0wCir1Oi0fvoASNDbDqBi+NBlulsDGAqOUEbGCPkX2Z/1/yrf9Mja/JavPJHEYiA8C2RVqPnEFNuHUoayzoc8QXiI7ymtCZ6K3o96wRG9JA1CeNlkF0LYraxwps72uOdDzCmoWlSJRUjnVV4E8JS2GpzIOiWqwOdIidxIWg92YwRK2DoZ8G7bIZbjesR4rPUt9OmsqZg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] cgroup/freezer: stale CGRP_FROZEN on depopulation during
  cgroup_freeze()
- [High] cgroup/freezer: cgroup_freeze() pass 2 skips cgroups
  depopulated after pass 1
- [Medium] cgroup/freezer: unbroken rcu_read_lock() in cgroup_freeze()
  pass 1 walk
- [Medium] cgroup/freezer: cgroup_do_freeze() holds css_set_lock across
  task wakeups
- [Medium] cgroup/freezer: cgroup_freeze() locks css_set_lock before
  cgroup_is_dead()
- [Low] cgroup/freezer: 32-bit cgroup_freeze_seq wraparound collides
  with walk_seq
- [Low] cgroup/freezer: pass 2 scans all children on empty root in
  cgroup_freeze()
--

commit 1daf17f41b09f5eb26f17c686d2813abbc4f604d
Author: Shakeel Butt <shakeel.butt@linux.dev>

cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze

This commit replaces cgroup_mutex in cgroup.freeze with a dedicated
cgroup_freeze_mutex and css_set_lock.  It splits the subtree update into an
RCU pass that updates cgroup freeze state and a second pass that signals
tasks in populated cgroups.

> diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
> index b905df5e416bf..214704444906c 100644
> --- a/kernel/cgroup/freezer.c
> +++ b/kernel/cgroup/freezer.c

[ ... ]

> @@ -202,7 +212,17 @@ static void cgroup_do_freeze(struct cgroup *cgrp, bo=
ol freeze, u64 ts_nsec)
>  		 */
>  		if (task->flags & PF_KTHREAD)
>  			continue;
> -		cgroup_freeze_task(task, freeze);
> +
> +		/*
> +		 * Without cgroup_mutex, @task can have migrated since the
> +		 * iterator returned it, and cgroup_freezer_migrate_task() has
> +		 * already set it to its new cgroup's state.  Set it to the
> +		 * state of the cgroup it is in now.
> +		 */
> +		spin_lock_irq(&css_set_lock);
> +		tcgrp =3D task_dfl_cgroup(task);
> +		cgroup_freeze_task(task, test_bit(CGRP_FREEZE, &tcgrp->flags));
> +		spin_unlock_irq(&css_set_lock);
>  	}
>  	css_task_iter_end(&it);

[Severity: Medium]
Does holding global css_set_lock across cgroup_freeze_task() create heavy
lock contention when freezing or thawing a populated cgroup?

css_task_iter_next() already acquires and drops css_set_lock for each task,
and re-acquiring it here holds the IRQ-disabled spinlock across
lock_task_sighand() and signal_wake_up() or wake_up_process() (taking
pi_lock, rq->lock, and sending reschedule IPIs).  Each signalled or woken
task then immediately contends on css_set_lock in cgroup_enter_frozen() or
cgroup_leave_frozen(), compounding contention with host-wide fork and exit.

Only reading task_dfl_cgroup(), testing CGRP_FREEZE, and updating
JOBCTL_TRAP_FREEZE (plus setting TIF_SIGPENDING on freeze) need
css_set_lock; the wakeup or kick can run after releasing siglock and
css_set_lock.

[ ... ]

> @@ -257,55 +284,96 @@ void cgroup_freezer_migrate_task(struct task_struct=
 *task,
>  	cgroup_freeze_task(task, test_bit(CGRP_FREEZE, &dst->flags));
>  }
> =20
> -void cgroup_freeze(struct cgroup *cgrp, bool freeze)
> +/*
> + * Serializes cgroup.freeze writers.  The freeze state is protected by
> + * css_set_lock, which cgroup_create() uses to inherit it, so cgroup_mut=
ex is
> + * not needed.
> + */
> +static DEFINE_MUTEX(cgroup_freeze_mutex);
> +
> +/* Numbers the cgroup_freeze() calls, protected by cgroup_freeze_mutex */
> +static unsigned int cgroup_freeze_seq;
> +
> +int cgroup_freeze(struct cgroup *cgrp, bool freeze)

[ ... ]

> +	WRITE_ONCE(cgrp->freezer.freeze, freeze);
> +	spin_unlock_irq(&css_set_lock);
> +	seq =3D ++cgroup_freeze_seq;

[Severity: Low]
Can 32-bit cgroup_freeze_seq wrap around to 0 and collide with walk_seq?

cgroup_create() zero-initializes walk_seq, and cgroup_freeze_seq increments
without skipping 0.  After 2^32 state-changing writes, pass 2 will falsely
match untouched or newly created populated cgroups (or long-lived cgroups
holding an earlier matching walk_seq) and call cgroup_do_freeze() on
subtrees that pass 1 skipped, emitting wrong freeze/unfreeze trace events
and doing extra task walks and wakeups.  Using u64 for cgroup_freeze_seq
and walk_seq avoids wraparound.

[ ... ]

> +	rcu_read_lock();
>  	css_for_each_descendant_pre(css, &cgrp->self) {
> -		dsct =3D css->cgroup;
> +		struct cgroup *dsct =3D css->cgroup;
> +		bool e_freeze;
> =20
> -		if (cgroup_is_dead(dsct))
> +		spin_lock_irq(&css_set_lock);
> +		if (cgroup_is_dead(dsct)) {
> +			spin_unlock_irq(&css_set_lock);
> +			css =3D css_rightmost_descendant(css);
>  			continue;
> +		}

[Severity: Medium]
Should pass 1 check cgroup_is_dead(dsct) before acquiring css_set_lock?

Dying cgroups remain on parent->self.children until subsystem references
such as memcg drain, so a subtree with many lingering dead cgroups will
repeatedly bounce global css_set_lock in a tight loop and contend with
host-wide fork and exit.  Because CSS_ONLINE only transitions 1->0 and
cgroup_is_dead() already uses READ_ONCE(), a lockless fast-path check
before spin_lock_irq(&css_set_lock) (keeping the locked re-check for
concurrent rmdir) avoids taking the lock for dead cgroups.

[ ... ]

> +		dsct->freezer.e_freeze =3D e_freeze;
> +		dsct->freezer.walk_seq =3D seq;
> +		cgroup_set_freeze(dsct, e_freeze);
> =20
>  		/*
> -		 * Do change actual state: freeze or unfreeze.
> +		 * No task in an empty subtree needs to be signalled.  Update its
> +		 * frozen state now, so that the second pass can skip the whole
> +		 * branch.  Tasks that enter it later get the new CGRP_FREEZE
> +		 * state when they fork or migrate.
>  		 */
> -		cgroup_do_freeze(dsct, freeze, ts_nsec);
> +		if (!cgroup_is_populated(dsct)) {
> +			if (e_freeze)
> +				TRACE_CGROUP_PATH(freeze, dsct);
> +			else
> +				TRACE_CGROUP_PATH(unfreeze, dsct);
> +			cgroup_update_frozen(dsct);
> +		}
> +		spin_unlock_irq(&css_set_lock);
>  		applied =3D true;
>  	}
> +	rcu_read_unlock();

[Severity: Medium]
Can this unbroken rcu_read_lock() stall RCU grace periods or trigger
softlockups on large or deep hierarchies?

max_descendants and max_depth default to INT_MAX, and each iteration takes
css_set_lock, formats tracepoint paths, and for unpopulated cgroups calls
cgroup_update_frozen(), which walks all ancestors up to the root (O(D^2)
steps when unfreezing a chain of depth D).  Periodically pinning css,
dropping rcu_read_lock(), and calling cond_resched() on need_resched(), as
pass 2 already does, would avoid stalling RCU and preemption on
!CONFIG_PREEMPT_RCU kernels.

[ ... ]

> +	rcu_read_lock();
> +	css_for_each_descendant_pre(css, &cgrp->self) {
> +		if (css->cgroup->freezer.walk_seq !=3D seq ||
> +		    !cgroup_is_populated(css->cgroup)) {
> +			css =3D css_rightmost_descendant(css);
> +			continue;
> +		}

[Severity: High]
Can skipping !cgroup_is_populated() here leave CGRP_FROZEN permanently
stale if a cgroup becomes unpopulated between pass 1 and pass 2?

Suppose parent P has no direct tasks and an independently frozen child C
(C->freezer.freeze =3D=3D 1, CGRP_FROZEN =3D=3D 1) with a frozen task T:

CPU0                              CPU1
cgroup_freeze(P, true/false)
  pass 1:
    cgroup_set_freeze(P, ...)
    cgroup_is_populated(P) =3D=3D true
    (skips cgroup_update_frozen(P))
    (skips C: e_freeze unchanged)
                                  cgroup_migrate_execute() (T: C -> U)
                                    css_set_move_task()
                                      (depopulates C and P)
                                    cgroup_freezer_migrate_task()
                                      cgroup_update_frozen(C)
                                        (C stays frozen, delta =3D=3D 0;
                                         returns without updating P)
  pass 2:
    !cgroup_is_populated(P)
    css =3D css_rightmost_descendant()  <-- skips cgroup_update_frozen(P)

On freeze, P stays permanently stuck at CGRP_FROZEN =3D=3D 0 and userspace
waiting on cgroup.events hangs; on unfreeze, P stays stuck at
CGRP_FROZEN =3D=3D 1 with ancestors' nr_frozen_descendants permanently
inflated by 1.

In the opposite direction, because pass 1 sets walk_seq even when
!cgroup_is_populated(dsct), a task entering dsct before pass 2 causes pass
2 to run cgroup_do_freeze() and emit a duplicate freeze/unfreeze trace
event.  Setting walk_seq =3D seq only when cgroup_is_populated(dsct) in pass
1 and checking only walk_seq !=3D seq in pass 2 would fix both races.

[Severity: High]
Can an exiting task finishing in a dying child also depopulate a parent
between pass 1 and pass 2 and leave its CGRP_FROZEN permanently stale?

If child D of P was removed by rmdir while an exiting task T was past
exit_signals(), D keeps P populated until do_cgroup_task_dead():

CPU0                              CPU1
cgroup_freeze(P, true/false)
  pass 1:
    cgroup_set_freeze(P, ...)
    cgroup_is_populated(P) =3D=3D true
    (skips cgroup_update_frozen(P))
    (skips dead child D)
                                  do_cgroup_task_dead(T)
                                    css_set_move_task()
                                      (depopulates D and P)
                                    cgroup_update_frozen(D)
                                      cgroup_is_dead(D) -> returns
                                      (P is never updated)
  pass 2:
    !cgroup_is_populated(P)
    css =3D css_rightmost_descendant()  <-- skips cgroup_update_frozen(P)

Because cgroup_update_frozen() returns immediately for a dead cgroup, P
never gets its CGRP_FROZEN flag or ancestor nr_frozen_descendants updated.

[Severity: Low]
Does pass 2 still perform an O(N) walk of all immediate children when the
entire subtree is empty?

When cgrp has no tasks in its subtree, pass 1 handles every changed cgroup
and sets applied =3D true, so pass 2 still starts at &cgrp->self, sees
!cgroup_is_populated(cgrp), and calls css_rightmost_descendant(&cgrp->self).
Because ->prev is not RCU-safe, css_rightmost_descendant() linearly walks
every child in cgrp->self.children before exiting the loop.  Tracking
whether pass 1 encountered any populated changed cgroup (or skipping pass 2
when !cgroup_is_populated(cgrp)) avoids this traversal.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204184041.1489=
976-1-shakeel.butt@linux.dev?part=3D12

