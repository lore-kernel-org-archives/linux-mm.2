Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DABC4606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 02:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WqPrxcyA
Received: by kanga.kvack.org (Postfix)
	id 440A86B05B0; Sun, 20 Dec 2026 21:04:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3F1E96B05B1; Sun, 20 Dec 2026 21:04:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2E08D6B05B2; Sun, 20 Dec 2026 21:04:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D6CF86B05B0
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:04:00 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 82605A94EF
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:03:59 +0000 (UTC)
X-FDA: 85566344598.06.16070B4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id B9511A0010
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:03:57 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WqPrxcyA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797818637;
	b=5Z6ytL4PwDVQ3SAJ9qSJz/eCkRRayYljtRf3drLdIJjn3QtFvRDhJr1XMZ89WU67T+sUcy
	zzYx7oxRR04XepJjqLeSRUrywqmfCnwWjPD5lrgIBNH9/SUzZ/JE+mLO+p03HjLr57u358
	qEvHFEAnKHiSfdUqdU5PaUKObtpKeo4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797818637;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=7EbOBxFR1DjJxoMIxHvObtWo3Wnsjhs6weKxD7Lo7R0=;
	b=evdgEJo8DMrFMV9ovfLe1TQUen7CPKhE+/HQjfDv3iE8FBWJYodAL0ZR9AXYF3bQ1spigU
	mPmVF9vPcESlV5sfns7tz3PD8hurqiVLJbrybasRSl1vHd1t6qAL3P61yS9pnyAbozlzNv
	VY2KfTwbSQxDY1+w4WYk1vs0+Zt55mM=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WqPrxcyA;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B2BB6416B6;
	Mon, 21 Dec 2026 02:03:56 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E25EE1F000D9;
	Mon, 21 Dec 2026 02:03:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818636;
	bh=7EbOBxFR1DjJxoMIxHvObtWo3Wnsjhs6weKxD7Lo7R0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WqPrxcyA7LUSwBVRzAV/BTH9UL+IRoIHy+SVVMDZZ3lWkoCXv+VWLIXTmmi932CqL
	 EilHY1tMQ62E/9huTy9kzjMjkFbeh+oSt+Co1ov4IvJr+XHiMYjvpaO1ghiuNheWvH
	 Ayl/0Q8cud4V2GbMS61Kj98zxOe3GZv4ojjp1tNZdJWqq3McLfB0pHnl9hgUQHVAUp
	 weUe8bIiC3dKGXcRNvVhccHAt4MsOywBbeFF2zPITE9gaHpWzrinhXhCfzcvKVxCnd
	 RRaBeh9LILVJVOKarxi9OEgDRoCfIN8QDRHZxWh7bAbCaKndtg4AuYIxW2cU9KCOBp
	 ZYEvBGQTuS/ng==
Message-ID: <sashiko-outbox-280850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 6/8] cgroup: don't hold cgroup_mutex for cgroup.kill
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org, "Chris
 Down" <chris@chrisdown.name>
In-Reply-To: <20261220020240.1706607-7-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
 <20261220020240.1706607-7-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 02:03:55 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: B9511A0010
