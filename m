Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B088F606A31C
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 18:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H+akVpzs
Received: by kanga.kvack.org (Postfix)
	id B9D186B05BD; Mon, 30 Nov 2026 13:36:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B72EB6B05BF; Mon, 30 Nov 2026 13:36:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AAFEA6B05C0; Mon, 30 Nov 2026 13:36:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 7C4A76B05BD
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:36:24 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 1D6CD1A0AE1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:36:24 +0000 (UTC)
X-FDA: 85492640688.28.00810B3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 6AD1920004
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 18:36:22 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H+akVpzs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796063782;
	b=LRWY210IngOFQ7D5ukcbIxEePCwYYN3a/+LKwzPDeZIHTRJiX++BvTOV2tI94QNlHpcf8d
	8cZQi2UuvOKZfBy1s/zUZ2QtzJmuOoxLWZ3xxyA/b9+zw1sX9THZ6J8B0kIkkIbEj7bLPE
	vzpJmzLW59fuEKcJGerfdQV2SYfqm+E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796063782;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/QSgNxifpuvdjojbSwZzpUWgIYBfufiobjm8sI7ZCs4=;
	b=nG6UU8+601+18LPtZ+ZgEkdD/PgwoGns0R1XchgQCBxlla+WAyPhoKRbjOYWf/iDAmlIJN
	KZyJOzwqlDgKE1PZJ/f2k1rjfCkRrWWSMb5jSP9FHjdOXfZo/lRDYJYHK0cCo7ZAVGYSqB
	W69tJmYwDMBk3ClLUc5NsuOVY/NIzjY=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=H+akVpzs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BB7544082F;
	Mon, 30 Nov 2026 18:36:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEADA1F0089C;
	Mon, 30 Nov 2026 18:36:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796063781;
	bh=/QSgNxifpuvdjojbSwZzpUWgIYBfufiobjm8sI7ZCs4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H+akVpzsabazTYvbenlktsM8eNc9em7yoMUdyfzRYRHVEaERltwmyQk+ngDovB36Y
	 DxE93x9lIUXwB80Ct5MYOETGXDwkHhjD6jv7MfTuMyKs74lO6rAogMUvyYuSD8niI2
	 HZ0WS+xnfwFrM/gU/dQWG1an0jfgVchirEB6Lk2V0vdM6J6U3pd6kY6zT158TnHSaA
	 t97gBUKsuacEtY2eaQHFdSC+uw40TsiMTpkljAkhNHLhmjtEL/iTDjZahXRsBqFuYY
	 hLQ8mzC3tSx1STHO68Epk8bNVmEdkVNg3ybm8p9Fd+4a291+Mz4v5pT1+XekJ1w2Rs
	 dpAApjobxIsyA==
Message-ID: <sashiko-outbox-241838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 8/9] cgroup: don't hold cgroup_mutex for cgroup.kill
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261129183524.1052436-9-shakeel.butt@linux.dev>
References: <20261129183524.1052436-1-shakeel.butt@linux.dev>
 <20261129183524.1052436-9-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 18:36:20 +0000
