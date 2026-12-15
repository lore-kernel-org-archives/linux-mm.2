Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7C3B4606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 12:49:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fsvCdswR
Received: by kanga.kvack.org (Postfix)
	id 7A2EC6B05B7; Tue, 15 Dec 2026 07:49:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 77B4B6B05B8; Tue, 15 Dec 2026 07:49:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 669626B05B9; Tue, 15 Dec 2026 07:49:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 323BC6B05B7
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:49:30 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 21C204069E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:49:29 +0000 (UTC)
X-FDA: 85546198458.01.9BDA85B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 77BCC8000E
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:49:27 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fsvCdswR;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797338967;
	b=VGUZbQCmeSIgNvDSFulhqRkW7XJfv+KMQJGu0K955F2UA22nemPqyB6mz2GAUSFbyzSqsN
	XsImf0vNwAq59GCHhTPPva1SW359GLHykk7LQMJBQedkqOG4SWDiAsE676OBeiKq+Fc5RG
	X8s4B1ftuqu9JwShmHVOIRtk6B/zVIk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797338967;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uqejl9xJ7pt/SN7T/j0PohNnj2pavQn/+p5S6TtTZvk=;
	b=Bar+eSBTDHeBcips4i/KwTNLdAYqSdBX9qbeb+yJv6ZRwM+XxWkzYXC2fkid1qcPjMl2D7
	3B22NzcIbQuirP8MKkwb77pfa4AsYbR9J/CcpJBf0REuCHowmi6BmGRan9OsgGVXxQQZ7r
	nURCuDEgs2RpzAC2UC6b5h1GKG+l9YA=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fsvCdswR;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EF6C360A7C;
	Tue, 15 Dec 2026 12:49:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DB631F00936;
	Tue, 15 Dec 2026 12:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338966;
	bh=uqejl9xJ7pt/SN7T/j0PohNnj2pavQn/+p5S6TtTZvk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fsvCdswR8NZekmtL39WCTxQ/AXX1TfaGFhcLEnRNM56zL7P/JuqdgTJqhcf5bdcz8
	 roMXpB1rqxNiOT9SOV/g//vXDCHMOAmvJiMmzQwzbHdsnjEidd8klgnJHcIgxdm9Y1
	 O73K3XT1Wy9CqRBz9JgwoQL8khPE2KsxoloiUGaY24FmawZI6jOrTy0ZN/G+4Xhk03
	 RuhcjEBwRAua1nRJp8wkWHVGHks0nyKu2bP2Ww+qb/+Mku50YYPcmHzq9ngqJtnR0d
	 Hb9fCNX4FEMzdY6flWNizWd9uNFd8OSnwmwS23sE6E2lHuC3Fq3hrjmNV2+yasBnHK
	 i2IsTqfvbkBzA==
Message-ID: <sashiko-outbox-270612@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] writeback: yield wb_switch_rwsem in
 process_inode_switch_wbs()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jia Zhu" <zhujia.zj@bytedance.com>, "Christian Brauner" <brauner@kernel.org>, "Jan
 Kara" <jack@suse.cz>, "Tejun Heo" <tj@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: linux-mm@kvack.org, hannes@cmpxchg.org, mkoutny@suse.com
