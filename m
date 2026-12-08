Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 576EA606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:11:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyAMhvsY
Received: by kanga.kvack.org (Postfix)
	id 7BEAE6B05E9; Tue,  8 Dec 2026 10:11:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7973E6B05F0; Tue,  8 Dec 2026 10:11:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6857C6B05F6; Tue,  8 Dec 2026 10:11:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E0D886B05E9
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:11:11 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6EBFE40CEE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:11:11 +0000 (UTC)
X-FDA: 85521153942.05.ACCCAEA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf22.hostedemail.com (Postfix) with ESMTP id A6701C000F
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:11:09 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kyAMhvsY;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796742669;
	b=pQP+hhqPx7lNA1Y57jrMiMdYBGpl6u4abTcikqANCIzykQxYAqH6TKcaxp4Y7Rwl0MuksC
	k3LzLVgJY+DUpnNt+EXGqmGoo+Z42AEIzCzYy6BGuOtwPNb/7lS+B8kQR/Zpx27lHHuWBc
	ymjYGyGnESHL/s53vnBNIcLGlqdF4HE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796742669;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cF1kZGi2159unFbyU3wtvZwo9u6Nv4UGprEF748Lj9M=;
	b=ulyQVH8rW7zqneXxlpV1tQGzRVjjiL+dKletTI0D5s+3BCb5X2R0pixQnTBjDzzPXa3pVS
	stSmaIUDAbZhkF7koocLitGHOp2CazrZi3ZDhZfrnKsd8puDV45Xbl1m+KsrnDkeADdjEq
	gKUU6TWrwNrkqIv4sRN90OqNbR7MLrI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kyAMhvsY;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF798450F3;
	Tue,  8 Dec 2026 15:11:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7B941F0092B;
	Tue,  8 Dec 2026 15:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742668;
	bh=cF1kZGi2159unFbyU3wtvZwo9u6Nv4UGprEF748Lj9M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kyAMhvsYPS1Uqd4cIaLaWc5o4APEVAWIR9v3qS8FYd0TSItZ/d9SnyNdCMro2Tyje
	 lRzUmxu2J6KmmBK+/NzxbYfF9DEF/tLIjR59riEkrZBACi/2SqeP8MU+awO+GF4jCw
	 HebClj2VCIINpP5q9bznBwcV3TrpuHoQYon25PiYTaVjLUbgRHg9ExK4obMnvZlCpu
	 kkIXY/XhwLsHZeg+0kMwJ6lUv9lg0V6bAiAoi1QT5v1zC5k1No8lc+K7AUSlHD29Lt
	 Og9joGrdOqklbp0iDmQyQspvjqVNsv3SeSDfVgKiQFNAbOj0T4uWQt1r4DACMSh8k4
	 H9lAljGmzdsIw==
