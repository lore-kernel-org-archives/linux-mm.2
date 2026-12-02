Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B48EF606A337
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:36:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AmukV805
Received: by kanga.kvack.org (Postfix)
	id 709D36B0645; Wed,  2 Dec 2026 09:36:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BAD16B0647; Wed,  2 Dec 2026 09:36:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5F5186B0645; Wed,  2 Dec 2026 09:36:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 2870B6B0645
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:36:45 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 051FAA0356
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:36:43 +0000 (UTC)
X-FDA: 85499294328.10.CC4FBF4
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 666A916000D
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:36:42 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AmukV805;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796222202;
	b=WoeTgoVsp04CYAvvegOdXhPdaMhwfiLGr8jSfsY+uoWyMSow+zCYBUoguO/t941N3R90Ht
	yUdPPFxOaCKvLVDvEzSFSxoMxMomwbHeyGLTvymGgwC7KYEP6VRBLOPvYCeb4JRz7KoFHc
	NnDUcYuOu+GjGnLM9ZB4PpMDztAxNQM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796222202;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KE/lRe594pdORYZtzjhUwpbXT9aC3MZ0fmxToKgwrDs=;
	b=f2CB7mbapy+xgUYvzipMeh7SM6Woek1O+k84teiwBnbnk/Ezo9vOS6minlaQQ76IlAuejh
	QcX88nidp1lbJW0LfNBkWlKq9jwIJcnShawp3Dq4tAlfHKRoeMD2XkGZbhTAxh613msmKm
	N3RkZuxo9G2mv5BOtiN637w32FY7V7A=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AmukV805;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E9FDC628A7;
	Wed,  2 Dec 2026 14:36:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72CE11F000C1;
	Wed,  2 Dec 2026 14:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796222201;
	bh=KE/lRe594pdORYZtzjhUwpbXT9aC3MZ0fmxToKgwrDs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AmukV8050mmSXuR09GJxmM742sTWrKwfdPXvYzURwudMygd1Tn1ej4GafP1xD3XTp
	 zT29fVzA/8m2w0gzVUm2mKFep4uenSl6QjaPYx7C6wLYFt/YS7j+LX1NkQ188Sp0wO
	 KfMz9163QrfAPIDCucVJCLTw2GoYdk4nElDzvNH+hTngDpcH1TtA/yxTwdoW9/SCuB
	 wceEmh7mWB1QlwfOaxqXUQNyf2Q49pR9x8lh5jwStOT0qVTRVcHORy/7PvGVHr4dhS
	 PI9cQKQC/OVh5ohHJAprMggrxP68b8obk+njbmO/t1MdLFnYawBCS9FNvZe6d9wO8Z
	 8WLylpVA4mFnQ==
Message-ID: <sashiko-outbox-245973@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 7/8] fs: Add throttling to deferred inode reclaim
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jan Kara" <jack@suse.cz>, "Christian Brauner" <brauner@kernel.org>
Cc: "Christoph Hellwig" <hch@infradead.org>, linux-mm@kvack.org, "Mikhail
 Rudenko" <xyzzy@yandex-team.ru>, "Andreas Gruenbacher" <agruenba@redhat.com>
In-Reply-To: <20261201143522.483168-15-jack@suse.cz>
References: <20261201105733.18997-1-jack@suse.cz>
 <20261201143522.483168-15-jack@suse.cz>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 14:36:41 +0000