X-Stat-Signature: b96hbz9qmho73u89jqdgyh3raayrp38y
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797818637-344724
X-HE-Meta: U2FsdGVkX1+DFxwZSpNMQ+OcBP/57C/nU7laBKWQt/gZVeUnNy+jABYkFWc0EzNR2eJQc0GwmRcEg6WvVeVTgQZKdFslrw3ldN4dJA93YbU7pFwF4CkFtQNkIIDTCwfJmZ83BJhW/iXEApTdYeoGzP3Ic4Vn394JsG7YbHETQDj67G4vZj7fyhokF2ex96VvK1l0kR55deRqgE3+ft6phQwRQHHH8ZZDgDuXU4e5KHaTjVnCiQY1G7QLGwg0wA1pXopL6yxGS2rQGjNlzIE/vIIblNRHRMEVVC6aFPty9uDTIkrUp4xD37lV3Cz15On1atp7Dr4+Tb0k0yrwJHe1f/LM/qTnzBdGK+AHu1bNZismSBcQmXLMs2F6t9VUcSed1IuAgmCHrylxvMVV0Ox5nX5qEuxJPZhw+zimvQlOTXduHaHeWWDitS11OhHJFNdpInI+kVmMuUd380CV4ws/S3xs7oGGCSrDZqGIfPkO7iIBMdYexs3PrnAlbz5eBg9Jjczm0SGM/6jecos/DKnpqdhcJ51BJRFLGP31MZaYopx6WexubNPaG4yHrEkk8PrWcuW0L7NxTlfJM3H4JSfJR6uT2v2D4WbhfAkm8NsCf+fyEYl0FNceEcS9gYq8HMemlD9aA3Kk7iPBLoJT8WxTq4IiqwD7AnZZ79szRk23vrxQQj3AsQG54dBy5G+bERA+dKdY/eLTFKJtI3i1EAb5E0GY609VpleQalAv7q4qvkuo10VFVQ7P95vdVGFGtw1beL3K84Swj+ZYW8esAboDxWHUL/4DSdri8DJfrSugl4N37R/POS2OQaEUseC9SJifZ3cBcTSwEEqtQVoR5GsZlOsUhOiXN243zmZO9k+5r4XSSZ309FtmcjEP23tfPRMfcR31043yZf7TKdh6Vipbbzxz2SrwJ4NjZwtGo6vTboSk5grCgul3sKe7exg/XCkQo7jC4upzD3DgZ6TbYxV
 apqyg9C8
 zJPYiRM1tALq3z26fwQSOQMKy217dwvWfj3zo5yKAxbdYUK2TQQ4UbwBXqQVPpXSZ38NduID6EVxav7mw4DxOLiP0LXrZo9TLDrgPcb1yVpdnqPyhzm4VwlnV6hpendIb62rFfmmHiOLaqZN4NGNCWNs5dUdP5VqfcMwJrQQAVkTcMAvVYTyi+mMFye38UWag8xCpdfRUDFBqNnIgQp0Vt6vZowGFB6l02M9+a7OT8mKvWJposkMsjKbRno9aAMFchGCFaX+CX10GQmxHmZFiin2e8wcMMSmrWYK3gTalPhVRbJ2CHcAOmr7TeVxV5ODDMhiK4CVAz1A1M1W+9JJS4T4e5CIFx0PwNYwSzBEPFbHnyyat3mt2cZhZudTDlBvIWomeVl1w5HaKFhwD3QgMBiHsQ3Aiz8Pa26ll/4l29bWjkY6aBX8RuLTGEg+pr5YtFYrsHAWZ6B/T34hZwyvs9uOrYkzx3DZmO5DKgxdsXGkBteIWWyCRGJq+JJB1CokETpcquWF2dj6K1MVFz0UpZCW53Rewi9F1KPb4vOYCDVYXkdorvnWk3Oyc/QS2zGwbwVttgOhsjS+ctf+gqJ1GQ4zHyJ3RJ7ojUPWPZLReTOjbhmbzSIujYj+K4QOavju/ehnDvGHdfIBEJ2Q06KbZcT0N43qcHx6mdM1XLNatLIciT3mJS1bHTnkDbHudABt5BsmJoUx5A3gg1PJ2v01VJz73VGtw97ZEZa2YiFKIagaGrnhPQ7+KN1JjN56u8PYyImzvDEpx77diZUs+vf/SrArgezqvBCYNZyMhEBqjQDbotxk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] cgroup: unyielding RCU walk in cgroup_kill() risks RCU stalls
  and lockups
- [High] cgroup: unbounded subtree_migrate_seq retry loop in
  cgroup_kill()
- [Medium] cgroup: redundant subtree_migrate_seq barriers under global
  css_set_lock
- [Medium] cgroup: subtree_migrate_seq shares cacheline with read-mostly
  kn
- [Low] cgroup: cgroup-v2.rst contradicts self-kill migration survival
  behavior
--

commit c7d361a01787be852e43b4223e5290f734fc723f
Author: Shakeel Butt <shakeel.butt@linux.dev>

cgroup: don't hold cgroup_mutex for cgroup.kill

This commit removes cgroup_mutex from cgroup.kill, using RCU traversal, a
per-cgroup kill_mutex, and a subtree_migrate_seq retry loop to handle
concurrent forks and intra-subtree migrations.

> diff --git a/Documentation/admin-guide/cgroup-v2.rst b/Documentation/admi=
n-guide/cgroup-v2.rst
> index 0a2b6459c1847..6b4f77a45ac27 100644
> --- a/Documentation/admin-guide/cgroup-v2.rst
> +++ b/Documentation/admin-guide/cgroup-v2.rst
> @@ -1056,8 +1056,9 @@ All cgroup core files are prefixed with "cgroup."
>  	be killed. This means that all processes located in the affected cgroup
>  	tree will be killed via SIGKILL.
> =20
> -	Killing a cgroup tree will deal with concurrent forks appropriately and
> -	is protected against migrations.
> +	Killing a cgroup tree will deal with concurrent forks and with
> +	migrations inside the tree appropriately. A process that moves into
> +	or out of the tree while it is being killed may or may not be killed.

