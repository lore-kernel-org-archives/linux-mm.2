Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5FFA606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:36:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gyPn3AVE
Received: by kanga.kvack.org (Postfix)
	id C49806B0623; Tue,  1 Dec 2026 12:36:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BFA416B0624; Tue,  1 Dec 2026 12:36:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AE96A6B0649; Tue,  1 Dec 2026 12:36:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 808AF6B0623
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:36:14 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id F286C160F69
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:36:13 +0000 (UTC)
X-FDA: 85496117826.20.7F5269E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id 29B9F180016
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:36:12 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gyPn3AVE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796146572;
	b=VKNN732JAObs5y8cf9ioyeHCTXxzc8wCv9C4sp+vTojCY9ZzPsezGOaBLRzwWxguW++lfz
	CyXgc/wB3l5Z+CqzaZb5jpZqJNvn82y7yUMHIEQcAb7VGABipOaSeIYNn4g7WCkag6Wqrl
	ONxzTgSZ9Jj1bLpkv3RKwzq+Qnl7Zcg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796146572;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Twi+ibAK57ORWOpr7+GtcBHoe9bacOC6CC+5LAuWDz8=;
	b=V2ie7PgsLwxRJb5IitZTxwu90KjdRVrZ+YOmXvvJLy/Ihu9nl6zriAty0vjVCeIyzf71yj
	g+zluHnnXa1dbae2wRlEs8KRClgdWMCDNKOaWZJ9ZWFmsLkAPZLfd0KrDPy20PglBhHWJr
	bTgZtN/lEiML0uRo1uvAJYErzBoSokE=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=gyPn3AVE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 727C3407B5;
	Tue,  1 Dec 2026 17:36:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA79F1F000C1;
	Tue,  1 Dec 2026 17:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796146571;
	bh=Twi+ibAK57ORWOpr7+GtcBHoe9bacOC6CC+5LAuWDz8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gyPn3AVEljyXC4pIjCg+6LqpGrg8fuKymyyPvuB8ZeTS9hrN9NlxcyUdzgCRD3x1N
	 +u1/cZl0L+/8D946irV+zFPJmMFJh4Jmw+JUUp6GSoWCV8lbuMJx9bgJIMxYWcPIft
	 j7vQUIZ83R3freKmWbIvbgcjHcFSDCK8YgdwaSA2X2SxqkcnxoFleSMORh/l4xXatF
	 iyf7QJ+ihSzv4YL+Tq8tx6v4HII6CcdoY3+XtZ7e0qTeZKYql6iGMHuiDRLiMxtidr
	 6ena7kJiNPdY4R6uKIk08j/dGS9+T2l6USrTy/2QtVKTyADe7siq2dt94NDbp9xIkA
	 6NRFBEHoyiG/Q==
Message-ID: <sashiko-outbox-243867@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 10/11] cgroup: don't hold cgroup_mutex for
 cgroup.kill
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261130173425.4117363-11-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
 <20261130173425.4117363-11-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:36:10 +0000