Message-ID: <sashiko-outbox-256850@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 04/30] mount: Enforce mount_too_revealing() for
 foreign mntns
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Andy
 Lutomirski" <luto@amacapital.net>, "Arnd Bergmann" <arnd@arndb.de>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Ben Segall" <bsegall@google.com>, "Christian
 Brauner" <brauner@kernel.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "David
 Hildenbrand" <david@kernel.org>, "David Howells" <dhowells@redhat.com>, "David
 Woodhouse" <dwmw2@infradead.org>, "Davidlohr Bueso" <dave@stgolabs.net>, "Dietmar
 Eggemann" <dietmar.eggemann@arm.com>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>,
 =?utf-8?b?R8O8bnRoZXIgTm9hY2s=?= <gnoack@google.com>, "Hugh Dickins" <hughd@google.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Ingo Molnar" <mingo@redhat.com>, "James
 Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jason Gunthorpe" <jgg@nvidia.com>, "Jeff
 Layton" <jlayton@kernel.org>, "Jiri Olsa" <jolsa@kernel.org>, "John
 Johansen" <john.johansen@canonical.com>, "Jonathan Corbet" <corbet@lwn.net>, "Josef
 Bacik" <josef@toxicpanda.com>, "Juri Lelli" <juri.lelli@redhat.com>, "Kees
 Cook" <kees@kernel.org>, "K Prateek Nayak" <kprateek.nayak@amd.com>, "KP
 Singh" <kpsingh@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Lennart
 Poettering" <lennart@poettering.net>, "Liam R. Howlett" <liam@infradead.org>, "Manfred
 Spraul" <manfred@colorfullife.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Matt
 Bobrowski" <matt@bobrowski.net>, "Mel Gorman" <mgorman@suse.de>, "Michal
 Hocko" <mhocko@suse.com>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Mike
 Rapoport" <rppt@kernel.org>, "Neal Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul
 Moore" <paul@paul-moore.com>, "Pavel Tikhomirov" <ptikhomirov@virtuozzo.com>, "Peter
 Zijlstra" <peterz@infradead.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Serge
 E. Hallyn" <serge@hallyn.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Stephen
 Smalley" <stephen.smalley.work@gmail.com>, "Steven Rostedt" <rostedt@goodmis.org>, "Valentin
 Schneider" <vschneid@redhat.com>, "Vincent Guittot" <vincent.guittot@linaro.org>, "Yonghong
 Song" <yonghong.song@linux.dev>, "Zygmunt Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261208144501.1176622-5-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-5-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:11:05 +0000
X-Stat-Signature: 435dfwfzwt7ixaftw33fjyiyrhqmqimk
X-Rspam-User:
X-Rspamd-Queue-Id: A6701C000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796742669-201359
X-HE-Meta: U2FsdGVkX1/Qyb89iGQBZLrw1Zm9QhWbl7Ul39cXpH6MqGJY9NSeIl8dyHrlc+ZP8yaOq4Ym9zcD7ywrakB8RkVMdC5L4X+s2oRDCeoq8hsAKMGkRy6cFkRJMz2uwNtbFqfDPUm0mtXRWc9VlFJvITYqp24hYH11VCIiBIdiprEwIdEKXX0MxgAwF3iPleIfGw4Tpn+MVs4TF+HbabkGCepWqoEHxeFTQsnmCuytfw6XfudHTBc37TvOa/7k/o3ccA1RRBmZ0kux6CQYY/zTRO1aCzoI3zXBTCsqYrg6FJEe/+Kjqnx017E9HFAAqp6t73YepobjKVH8fvdhUr9PRLAKc8eX1rt/aI1QMoAbdw8JKeFIbTvXX6loxJjzd+Ww35c1DuB6hlC6iQQwscVdz8Ri6dntRdBUjKTZo5BF8Zl7kR2oLO1lkCOePZi49eqbSV/FTdpV/QUHQG/aqdU+2FvRCG6hxbz1fpHOL4WmRRJf3yGIOXbfoofX24vsHfw1CIX3xP7S6pXwQxgSv08toEbmadWLB5y26P1GljzXD1xRWqPu2QeX/ufIROuOGYcZPc355OGaCDRf9MAz1iYnkEa88Teq5nWMbFGsdbkmcZVH0SPjFLUCkAtp3X4Nnnxpcjwuj/39w8E8bCuy5tFyyQLPC7Dy/GuuDcPHhgqJrgvWi63uxvXrHfgTvcisw+7tA0ZlRQE6kX2oUGxl06fGCQuCP9Jquy2VCO/Qd8rmRP7L1aETMqmdGJSaXbO568jcq1wv6/jM8SQWDDrs7D+NMtkzfZszMEQmvspRUCI0tiqjFWWCS+ADENeO6WdSm17tR++EX1M6eSXWSiKMYjse2HjQQho5keQVW1cNhq/ilJyjZJwqMGMuXnciBJSBm0wnPQaGC14h+UA28aPQaue59r9C7sX3vUo5QQqtdTvYJFg5I6icET5jky3Gw5FqzEtDd4AnQ2U+clYNbF6uP2y
 UDQCnknt
 VYnpCF/ffOwuDPGjFf/mT5g0Nks46SiZxfry2THpK5ealXaui49BctSLLP8Nb6QOqT/bgI+GHnJ0Yti4Gy/rzXN5WsRLFd/YxIDeMdG/SROfYjIpzoiwd7IoekgDzX39cLizI6iTUUebmMx+O44kRw3WBJw0E2fimuF1Wr5UcSeiQMo/jHvA9IGaTTrciC3qTUxI/JQNrt8iN1Bsd+Rb/pY26NYbHv4dyUYZQNEdxeg0npLk9lUlXNVZk9yLs/BH3+fo5PNACs1DT7nDICUZ95m0zNqT+pEe65CFPKSdrdQkXAnHhXygP+Y+s6MqUxCizKJnjg1d72uFSE/ERvFQemJxe5qMlWJDagOKWZEdSX/H3dI/qWCxyk82R8H5oVCjtTzQShsHXNkIyJ6MyBUO2e6TOLGLq0hoFfnpeRwC/JjAOdXiOSQqQv+LjvvIWXjrw6UXc+Tbdo0f6P0K65EkopUe9QR2bCITX5TL/c40YQv0qF/BbOjGwkZpmjcxZIx6s5oa1uMKL3RarswH7usUEpiohA4+McfkUVlIphnccOVmesLCnYm2we1jSu3IQGntZg+c88LePaK7f6TYoeR6eYGoMLWN3CliLpyW9LsWTxwyS/v2q44DmGSiV+N7aCK5Fo1B/zsQO8fEmnCgUH/wb+sRK8pUch83QZ1TwHUQ3nvmcUHTjtt5Pz6zB1G/NsTbQXdY7zS8Eg0gH07aKAd9afzP62NBZs5aOWuvIrmRWZ+Ft0GZQ/9DsxfgnGI06JkX6ZV5PHGN+fsifd7f14+rgivzVVvY7MVeWX7XrMA91v4ewuMuxmcpOpo/tnjtrUM0dcdhldkQUQ+DUxA+nDzo1o0EUc3Q41PT4NxVVNU2iemtGiFKQy+84klA3o59KtcJxyklf+bofXfgPgu4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mount: TOCTOU between current_chrooted() and
  mnt_already_visible()
