Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BFB3E606A31A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 02:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dPYh+8Ax
Received: by kanga.kvack.org (Postfix)
	id 2BAF96B05B2; Sun, 20 Dec 2026 21:04:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 292506B05B3; Sun, 20 Dec 2026 21:04:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1A82F6B05B4; Sun, 20 Dec 2026 21:04:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 8B5736B05B2
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 21:04:02 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 653941A12B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:04:00 +0000 (UTC)
X-FDA: 85566344640.07.C0B6C22
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id A3D98A0003
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 02:03:58 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dPYh+8Ax;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797818638;
	b=NCfAAyGeEKljX7WSSbvOUm9z68Iab0JRz2/11VOgI+LM2IJBdqNhVM/abpnF6K0AiNbVxP
	Qp4QKOZS03XvYI6VyrcKl/qDv/o7QnkWqzn03tOv5aAyhnF1N61CFsfh/AkKjT+1p0P5pD
	I4DSC91mq1lmkOFy3pi9Z+CF+FbNCqw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797818638;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=6C65ylVX5moZLF3IE3/ls1FudESb1AyJfiMPp6oBpYs=;
	b=YGtdc1eK7E2nD2zdI3TfRsLFpObMi3gsDZ8oYYGoDrJ7W0XbU31jmYcgw+bBXB/D8zqUWH
	bE39qsDivVSpDHRtqTSpC9f4dFecWBDpRx8WSFSsqwJjj+qd3KOKG2MjAg7yQgNCL/X6e4
	GO5VGZbDB+eEiZ+Js79e6gKfUx4yUx8=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=dPYh+8Ax;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id EB8C340363;
	Mon, 21 Dec 2026 02:03:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ADCE1F000D9;
	Mon, 21 Dec 2026 02:03:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797818637;
	bh=6C65ylVX5moZLF3IE3/ls1FudESb1AyJfiMPp6oBpYs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dPYh+8AxzDJmKSh3aNPdVJdx41hlT9mvgwRfvOxxM8r5W9yBTUthxk8jfZq/zfSQc
	 a6Jnu/TwI5hOhlajlbIHfqvjK9aW6pGl6+Obt27ar3zvm2v7Xuityk8DzUyEsVGU58
	 AoDbRgg3stjFDxAQIht/aRvb2EQmr3Oj26mZm4NVIFV2I3x91b+mqn1sO8pyBPPkDW
	 nIFbtiGXPE7ObWtyb46+dxmsu027YWWLwbawuffx7zIO26J85Pf7LUGRbssCtPjjuz
	 YaV9YSNCpqXG3sx5jdNHDL1EsWiN892qaBBs0rWazOugso2Vx6JMcjlZ9SH3TSYwsj
	 PaSZL+kWaVXwg==
Message-ID: <sashiko-outbox-280851@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/8] cgroup/freezer: don't hold cgroup_mutex for
 cgroup.freeze
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org, "Espen
 Tveit" <espen.tveit@outlook.com>, "Chris Down" <chris@chrisdown.name>
In-Reply-To: <20261220020240.1706607-8-shakeel.butt@linux.dev>
References: <20261220020240.1706607-1-shakeel.butt@linux.dev>
 <20261220020240.1706607-8-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 02:03:56 +0000
