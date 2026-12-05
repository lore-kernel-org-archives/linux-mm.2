Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EC163606A33D
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 04:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AOJNft8h
Received: by kanga.kvack.org (Postfix)
	id 86E716B05B8; Fri,  4 Dec 2026 23:01:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 845F36B05B9; Fri,  4 Dec 2026 23:01:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 75C4D6B05BA; Fri,  4 Dec 2026 23:01:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3F5BD6B05B8
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 23:01:24 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 9A1BB1C3C87
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:01:23 +0000 (UTC)
X-FDA: 85508579646.19.929AFD5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id 0BDFD1C0004
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 04:01:21 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AOJNft8h;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796443282;
	b=FPT+IZZPIE0tTN369jTuNIKmDt3m0/8/xPzgkp8H10TQOyRxD6mT9+DAMei1fVd58edfBG
	vi154S8CpqacSGBoSjZTQ5zGeCswkXlRyb9ycwm9QdaOHgUnWSOQN0X1cKcJwX5JucOdKH
	CjvdDFs5DYGl8JL4icSPETcpHNhBRBQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796443282;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SQzKGwR6XDuFcEaF/Rp83RlFb3AkU04BXmqOrAXKVy8=;
	b=XZOJmksDk0gudfNqzWi1zKeRdH7NJB7uoG2+FJC4gchaisFHWeCK2mrSabvpQ67BsY1F+1
	YJfXN7GTX4mG3g7fhswABe/cIFRRNBIiXFch8vxLbx8kbix3ZR/XDOMOT9T9ger782wjrs
	OUiPEsGKWS+FeV9QwtHq6gByC95gU2w=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AOJNft8h;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 319A4601FE;
	Sat,  5 Dec 2026 04:01:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02FCB1F00A14;
	Sat,  5 Dec 2026 04:01:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796443281;
	bh=SQzKGwR6XDuFcEaF/Rp83RlFb3AkU04BXmqOrAXKVy8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AOJNft8hQIqxvPavD3SKEKdIBYIeGe7qT7xmZpvr7IlvKQu+Zvj/v3NgIdoVPjZ5r
	 hR4pY2xE82AliOHMoapU5xrI1cAvfGt8aMUFZHB4bPcCVkbAfsH9PZUH449I/fstQC
	 /TlqvnOTF3y7Xpx4igiZ7fWG1DjOTrg404SfU9VlLH2Ug9CQGCeXhg2pnqtd+CvcEi
	 LIBRoLTbsCTnIXrfB+6ppZlNa40WYKCz4AUUQ4VgjGfxEaSslgv6UEsQRZga5jw4qU
	 HKrF8mEqZgmTHa4C4vW+u4I+BzcXvFViQ4aI4ra6wJDDG/DHcCuylTocN3mYqAgXwT
	 jhmFrDbB/c2xw==