X-Stat-Signature: a7ud5uct9krdnkadqri4a5o8utnown5f
X-Rspamd-Queue-Id: 6AD1920004
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796063782-225062
X-HE-Meta: U2FsdGVkX1+8vULfMvMBsDpECw4j01M8h7QmgdAl4/PMpLZwAKThGaJYkf5P3zzZ0r3M4r28zm2TgGPs3EWHyLbpHIVuFyfj6wxq1qMtpCZMZAScm45Nrkp/eqsoVqnhPRI31C2Q8dFksCfDWFObvfKXRtSuOsKl/1fHstVwU0Tx/bgcDXE1i4jP3u5PjXn0w7KISP52iQHxtELguIxqleEDjxA1Z1WlZHDwNVgFpdcoxK0bCB2rI0Qqpt3zmkzqJlcfk4jbjknbnTnZW8UyxwSHoZhbPcLhmjJ+ST0fsxzqqsH38Qt3LnUcwpLuGScfjhaZ8Oij9IJZVhL7NB40fCCL+LXuOsadir0OPW11qFozT1JKz0wfCHPiUqmC3v8zmyg+2Yj/ZBDlAn2Jm+Asr90Q7LRJFvNq9VQsLalvvGDD9MgIxDJgRpYcSmytR6D0MvV+EmiZB7QZ9/knrEY4Zt8MEufwOkzJcZRFaeRauUYOc1x/RDbdrb7UEAx1KqVsKzq0gZHGaTqyCzqhZpwqYw6Tvx52pjFCGKjg/cxRpFdxA8yv9y0A0Fcyv8gFvBZ9rCPPSvEbJJ6prwBP+EgKrUYhOSMVcL4lX3SmZyNeg5O38ZJ+GDuyii3JWgAiVOcfYH2f41mFKON6CCxGRZnVEu+3H/c/QeIqAgQk8+ukDo4Ea9Cz6anoxzNn4Un0nhA0JeKyvFVyTuzHcCOWtoyMgClI4ob7byemodMZu4WHKLb9wliRu7F6XNfYrHgolfb4BQIMtrin7/5Zvkrc0TgqTxuZxocIC0PXMO5mn2iclU4jfHz7J5r9Xmt9BdOg62d9pXbpaWZbJwDlgmH0ifmQkJZhKMt8UorfBzHGJjcbqfkAnppGSVZsxC2YQ1Crfs2spZlTZ/yVjl1F2NE2UJ/yQjUTUQfJ22gP5vjJ+PZuR0saaV0ttgEZXfarXlvzGnCleh2MVasXJGFtWXB9BKe
 vPM6ffjZ
 0EREbgsnWoayPTm+yCyouGgKcosg/rGhLZN6DaOI7jmeMY3iId3GYisA/ITEn6PF3NQR7ey5YSLQHX8IRWD+XraTaSTbsLH/HNu64p7Yto6/pH7dY9ZHz2hcl//Rp2Akbg1iur/tnIHv/s3cqqFT/AuIBcKDXjEFB9mHQKVOYkh+pdVYkAMZISLkFwVuwJgAH67w9Calt9PByfVnM6QXLjiFDexDuQGzkV/jILlqNtOe0a2Smvo/pjwz93shb5Q4/eSds4r1dqiEgRzObNjuD+8Rm6bfkJX55HZK8NjwjMrbPCV2hiVJHOKSgj5JzpiAjMQxjF/fn006OoVKeRAg3wOYP/HUcZrcmg9Mjpro1eeJHnJa5bCr/W7V0kaRhtbp+Hq9F3YaZeZqSl3p8BT5+fyNR1XIH4EI/2jieKtuW+WcbiiZqWsr+pKowszXec4vd69sSkb9oSZm+PyZQz5AVYwfBwUed9GjrUImrW9DSxxELEJVsKkXONKQRnJ7taajHmRJO6ffM+GROQ9knzwG5bVvYPySqjl3/fSNE0/6RbjPR6poNiDeWtkNVDyQJJdAEIaL7G7mdH4B98LwJZiWHiVNhGUvt5QBCyA/XX+VCb2G78GU3F9E1mnkmqyA2BI/s8lVdmu5HaKUqprZy2cX0oik7E+RUvpR4Aiasw+ziKqaQggHePGK5bZWPcN32WIJ/uv7cB+NHA3qIrX4ndgFYAKs2mr2H8+VnbYWdPd2968E/OQQ0ymwxtoSus4ud2ksXaR3dmMeitw7JzA+IbrTWVqcWg59aWlijpejlNfhmNEgMR9n4Adehjx+MHcoBYYSTEP7+8RzLIhPU41qDk6433PBYAg==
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
- [High] cgroup: tasks skipped by __cgroup_kill() on concurrent
  migration rollback
- [Medium] cgroup: missing ancestor and descendant kill checks in
  cgroup_enable_threaded()
--

commit ab02abb83964966dc217bd7131caae946253c1f3
Author: Shakeel Butt <shakeel.butt@linux.dev>

cgroup: don't hold cgroup_mutex for cgroup.kill

This commit removes cgroup_mutex from cgroup.kill by walking the subtree
under RCU and using css_set_lock-protected counters and sequence numbers
to synchronize against concurrent migrations, forks, and switches to
threaded mode.

> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index e16595905edf2..d3407064b07ba 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
[ ... ]
> @@ -2787,10 +2816,19 @@ static int cgroup_migrate_execute(struct cgroup_m=
gctx *mgctx)
>  	 */
>  	spin_lock_irq(&css_set_lock);
>  	list_for_each_entry(cset, &tset->src_csets, mg_node) {
> +		bool kill =3D false;
> +
> +		/* don't let tasks out of a subtree being killed, see cgroup_kill() */
> +		if (cgroup_nr_kills)
> +			cgroup_subtree_kill_seq(cset->dfl_cgrp, &kill);
> +
>  		list_for_each_entry_safe(task, tmp_task, &cset->mg_tasks, cg_list) {
>  			struct css_set *from_cset =3D task_css_set(task);
>  			struct css_set *to_cset =3D cset->mg_dst_cset;
> =20
> +			if (unlikely(kill) && !(task->flags & PF_KTHREAD))
> +				send_sig(SIGKILL, task, 0);
> +
>  			get_css_set(to_cset);
>  			to_cset->nr_tasks++;
>  			css_set_move_task(task, from_cset, to_cset, true);

[Severity: High]
Can a task in a subtree being killed escape SIGKILL if its migration
fails before this commit point?

Without cgroup_mutex, __cgroup_kill()'s css_task_iter can interleave
with cgroup_migrate_add_task() and cgroup_migrate_execute():

CPU0                                  CPU1
__cgroup_kill()
  css_task_iter_start()
    /* it->task_pos =3D &task->cg_list
       on cset->tasks */
                                      cgroup_migrate_add_task(task)
                                        css_set_skip_task_iters(cset, task)
                                          /* it->task_pos =3D &cset->tasks,
                                             CSS_TASK_ITER_SKIPPED set */
                                        list_move_tail(..., &cset->mg_tasks)
                                      cgroup_migrate_execute()
                                        ss->can_attach() -> fails
                                        goto out_release_tset;
                                        list_splice_tail_init(&cset->mg_tas=
ks,
                                                              &cset->tasks)
  css_task_iter_next()
    css_task_iter_advance()
      /* sees it->task_pos =3D=3D &cset->tasks,
         moves to empty cset->mg_tasks */
      <-- task is never visited or killed

When cgroup_migrate_add_task() moves the last (or only) task from
cset->tasks to cset->mg_tasks, css_set_skip_task_iters() advances
it->task_pos to the list head &cset->tasks and sets
CSS_TASK_ITER_SKIPPED.  If ss->can_attach() or the
CGROUP_TASK_MIGRATING notifier fails, cgroup_migrate_execute() skips
the commit-point SIGKILL and out_release_tset splices cset->mg_tasks
back to the tail of cset->tasks (behind it->task_pos =3D=3D &cset->tasks)
without updating cset->task_iters.  The next css_task_iter_next() in
__cgroup_kill() then transitions from &cset->tasks to the now-empty
cset->mg_tasks and finishes cset without signaling the task.

> @@ -3781,6 +3819,20 @@ static int cgroup_enable_threaded(struct cgroup *c=
grp)
>  	    !cgroup_can_be_thread_root(dom_cgrp))
>  		return -EOPNOTSUPP;
> =20
> +	/*
> +	 * cgroup.kill doesn't hold cgroup_mutex.  Threads that join @cgrp
> +	 * after the switch could be killed with their whole process by a kill
> +	 * of @cgrp that is still running, so don't switch during such a kill.
> +	 * Set the flag now, so that new kills of @cgrp fail, see cgroup_kill().
> +	 */
> +	spin_lock_irq(&css_set_lock);
> +	if (cgrp->nr_subtree_kills) {
> +		spin_unlock_irq(&css_set_lock);
> +		return -EBUSY;
> +	}
> +	set_bit(CGRP_THREADED, &cgrp->flags);
> +	spin_unlock_irq(&css_set_lock);
> +
>  	/*
>  	 * The following shouldn't cause actual migrations and should
>  	 * always succeed.

[Severity: Medium]
Does checking only cgrp->nr_subtree_kills miss kills running on an
ancestor or a descendant of cgrp?

cgroup_kill() increments nr_subtree_kills only on the top cgroup of the
kill.  If an ancestor of cgrp is being killed, cgrp->nr_subtree_kills is
0, so cgroup_enable_threaded(cgrp) succeeds instead of returning -EBUSY
while the ancestor's kill walks cgrp.

Conversely, in a hierarchy root -> A -> B -> C where B is a thread root
(B->dom_cgrp =3D=3D B, CGRP_THREADED clear) and C is threaded (C->dom_cgrp
=3D=3D B), a kill on B sets B->nr_subtree_kills =3D 1 while
A->nr_subtree_kills is 0.  If A, B, and C are empty,
cgroup_enable_threaded(A) passes this check and updates dsct->dom_cgrp
for all threaded descendants of A, moving C->dom_cgrp from B to root.  A
thread of a process in root can then join C via cgroup.threads and have
its whole outside process killed by the ongoing kill of B.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261129183524.1052=
436-1-shakeel.butt@linux.dev?part=3D8