X-Rspamd-Queue-Id: 29B9F180016
X-Stat-Signature: wuo9t54oc9y6ggqukjafgobb5g3kjzb4
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796146572-436710
X-HE-Meta: U2FsdGVkX18SP5P1NBnPpdrWDv8M85HnICIKJ+HHCgOY8SmuxdDGh21SXdqZUGlQxRpmyqSz2p1y+uLhxtWR99vDTLS1F6g1zp245LrBAfFro8k1t60ts/pMrFEBUyLxki+o1UeV5iuzI7tmx758ZM5Xncyj0ULEdbUiJywfWcgJ0jaMBUD82XzrX9cM7ruQFgJLMiefuwyo8RC1ZEzyYOT850KI8CktYrFcbiQr8Kbt71gy6YIf3hrHGGLXH7Gl/ltI/3PnkFYE5FSosBi3xi0yC6sv4HXoVNaAmK8D4GaCvVI1nH+5HXXseD4kQ2WxyfdL+vO4eCVQrvC9vpK4orsJjqeJ3S5WxW3sAJituJJ+OJtGElfVSiN8YB27j7/vJLYgDxrHiJV2Et2p5IorKu3f/jePG3TYbw2/QdLM4E+qZCttmJ7jmHOUv5d2z4fvfUlOv84jyW52JbBYztDSDkUyz3leaNPV5+oX9oY+wcFRZWThCpXpUAmyeaHBdAjx6pqkTIAVJ2Tz3To9dkILD8vIwqSboYRz/tEmW9o3VsdIM0wgPTPc3Gda9NeUfPmx5Z21ZQfetsUicuTJbH3AUh/P/F0zA6IHM59zivWSrXAT4pzIsP2r3UjlhAVOAiGJHUiDnhaUOwludxOurDjFvFfySycjYr3pPfsY9sG1wcvBiaPu8NDGijZJuoTbmfLjXWqL0ThKdODp/ukFwIfpBLWFnAPqtSkrWhZ4yj9u+yjUtkalB+KgHAsHBcIHJyFtcRivJtk+wo4Mt0ieioQ3DIvw21TrjkReC3RW8YyCwnZTcFB4Prlz9J0RDY3cW8LQS52V2XwPAB8gBwqGrZ8rRqFVV7RkM70XkKQVouJHphZZucpMTcKd/gew9FjWpvLhYJq4L8NMFgv7W8kMWQDCyiV35Rftn/fxPsc0apJ2vXIhna4S9zW87avf3xu7V19q8uADqMlXkg+4h4XLv/4
 33i5ImAC
 qyoUJ/2idXQ5qtJI4KrUXsJMvBbkK39CMic8L2MgKydwLjuOX7MZUYS9RJ2XK+SU6B+n40RGYRSImQF20RK9NiPflps8h+HqFewSL4e6/2ibAIqkPrc2wMgTqMbxoKGSr3eeFqo5DU/p85722je6aLyF6fV3OeC3aHQw17iMUOtNDlAtayhZU1rX1sW+oKKkYDPDajUqG6HffWXnzqlu0LpGnoyduQW2d/OQQL/Xu6JME89qOWJ3DB+Fwig5zd/u23ZJAdq39N19oyOwDOP+Uv++G+PLDXo5eL0vISvibaZaWug5ghP+8zs/nua6mrCIwm9c1SRL/PHf82WpPd7AHKk1OLjYxzM2XZIo1JwXrw1RyPA9F03+sDw3MbKVZQBv7FSkd0NqzUOh1yspVXJIE89A2wjNspdIliBxdJb9YCrkOeSqGtoRTipx5M8Wxdhyn2nU3ArE00q0eoA374bLhySBGXfvg+Kvku+Z/vnAq1tpXpkMTnSgKV68DJkcrzspEhTqSde2nUpEguvdxslEpqO+n+K4k0RSAWxsAD/IpHqBbZAV1StzsEi4n5JgZBoShQuckBpy02FXhvcHVD0LfM7+uCoSQfHE/bWGrfyfxZSSdudyV5rPAjQKrjlmmdRRcJPR2wC86KtjUUT1g7BPhgJqQWwxJ0Uo9K+uVgMTE5dIQAa2l3JAMmjWPvMDsPvDpIXvRT3AxCXgyDe3mw85nb/90vYOpiqvdBdtqxjT6uM4nsLY2Uswd+GN4VaAeHvMP1w6iFa4MyjYGAG6+FCBk+854fFm746FzvudseYWDZfJvQ2KGJPqY4E/CEJCXpjehFrhvZcPbahzIETjgfSJHZzhD9Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] cgroup: unforced SIGKILL for CLONE_THREAD init in
  cgroup_post_fork()
- [Medium] cgroup: missing ancestor and descendant kill checks in
  cgroup_enable_threaded()
--