Message-ID: <sashiko-outbox-251037@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v10 07/28] mount: Support MOVE_MOUNT_CLONE with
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
In-Reply-To: <20261205032633.1702772-8-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-8-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 04:01:17 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 0BDFD1C0004
X-Rspamd-Server: rspam03
X-Stat-Signature: fmt6to96khbxrgkwx7qxay53gpemuegf
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796443281-648937
X-HE-Meta: U2FsdGVkX18n0PgYslJFguKTRbSBGZcl/w1z1n/j9JMpXCGYzCkc0Ua46A+k+SmR+5WVxuXTMd/N1NoQ/vBkmgIKPcVJgxBFmC29KitVt3NjYUC+AKPMzuk1ZdGr8TXNP2/RkRkjZWpaq5C7LiG+qbaqMQAic+p5aCutlcsWPJQu2HpIbvt9/5nm8dymGV+c1hRvHQfaFgBePEfSOgrJoyggjgbqnutTvQ6kIFSanbujJCvymVhnVYTljwfX5ALScd36dV0/93cEypoeFvt2f5i6sKQJnXeOkDi6gQQjRY7FtFTjQlw3N+ng637di23TVz8UJxrkDJrnvhzh8M7UOyMUF6c4BR+3B817clToUtefOp2d+TGP10d9R4if1J/Z4WFcoXRgbfXghDSjwSCalBVW/+OGJr1yPErfuLP0u/GKQdIsfwIWJCSHi0yLKkexQLTjnlrruxz+zstASxi8Es3YcW+4OuyeIYqy4/KGIOa6tkrxpiiBEXp/bNOC/70ICAx5JzpFlOcDZsGsZgf/yz8s4Hiz9u3d3ce9pKR4gWiyai3L/M5Xw5LKU7Kq9XlMiLrHl/3mWuK0znDvZNx+3C1N8yRtUFRQ3uxw9CaVAjlFCaDzBxMFq4Jk3LSvH7TQqj4IIvGOve11hbsXbSCgNbHrYhAUR9RL0cyoRmMOGs/uNKq5O7Wb7hvkSFb/RDXeTcKaFyqVwTGuQNGnNc6d2sPcUGVaB4PmPsfbxTFSSho27bf0KmNC0MCwkqbpGCMg7J69tG0qpdMmN6Ng7yee13h3PyC4ZN6xOVqP+2N09bRORVQcmVbbCyuJ7TeDOB9Df0eMB2oYZYqicnPXBN0nIarzCjPglEGUtLiL/7Km4cpHc0Yj0y1U23FD2Vvjzh8JWXmqXqmlhPLS+RkULcaSu2SVMfLOhm/cyLHIq5BYohLW63NUvNEe/fr5zP7NyYzoLlYPLQJkZhE/AAfuzEZ
 FQ3gg7Hv
 iRGixgNuZlFrMy7JnSWIDr5JUqvu0AL2hL+O/gaESX7kVZYzgiqmWTer4shHHcEDqNFibmU4V5t1hvzHv99OPi8fNNxj6o+NyMK2TKo6ZgQDVqymKLr3JScLXySLgeLAiybSlukqykjCbM2ehb80ro2TA/y+I7ZTkcI5iA097uN0WJBmZOJPgSLl3ka9wJd/WOLZSVQXVQDJ1a7h/s2u6NkFjOd9EGNFiFTOGjtifJ3PnH0bVPtSpun4O4UoLgaASCWfRd9GJhWjl45OP8PjZNc0IWeMH8Hk53wJhpnY9Tyanp84vib5aAygEs2InTskXcJqD7clWe6YmMkjQB3U3VdrpPfIe0Sux8aSI6VSgjfNiylluWIO+rmQpz9JSx4E7lf/EW/uivjidaJVfd+HLpvRkm9pwxgth/gnOtrNL0Dznxi4zT+HRGC0kuB1FhKLRj4NZXHbwcOCZoIQ11z6TOXbRYkcJZkBXu0veYO/Z7zUYdq/Bq7gMX65i+g102xZvYzNppd94rV3Eaxn0wNK7kEDqe0FAAjSdvmtTbBQzoi8IdpgIEG8KZwvcxe3TAk427jQ5ZphBzB+kdLq+SuWKu6D+d8iUfsffXSAW07uqK00GgMj/tRwcAx8NAIroIYq+zcS2cFxEqSXtujqNj0hU0gPVjns4ppsIyuGFv6ZbmppBIlT0Ygfvs/2bjkoTt0Y+OO0/Pff78SBLoqo7wmMR9plaaFxkvrh33+lNm9j+lMno1n0RfkQO1OJQh5lwf5Nk+hWhahNPPS0UqYVhd06XXdk9kmYoYK39Ve+0Y4NiQDTchHaOGXc92ZICABQpIr7U0aMpGpBa6m4zK2F3DJIL6KmWRq96jjHPm7T5VlkNHf5jmpPWVNZEuYYgZDKFFW1eQy3nvf6w6dV9ufafAEmTFbMhmH7K4ERWqUu6+F8Y68DHg99zCv6F0jRzQg==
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
- [Medium] fs/namespace: speculative O(N) clone for shared dest in
  do_move_mount()
- [Low] fs/namespace: undocumented rejection of self mntns in
  MOVE_MOUNT_CLONE
--

commit 173582b09561e3cc9ce6e9cfdc929c8276e1a162
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS

This commit adds the MOVE_MOUNT_CLONE flag for use with
MOVE_MOUNT_T_MNTNS so move_mount() can recursively loopback-clone a path
from the caller's mount namespace directly into a target mount namespace
file descriptor.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index d73a215c9ae55..ced125eff59b9 100644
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
Should MOVE_MOUNT_CLONE reject targeting the caller's own mount namespace?

Because check_mnt(old) requires old->mnt_ns =3D=3D current->nsproxy->mnt_ns,
the old->mnt_ns =3D=3D target_mnt_ns check returns -EINVAL whenever to_dfd
refers to /proc/self/ns/mnt.

Non-clone MOVE_MOUNT_T_MNTNS and do_loopback() both allow the caller's own
namespace, and neither the commit message nor DOC: MOVE_MOUNT_T_MNTNS
documents this restriction.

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
Can the d_is_symlink() check move before LOCK_MOUNT_MAYBE_BENEATH(), or is
rejecting symlinks needed here at all?

clone_mnt() sets cloned->mnt.mnt_root to old_path->dentry, so this is
already known before locking.  With a symlink source and non-directory
target, checking it here takes exclusive namespace_sem, clones the tree,
and tears it down via umount_tree(cloned, UMOUNT_SYNC).

Adding the clone to the unmounted list then forces namespace_unlock() to
run synchronize_rcu_expedited(), stalling concurrent mount operations and
sending cross-CPU IPIs before returning -EINVAL.

Rejecting symlinks is also undocumented and diverges from
open_tree(OPEN_TREE_CLONE | AT_SYMLINK_NOFOLLOW) with move_mount(), which
allows bind-mounting a symlink onto a non-directory target.

[ ... ]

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
Could this check for unbindable source mounts happen before
__do_loopback() when IS_MNT_SHARED(mp.parent) is true?

When crossing a user namespace boundary onto an MS_SHARED destination,
__do_loopback() passes CL_COPY_UNBINDABLE and clones the entire O(N)
source subtree under exclusive namespace_sem, acquiring mount_lock per
mount.

If the source tree contains any unbindable submount, this check then
rejects the whole clone, unmounts all N copies under lock_mount_hash(),
and triggers synchronize_rcu_expedited() in namespace_unlock(), stalling
concurrent mount, statmount, and listmount calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032633.1702=
772-1-jarkko@kernel.org?part=3D7

