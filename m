Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F0B1606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:56:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3hR+N7v
Received: by kanga.kvack.org (Postfix)
	id 3A09F6B07DD; Thu, 10 Dec 2026 11:56:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 351536B080F; Thu, 10 Dec 2026 11:56:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 21BEA6B0811; Thu, 10 Dec 2026 11:56:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 20FFC6B07DD
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:41 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1587A140784
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:56:40 +0000 (UTC)
X-FDA: 85528677360.08.8F64101
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 53F5820007
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:56:38 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D3hR+N7v;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796921798;
	b=5D5B21XmhraiMPH/Jy3SHUtr9FgDrTjOfemPgzcLdX0+4W3/MHl9xxxwCFt69TP6chVcq0
	31WaVU/670KVoia6Y1IQhG84M5rc6VIZgG5wDjJit9yaGNQb1T8cr2OCDv+brfMjuZhUJq
	2EfgVIL6iP9xvmC19fv47qOGcQ9EfNU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796921798;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nBUwlzausgi68d7fYd6K3DNPhSyQgCK+uqHOaHJIa6o=;
	b=aGf92jHiJ5JWFf9TZVhwUz7L5Pen757AfFPMZyrzFsgNXacRV0s2ffsK396XFvABrlkRxs
	j6Nr61GQ+PI5oM2Dzn7dV5jFJOK83adpmx0AT0rs4RMy3Dy+QWVdk1EOZ04OhtgfPi56z8
	ejGBrDUx7Jg/Xt5Wfn2UqBHzxRgMloA=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D3hR+N7v;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 81797439C5;
	Thu, 10 Dec 2026 16:56:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 739701F0092B;
	Thu, 10 Dec 2026 16:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921797;
	bh=nBUwlzausgi68d7fYd6K3DNPhSyQgCK+uqHOaHJIa6o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D3hR+N7vRWFrgH0uDMgNuBIhfvgllFScFpZtNR3g2hfu66JAwCAR7zezxxOw1UGra
	 EJYbDKGHGhQgwr0J9AD2ohNOiyzCIqlKjau4xIFE6gc2Y09WirFq8krdlwd9km8q1t
	 w1wnn9WzB6mUq6SnIjLUj7S8U/vzQ+JbFP8RZLj1KkKOly31mZWHJ+a9qh6ecUrUQ4
	 uNVpRBGvzm9vVQG/Gp/sYRZS0SxiZydxySRCW2dFQeRWDuo51XbmD9OrCYoEKvPzPV
	 vXWlCRQKW2l04zLjDewyPWzePKfisGLC+Dl3u3W7qtIxbxApsBIMaSjIHiGDGmBnkC
	 qc27h+ewKDK+A==
Message-ID: <sashiko-outbox-261679@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 6/8] cgroup: don't hold cgroup_mutex for cgroup.kill
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261209165525.3433580-7-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
 <20261209165525.3433580-7-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:56:33 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 53F5820007