- [Medium] mount: O(N) global mount_lock spinlock cycling in
  mnt_already_visible()
--

commit 7fcf1bd815b051491b046f9c52ada0a46b5e1c12
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Enforce mount_too_revealing() for foreign mntns

This commit updates mount_too_revealing() to require CAP_SYS_ADMIN in
init_user_ns before bypassing visibility checks for init_mnt_ns, reject
chrooted callers in a foreign mount namespace, and treat existing mounts
and child overmounts as locked while scanning ns->mnt_visible_mounts under
mount_lock.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index a8692ee2724be..394feef98260f 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> @@ -6650,12 +6650,18 @@ static bool mnt_already_visible(struct mnt_namesp=
ace *ns,
>  		if (sb_visible->s_iflags & SB_I_RESTRICTED_VARIANT)
>  			continue;
> =20
> -		/* A local view of the mount flags */
> -		mnt_flags =3D mnt->mnt.mnt_flags;
> -
> -		/* Don't miss readonly hidden in the superblock flags */
> -		if (sb_rdonly(mnt->mnt.mnt_sb))
> -			mnt_flags |=3D MNT_LOCK_READONLY;
> +		/* Mount flags can change without changing the mount topology. */
> +		scoped_guard(mount_locked_reader) {
> +			mnt_flags =3D mnt->mnt.mnt_flags;
> +			/* Don't miss readonly hidden in the superblock flags. */
> +			if (sb_rdonly(sb_visible))
> +				mnt_flags |=3D MNT_LOCK_READONLY;
> +		}

[Severity: Medium]
Can taking mount_locked_reader inside the ns->mnt_visible_mounts loop cause
global mount_lock contention and cacheline bouncing?

mount_locked_reader expands to read_seqlock_excl(&mount_lock), which takes
mount_lock.lock on every matching entry.  Because mount_lock.lock shares a
cacheline with mount_lock.seqcount, each iteration dirties the cacheline
read by RCU pathwalks on all CPUs and serializes against mount_lock writers.

An unprivileged user can add up to sysctl_mount_max read-only procfs or
sysfs bind mounts and loop fsmount() on a reused fs_fd across threads, since
mount_too_revealing() runs before fc->phase is consumed.

Using a lockless-first seqlock reader such as scoped_seqlock_read(&mount_lo=
ck,
ss_lock) with READ_ONCE() (as in path_overmounted()) would avoid dirtying
mount_lock.lock in the uncontended case.

[ ... ]

> @@ -6694,14 +6701,19 @@ static bool mount_too_revealing(const struct supe=
r_block *sb, int *new_mnt_flags
>  	const unsigned long required_iflags =3D SB_I_NOEXEC | SB_I_NODEV;
>  	struct mnt_namespace *ns =3D current->nsproxy->mnt_ns;
>  	unsigned long s_iflags;
> -
> -	if (ns->user_ns =3D=3D &init_user_ns)
> -		return false;
> +	bool foreign_ns;
> =20
>  	/* Can this filesystem be too revealing? */
>  	if (!(sb->s_type->fs_flags & FS_USERNS_MOUNT_RESTRICTED))
>  		return false;
> =20
> +	foreign_ns =3D !ns_capable_noaudit(ns->user_ns, CAP_SYS_ADMIN);
> +	if (ns->user_ns =3D=3D &init_user_ns && !foreign_ns)
> +		return false;
> +
> +	if (foreign_ns && current_chrooted())
> +		return true;
> +
>  	s_iflags =3D sb->s_iflags;
>  	if ((s_iflags & required_iflags) !=3D required_iflags) {
>  		WARN_ONCE(1, "Expected s_iflags to contain 0x%lx\n",
> @@ -6716,7 +6728,7 @@ static bool mount_too_revealing(const struct super_=
block *sb, int *new_mnt_flags
>  	if (s_iflags & SB_I_RESTRICTED_VARIANT)
>  		return false;
> =20
> -	return !mnt_already_visible(ns, sb, new_mnt_flags);
> +	return !mnt_already_visible(ns, sb, new_mnt_flags, foreign_ns);
>  }

[Severity: Medium]
Can a concurrent overmount of / race between current_chrooted() and
mnt_already_visible() to bypass mount_too_revealing()?

current_chrooted() only holds mount_locked_reader and releases it before
mnt_already_visible() acquires namespace_shared.  If an administrator in ns
overmounts / (R1) with a new tree R2 containing sysfs or procfs while an
unprivileged caller in a foreign mount namespace calls fsmount():

CPU0                                 CPU1
----                                 ----
                                     move_mount() over / (R1 -> R2 + R2/sys)
                                       namespace_lock()
fsmount(..., FSMOUNT_NAMESPACE, ...)
  mount_too_revealing()
    current_chrooted()
      mount_locked_reader
      fs_root =3D=3D topmost(R1) -> false
    mnt_already_visible()
      namespace_shared (blocks)
                                       commit_tree(R2)
                                         mnt_add_to_ns(R2/sys)
                                         R1->overmount =3D R2
                                       namespace_unlock()
      namespace_shared (acquired)
      matches R2/sys -> true  <-- visibility check bypassed

Unlike path_pivot_root(), move_mount() over / does not call
chroot_fs_refs(), so CPU0's fs->root stays pinned on the covered root R1
and can never reach R2/sys.  Still, mnt_already_visible() matches R2/sys
and allows a full unmasked mount in the new mount namespace.

Snapshotting current->fs->root before acquiring namespace_shared (so
path_put() still runs after namespace_sem is dropped) and validating it
against topmost_overmount(ns->root) under mount_locked_reader inside the
same namespace_shared critical section would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D4