[Severity: Low]
Does this documentation contradict the self-kill behavior in cgroup_kill()?

When a process inside the target subtree writes to cgroup.kill, the first
pass of __cgroup_kill() sends SIGKILL to current, so the retry loop exits on
!fatal_signal_pending(current) without re-walking.  A task that migrates
within the subtree during that first walk can survive, which should be noted
here alongside moves into or out of the tree.

> diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
> index ba4f34545974f..0d604aba5a80e 100644
> --- a/include/linux/cgroup-defs.h
> +++ b/include/linux/cgroup-defs.h
> @@ -548,10 +548,20 @@ struct cgroup {
> =20
>  	/*
>  	 * Held for writing while cgroup.kill walks the cgroup's tasks, see
> -	 * __cgroup_kill(). Writers hold cgroup_mutex.
> +	 * __cgroup_kill(). Writers hold kill_mutex.
>  	 */
>  	seqcount_t kill_seq;
> =20
> +	/* serializes the cgroup.kill walks of this cgroup's tasks */
> +	struct mutex kill_mutex;
> +
> +	/*
> +	 * Changes whenever a task moves between two css_sets that are both in
> +	 * this cgroup's subtree, see cgroup_kill(). Written with
> +	 * css_set_lock held.
> +	 */
> +	seqcount_spinlock_t subtree_migrate_seq;
> +
>  	struct kernfs_node *kn;		/* cgroup kernfs entry */

[Severity: Medium]
Does placing subtree_migrate_seq right before kn introduce false sharing on
shared ancestor cgroups?

On 64-bit SMP, subtree_migrate_seq sits in the same 64-byte cacheline as the
read-mostly kn pointer.  Every migration or CLONE_INTO_CGROUP fork now
dirties subtree_migrate_seq on every shared non-root ancestor, invalidating
the cacheline for hot cgroup_id() and cgroup_ino() readers such as
__bpf_sk_ancestor_cgroup_id(), nft_sock_get_eval_cgroupv2(), and
task_psi_group().

Moving subtree_migrate_seq and kill_mutex after CACHELINE_PADDING(_pad_)
would keep kn on a clean read-mostly cacheline.

> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index 22cc475cfa8fa..9a2249a8a4e9e 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c

[ ... ]

> @@ -2933,6 +2935,24 @@ static void cgroup_migrate_notify_canceled(struct =
css_set *src_cset,
>  				     CGROUP_TASK_MIGRATE_CANCELED, &ctx);
>  }
> =20
> +/*
> + * A task moves from a css_set of @src to one of @dst. Bump subtree_migr=
ate_seq
> + * of every cgroup whose subtree holds both, so that a cgroup.kill of on=
e of
> + * them walks again, see cgroup_kill(). The root can't be killed.
> + */
> +static void cgroup_subtree_migrated(struct cgroup *src, struct cgroup *d=
st)
> +{
> +	int i;
> +
> +	lockdep_assert_held(&css_set_lock);
> +
> +	for (i =3D 1; i <=3D min(src->level, dst->level); i++) {
> +		if (src->ancestors[i] !=3D dst->ancestors[i])
> +			break;
> +		write_seqcount_invalidate(&src->ancestors[i]->subtree_migrate_seq);
> +	}
> +}
> +
>  /**
>   * cgroup_migrate_execute - migrate a taskset
>   * @mgctx: migration context
> @@ -2999,6 +3019,9 @@ static int cgroup_migrate_execute(struct cgroup_mgc=
tx *mgctx)
>  	 */
>  	spin_lock_irq(&css_set_lock);
>  	list_for_each_entry(cset, &tset->src_csets, mg_node) {
> +		cgroup_subtree_migrated(cset->dfl_cgrp,
> +					cset->mg_dst_cset->dfl_cgrp);
> +
>  		list_for_each_entry_safe(task, tmp_task, &cset->mg_tasks, cg_list) {

[Severity: Medium]
Can calling cgroup_subtree_migrated() once per source css_set amplify
css_set_lock hold time during batch migrations?

write_seqcount_invalidate() issues an smp_wmb() on every ancestor level.
Because commit 75231d615966 ("cgroup: Move tasks only to new css_sets") can
leave tset->src_csets with one css_set per task, subtree updates such as
cgroup_update_dfl_csses() execute O(nr_src_csets * depth) store barriers and
repeatedly write the same upper ancestor cachelines under global IRQ-disabl=
ed
css_set_lock.

Separately, cgroup_post_fork() also calls cgroup_subtree_migrated() for
CLONE_INTO_CGROUP even when kargs->cgrp =3D=3D parent_cgrp, which dirties a=
ll
ancestors under css_set_lock and triggers spurious ancestor kill retries
despite parent_cgrp->kill_seq already covering that case.

[ ... ]

> +		rcu_read_lock();
> +		css_for_each_descendant_pre(css, &cgrp->self) {
> +			struct cgroup *dsct =3D css->cgroup;
> +			bool populated;
> +
> +			/* a big subtree without tasks can take a while */
> +			if (need_resched() && css_tryget(css)) {
> +				rcu_read_unlock();
> +				cond_resched();
> +				rcu_read_lock();
> +				css_put(css);
> +			}
> =20
> -	cgroup_for_each_live_descendant_pre(dsct, css, cgrp)
> -		__cgroup_kill(dsct);
> +			/*
> +			 * Removed cgroups can stay on the children list for
> +			 * long, and only have exiting tasks. CSS_ONLINE doesn't
> +			 * come back, so skip them without the lock.
> +			 */
> +			if (!data_race(css_is_online(css))) {
> +				css =3D css_rightmost_descendant(css);
> +				continue;
> +			}
> +
> +			/*
> +			 * A task that enters an empty subtree moved, and the
> +			 * walk goes again. But a migration bumps
> +			 * subtree_migrate_seq before it moves its tasks, so a
> +			 * test without the lock can see a move half done, or
> +			 * see the move but not the bump. Confirm "empty" under
> +			 * css_set_lock, which waits for a migration in progress
> +			 * and makes its bump visible to read_seqcount_retry().
> +			 */
> +			populated =3D cgroup_is_populated(dsct);
> +			if (!populated) {
> +				scoped_guard(spinlock_irq, &css_set_lock)
> +					populated =3D cgroup_is_populated(dsct);
> +			}
> +			if (!populated) {
> +				css =3D css_rightmost_descendant(css);
> +				continue;
> +			}

[Severity: High]
Can this RCU walk trigger RCU CPU stalls or soft lockups on large empty or
dying subtrees?

There are two ways the need_resched() check is bypassed on non-preemptible
kernels.  First, dying cgroups whose refcount has reached zero stay on
parent->children until css_release_work_fn() acquires cgroup_mutex and
unlinks them, so css_tryget(css) returns false for every such sibling and
cond_resched() is never reached.  Because cgroup_kill() no longer holds
cgroup_mutex, concurrent css_release_work_fn() can also set CSS_RELEASED,
which makes css_next_child() restart from the head of parent->children and
turns the unyielding walk into O(N^2).

Second, skipping an offline or unpopulated subtree calls
css_rightmost_descendant(), which walks every child along the rightmost
spine inside the same rcu_read_lock() section with no cond_resched().  An
unprivileged user with a delegated cgroup subtree (where max_descendants
defaults to INT_MAX) can create a large flat subtree of empty or rmdir'd
children to trigger an RCU stall.

> +			if (!css_tryget_online(css))
> +				continue;
> +			rcu_read_unlock();
> +
> +			__cgroup_kill(dsct);
> +			cond_resched();
> +
> +			rcu_read_lock();
> +			css_put(css);
> +		}
> +		rcu_read_unlock();
> +	} while (read_seqcount_retry(&cgrp->subtree_migrate_seq, seq) &&
> +		 !fatal_signal_pending(current));

[Severity: High]
Can this retry loop livelock a cgroup.kill writer indefinitely without
requiring any D-state tasks?

An unprivileged user with a delegated subtree can keep a helper process
outside the target cgroup that continuously forks fresh tasks into one child
and migrates them to another before they set PF_EXITING, while padding the
target with empty cgroups so each kill pass is slower than a migration.
Every migration bumps subtree_migrate_seq and forces another full pass.  A
host daemon such as PID 1 systemd (which ignores SIGKILL) writing
cgroup.kill then stays stuck in write() holding kernfs_open_file::mutex.

Two other cases also invalidate subtree_migrate_seq without moving tasks out
of their cgroup or across killable processes: cgroup_migrate_execute() bumps
it even when dfl_cgrp does not change (such as cgroup.subtree_control
updates), and a PID-namespace init ignores non-forced send_sig(SIGKILL, ...)
from the same PID namespace so it can be bounced between children forever.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220020240.1706=
607-1-shakeel.butt@linux.dev?part=3D6

