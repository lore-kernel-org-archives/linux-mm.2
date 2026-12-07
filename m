Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 152AE606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eWwP483g
Received: by kanga.kvack.org (Postfix)
	id 11DE16B05B1; Mon,  7 Dec 2026 01:54:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CE686B05B2; Mon,  7 Dec 2026 01:54:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F008D6B05B3; Mon,  7 Dec 2026 01:54:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BD5076B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:54:35 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 533AF808C9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:54:35 +0000 (UTC)
X-FDA: 85516273710.05.01742BF
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 8EF2F120005
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:54:33 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eWwP483g;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796626473;
	b=AHo3hQIcG5JfObi6fFghXuvLC+1uHgUNG2y+Tu8izWEBNDzdyozSOaA3piWgeje0oK6d0I
	LdiJhizI7y+lhzyOle/GUr3J1AR1xbqmm3Oa+91ZkHAEzYqLx7Vb2YsX5zljOLrNKlfGx3
	XyvRo9nx5gsnlva6K8bLWt1KWireY84=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796626473;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ogPuCVqa+yP5LNqSC5JOTP4/RhZsJDtM72wNpjkmZMc=;
	b=QPKqjtlwRdA75B59lOOri3gFblnmUvDdf47hGPmRt6rz07VdPEK01+JDTcwJs2u9tWFrwa
	a01LzjSNXHnRxEsltDVi4q5exjQMbWQX2Bcs0NhyXEkLLMRisgV8Cawr2GrpsC1VwqmPXS
	6KClp6E2qXXhrYnVsCrhdUPi8z79KHM=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eWwP483g;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E9D5942E8F;
	Mon,  7 Dec 2026 06:54:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B3CD1F0093B;
	Mon,  7 Dec 2026 06:54:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796626471;
	bh=ogPuCVqa+yP5LNqSC5JOTP4/RhZsJDtM72wNpjkmZMc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eWwP483ged101G/SCg4MFkIkh1ctV9Ksi1Iy0zyWzTQ51ey7L6+Dm4yozBB/XSASg
	 1nDAR0qPVp5NQK4IvrrPbzohZGbtQM/ppF5oJ0pQ6Nk+Jri5uVb+0OQ4133dEFGvki
	 Gygv8tHNr9uM5XsTYkBDBPqJODsQ7E9Qm1+au7BkybFnbjWyfFG2d08Np13pRFUIoc
	 xAhMI04VrcyFCr35PCxZ5d7ew/nYU9AxIJWbU7CWh29YpKkrFaAbAKmzHIhNdlO63r
	 aVA7Wjrqy9RGsBF9l8zda15xTBrd8Yqzfa5H60bG2oBKs924a67gaiExX1lG5VBOBt
	 BudgVdFlnAozA==
