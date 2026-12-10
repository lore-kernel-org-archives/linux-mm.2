Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CAE90606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 16:56:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=msKxlNkb
Received: by kanga.kvack.org (Postfix)
	id E76BF6B08D1; Thu, 10 Dec 2026 11:56:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E4E236B08D3; Thu, 10 Dec 2026 11:56:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D15EE6B08D4; Thu, 10 Dec 2026 11:56:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9F0056B08D1
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:56:54 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 15D7D805E7
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:56:49 +0000 (UTC)
X-FDA: 85528677738.12.AF20D6A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 682662000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 16:56:47 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=msKxlNkb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796921807;
	b=pRcqNFCa0RJssYSkLPiu/NoIGPcwIM1yiviVNE4UvZo+Dh/FzaJPXp/t/EnwDG8Gyg5W0v
	k0zz4cNnnkDL/xlak5VVD2PuWGOEzifGh60iVlgtia58G9TrChhqmkStmSGYn/BbIRWpJB
	BdQd/Mvg9IuFp4gffvlplX2a2LgZcrw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796921807;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=keyF3t4GtekeK7n2M36lQCb4TZ14DHnfA9f54tDiKCE=;
	b=TWpllGiiofbG96w6qAXJaqeM7gvlLSN/ELVhn4taKRNjwcx+q5YNo5mHXC+/L5LYwMfW5U
	HSwzzLC44+9JUHP+Wn66dn/NHs7fTxumnit2ESXb6/vz44I8KfyuwiJnUFLoT3s1PrpCRw
	JLVXGETKchfoAcpKORA+/Im6dPnDk0Q=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=msKxlNkb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 05AEE605C4;
	Thu, 10 Dec 2026 16:56:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CF011F0092B;
	Thu, 10 Dec 2026 16:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796921805;
	bh=keyF3t4GtekeK7n2M36lQCb4TZ14DHnfA9f54tDiKCE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=msKxlNkbE4H14+Obyb11mVcWA/bUopEVGb6V6/OYmDCut5arpp4LNrlfflyMpEh80
	 gDt+VRhXoDdrU9c2Gc/MusNHeYzTxAIYMESq5U+sCBDEo151dcV1/hY9zWaJWpOYMJ
	 SyFGcc5vQDdDDS0uRAlwG3iY6tqY+ObakZhM0y65uu4/wqxg40bDLpifep/ib/elZ6
	 c6mAeD7fJut3e9jFYN5GfOiSSmr/ZIABH8te/f/6yBrYNmiQFMAZZeowkP8Moc9Zhe
	 aftyGCy5/zrcnKwGTx4YX0dgRekmhJWYUI90BzwKiN7+DAdQ0Ve9iys8TJsyk4TJV9
	 uHq9KSMvTrBgg==
Message-ID: <sashiko-outbox-261680@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 7/8] cgroup/freezer: don't hold cgroup_mutex for
 cgroup.freeze
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org, "Espen
 Tveit" <espen.tveit@outlook.com>
In-Reply-To: <20261209165525.3433580-8-shakeel.butt@linux.dev>
References: <20261209165525.3433580-1-shakeel.butt@linux.dev>
 <20261209165525.3433580-8-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 16:56:37 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 682662000A
