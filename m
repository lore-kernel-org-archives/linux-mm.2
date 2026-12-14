Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AACE3606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 18:58:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ThtUyk6P
Received: by kanga.kvack.org (Postfix)
	id 742C56B05B3; Mon, 14 Dec 2026 13:58:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7196B6B05BF; Mon, 14 Dec 2026 13:58:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 647F46B05C0; Mon, 14 Dec 2026 13:58:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 3FAE86B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 13:58:08 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 9AA2CA04B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:58:07 +0000 (UTC)
X-FDA: 85543498614.23.2DE4732
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id D5FCF100008
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:58:05 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ThtUyk6P;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797274686;
	b=s32AGD8w+N4Fl7YwbRbJHwXSfPDnp8thMafcYPrCQv2P+QYhhJEXEZpwST9jOzmf9WvXNL
	DSCbrqA3i3rVuDCzJ/4unnzTxF0Q7wmeSFSrR3oE8Lw85gpga2dDtgYPYbNg/FEOC6YLXZ
	0WVVLbuKrEEyjLGPceeTpcj57VCSocI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797274686;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YFY0cpXqgOwztD+QbFUtMADZE8QSBAIlWjJzK0A9XAg=;
	b=CMWrbGGhBbz6as3rBMb/T8YyoTQ6eAvw5axFez8rQxgAn7qRmEToR7J9zJQnNT/7KF5/Pc
	aJSklZPp8mTo87bmx1YZyjZIm9QCqWs+6saMkDuzxddbe6gUdIG1aVP69ayKXW261vHvXM
	26lgdRe0wcO5uTO449xnFNc3nP5qGBg=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ThtUyk6P;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 319C541571;
	Mon, 14 Dec 2026 18:58:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 601011F00936;
	Mon, 14 Dec 2026 18:58:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797274685;
	bh=YFY0cpXqgOwztD+QbFUtMADZE8QSBAIlWjJzK0A9XAg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ThtUyk6Pwzq5nev+/eTU9dzpjAUY6PB3QHz9wjBDBRK8tpIxt+D20DqvwM4SDG67X
	 SIeHwIm1mASq9AS9ZM4tYW9A0gDWjmclvt1J2CssXCJukcfEN9gYsKBBtD81jEPaC4
	 B/E8041DkSFYlm6ja6Br/5fD0TYCgUUwj2qIMoGMzl9r3WGPZQCnPMk65ri0Co6B+7
	 35X8MGRDz2BN/1YyLnyakmXasfcYSIIXaO412b/BbNW6pwO8OiBPg5Ck+RtKg4Ht2B
	 k2MknrUO9F8eqYSLta3BONlqNXDi0oKNme0v0sch0w1VTCRA4C1k0qZB4Rph5B56Xr
	 Zx8zTzS6VO48w==
Message-ID: <sashiko-outbox-269315@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RFC 10/10] namespace: don't allow page faults under
 namespace_sem
Reply-To: sashiko-reviews@lists.linux.dev
To: "Christian Brauner" <brauner@kernel.org>, "Peter Zijlstra" <peterz@infradead.org>, "Jan
 Kara" <jack@suse.cz>
Cc: "Josef Bacik" <josef@toxicpanda.com>, "Chris Mason" <mason@kernel.org>, "Thomas
 Gleixner" <tglx@kernel.org>, x86@kernel.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, "David
 Hildenbrand" <david@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org, "Linus Torvalds" <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org
