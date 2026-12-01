Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 687B3606A329
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 17:36:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QIe4SC9d
Received: by kanga.kvack.org (Postfix)
	id A75446B0649; Tue,  1 Dec 2026 12:36:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A3E126B064E; Tue,  1 Dec 2026 12:36:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8EE306B0663; Tue,  1 Dec 2026 12:36:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 483686B0649
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 12:36:15 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 8AA73A8DEE
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:36:14 +0000 (UTC)
X-FDA: 85496117868.05.1DFE33B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id EE3871C000F
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 17:36:12 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QIe4SC9d;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796146573;
	b=BWjYqUbjixjs48ZYR8eYLl8/otc/+nxodKYxN5BHxQwIDD4l2cuDKR09WUizUWnthmZglf
	uAApztrzWd4Lb8BHGAK1BgicpbW/8svjbuJSvCF8SdZUNKtukt67CUTfzezHujT7c+LLK1
	q+EMEepJu+o92aJn+O181RNbDDQWarE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796146573;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wyCQzKpY5EXgllWmnl6XL8Z0b24QWWdTbSLYSmSvER4=;
	b=Gt88Uui/S0O0DEXa8PaFn/Qvur3rDiXMfHhQSJRFAhpD+qzVLcoR4lG3LUQRaT71e7iOpD
	pOfYcUq0ox7pVsyumkHpr+1ztA4pnc65VvfsAx9GtyKJI3jEmdAbQ6z115H1ZXVKWLyMod
	W8k+iTY+9X5aRGmnF2ilXY/ozDVFchk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=QIe4SC9d;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 735766229B;
	Tue,  1 Dec 2026 17:36:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD3121F008A0;
	Tue,  1 Dec 2026 17:36:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796146572;
	bh=wyCQzKpY5EXgllWmnl6XL8Z0b24QWWdTbSLYSmSvER4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QIe4SC9dfp5AyLnhBFJyM1QcREXgOZnfQQrwnQC7lEKp6PzDNv3ZT3ZFCaFUXXEwg
	 KBqO5MlWpcjLCA+l0raG94HfEKktWxdQyV7Omrj5XNUfY5i6P0yyAorPJCf6makyvZ
	 lxnW8fCbSj1ko5pnBavSDurX5lITfQ5tm+jxJYBGQNIyNhADwhRKEGcEKbCj0UMtym
	 Q81VwSHfseE5qbiH52KDx89o21OECi1uIY5Tp8jOHO3TfIiLyn4CF6VP2aoQAIwEap
	 Fumf4Gki1yVijy313jmHEj4z6IT1rj/7EHVfWTwSFLxdA/P6hC4qHsz3nKqxhawJxM
	 5Lo/coKxrGfLw==
Message-ID: <sashiko-outbox-243868@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 11/11] cgroup/freezer: don't hold cgroup_mutex for
 cgroup.freeze
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shakeel Butt" <shakeel.butt@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Koutny" <mkoutny@suse.com>, "Michal Hocko" <mhocko@kernel.org>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Christian Brauner" <brauner@kernel.org>, "Oleg
 Nesterov" <oleg@redhat.com>, "Sebastian Andrzej Siewior" <bigeasy@linutronix.de>, "Suren
 Baghdasaryan" <surenb@google.com>, "T . J . Mercier" <tjmercier@google.com>, "Usama
 Arif" <usama.arif@linux.dev>, "Meta kernel team" <kernel-team@meta.com>, linux-mm@kvack.org
In-Reply-To: <20261130173425.4117363-12-shakeel.butt@linux.dev>
References: <20261130173425.4117363-1-shakeel.butt@linux.dev>
 <20261130173425.4117363-12-shakeel.butt@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Tue, 01 Dec 2026 17:36:11 +0000