In-Reply-To: <20261214124906.60735-1-zhujia.zj@bytedance.com>
References: <20261214124906.60735-1-zhujia.zj@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 15 Dec 2026 12:49:25 +0000
X-Stat-Signature: u5jxgwrnsut13nrz67ab9qddujidgqza
X-Rspam-User:
X-Rspamd-Queue-Id: 77BCC8000E
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797338967-9498
X-HE-Meta: U2FsdGVkX18FkQ4AG8/MDzLd8RXbd9mTGV8rjlwYNgIi5Wu1qIliIQoerxoUguSQw/tvBmiEO9WoHcbcOwn25YN91NfkUHjLEWv2vSWvIzIe0nfXVOJE9mhOzVnGPTWJUCa3EXfgflvT2fuqVuFETeT2tsDXxNHHuH/AKzf1VWXlRc8eH+/R23p5jkq3gNbja+9HHrsFYJKlWMO5tw2dGE8spDvB9F7n5Ig4oN4CkA0WaGWKQWKt1T3AFcpHvdNpx7SBm1lNysaOXK+XYqhdmPsavkrYu21ReRU7B/pnb4R1gyP2V9FqfrOc8bmhUyE9I5VIR5aG/vt4+rBq422avyK2HuhUwf8ElFy7/a/sNm2jB+58WQU0e2V+EGKmPyER7JIAYY96bbz9PcoI9w44mQnOdfdw3fluma7dvD5o/Qk5qCJq0IqDBWe3pqRCigLyKMEi5Rg3cRCE5wzxHjwfnAACkqed9ydub/G5iZwwGv9WQs7k96ZCwXxY1d41QhoJAauAW2JXAWN+yLQvsyZYXt4u5QBCndgxa/t6QnxUGX2kbHUEry4mcUPvXSSAjFBZnt0qvTM11+2t86MTm/JodQRF5jJ3eluGcg2WWYHpCZZ+bbc2+mw3nnyQl38v9+1BYaBxMCftn4YqYv12xKBtPCXYr+mDlPvk+ZGaQQv7tswuuD+lGm/b8zA7+VtnrmrgSSGE1lNc3VEHmOHL6fCJ9KyQVoVHx9dE81t7GOq6zJZpfgpejwkDAx+nvx+08/ljop44Jc4FMK94SioiIAEpq29jawLqIk4nbQgEcdJSHjDf4S17ki3gjIeRX5byvLfR1mDdwksjhji4e/KzrzMH2XkWCB8z2yQOuRVsHZReLT1zHGV8vKZIhRZcXMj9cvRGJ9RBwZUW41V7ij5P1OBvG08dqhRl9HF4b6nX3TRja0VmpEaVQfPYJfh+nFrw33xzhczw9Jg8A4hm6Hndi31
 mym01v40
 XNRJ7OEfUclcTAkjyoVGB1OKMIxsLaWZsil83S6WMT0aJyJzKyIuPXCznF6NtKpvo2kkUaSwDC5CZcV3hpziXox9msHMp0tNxSEwI/c0IDL4rZAFWbCtzELuAanACsIhQprARhbSTTcb7Leh8DxCSDVihGszOCpSI2s2zI+BoIPeMqf5zNr7Y715YWr8kXf9w3fuVyt20XYQWD5L0RzpF2sBZLWgETBHKet26pIut9Ss9UH45E3BkrNuxpQxxn+Zu2/MxL5yhHNABLxoXmccQe8KCSufTd0w1JDn8Y2Tdf214f0/BJt/ap3ElxZPS2+1iIzFGDN6QY3j7mNp+bi/2HVgr4R/JZuA5kEnyivY8B6dQQ1mf7pG4s/ejOEejSrh67zU+jC+4Xo4bRh7nrrCGt9+pBM6/6UZwEGaqjZl5xu7rx1fbio98Xj6VhZmb7kYi9jsOnREwy46SKr4w+/ocWP5puOY9YJ34KHQQtUJ66GqnbNE3asBWyYGYeImLpazBPneg29VbFj7cUXBzJdCHIH8A2SpzGqgcmPuD3tcOKm+ji1gaY7MpinpCBK9IOt86cMzcMy9kYkicY6exIRhSS1520Xv33mzT41Lk/PvzN5FhPfdmMYDJSrLiackz42zFUdHEfswb0as3dtirgxipVqy63XRkQeyTjh/9s+9bqCWYJIpC124EQPRXpVvULl+rPYJdAEl7kfvyHc1DFg+DSmc85gLG6CTAeqgAnp4iGcqJ77azt3a9NbjJMwRxpc2IdtrBROwfpL7vOYkW1/6QDrK4OfFloM2vG4aFopSlIEw6BQBJ4RLqh2x/hqt5CLqz4spn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] writeback: per-chunk wb_wakeup() and wb_put_many()
  amplification
- [Medium] writeback: mid-batch iput() prolongs I_WB_SWITCH and delays
  reschedule
- [Low] writeback: missing Fixes trailer for commit 66c14dccd810
--

commit 90c4abd1a621cd70cb3d49a49a1d5cc808c085ba
Author: Jia Zhu <zhujia.zj@bytedance.com>

> writeback: yield wb_switch_rwsem in process_inode_switch_wbs()
>
> process_inode_switch_wbs() holds bdi->wb_switch_rwsem for read across an
> entire isw batch, keeping it held across mid-loop cond_resched() and any
> preemption between unlocking the wb list_locks and up_read().
>
> On busy storage/container colocation and short-lived container hosts, a
> batch of up to 126 inodes with many dirty folios can be rescheduled or
> preempted repeatedly while scanning i_pages. The accumulated runqueue
> delays keep wb_switch_rwsem held for seconds, or even trigger hung-task
> warnings under heavy CPU contention, stalling sync_inodes_sb() writers,
> subsequent switch workers, and cgroup_writeback_umount().
>
> When need_resched() is set with inodes remaining, break out of the loop,
> drop both list_locks and wb_switch_rwsem under preempt_disable(),
> finalize the processed chunk, and cond_resched() before resuming.
>
> 4-vCPU KVM (PREEMPT_LAZY, 8 ms dm-delay, 8 CPU hogs, 10 ms syncfs):
>
>                                         Before           After
>   sched_switch holding read lock            49               0
>   wb_switch_rwsem hold p99/max   5.9 / 12.8 ms    0.7 / 1.6 ms
>   sync_inodes_sb() wait p99/max  3.0 / 17.3 ms        3 / 3 us
>
> Signed-off-by: Jia Zhu <zhujia.zj@bytedance.com>