X-Stat-Signature: ajti3d6mdzjd4rwhnhihkucwrhwo4tw5
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796921807-467666
X-HE-Meta: U2FsdGVkX19hiEl/gniRD46CSsx+ifAHyWDCxX23IY3qMmqX6Noi1R9nDmedPt3Xgtzqy2v1ejtOObx8RFQYwwiAZZVSU5mYhJvlUqiu9GB/+W0C1bI9geHf0bGfz6OH3xguOGcdiC6s1khuplt6mUGuZSKO36Fqx/hxIA92/fxJ7AfwQmCcNEJ4NFrUvLuJ2lJI9MH0IhyuSOXkqRVjQN3w1MJLUrs7ZpUwrSQ6wCIVprolGrgQpgRUXOKhITZvd6nbZ20BRYqVSnsMuNwGlvRl+4ebSlYujK1ZmU8p7oM6NZfx5FCqF/DHCZ9rZmrPhn6D89ikmosrHPXJU4aXa5P+rHaqpbol4Icy5QTFPAzV9IrKnh0MKq8ZFALz1EYsYlpnDGKPH6Fb5ypGjyo1DdOD6G4TbkBB+UK1UhjoH+UIa+fhMZulXv6r/kCQe0paEmvYaF50uLcVeM8sojHu7rijPTTEqJJbM/IhLKtxfqqSB5HLA7sLmjXU1hEA7DJSckxh0J1kwpGLRUCR70nsisFgyCkqlcErgksYDJBhK3rEYZAXp46wpI8FTNwBogSf2o+Q3/PIyCZRjVuuolQc5JA02DrCbMi9H6tm8Ii79JIqFKFNptIlb0Gvc3L3qY58uHOX7kMq3W+3SPimqKjuiLGs0JaO0fpp8KWRFBK1F9+t6eZ/AjlkV10EJmkeFHB2s86qvN1cRZ26beE5s5S6AAYnXP5QQSc1sPAm5PZC8w2BqD9mKf8ltH3qoMPxBvdtWDhl3g5GDXr1/1pmwsniZ2oRPTXtBas9zCM0Lj+Woh2TNW7q+LY7yTDMoX0+o9LC8dVs73z6MZ1HAX4ehY2PgmbOlgL1a11RzqAS8cuKUqtbl2LACw3jtani9JxKXrOslrcISL0DWlJCtFJd9Qu3JUFxIab702zsQ6f4Eb8Q0ev33hb6/kyJoyiWH3cYp8S7rpD0YFjJ1aGErKY7XT7
 cLdhz93X
 VaxA5p+rPkgepnCTf9O4lE5evtHycLOjqo25aaQKUC7oZLyv/RHXqKDUxy1eWTGgNKGhBLf570fJzGHcglCghwYXIne97rGZyt8kCljEdue7ZqLqBrSOBuH1E0QFfux3mc1ZjzNmpAxNvm3JSbaEc7sz+5O+IlT7PdfTzDAdmd0GjmEtUHBX881oxV68FM/18m7X5xRQRwnGasBTuiybrOUS/yWAtUX5OFwaRuI0iWpmammebdsXyTtVZFCJGNLvcJ64cIorzQYsu/YsaFu3cyhj8kW93ppFvqbVJadkT+9DtCwo1jPqpuNjmIG2pgA1llilmRWiXSSz+tP0MR2yQBTErgHmYHY6zFSUckUGKyJXSj9I24sjX7ctquHyzTawNKGTz6GX2X9dvWFC+DU6YM6ws+mc0O0yYCNv4Qn01kemBqtb3b7pH+/rffxar/aJ+otSpDu+5JRV4VnmU7rJims6/Ezf78ydD3UGyMQKOfRJys5qwRbfDL+t5X/IlEjF37jRtoiGV/zFS57H4ix2JS/iM0DBWZM471tfA/dhzZO4rG8w4vjtyzIOWTOrgU/fzcHRPsdfPaNEytxW8Xur/bhrp0RK4Z1XIB9I2bvF3iSrclxMkhj26QIB5AdWveDGeptjEbDCM/Dd6K9ELR/6iE7Bt3aAhAsyAlrhIcC5wFCycUFiFvOg/N8zqW87RB1MiJUZbluFViCsPv1+ha13jguOiSXpmTVobG11MLfVrjQrykbNnv9Mdwwhps/vfjAnD+Eejc3Mx0/GNvEuQQ4IzdbR2Z9/cHsOfhSQ8I8/7Gx9XRJI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] cgroup/freezer: cgroup_do_freeze() holds css_set_lock across
  task wakeups
- [Medium] cgroup/freezer: cgroup_freeze() checks populated, not
  cgroup_has_tasks()
- [Low] cgroup/freezer: redundant lock and walk in cgroup_freeze() when
  !applied
--

commit efbf94a618a67dedf8120612c209b69642eb0a0f
Author: Shakeel Butt <shakeel.butt@linux.dev>

cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze

This commit removes cgroup_mutex from cgroup.freeze writes, serializing
writers with a new cgroup_freeze_mutex while protecting freeze state with
css_set_lock and walking the subtree under RCU.

> diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
> index b905df5e416bf..9ba22dd911637 100644
> --- a/kernel/cgroup/freezer.c
> +++ b/kernel/cgroup/freezer.c

[ ... ]

> @@ -202,17 +239,19 @@ static void cgroup_do_freeze(struct cgroup *cgrp, b=
ool freeze, u64 ts_nsec)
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
Does holding css_set_lock across cgroup_freeze_task() introduce a lock
contention regression on populated cgroups?