X-Rspamd-Queue-Id: EE3871C000F
X-Stat-Signature: ie51tto9zk85exph9byy81w6ncoxhdy9
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam04
X-HE-Tag: 1796146572-128623
X-HE-Meta: U2FsdGVkX1/wTI6XPLBxBBu1mwFQNdMdLF3pC9eK3vAseNmctIC5X2RVtZYU7egACFhaRzNy7vQMP5ksumVDQ+5HMGGyhsCLxkk6WIP7NHNCHhajzzjFgu1DS0pGZVGOeXy08ZvrMafhOHb4WUW5q01/CHbi9olpaNF9te69OFjf3NU0mL6/0GVaZv6wmmUIO2FyPm5+BtR4QWEjgMcE1oODbHsZYA4lQnYxVaYWsxF942Yk3VP+8hpQcelrWTpfKhCjW2n0j/iKXnX88kzE1qD5u2THzah7I9yZ96Oj5GUI8BtUuGmTAosV+j14VtLySfRUtmywlwx9pn6yLx4MqerCz0vgIO8rNoD8rKo7Ofr3HjB7DIoDcNKK7tp0XaOgeEjDBOTu6Wm0yl57+L5G5MNzow5X3HiLmfWInkpH5yVbNJZeFr/NpxT5u9fBRcbaofIn+PretjFCJkOHymP3RpGATya3ZhbAqKpNWfIN6ee/OEULU9SEFg8aKluWhv8E5IS5TIhCPeGh0xG1iUljc6StWFBerm8Y0c9QjUkwtsJ0f+ewf3M3fLUiRYy4fDoNaMowT7j/pOgfAtNNiFYF/xiNQpcCFLP76sbRjy307FXP7WDPk6qVzlbjiEdcNQY2sq8hbtXaPKw5l/4pkGlRSsga64cem4IxSD9QJ4kC0mCqGmqB9m8pjd8lEQxBgV5RZhoGF2hfIC2af1+Vh2rakXd6kZHQY3bT7G5RvBYWb7DPmLhziGei3vc2RENSoV/CpFVuqAzgCQzWHQFg1bIDsNOUzW1KEAkmIxxMPuffVsubpZivw8nbmwCmAVHKQNtxEWgtmk8c9RyqtWl6zRBpGKKddImDb1AgHI5xBFUCKULdNEL1egCbPH8q/8YPUxyQN+uQlTK8LeIa5bIDqeRv6wj1I+5tWfD6k7nsbvMR0lFV/+QAX5uEcJenxg6fiqlnElf3/X3mkUdeD/8SuT+
 O0/VCfF+
 7g5iYOj2Ho4SNce4bEBByqAz0ornvPvJY5kDeqy+ZdhnwN/Tg1XKgDPFpqLFuK7mm4nCAp57FJ5Tq2uOb2xqXOlroI9KiPjC0LymzgN+Zsz5uca03KJ1iiP/X47EBu2i8o35KbBUhVqDtakV+S9ZTNPFJ+SoTJvNyrlbe782TlIZj6Saz7ATbGtRnUa4G50ZQ7L/NPMwdhm2b71gMHKai14nSOgFQNTetQXTU+7fbtMj6HgnjDmeEFQU6rhowbJ57S8HGeYuYLXSsPO7v8KJZqAAZLYtbucJFFFxntGFkS0E+8OZzgoBGu5jfuaoJwjXLc4EmV6pbj6sgubaYOG7UBn4xmKdY2XOuNDbfK7AZ+yDZ0OWDGFQ77WuONBvbTl8tiGARhLPG1FiG1jEMwTc7C6ex2zhf0NAFWLemIDNEqzO06WJFCttXoIYyG5hXyfTAQhIxhQf6AJ03sPxjQs4EGyIawQJSHPJ1iyNJvKsqnMooR72CQEmHzYJ0jYQCyZBm0xQgmRSyIh4CVxo3UJybU66avVipJCU8WoOa+ngNOR8DG69Ooh/CYvSfrwB2+BkTdGBkR8NAMMS3aEYk9CofQ0vseW/G2bWuw1yQRySCy1Ee9lOaP1zgxvZ6KPVLAmXDsseO2j4RLlUzLdDqbiYkNlmH3aWMIj/JdXYu61HGJvtunkcRmUnTlUsTZBskm1HJvgA5ZYgcSWzGJ+44Ir7srjyre9QMV+lozmC8jA4dUXPgxBePTrtatqSlIhsFrbYUOWQAjRq9poegJnc0KnqGdJVR1ubhAYVvE1NOSXPCwTQCZziZQHDrZdR/q0mdZo+Y/8nyb5wStaybfqI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] cgroup/freezer: css_rightmost_descendant() skip race in
  cgroup_freeze()