X-Rspamd-Queue-Id: A3D98A0003
X-Stat-Signature: 6em6ucj68961ybdmxyzwd1omqapgowhs
X-Rspam-User:
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797818638-819354
X-HE-Meta: U2FsdGVkX18MOq38eOZrAiA7ferWgS+nRib4TWRrFE1yfY9yjEwT1CpITghxPLEvzGdbIZOHbxkvLkGe8IuHTKB7taG3+pbOWNEueTHXRHj2KYqTwyYQXVWNfse6Keov8tDrczS5B2X4T4ZzqKuG7g7Uu1vAuBLE10TcY2y+04fuRYDQUqaGk7lVkdHhRbLZ2R4wMPI+Thwy3+0EsfT1Q79nymWXtUUq3L/W9aiZfxOKR4UvHVB2NAQbQNOM4ui1j2yX8p5Tvz3ekaE7eg27nfny2HWczzFINzaCrhfduEJxUjf5yQV4AaDfxEYd9377VxDseg1zEJIAbv4XvIenXSnuTCddR10wPwfLwvyBNXp5wGeGd4e/Vzy005r3JYZixZh83S1SbvT/aTSjgXGKNYLQmd/zIjgVTFIKoXwHMn/N2CgQBgL2lh8/Csauo+VLquAN1R3tjrv2C2Akzp7fQV91hbSy87rIEY+bsIyjSXxbpTAV4m+Pzo5DitPdvNy1kbaEUxpuCxuv5DxGJFx9b3CoA7dUFF4GQ2QDGT/rKO+RhMariEA2MmsFAmny6NjVsz5mhh5nU9pgmcR3O525koGmTLmydvkT9MNLIhLq011QU01RtajTP4OV3W/HY/hU9UfYOz5AijZ/oi30IXsW5fkqTHcz5sGj9KtGzIqVi43l0bPLgYFzRsyQ4WZ5bbWZdgX4ABUl+dWN4PU/keMaapSDSp+GIC2B1O6RDnJRyYMJ0dQDcplxedO6e6V72iH1zh2J60YUOvWQxNhoCmximx2sAwg2zbRNXFXsJYco6Ssj9a9wcIluiqtAyEe35f8eKjviUyE7q6krO5RFBT86N/a8rmZuMXrKvmJysOfSYD+GcK8bsvhjWMZ19VIek6CgWWivdFF0t/PeYxUSWih0iuYzBmVPxZ6FbVSIZ5IANaeLjZ0+7qYbVyAcCIHomVtL2wWA4MH0947ekAnUFE4
 l3/leBiX
 SOpWmYiOe+kJkaAmyLX44ZicjsvZ7ASU8qQiEetPz4paqvXgfrB2aPnLbpjV7MmMj7nqjKI88CvmQYZrOqRoRgcrgZy/Zmp++f0GhGr6zcExU8GYl4JSRsDhVXzNhteiDa4c2q0Du0blPaC9/i78UHDxPDQbIf/DFAwoHO/yaU9R0gtEclf7G8ZH5s8oRpfDcyJWMfVA1O+zqLBD+DuieZ9WnSmHu6l9ZdK6EAIN9MWYBDtbmkB53qMNQt/Pf5uys/nehL3pMXv2gUDiV4n7tdNTzBx/jLoY/Vgtp5acQywV2vW/6jhRlvAJe9tD2KbZArRtYsNmVx5YO/fbok3jXMTQlH+vJJCQ8L9RcaLNg06hf7+OIcEKybRGkXHr1mRxtAydmB+su+qjvTT1TUfHHkBvtND7lian+cZ5gvbwy7jDiadZcfnjVYBeWoGyJSXRiCqhB2XU/5JPjkB387MVY4pUE3OFv8Gea5vH7FVeCSZ+cYeqn5pMYqhUpZKh/WZ9ZZXLf0j/UWTdIzHmUuKBbZOT23JrMgSZrovQd1zr71Hi/E+sCxTR893H61ikxSnfPuFAJkd5r/3F2IT7fhjicIZ+C5cuYyI3vQzKqjawqXIMeofn46+5Mbv7S1fAXvF2bIKeAejYYCZk85wUogeHGjIkRUpOncAV6rm2/J8//pviMIHHRX4vF1DbBftnv9Z5M3FWMHueDmww9VigT+bNJFRpl7p/XOzQFEkIwtspMJKyDpqzfP6i+ic08n1uj5eKAg/jLzyJ5vEivUaJDyuuLfkmk8kNZXRm9h8QufVW9W9AgSAY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] cgroup/freezer: css_set_lock and siglock convoy in
  cgroup_do_freeze()
- [Low] cgroup/freezer: redundant css_set_lock and subtree walk when
  !applied
--

commit 5bd7021924b4de544f2c9573194b332b4da375f2
Author: Shakeel Butt <shakeel.butt@linux.dev>

cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze

This commit removes cgroup_mutex from cgroup.freeze writes, protecting
freezer state transitions with css_set_lock and walking the cgroup
subtree under RCU instead.

> diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
> index 47eda6c7f4f55..18d16aa496aaa 100644
> --- a/kernel/cgroup/freezer.c
> +++ b/kernel/cgroup/freezer.c

[ ... ]

> +static void cgroup_do_freeze(struct cgroup *cgrp)
> +{
> +	struct css_task_iter it;
> +	struct task_struct *task;
> +
>  	css_task_iter_start(&cgrp->self, 0, &it);
>  	while ((task =3D css_task_iter_next(&it))) {
> +		unsigned long flags;
> +		bool freeze;
> +
>  		/*
>  		 * Ignore kernel threads here. Freezing cgroups containing
>  		 * kthreads isn't supported.
>  		 */
>  		if (task->flags & PF_KTHREAD)
>  			continue;
> -		cgroup_freeze_task(task, freeze);
> +
> +		/*
> +		 * Without cgroup_mutex, @task can have migrated since the
> +		 * iterator returned it, and cgroup_freezer_migrate_task() has
> +		 * already set it to its new cgroup's state. Set its trap for the
> +		 * state of the cgroup it is in now, under css_set_lock. Wake it
> +		 * up after dropping css_set_lock, still under siglock, so that
> +		 * the wakeups of a big cgroup don't hold up forks, exits and
> +		 * migrations elsewhere.
> +		 */
> +		spin_lock_irq(&css_set_lock);
> +		if (!lock_task_sighand(task, &flags)) {
> +			spin_unlock_irq(&css_set_lock);
> +			continue;
> +		}
> +		freeze =3D test_bit(CGRP_FREEZE, &task_dfl_cgroup(task)->flags);
> +		cgroup_set_freeze_trap(task, freeze);
> +		spin_unlock(&css_set_lock);
> +
> +		cgroup_wake_freeze_trap(task, freeze);
> +		unlock_task_sighand(task, &flags);
> +		local_irq_enable();
>  	}
>  	css_task_iter_end(&it);

[Severity: Medium]
Can nesting lock_task_sighand() inside css_set_lock create a lock convoy
that stalls unrelated forks and exits?

Because cgroup_freeze() does not serialize concurrent writers on the same
cgroup (unlike __cgroup_kill() with kill_mutex), two writers walking the
same cgroup can collide on task->sighand->siglock:

CPU0                              CPU1
cgroup_do_freeze()                cgroup_do_freeze()
  spin_lock_irq(&css_set_lock)
  lock_task_sighand(task)
  spin_unlock(&css_set_lock)
  cgroup_wake_freeze_trap(task)     spin_lock_irq(&css_set_lock)
    signal_wake_up(task)            lock_task_sighand(task)
                                      <-- spins holding css_set_lock

The same contention happens when woken threads of a multi-threaded process
take their shared siglock in get_signal().  Waiting on siglock while
holding the global IRQ-disabled css_set_lock exposes css_set_lock to wakeup
latency, stalling unrelated cgroup_post_fork() and cgroup_exit() calls
host-wide.

In addition, css_task_iter_next() already acquires and releases
css_set_lock once per task, so this extra lock cycle doubles global
css_set_lock acquisitions to 2N for an N-task cgroup.

[ ... ]

> +	spin_lock_irq(&css_set_lock);
> +	if (cgroup_is_dead(cgrp))
> +		ret =3D -ENODEV;
> +	if (ret || cgrp->freezer.freeze =3D=3D freeze) {
> +		spin_unlock_irq(&css_set_lock);
> +		return ret;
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
When applied is false, why does cgroup_freeze() still enter the RCU subtree
walk?

On the first iteration (dsct =3D=3D cgrp), it re-acquires the global
css_set_lock just to assign changed =3D applied, then calls
css_rightmost_descendant() to exit the loop.  Because ->prev is not
RCU-safe, css_rightmost_descendant() linearly walks all immediate children
(including dying ones) and descends the rightmost spine purely to reach
the notification path.

Even when applied is true, the dsct =3D=3D cgrp iteration re-acquires
css_set_lock immediately after releasing it.  Skipping the RCU loop
altogether when !applied and avoiding the lock re-acquisition for
dsct =3D=3D cgrp would eliminate both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220020240.1706=
607-1-shakeel.butt@linux.dev?part=3D7