Message-ID: <sashiko-outbox-253427@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 07/29] mount: Support MOVE_MOUNT_CLONE with
 MOVE_MOUNT_T_MNTNS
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
In-Reply-To: <20261207044042.3902629-8-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-8-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:54:29 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: c16cr8dbxsjizj6oisnn1pbwukxac7hx
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8EF2F120005
X-HE-Tag: 1796626473-386900
X-HE-Meta: U2FsdGVkX1/DfuX36pCLKrw/Q5Sz+/5hyPXnfWNFx5csViB+rJDKUPRjKDc28+6j+emm3j7nGxuNMiQDUXpyAp9fSYgWnTCyHpDWSyt2R7LSsZeNKRf8YIoFr86SNwtQVa10QWaWXDEC5DD+txPbCIkedK4Fnvl0QeSoS6Dv8DFtoc1UdNvQPw/Ac2+Lgb8F8L5F3p6dLYh1vH4Rvdd9RK08bAPd849k+a/XJAu+RYGcu/iibPTJLEOdpYB4jLq9TZ5IhvQX9c/P+b83QxEMNberBLsgvHzX75hxjn1IaZivFCV9gTTEoLSeSAOGR7NVqeRTigkGcgux7FnFkC5FCymwzssteWy4U/ZN8tCxV4Xd7Ukwm7kbRvl9pprX1Ye5nBdS832/rrE0mzzfNqg97YL7q1ly2If83rQI9hKm/tGF1nf/RuTOtYrqT/AeYPBJQ0AdIjofkoUKyPGzvXYHzuG/EIov2yj5u0ixvZB/b/5t4q07NEP6ycscGwNHHkK/hD80gIS+EKhiXdf6JF5GXRUOOTIa3IR7rayAJX0QVeyaauDJ4N1hvvQovELDOgwJj5CNUeEBKNpes7CuHyfnevrfPvT48xvh5N1ap1Zvg91w3kM7CKEMM+5kGNQ90w9tDmRajLVgBhcMC9JZxxZ4tR1a23mor8ZkC9DR2nYZ6hoe9UJWGqXjBIq2NKwQSDAZAAch+1Z5b5i7Azln4C+cSV+0RtzgFmvt3Y9y25XM5jflr3W99Qvxr9zYT7TCLH1BCytY0YG41n4WfjsvxATd38AVpsRZ6NLf4J4pZBkLfbH4sftlYWhdJbAYP9dZq3Ui5qPkWKowq6CglaiVouTk0fjAIIDX3hxjJRVxZuwEaq22bIEjTe3qyRB2MUHY889XxPlA+8NdGIxA+3fb2IzrnlkKH6bpWyWemKo9E7kPYWYuimc/rCfIQBYiMeukox8MScWHhH3RhgfQxEQ+poa
 pDEHJyt8
 F4CjoWOBcK5NJ10sNEgKzfpqe7gHL2OvT6vN5TcLZCYEEvvTFpUiKxb7PqciZ9v8tBuqeE39qhHbG7pRh5K1gmvVQ5MpCWcBztB70wyOUgp0hWPt6pJPQ5HJFoojxqfa2NTvCg8xx5S5jTeJsu7eNUzgh4dEqLXKzM9n3NM8upIIJL57W4mdEe9Aue03CzkXrhSCZMfBq+powoYNJPyjoTqOGp6TBfAghLSrj3mvkJLdcuKP8z+IuDQu250ubF4UxFyMm67rlSv1XLZY1+9xrGC4g+ibUDl/2PpNjIncDacbL4oexccozvU6r9vGRq/V4rEwkwMJkp80tVvpZlnGppBiIbeDU2meHUPt4dtQDFoATJtawAW18CGoEBnZU/g7JJZgCistIxo28gLItFBhC24H9prYku3rZbyjSRbSzNafI0OW3iC7W2x15MMdZDr7v8pTyYSn+2hsh0fq6D5nZLdkCXIa7C3obiPzM1+edvjPX+Yubp+elgjvPOsVNLAShmyoN1tD5vpHs4ex0kebipxJ3OtFoZhWChACS+67yWOfgTW1AAqcqqKGkBJ48geJIKTRs0Bu5iMWsBX3PmltG9I9aWh6sMiuHibw/IzRIArLDN03ueSF9TupJLEk2UTCfscnQly2rRX5M7yPB8tfiWyk9DFvtjZef2Sq5jLduSC6P7huM5UyOie9p7pvWH5jOj5k8g8/OFKWlZFkqaLgYWgXlrF07OskEMo8MEb8FJGSx54R5iogB7qP4GMib/Vi9WEnCyAUlNQRoudUzoMRTB+NFqNSgUMMv0+eJuvbdr/FexM7K11HNKKvoxWQlXeAHtJUktDZOII37a/D5hMoupVS9ok6bKpjkdh4eGP7SPAkYZ4J0KGNmo63U+hBxzYTclH3E+htXkPnMNcRRddwXVT5QQ1AeA4V/WfG9yUEKXGdX/yzTw4+HugDruw==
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
- [Medium] fs/namespace: late d_is_symlink() check after cloning in
  do_move_mount()
- [Medium] fs/namespace: speculative O(M) clone before rejections in
  do_move_mount()
- [Low] fs/namespace: undocumented self-mntns rejection for
  MOVE_MOUNT_CLONE
--

commit 4ea154720072a1cd76b75a75bd697259ac77ed4c
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS

This commit adds MOVE_MOUNT_CLONE for use with MOVE_MOUNT_T_MNTNS so
move_mount() can recursively clone a path from the caller's mount
namespace directly into a target mount namespace file descriptor.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index ffc0f1cecfe72..352579cc16ff6 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> @@ -3846,6 +3844,38 @@ static int do_move_mount(const struct path *old_pa=
th,
>  			if (m =3D=3D target_mnt_ns->root)
>  				return beneath ? -EINVAL : -EBUSY;
>  		}
> +		if (flags & MNT_TREE_CLONE) {
> +			unsigned int copy_flags;
> +
> +			if (!check_mnt(old) || old->mnt_ns =3D=3D target_mnt_ns ||
> +			    (old->mnt.mnt_sb->s_flags & SB_NOUSER))
> +				return -EINVAL;

[Severity: Low]
Is rejecting old->mnt_ns =3D=3D target_mnt_ns intentional here?

Because check_mnt(old) requires old->mnt_ns to be the caller's mount
namespace, this fails with -EINVAL when to_dfd refers to the caller's own
namespace.  Non-clone MOVE_MOUNT_T_MNTNS allows self-namespace attaches,
and neither the commit message nor move_mount_mntns() documents this limit.

> +			src_user_ns =3D old->mnt_ns->user_ns;
> +			if (!in_userns(target_mnt_ns->user_ns, src_user_ns))
> +				copy_flags =3D CL_SLAVE | CL_COPY_UNBINDABLE |
> +					     CL_LOCK_SOURCE;
> +			else
> +				copy_flags =3D CL_COPY_MNT_NS_FILE;
> +			cloned =3D __do_loopback(old_path, true, copy_flags);
> +			if (IS_ERR(cloned))
> +				return PTR_ERR(cloned);
> +			old =3D cloned;
> +			if (d_is_symlink(old->mnt.mnt_root)) {
> +				err =3D -EINVAL;
> +				goto out_cloned;
> +			}

[Severity: Medium]
Can d_is_symlink(old_path->dentry) be checked before
LOCK_MOUNT_MAYBE_BENEATH() instead of after cloning?

clone_mnt() sets cloned->mnt.mnt_root to old_path->dentry, so the symlink
check does not depend on cloning.  When a caller passes a symlink source
with a non-directory target, checking it here holds exclusive namespace_sem
while cloning the tree, then tears it down with umount_tree().

Because umount_tree() populates the unmounted hlist, namespace_unlock()
then runs synchronize_rcu_expedited() and sends broadcast IPIs to all
online CPUs just to return -EINVAL.

Checking after target locking and cloning can also return -EBUSY or -ENOMEM
instead of -EINVAL, and rejecting symlinks here is undocumented and
diverges from open_tree(OPEN_TREE_CLONE | AT_SYMLINK_NOFOLLOW) with
move_mount().

[ ... ]

> @@ -3885,23 +3915,36 @@ static int do_move_mount(const struct path *old_p=
ath,
>  			over =3D mp.parent->overmount;
>  		err =3D can_move_mount_beneath(old, over, &mp);
>  		if (err)
> -			return err;
> +			goto out_cloned;
>  	}
> =20
>  	/*
>  	 * Don't move a mount tree containing unbindable mounts to a destination
>  	 * mount which is shared.
>  	 */
> -	if (IS_MNT_SHARED(mp.parent) && tree_contains_unbindable(old))
> -		return -EINVAL;
> +	if (IS_MNT_SHARED(mp.parent) && tree_contains_unbindable(old)) {
> +		err =3D -EINVAL;
> +		goto out_cloned;
> +	}

[Severity: Medium]
Should the shared-destination unbindable check and destination-side
can_move_mount_beneath() checks run before __do_loopback()?

When a target mount is MS_SHARED and a cross-userns clone copies a large
subtree containing an unbindable submount under CL_COPY_UNBINDABLE,
do_move_mount() holds exclusive namespace_sem while copy_tree() allocates
every mount and takes write_seqlock(&mount_lock) for each one.

Only after cloning the entire subtree does tree_contains_unbindable(old)
reject it, forcing out_cloned to run umount_tree() over all cloned mounts
and namespace_unlock() to invoke synchronize_rcu_expedited() before
returning -EINVAL.

Since LOCK_MOUNT_MAYBE_BENEATH() already holds namespace_sem, both
IS_MNT_SHARED(mp.parent) with an unbindable source and destination-only
beneath rejections like propagation_would_overmount() can be rejected
before cloning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D7