X-Stat-Signature: egcsogpwqtxgmb66k7otd64sgn8tmcdq
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796921798-669496
X-HE-Meta: U2FsdGVkX19eqpOHtALySZbt3n0MSFieRTntrU9w639DT+8cQOAViIX3NY5mPXt32g3SUriY/VYZ1JIC31ehPI+LizeLkPgjPxmPz+heM4PK8ER4aQ/BntCYjRvPNR+xOEoGSp5vdj4IpnE+53KEv1B1trm/EAEg8UaGSpXnppJfWJ0CWgb5JJaiQ+l5B3tZ5+D22n2HCi6Be/71kNePx8Xd0mCbHJysojEvbMvKYs+2UJv0f7UdA3pYVQ8GojVOnt/xRBbKyL2MM6dYiEk43fIRekVFZX2Si69aHaWDQY076M8ic91l57UyJ0rwx8X4e9jkWvwSMG3+/0sjyhdKsaPKdN9A9/UTb3w1hMCdLRUQfPl0U1Qj6WYJnDvpbqjObVFVNJkb2CKx4aTd0EjXOWXVQsw6A5KvxgahnUhTutsVhXlthXqYknlvWqQ1uSeRc2mDVYTPg4oM0i7tZ2fqwjvOAM5lP06UOgNltr0GR4GMmnb/xVa19zewCf7XWLg6+qYRMfOdbpkeuZfMJmVviChFppsi0sp9HPMACp+YHJDVHmxP/inmtR8eLheyG4KQDdpHiCOAa6x51k0J2Bw2uFULYdUHLm7wIq9lNXFLs1IS2wd3X9K+99XcgZR182cvwxk+HUc1znNqBvZ+RqwjNCHsyLKsssq/xZxFTNQBSl41Q+/l3svs3LPViXV7ugVBXGGa1pKIp26ZTIjNKmX+MUjIZL1+r5nxmk500ngID0sZC+n2ejAnq2sz8AM3qdRetLzv8lrVJ97V49xoOGRDF6HuNI8mjErbf4I/QzfmTPVsSJn5dqhSH6JfpXfpKs3+GTJhi7p1Tj/QVSMNl6lQRT4YnDMHz2b1JQ+pnd3Xaf3vb102McYYVfFg1SuxQnWxBeXQPPDmie3z1Vf9rXCNBHj1/peXgyayDcHqo5iWpNBb+40R6B0fHvo/gkRCbpn3lwFSQmxDY88sr3I6OM5
 VOLl3Elt
 sdMMoS6PMj4BZaA/f2PkggCaI1mQo8z6J5VELueXa77dQ4CMxmIvwZ+lV8FVj8SUYbie8zTFNw1SKbfiNIZbiUXPdUUr/pcZyVBZCDlW5N01q1Xmw0QMJ4lz5EIP23zMCsDG3mltkJ50eKQYZhl7yBJlMWUd2Me7jTqiP6BobIJsLsF25ydVHHEuHhDLdGGXET2+5CL/6q1inxF77L3l79tTc6SQ8UR42Vg0Bp3d9UL4JXPeAyuvcwoQnxla/+9UFKGcAxpAOw8SLUKOOCr0dxKzbh5FVAuc3Vn74iXSWijEc3vbkKucHUma17Kvgi546YuHzu3LPCQQCGGjnGM1D1v/E1OHZU9WCRg2GGvw0HbzNF/abBh4mWOVJLuNWcbOltfFnM6SjwaujJZBb+LFPWIK+eXof7qEqoEAkcxwYKWGrEg3Kj+v5+lCppch+Gl+9hy1Vei3vJYQZ+vgbkm/oEjuuW7BZN+SzkWBFs943gikw5fsZrabf4fwJ0Zjebm5n7KIlaHZzD2eTobBdPUvaQLv9W9PU4Jna41VZU7Is2t9apneUwy4QVxC9Pb2hxiLh5cwTbJrAVKvdK9xKRcbEG+G240LPfXHcLHU6NsAYk9x6/AKy0CLLcwtxnC/cc2qA7+gPMYZ+0QDu9f9L3EwnqS3GK41grcfUMl9EIld89wrbEj5SMzQaXKBMWwx0LgwjHtTgi7YuppSudaj5AJlovDZ/my7h5FyVksPylbQapVF0UOqXzP0Z1k0hzbZutCX/j4ThMKQEsruvrXI8cXW2OifNTyDcXLOOiA8Hb8ppp7fYd8A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] cgroup: unbounded uninterruptible retry loop in cgroup_kill()
  causes livelock
- [Medium] cgroup: cgroup_kill() locks css_set_lock on dying cgroups
  without resched
- [Medium] cgroup: subtree_migrate_seq shares cacheline with read-mostly
  kn
- [Low] cgroup: cgroup_subtree_migrated() splits
  cgroup_migrate_execute() kernel-doc
--

commit cd04cecd9f8f85181e0cba5e08b8149c5d43085f
Author: Shakeel Butt <shakeel.butt@linux.dev>

cgroup: don't hold cgroup_mutex for cgroup.kill

This commit drops cgroup_mutex from cgroup.kill, walking the subtree under
RCU with a per-cgroup kill_mutex for concurrent forks and a
subtree_migrate_seq retry loop for concurrent migrations within the
subtree.