[Severity: Low]
Since this fixes holding wb_switch_rwsem across the mid-loop
cond_resched() added by commit 66c14dccd810, should it include:

  Fixes: 66c14dccd810 ("writeback: Avoid softlockup when switching many ino=
des")

> diff --git a/fs/fs-writeback.c b/fs/fs-writeback.c
> index 15260cf2a29b0..1f6da3b9eeaed 100644
> --- a/fs/fs-writeback.c
> +++ b/fs/fs-writeback.c

[ ... ]

> @@ -558,31 +558,39 @@ static void process_inode_switch_wbs(struct bdi_wri=
teback *new_wb,
>  		if (inode_do_switch_wbs(*inodep, old_wb, new_wb))
>  			nr_switched++;
>  		inodep++;
> -		if (*inodep && need_resched()) {
> -			spin_unlock(&new_wb->list_lock);
> -			spin_unlock(&old_wb->list_lock);
> -			cond_resched();
> -			goto relock;
> -		}
> +		if (*inodep && need_resched())
> +			break;
>  	}
> =20
>  	wb_io_lists_depopulated(old_wb);
> +	/*
> +	 * Release wb_switch_rwsem before enabling preemption so a pending
> +	 * reschedule on spin_unlock() does not preempt us with the read lock
> +	 * still held.
> +	 */
> +	preempt_disable();
>  	spin_unlock(&new_wb->list_lock);
>  	spin_unlock(&old_wb->list_lock);
> -
>  	up_read(&bdi->wb_switch_rwsem);
> +	preempt_enable();
> =20
>  	if (nr_switched) {
>  		wb_wakeup(new_wb);
>  		wb_put_many(old_wb, nr_switched);
>  	}

[Severity: Medium]
Can running wb_wakeup() and wb_put_many() inside the again loop cause
redundant flusher wakeups and lock contention under CPU contention?

Multi-inode batches come from cleanup_offline_cgwb() for non-dirty
offline cgwbs whose refcnt is already in atomic mode.  When
need_resched() breaks the loop repeatedly across a 126-inode batch,
each chunk re-runs both calls.

That acquires new_wb->work_lock and re-queues new_wb->dwork on bdi_wq,
driving redundant wb_workfn() runs that contend on new_wb->list_lock,
and turns one batched wb_put_many() into up to 126 atomic updates on
old_wb->refcnt.

Accumulating nr_switched across chunks and calling wb_wakeup() and
wb_put_many() once after the again loop would avoid this while still
yielding wb_switch_rwsem.

> -	for (inodep =3D isw->inodes; *inodep; inodep++) {
> -		struct super_block *sb =3D (*inodep)->i_sb;
> +	for (; donep < inodep; donep++) {
> +		struct super_block *sb =3D (*donep)->i_sb;
> =20
> -		iput(*inodep);
> +		iput(*donep);
>  		cgroup_writeback_unpin(sb);
>  	}
> +
> +	if (*inodep) {
> +		cond_resched();
> +		goto again;
> +	}

[Severity: Medium]
Can running iput() mid-batch prolong I_WB_SWITCH on the remaining
unswitched inodes and delay yielding?

If a completed inode drops its final reference, such as an unlinked file
or an inode on an unmounting superblock, iput_final() can block on
write_inode_now() and evict() I/O.  While it blocks, up to 125 remaining
inodes keep I_WB_SWITCH set.

Those unswitched inodes force concurrent pagecache accounting in
unlocked_inode_to_wb_begin() onto the IRQ-disabling xa_lock_irqsave()
slow path.

On CONFIG_PREEMPT_NONE kernels, neither preempt_enable() nor
might_sleep() inside iput() yields, so the chunk cleanup loop also
delays cond_resched().

Deferring the iput() and cgroup_writeback_unpin() loop until after the
again loop finishes avoids both regressions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214124906.6073=
5-1-zhujia.zj@bytedance.com?part=3D1