In-Reply-To: <20261214-work-lockdep-nofault-v1-10-0c9180dc78a5@kernel.org>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-10-0c9180dc78a5@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 18:58:03 +0000
X-Stat-Signature: g81y1rr36j3n1u68u68sdpk9mjq3rebf
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: D5FCF100008
X-HE-Tag: 1797274685-686240
X-HE-Meta: U2FsdGVkX18TIMwWX152IBzu/VKiuEP9qqFXoGQUc3eu/ADKOevkHXmiDfaxZrklKW7w/hX7EjegZMgtWxVfVaiUyecT2j9Mx3MyykW+APIZgBFYB12qbpdxt9iDOyau6BsrL6vmEeZLybOfta/Oxhvjgkwva6gTwqL9q8aMy9r/ekxIMZxgJrXT/NDYaK+Y1YouZH71I9XPIEPzFXroBY+3qXd9mnc1v/6RfF2Z158sx+nvJg2moIYG5Bd5ZjpSD9EP4bK/dBgEGvD2puxTlLj4jxt5y4NjYiI/Jnms63hDgtfJxfeDx9YNDVM3Pgn25o40lWvN8RJu7TAzhvpUvCH2YxU8alc2xg45IZhRI+EpM6xn9qH1DRaWOMSEG+uzCyy2W08GWPzjwuvLuv3WVfn2vU3cbWSlwEWd4jwf8oodDi6aGcwxg5i/jTiEhdXfyWaPQsMqb4GRejQQ2Uoqo1OuG5cUgHigPe3nrnu7QsZuoqk3AjLjI58d8ZUUFhxShVNIiYZYx42hn/EmWOkaUWBmLEX9+0nzgSpJ0V0tND77laXTQf0fBgs4PFxWcUUDBtMhr2in6+AKFZZwd9haOYPJRokHL8YhJoUV0+D+ok3ZeRj8HTnmkEvOvPq/wMefQLRmaWxxjEPWgk9opsdKgGSKIX4Dx5/NC7XqxZL6P0Mvi7A6o1AVxFg7MdKjt+rBkTPWy+7266WT7sw0i6ll8/bezgEknOXPS1yVVdvvXfRjy3hyghoG8cLlRgPK+6aFd7Z5c1Xk4Kvenjr1DYJ7E+357t/41iksVvmxHEOZSjYqKjiHJc75RMAp655abdGYGDWFpRZYgsSEY8uzEJ6eNASAnbI3lcwv7oSvNegIzamby9nSDXZjEMIupm9t3okVcYxIugMvnbnGeiE//4xgnP38wN0K+c82/sjCH7aehIO9OpaAJBjpSpMMHPhF+jqIBySO8bOWVTgqJy3GIGt
 wK2z/QS6
 b5K0BiuepRxI0fDx9t/Q92AYpsgeRmKdq1UV7b78oAtLQGmmyH6nFi/JyknyHLRMib8BSoC1ea+/5K9xoShKWZItOGftC+bJv82qDuiPx+9ve0HTS2p2cL5U2wowiFmzXHSiMhcnfN6LQhKgAh7NHSx3scxzol/HRbcyv1Lgh1gIBptPD618Gh3HeuGXZ67Hurgxb9LOYzm24LklJ92IHiKi/b+LVxnFZYbavtldh6yDPxuk4EmctqtgbWu1IbfPYP4o3x5p7vA3XNMQYqpG9b8p6NqJVAST1dsM1lcNb8VuRGn0zyQsRPECCgUG77jNlOoFWm4U65mwvdth/oPmPay5vtB5MYor78jeCU2yfWuZBSvmWw3Mk8UnOA+YwQZka6c4OyfWmYLqjuKK/l63Ye+ChQ+j1IIJvgtNOSqbZ9xhnQEOEyOAYJPopkZbudIKPze3vK3lw+R51xQ4IAgHa+l/sewxSaHJ8lVmIKdMUZ2SZ83WTKBKgDHDiBmLvNCnYUouw29O1YiL7UdOcYaqPnFiXwj8spHr9LYT/JADbG75mVOXuXtO171C/0gQG9PTmFqKsvU2hw1UqoSK+d7KmLkRolb0BkFrgFvJC/wSBTyVVaU0qXVftcVfdoczdXF3JPcKz/9QvWxRq3hjP4fIy52wXZvcEETiMzLDXoBN132BjPbFQD5s2CJXc4pq//BKq33pxr/u7S34AKtsfTQMhZbPyeq3zBDrNbkqPNl3z0oMJpB+a04rJiJ1sRuWXXzIhIxCbHMGNycTd5xQ4X3AbfRBUuwn1GfQ7hqwe/gczuGepGFG7xKMRtKe1eSI2RQwBrGa7
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fs/namespace: lockdep_set_nofault() splats on sleepable BPF
  LSM hooks
- [Low] fs/namespace: nofault namespace_sem splats on
  btrfs_search_slot() tracing
--

commit 0631a39e9f5a74cd05766effda3cbfb6b80da3c2
Author: Christian Brauner <brauner@kernel.org>

namespace: don't allow page faults under namespace_sem

This commit marks namespace_sem with lockdep_set_nofault() in mnt_init()
so lockdep catches page faults taken while namespace_sem is held.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index 25e196c051263..7f15b4f206f4d 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c
> @@ -6481,6 +6481,8 @@ void __init mnt_init(void)
>  {
>  	int err;
> =20
> +	lockdep_set_nofault(&namespace_sem);
> +
>  	mnt_cache =3D kmem_cache_create("mnt_cache", sizeof(struct mount),
>  			0, SLAB_HWCACHE_ALIGN|SLAB_PANIC|SLAB_ACCOUNT, NULL);

[Severity: Medium]
Will lockdep_set_nofault(&namespace_sem) trigger a lockdep splat on any
sleepable bpf lsm program attached to sb_statfs or sb_show_options, even
when the program does not read user memory?

Both hooks remain in sleepable_lsm_hooks and run under namespace_sem,
such as in do_statmount() -> security_sb_statfs().  On entry,
__bpf_prog_enter_sleepable_recur() and __bpf_prog_enter_sleepable()
unconditionally call might_fault() before running the program:

kernel/bpf/trampoline.c:__bpf_prog_enter_sleepable_recur() {
	...
	rcu_read_lock_trace();
	migrate_disable();
	might_fault();
	...
}

__might_fault() calls might_lock_read(&current->mm->mmap_lock), so even a
sleepable program that never touches user memory will hit an invalid wait
context splat and disable lockdep, contradicting the commit message.

[Severity: Low]
Can sleepable bpf tracing programs attached to btrfs_search_slot() also
trigger a lockdep wait-context splat under namespace_sem?

Reading /proc/<pid>/mounts or calling statmount() on a non-top-level
btrfs subvolume holds namespace_sem across btrfs_show_options() ->
btrfs_get_subvol_name_from_objectid() -> btrfs_search_backwards() ->
btrfs_search_slot().

Because btrfs_search_slot() is in the error-injection list and not in
btf_non_sleepable_error_inject, check_attach_sleepable() allows sleepable
tracing programs to attach to it.

Entering the sleepable trampoline calls might_fault(), which triggers an
invalid wait context splat and disables lockdep; those programs can also
call faulting helpers like bpf_copy_from_user() while namespace_sem is
held.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-work-lockd=
ep-nofault-v1-0-0c9180dc78a5@kernel.org?part=3D10