X-Stat-Signature: i9qodfduyopy8bp79gnehc755jhy8yg6
X-Rspam-User:
X-Rspamd-Queue-Id: 666A916000D
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796222202-570671
X-HE-Meta: U2FsdGVkX181YjyGBs0F8ILnVoc0Y13rPkzQI+KWvZjvfYNZ40zeluu3cB+jykGbE1tUrvJMu2haTjZSrwxbPx6OFjicdtZN0v65gCaSEYH5S5DKiQX9ciBlR5sybzhBYuo/XN9omp9SkHpdHBNL80IHuUU+42RSwLg6TIccpYJ3wG7xjqH/bM7vkgIbjiolDiN9bJSKrm5aPXxQmay5ub1w03F0O1wKqFqlEQXB42DkyIRAhA94BtkDIw85rsERDmFWZ4gkqEDwuvIprzvuzoS9a72DhEFbYtpXUsxra8E+YVrYvkJDh1mrw8xCLT65rTkjVdmK28mLrDeIIHJcwL5hQwmGn/4Q+LvOPEnUJKfWfg/qeq+kVkavIVnjhaAnFrJHcYd+L8oeRnXWPEclRLuJOBhY8/lh6NmN8kgYxI8v5P+sa5SXty4GvGu+CeFLrnWtGfo3eCU21avpn/21X80AEqotU477ccFNiGZMCZxiK5eOa8ScudEUbIq/5mob3mF695fTR+ksX5YS+djl6OxgD7yzY3VgUGWGfPRm6AKWgGyCRhbZVPI9YKf3Rug739907zgl+vqQ4pBQYN0Dim4WUtribxf4cMRlYfLCVB5OvjUx62FykwOW7LH5RoC8/T5xLyBQvUkdWWABfsJBYQ7vuL4PYZrwjJOZKlC0wH54SrAn6Qgy9iOPT/mgsoMvP4wAR+lmqUX29J6B6V51kE8vU7E6GuG1XEPixJTqNmQIiMfNaqjfcouRJN2nO8hIEKBx5r9/+qM+MycToPiAeC5DmJFuOao0i0gbhwUbM+L2iLQns70toFfK1Le9JX4Nv1xgHA3hMdRsATmIdh3wXP4l/VQFN9oHNTvLw2XzCROitr6gzzeXgsWm/sb8pwn9DVdSy9DdPn9//2xrronEjCjwD9L4uIGF1j3qAUrHV5zbM25bB5B7guPWPa/bFOvoT4/c8zKFOffsR84ZoE1
 D+/fdsdL
 gVwfxOU+xTX+tb7Npz2SHwMBZ7sh0Ih93VwsV+blDj0IWOmVY61MUkx0mcaZbla3c+qWETKk9XBTZMvp520mabagbKEznwwuJkX3LO+vaFbGcOR3OTIlBoZL9G4QpDVUil01lcdHLiKmoHVgZtvgCHDPvV9qSUa9vVAtXT2joLTGXCfS947Mo+ppc3TM7tRsN3AJF8S5yT6O3IbdhIZaiZafhO+OZPsp+PYtfu0vd0i/sXx/C8hqdzl7kHrvHRwCkk3pMtrIj8zlyb7v+3dhp/qFMefgawTAYB+L/xpkvD2dmFlHUnw/mzbCCRpR/xmI8yxcXu9sOuST2jy7sHZQ82RCRpD0oJHVR+oh32EjpGlPPH4xr3FeoqNe/2M5Jm9z57uA12p7I69Hr6YqTz2Esr/rukUt8sQxDV3kWBAn9gxbGlrhmxpEc+YyuBCngadBd07WHzxa8RZoYzwkQCa/wDxDzrDatTzfjHRvzLRacco6pidXhFN6myD2dUrvNcjXWR4E3c54Kgbflm0YZDMjZX5hN33TG9OKvAgr8lOAY8JCXc22tTv50G4sL32SQ5H5yu7s+SkeV5JIa57m9uTJJ6OlE0R6dvYFE7EDPVefybX+ale4ydPbxCpyF1gw3oZGoQFrpzd6Wl2zuUigt4cYqHZJmf1DA3+aPtU+La0PS1Qqv/5/elLavfbyjbHYldsPKsx/QXUExHS/wx3U7cT5KZEMaVMGt4hI7bIfPSXIyONDFGlkpZ9CTVV4b8D7VPp/Q4Xf+i6HRZEfF7r820CTEq9/mbCuA7iv4Nx+S
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] fs: sub-jiffy delay truncates to 0 in deferred_delay_work()
- [Medium] fs: missing PF_EXITING checks in deferred inode reclaim
  throttling
- [Low] fs: missing __GFP_NOWARN in throttle_inode_deferred_reclaim()
  allocation
--

commit 9f0a0ebfbed99db0ac1abb610f2f8e9a97ee5e15
Author: Jan Kara <jack@suse.cz>

fs: Add throttling to deferred inode reclaim

This commit tracks the average per-inode deferred reclaim duration per
superblock and throttles tasks calling mark_inode_reclaim_deferred() via
TWA_RESUME task_work when the deferred reclaim queue exceeds a threshold.

> diff --git a/fs/inode.c b/fs/inode.c
> index 581d8b9888ac0..d2ae950bba6bd 100644
> --- a/fs/inode.c
> +++ b/fs/inode.c

[ ... ]