--

commit 48267b7abae601cb0b19d3c5740a69c447f762a6
Author: Shakeel Butt <shakeel.butt@linux.dev>

cgroup/freezer: don't hold cgroup_mutex for cgroup.freeze

This commit replaces cgroup_mutex in the cgroup.freeze write path with a
dedicated cgroup_freeze_mutex, css_set_lock protection for freeze state
transitions, and a two-pass RCU walk over the cgroup subtree and its tasks.

> diff --git a/kernel/cgroup/freezer.c b/kernel/cgroup/freezer.c
> index b905df5e416bf..41c8e22668cdd 100644
> --- a/kernel/cgroup/freezer.c
> +++ b/kernel/cgroup/freezer.c

[ ... ]

> @@ -319,5 +366,34 @@ void cgroup_freeze(struct cgroup *cgrp, bool freeze)
>  		TRACE_CGROUP_PATH(notify_frozen, cgrp,
>  				  test_bit(CGRP_FROZEN, &cgrp->flags));
>  		cgroup_file_notify(&cgrp->events_file);
> +		goto out_unlock;
> +	}
> +
> +	/*
> +	 * Do change actual state: freeze or unfreeze the tasks of the cgroups
> +	 * changed above.  A descendant with its own freeze set kept its state,
> +	 * and so did its subtree.  Only writers, which hold
> +	 * cgroup_freeze_mutex, change freeze.
> +	 */
> +	rcu_read_lock();
> +	css_for_each_descendant_pre(css, &cgrp->self) {
> +		if (css !=3D &cgrp->self && css->cgroup->freezer.freeze) {
> +			css =3D css_rightmost_descendant(css);
> +			continue;
> +		}
> +		if (!css_tryget_online(css))
> +			continue;
> +		rcu_read_unlock();
> +
> +		cgroup_do_freeze(css->cgroup, freeze);
> +		cond_resched();
> +
> +		rcu_read_lock();
> +		css_put(css);
>  	}
> +	rcu_read_unlock();

[Severity: Medium]
Can the second pass step into a newly created cgroup inside a skipped
subtree and run cgroup_do_freeze() on it?

Without cgroup_mutex, cgroup_create() can append a child to a descendant D
(where D->freezer.freeze is true) after css_rightmost_descendant() has
scanned that level:

CPU0                                  CPU1
cgroup_freeze(cgrp, false)
  // 2nd pass reaches D (D->freezer.freeze =3D=3D true)
  css =3D css_rightmost_descendant(&D->self)
    // returns R (rightmost under D)
                                      cgroup_create(R, ...)
                                        spin_lock_irq(&css_set_lock)
                                        E->freezer.e_freeze =3D true
                                        set_bit(CGRP_FREEZE, &E->flags)
                                        set_bit(CGRP_FROZEN, &E->flags)
                                        list_add_tail_rcu(&E->self.sibling,
                                                          &R->self.children)
                                        spin_unlock_irq(&css_set_lock)
  // loop step:
  css =3D css_next_descendant_pre(R, &cgrp->self)
    // sees E via css_next_child(NULL, R)
    // returns &E->self
  if (E->freezer.freeze) // false
  cgroup_do_freeze(E, false)  <-- runs on still-frozen child E

Unlike the first pass, which checks the inherited e_freeze state on every
visited cgroup, the second pass only checks css->cgroup->freezer.freeze.
Because E->freezer.freeze is false on the new child, the walk does not skip=
 E
and calls cgroup_do_freeze(E, freeze) with the outer walk's freeze argument.

Although cgroup_do_freeze() sets each task according to its own cgroup's
CGRP_FREEZE bit, it still emits a false cgroup_unfreeze (or duplicate
cgroup_freeze) trace event for E and calls cgroup_update_frozen(E), which c=
an
prematurely clear CGRP_FROZEN and fire a cgroup.events notification if a ta=
sk
moved or forked into E has not yet entered the freezer trap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130173425.4117=
363-1-shakeel.butt@linux.dev?part=3D11