commit 2ee64c463b982db75c66b04ae8624ae020db6992
Author: Shakeel Butt <shakeel.butt@linux.dev>

cgroup: don't hold cgroup_mutex for cgroup.kill

This commit removes the cgroup_mutex dependency from cgroup.kill by
pinning the target cgroup via cgroup_kn_break_active(), walking the
subtree under RCU, and tracking active subtree kills to catch concurrent
migrations, forks, and switches to threaded mode.

> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index bdc044ad21d34..cb8d9165ead24 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
[ ... ]
> @@ -3810,6 +3889,20 @@ static int cgroup_enable_threaded(struct cgroup *c=
grp)
>  	    !cgroup_can_be_thread_root(dom_cgrp))
>  		return -EOPNOTSUPP;
> =20
> +	/*
> +	 * cgroup.kill doesn't hold cgroup_mutex.  Threads that join @cgrp
> +	 * after the switch could be killed with their whole process by a kill
> +	 * of @cgrp that is still running, so don't switch during such a kill.
> +	 * No new kill of @cgrp can start until we're done: @cgrp is empty,
> +	 * nothing can enter it while we hold cgroup_mutex, and cgroup_kill()
> +	 * returns right away for an empty subtree.
> +	 */
> +	spin_lock_irq(&css_set_lock);
> +	ret =3D cgrp->nr_subtree_kills ? -EBUSY : 0;
> +	spin_unlock_irq(&css_set_lock);
> +	if (ret)
> +		return ret;
> +
>  	/*
>  	 * The following shouldn't cause actual migrations and should
>  	 * always succeed.
> @@ -3825,6 +3918,13 @@ static int cgroup_enable_threaded(struct cgroup *c=
grp)
>  		parent->nr_threaded_children++;
> =20
>  	cgroup_finalize_control(cgrp, ret);
> +
> +	/* new kills of @cgrp fail from now on, see cgroup_kill() */
> +	if (!ret) {
> +		spin_lock_irq(&css_set_lock);
> +		set_bit(CGRP_THREADED, &cgrp->flags);
> +		spin_unlock_irq(&css_set_lock);
> +	}
>  	return ret;
>  }

[Severity: Medium]
Does checking only cgrp->nr_subtree_kills miss active kills rooted at an
ancestor or a descendant thread root?

cgroup_kill() increments nr_subtree_kills only on the top cgroup of the
walk and drops css_set_lock while iterating over the subtree.  Once the
signaled tasks exit, cgroups in that subtree become unpopulated while the
walk is still in progress:

1. If an ancestor A is being killed (A->nr_subtree_kills > 0) and a
   descendant B becomes empty before cgroup_kill(A) finishes,
   cgroup_enable_threaded(B) sees B->nr_subtree_kills =3D=3D 0 and switches=
 B
   to threaded while B is still inside a subtree being killed.

2. In a hierarchy root -> A (domain) -> B (thread root, B->dom_cgrp =3D=3D =
B)
   -> C (threaded, C->dom_cgrp =3D=3D B), cgroup_kill(B) can start while B =
or
   C is populated (setting B->nr_subtree_kills =3D 1).  If the tasks in B
   and C exit before cgroup_kill(B) finishes, cgroup_enable_threaded(A)
   sees A->nr_subtree_kills =3D=3D 0 and updates dsct->dom_cgrp =3D dom_cgrp
   (root) for both A and C, because cgroup_is_threaded(C) is already true.
   An outside thread in root can then join C via cgroup.threads while
   cgroup_kill(B) is still running over B's subtree and have its whole
   process killed.

CPU0                                    CPU1
cgroup_kill(B)
  B->nr_subtree_kills++
  ... tasks in B and C exit ...
                                        cgroup_enable_threaded(A)
                                          A->nr_subtree_kills =3D=3D 0
                                          C->dom_cgrp =3D root
                                        /* outside thread in root joins C */
  __cgroup_kill(C)
    send_sig(SIGKILL, task, 0)
    /* kills outside process */