> @@ -1217,6 +1257,80 @@ static void __init deferred_reclaim_init(void)
>  	}
>  }
> =20
> +struct deferred_reclaim_delay {
> +	struct callback_head task_work;
> +	u64 delay;
> +};
> +
> +static void deferred_delay_work(struct callback_head *work)
> +{
> +	struct deferred_reclaim_delay *dd =3D
> +		container_of(work, struct deferred_reclaim_delay, task_work);
> +
> +	schedule_timeout_killable(nsecs_to_jiffies(dd->delay));
> +	kfree(dd);
> +}

[Severity: Medium]
Does passing nsecs_to_jiffies(dd->delay) to schedule_timeout_killable()
cause any sub-jiffy nanosecond delay to sleep for a full jiffy?

throttle_inode_deferred_reclaim() checks whether the scaled delay is
non-zero in nanoseconds, so any delay between 1 ns and TICK_NSEC - 1 ns
queues deferred_delay_work().  nsecs_to_jiffies() truncates sub-jiffy
values to 0, and schedule_timeout(0) does not return immediately:

kernel/time/sleep_timeout.c:schedule_timeout() {
    ...
	expire =3D timeout + jiffies;

	timer.task =3D current;
	timer_setup_on_stack(&timer.timer, process_timeout, 0);
	timer.timer.expires =3D expire;
	add_timer(&timer.timer);
	schedule();
    ...
}

As a result, any non-zero sub-jiffy delay sleeps until the next timer tick
instead of scaling proportionally with the queue length or respecting the
4x reclaim time cap.  Using schedule_hrtimeout() (similar to
blkcg_maybe_throttle_blkg()) or checking the converted jiffies value for
zero before queuing task_work would avoid this.

> +
> +/*
> + * Size of deferred reclaim list from which we start throttling tasks cr=
eating
> + * inodes marked for deferred reclaim.
> + */
> +#define INODE_DEFERRED_RECLAIM_LIMIT 8192
> +
> +static void throttle_inode_deferred_reclaim(struct inode *inode)
> +{
> +	struct super_block *sb =3D inode->i_sb;
> +	unsigned int len;
> +
> +	/*
> +	 * Don't throttle kthreads. They are doing work for somebody else
> +	 * anyway so throttling is counterproductive.
> +	 */
> +	if (current->flags & PF_KTHREAD)
> +		return;

[Severity: Medium]
Should throttle_inode_deferred_reclaim() and deferred_delay_work() also
bail out when current->flags & PF_EXITING is set?

If mark_inode_reclaim_deferred() is called right before a task enters
do_exit() without returning to userspace (for example during
vfs_coredump() in get_signal()) or during do_exit() before
exit_task_work() runs (such as acct_process()), deferred_delay_work() will
be executed from exit_task_work().  By that point exit_signals() has
already set PF_EXITING and flushed pending signals including SIGKILL, so
schedule_timeout_killable() sleeps uninterruptibly on a task that is
already exiting.

> +
> +	/*
> +	 * If inodes with deferred reclaim are accumulating too much, slow down
> +	 * tasks creating them. This doesn't provide any kind of guarantee on
> +	 * the length of the deferred list since lots of inodes with
> +	 * I_DEFER_RECLAIM can be already present in the inode cache and we
> +	 * have no control when they reach the deferred list. But if the
> +	 * pressure on the deferred list is sustained, the balance should
> +	 * eventually be established.
> +	 */
> +	len =3D atomic_read(&sb->s_deferred_reclaim_count);
> +	if (len > INODE_DEFERRED_RECLAIM_LIMIT) {
> +		u64 delay =3D READ_ONCE(sb->s_deferred_reclaim_delay);
> +		struct deferred_reclaim_delay *dd;
> +
> +		/*
> +		 * Scale the delay based on how much we exceed the limit. Wait
> +		 * at most 4x as long as estimated time to reclaim the inode.
> +		 */
> +		len =3D min(len, 5 * INODE_DEFERRED_RECLAIM_LIMIT);
> +		delay =3D div_u64(delay * (len - INODE_DEFERRED_RECLAIM_LIMIT),
> +				INODE_DEFERRED_RECLAIM_LIMIT);
> +		if (!delay)
> +			return;
> +
> +		dd =3D kmalloc_obj(*dd, GFP_NOFS | __GFP_NORETRY);

[Severity: Low]
Should this opportunistic allocation include __GFP_NOWARN?  Because
allocation failure is expected and ignored under memory pressure, omitting
__GFP_NOWARN allows the page and slab allocators to emit allocation
failure warnings and backtraces when __GFP_NORETRY gives up.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201105733.1899=
7-1-jack@suse.cz?part=3D7