cgroup_do_freeze() now re-acquires the global IRQ-disabled css_set_lock for
every non-kthread task right after css_task_iter_next() drops it.  Inside
cgroup_freeze_task(), lock_task_sighand() nests siglock under css_set_lock
and calls signal_wake_up() or wake_up_process(), taking pi_lock and rq->lock
and sending reschedule IPIs while css_set_lock stays held.

Each signalled or woken task then contends on css_set_lock in
cgroup_enter_frozen() or cgroup_leave_frozen(), forming a lock convoy that
stalls concurrent host-wide fork and exit paths in cgroup_post_fork() and
do_cgroup_task_dead().

Only reading task_dfl_cgroup(task) and updating JOBCTL_TRAP_FREEZE (plus
TIF_SIGPENDING under siglock on freeze) need css_set_lock; the scheduler
wakeup can run after releasing siglock and css_set_lock.

[ ... ]

> @@ -257,55 +303,102 @@ void cgroup_freezer_migrate_task(struct task_struc=
t *task,

[ ... ]

> +	spin_lock_irq(&css_set_lock);
> +	if (cgroup_is_dead(cgrp))
> +		ret =3D -ENODEV;
> +	if (ret || cgrp->freezer.freeze =3D=3D freeze) {
> +		spin_unlock_irq(&css_set_lock);
> +		goto out_unlock;
> +	}
> +	WRITE_ONCE(cgrp->freezer.freeze, freeze);
> +	applied =3D cgroup_apply_freeze(cgrp);
> +	spin_unlock_irq(&css_set_lock);

[ ... ]

> +		/* @cgrp changed above, in the section that tested it */
> +		spin_lock_irq(&css_set_lock);
> +		if (cgroup_is_dead(dsct))
> +			changed =3D false;
> +		else if (dsct =3D=3D cgrp)
> +			changed =3D applied;
> +		else
> +			changed =3D cgroup_apply_freeze(dsct);
> +		spin_unlock_irq(&css_set_lock);
> =20
>  		/*
>  		 * e_freeze is affected by parent's e_freeze and dst's freeze.
>  		 * If old e_freeze eq new e_freeze, no change, its children
>  		 * will not be affected. So do nothing and skip the subtree
>  		 */
> -		old_e =3D dsct->freezer.e_freeze;
> -		parent =3D cgroup_parent(dsct);
> -		dsct->freezer.e_freeze =3D (dsct->freezer.freeze ||
> -					  parent->freezer.e_freeze);
> -		if (dsct->freezer.e_freeze =3D=3D old_e) {
> +		if (!changed) {
>  			css =3D css_rightmost_descendant(css);
>  			continue;
>  		}

[Severity: Low]
Can cgroup_freeze() handle !applied before entering the descendant walk?

When an ancestor is already freezing, applied is already false after the
first css_set_lock section, yet the code still enters
css_for_each_descendant_pre(), re-acquires css_set_lock just to set
changed =3D applied, and calls css_rightmost_descendant(&cgrp->self) to scan
all immediate children and the rightmost spine purely to exit the loop.

Even when applied is true, the dsct =3D=3D cgrp iteration immediately
re-acquires css_set_lock right after releasing it.  Handling the !applied
notification and jumping to out_unlock right after the initial
spin_unlock_irq(&css_set_lock) avoids both the extra lock acquisition and
the css_rightmost_descendant() scan.

> -		/*
> -		 * Do change actual state: freeze or unfreeze.
> -		 */
> -		cgroup_do_freeze(dsct, freeze, ts_nsec);
> -		applied =3D true;
> +		/* do change actual state: freeze or unfreeze the tasks */
> +		if (!cgroup_is_populated(dsct) || !css_tryget_online(css))
> +			continue;
> +		rcu_read_unlock();
> +
> +		cgroup_do_freeze(dsct);

[Severity: Medium]
Should this check cgroup_has_tasks(dsct) instead of
cgroup_is_populated(dsct)?

cgroup_is_populated() is true whenever nr_populated_children is non-zero, so
every empty internal cgroup above a populated leaf still pins the css, drops
RCU, calls cgroup_do_freeze() (acquiring css_set_lock twice in
css_task_iter_start() and css_task_iter_next() only to find no tasks), and
calls cond_resched().

Since cgroup_do_freeze() only walks dsct's own tasks and the loop descends
into children regardless, cgroup_has_tasks(dsct) skips empty internal
cgroups as intended.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209165525.3433=
580-1-shakeel.butt@linux.dev?part=3D7