Should cgroup_enable_threaded() check for active kills on ancestors and on
live descendants of cgrp under css_set_lock?

[ ... ]
> @@ -7206,13 +7374,22 @@ void cgroup_post_fork(struct task_struct *child,
> =20
>  	/* init tasks are special, only link regular threads */
>  	if (likely(child->pid)) {
> -		if (kargs->cgrp) {
> -			cgrp_flags =3D kargs->cgrp->flags;
> -			cgrp_kill_seq =3D kargs->cgrp->kill_seq;
> -		} else {
> -			cgrp_flags =3D cset->dfl_cgrp->flags;
> -			cgrp_kill_seq =3D cset->dfl_cgrp->kill_seq;
> -		}
> +		struct cgroup *cgrp =3D kargs->cgrp ?: cset->dfl_cgrp;
> +
> +		cgrp_flags =3D cgrp->flags;
> +		cgrp_kill_seq =3D cgrp->kill_seq;
> +		killing =3D cgrp->nr_killing;
> +
> +		/*
> +		 * A CLONE_INTO_CGROUP child leaves the parent's cgroup.  Don't
> +		 * let it out of a subtree that was being killed at any time
> +		 * during the fork.  @current's cgroup is pinned by the
> +		 * threadgroup lock.
> +		 */
> +		if (kargs->cgrp &&
> +		    cgroup_subtree_kill_seq(task_dfl_cgroup(current),
> +					    &killing) !=3D kargs->subtree_kill_seq)
> +			killing =3D true;
> =20
>  		WARN_ON_ONCE(!list_empty(&child->cg_list));
>  		cset->nr_tasks++;
> @@ -7247,8 +7424,7 @@ void cgroup_post_fork(struct task_struct *child,
>  		 * child down right after we finished preparing it for
>  		 * userspace.
>  		 */
> -		kill =3D kargs->kill_seq !=3D cgrp_kill_seq ||
> -		       (kargs->kill_seq & 1);
> +		kill =3D killing || kargs->kill_seq !=3D cgrp_kill_seq;
>  	}
> =20
>  	spin_unlock_irq(&css_set_lock);

[Severity: Medium]
Can a PID namespace init process survive a host-initiated cgroup.kill when
one of its threads spawns a new thread concurrently with the walk?

When kill is true, cgroup_post_fork() signals the child with
SEND_SIG_NOINFO:

kernel/cgroup/cgroup.c:cgroup_post_fork() {
	...
	/* Cgroup has to be killed so take down child immediately. */
	if (unlikely(kill))
		do_send_sig_info(SIGKILL, SEND_SIG_NOINFO, child, PIDTYPE_TGID);
}

In send_signal_locked(), SEND_SIG_NOINFO sets force =3D !task_pid_nr_ns(cur=
rent,
task_active_pid_ns(t)).  In cgroup_post_fork(), current is the forking
parent rather than the cgroup.kill writer.  When a thread of a PID
namespace init (which has SIGNAL_UNKILLABLE set on signal->flags) calls
clone(CLONE_THREAD) or clone3(CLONE_THREAD | CLONE_INTO_CGROUP) within a
threaded domain, child shares current->signal and lives in the same PID
namespace as current, so force is false and sig_task_ignored() drops the
SIGKILL even when the cgroup.kill writer is in an ancestor PID namespace.

If the parent thread in a threaded child cgroup T spawns a sibling thread
into the already-walked domain cgroup D with CLONE_THREAD |
CLONE_INTO_CGROUP and then exits via sys_exit() before cgroup_kill(D)
reaches T, the new thread in D ignores the unforced SIGKILL from
cgroup_post_fork() and the init process survives.  Should
cgroup_post_fork() check the writers on cgroup_kills and force SIGKILL the
way cgroup_kill_leaving_task() does?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130173425.4117=
363-1-shakeel.butt@linux.dev?part=3D10