> diff --git a/include/linux/cgroup-defs.h b/include/linux/cgroup-defs.h
> index d4cc4600cc5a5..e9a4a98221c04 100644
> --- a/include/linux/cgroup-defs.h
> +++ b/include/linux/cgroup-defs.h
> @@ -533,10 +533,20 @@ struct cgroup {
> =20
>  	/*
>  	 * Held for writing while cgroup.kill walks the cgroup's tasks, see
> -	 * __cgroup_kill().  Writers hold cgroup_mutex.
> +	 * __cgroup_kill().  Writers hold kill_mutex.
>  	 */
>  	seqcount_t kill_seq;
> =20
> +	/* serializes the cgroup.kill walks of this cgroup's tasks */
> +	struct mutex kill_mutex;
> +
> +	/*
> +	 * Changes whenever a task moves between two css_sets that are both in
> +	 * this cgroup's subtree, see cgroup_kill().  Written with
> +	 * css_set_lock held.
> +	 */
> +	seqcount_spinlock_t subtree_migrate_seq;
> +
>  	struct kernfs_node *kn;		/* cgroup kernfs entry */
>  	struct cgroup_file procs_file;	/* handle for "cgroup.procs" */
>  	struct cgroup_file events_file;	/* handle for "cgroup.events" */

[Severity: Medium]
Does placing subtree_migrate_seq right before kn introduce false sharing
with the read-mostly cgrp->kn pointer?

cgroup_subtree_migrated() dirties subtree_migrate_seq on every shared
non-root ancestor on each task migration and CLONE_INTO_CGROUP fork.
Because subtree_migrate_seq and kn share a 64-byte cacheline, this
invalidates hot readers like __bpf_sk_ancestor_cgroup_id() and cgroup_psi().

Moving subtree_migrate_seq (and kill_mutex) into the mutable section
after CACHELINE_PADDING(_pad_) would keep kn on a clean cacheline.

> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index a8a8bd41924d3..d754baab0ec27 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c

[ ... ]

> @@ -2762,6 +2764,24 @@ static void cgroup_migrate_notify_canceled(struct =
css_set *src_cset,
>   * notifications fails and guarantees that either all or none of the tas=
ks in
>   * @mgctx are migrated. @mgctx is consumed regardless of success.
>   */
> +/*
> + * A task moves from a css_set of @src to one of @dst.  Bump subtree_mig=
rate_seq
> + * of every cgroup whose subtree holds both, so that a cgroup.kill of on=
e of
> + * them walks again, see cgroup_kill().  The root can't be killed.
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
>  static int cgroup_migrate_execute(struct cgroup_mgctx *mgctx)

[Severity: Low]
Inserting cgroup_subtree_migrated() here detaches the kernel-doc block
above from cgroup_migrate_execute() and attaches it to
cgroup_subtree_migrated(), which will trigger W=3D1 kernel-doc warnings.
Moving cgroup_subtree_migrated() above the kernel-doc comment avoids this.

[ ... ]

> @@ -4380,17 +4404,82 @@ static void __cgroup_kill(struct cgroup *cgrp)

[ ... ]

> +	do {
> +		seq =3D read_seqcount_begin(&cgrp->subtree_migrate_seq);
> =20
> -	cgroup_for_each_live_descendant_pre(dsct, css, cgrp)
> -		__cgroup_kill(dsct);
> +		rcu_read_lock();
> +		css_for_each_descendant_pre(css, &cgrp->self) {
> +			bool populated =3D cgroup_is_populated(css->cgroup);
> +
> +			/*
> +			 * A task that enters an empty subtree moved, and the
> +			 * walk goes again.  But a migration bumps
> +			 * subtree_migrate_seq before it moves its tasks, so a
> +			 * test without the lock can see a move half done, or
> +			 * see the move but not the bump.  Confirm "empty" under
> +			 * css_set_lock, which waits for a migration in progress
> +			 * and makes its bump visible to read_seqcount_retry().
> +			 */
> +			if (!populated) {
> +				spin_lock_irq(&css_set_lock);
> +				populated =3D cgroup_is_populated(css->cgroup);
> +				spin_unlock_irq(&css_set_lock);
> +			}
> +			if (!populated) {
> +				css =3D css_rightmost_descendant(css);
> +				continue;
> +			}
> +			if (!css_tryget_online(css))
> +				continue;
> +			rcu_read_unlock();
> +
> +			__cgroup_kill(css->cgroup);
> +			cond_resched();
> +
> +			rcu_read_lock();
> +			css_put(css);

[Severity: Medium]
Can this loop hold rcu_read_lock() without rescheduling and contend on
css_set_lock across large numbers of dying or empty descendants?

Dying cgroups (such as lingering zombie memcgs) stay on
parent->self.children while unpopulated with CSS_ONLINE cleared.  Because
cgroup_is_populated() runs before checking online status, each one takes
css_set_lock and calls css_rightmost_descendant(), stalling fork and exit.

In addition, cond_resched() is only reached when a cgroup is both
populated and online.  Walking a delegated subtree with thousands of
empty or dying descendants holds rcu_read_lock() continuously, which can
trigger RCU stalls or soft lockups on non-preemptible kernels.

Skipping offline cgroups before taking css_set_lock and periodically
dropping RCU on need_resched() would avoid both regressions.

> +		}
> +		rcu_read_unlock();
> +	} while (read_seqcount_retry(&cgrp->subtree_migrate_seq, seq));

[Severity: High]
Can this unbounded retry loop livelock and leave the cgroup.kill writer
unkillable?

In a delegated cgroup subtree, an unprivileged user can place a PID
namespace init (SIGNAL_UNKILLABLE) in a child cgroup and loop migrating
it between two children while a same-namespace task writes 1 to
cgroup.kill.

__cgroup_kill() calls send_sig(SIGKILL, task, 0), which is dropped by
sig_task_ignored() for a same-namespace PID 1.  Because PID 1 never sets
PF_EXITING, each migration commits and invalidates subtree_migrate_seq
via cgroup_subtree_migrated().

A helper outside the subtree can also stall a privileged cgroup.kill by
repeatedly migrating D-state tasks or toggling cgroup.subtree_control.
With no retry limit or fatal_signal_pending(current) check, the writer
spins forever holding of->mutex and ignores even SIGKILL from host root.

Falling back to cgroup_mutex after a bounded number of retries (or
checking fatal_signal_pending(current)) would avoid this regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209165525.3433=
580-1-shakeel.butt@linux.dev?part=3D6

