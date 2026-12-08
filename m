Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22032606A338
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:10:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CZktwyXu
Received: by kanga.kvack.org (Postfix)
	id 3C68B6B05BE; Tue,  8 Dec 2026 10:10:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 377706B05E2; Tue,  8 Dec 2026 10:10:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 28CF96B05E9; Tue,  8 Dec 2026 10:10:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B30AC6B05BE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:10:36 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 4962340D08
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:10:36 +0000 (UTC)
X-FDA: 85521152472.30.BDFEB3F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 8543340017
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:10:34 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CZktwyXu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796742634;
	b=iYRzLllOz5xZ4Plqg/+oG5XSdANxeKpmou3IS0RN6IWqNTIrC9jldAfj1laLFMSjOPEMY0
	J3OxQ3jySd/Am+wr4+4s/JE1fAcAJquEA89CC/OyDWOr2iVopqzIZF1/WnwyW1AS98wu0/
	fNn5/DXyeHQzA+MfyIW3TDM3ea+F5vk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796742634;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YYzkd0o8msxtkcnZWBAx9TcG682fd1bsSirJs4o7xTg=;
	b=o2UWAlfak6vT1PZ3x49zOdY5AvLfu55SNZ+gLY41dWe8V8I1zmi0nNnbLwn6L0NbdYmSXL
	bT3pkwa36O9HPTv9/9e/fIwJZVhMEk1ASXX6vtEKZenn21/BtK0MkwQRRw3XTWSvbiSJj9
	D4+26DsXAkqeXIHehj00W11Ww8wx49s=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CZktwyXu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id F1ACF614AA;
	Tue,  8 Dec 2026 15:10:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B2CCC1F0092B;
	Tue,  8 Dec 2026 15:10:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796742633;
	bh=YYzkd0o8msxtkcnZWBAx9TcG682fd1bsSirJs4o7xTg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CZktwyXuF7/sBDnak32o5nsLzVzU2aLGYZ4ZpdjtRXCh07TdP032/1Ri7PqzAGfp2
	 uBOiOqrQnvdduTkTfKqrb7aA6cYE6m6/zirftHARlKZyFPFdy+NEtcq8EfOrlSZqZZ
	 67LPEewhOQdI52s01bXWCamejhzjBur1X3cj4LVAXKIbLOugKNKYngW7eT/o51AuOR
	 EWHjnyj7It2LLrB9JFyqj5UTDK7LE/4z4EW99Eoyzy4CvVyuVAEgo5Pi/Zh4a56Ie3
	 HgmIxqcPpIFx9Vqrge2z2a7UPSq+81KFroV94Y4J1yLwAvkTPHsAmkOW5dkt7JntUD
	 nLKveHA4DpCHA==
Message-ID: <sashiko-outbox-256849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 07/30] mount: Support MOVE_MOUNT_CLONE with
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
In-Reply-To: <20261208144501.1176622-8-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-8-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:10:30 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: bn94gyzfu5nj1ipc9j1i4cew8h3kskf3
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 8543340017
X-HE-Tag: 1796742634-499826
X-HE-Meta: U2FsdGVkX1+zzXnrB24Ba99f9T+PWZHcjjksYMnlMmXfjM0O/n1dl3a8xRxWH2AwJgVaiQbux4X07JvtQdz5jS0zGAfE+Qy+mlGGIMzv56QdOEGOaa6Ub3sKQ/4UostlfMPKAEFJ3xW8aBzKQq7VP84I8uf9T7GlzERCQPwpUtVMzT+TjcC0SjwVSj3XFh4Dy+aMpb1TrnXRZIUBikumoJs4ZhnNmKIXhyvk6CxWKtbDL+4SmCMJwVCKenES93w+xbXjXLJ8PCFijBIH9Vv4jEL9w69hz37WTtS0gyobNCSCt9V9EKvu4hqmJa2QD6/5JMUcWekNP9gsleX4jRDEeyyXmNVgq3qzApahhMRoUzTrTjtrhsIu5LGoCD79BU6DX3pYyZwnQpHEEzrvDvIF7Ic9RxFcGAtSzc9nQzdzKexJakmqWwyHZRiSB2+3TUPOkx2hnovve0xf0xusGIAwLLsYAyd/aVRnwcpj5VXGk76KQcBHNTHnHEiZwDl2kfaIapSGO3pDQguRWtGUiT2lpKrsDZ40H2jYpn0FiY2UsI5qx8M3eZZ/+/fQYmfufo4yuoeMghz2YOgpkPnS1Ez+Qznj8Icwzz6e7Wwn6wZ6Jaj25SNc0TvCRM0DUR86WNsotH0dM3VOmFTByPuQhzC1lYi3jMkJGZtBeWwX1Ob46jFk0j/X1UlYkbheRpFqHrvrrpsjgozCB6uvhHoFAAUZSDIBrjlTvJhDp8hAdrne/0jvfpQw9yyi557rWlyvcn4Pkfo2nCy3UfloLpq5O2lj3gir0cENvehCzLdJIAskO60wGB7qTYU9QDz2/t5GjvhqvERPvHHsLyZP6ZHcI/s11W7ZlRiYFZyEii5KeWRTuuVBcjd/lgO0YW+pNJlkTT23QnqEv1lQOVgEBn0akAS3KpY58DdwuKOO4Cw3o389Nb6hGUAlREOW5lH+vDpWXc8IuRRE8qPTUyBBSoXp7wi
 Tuma7aDf
 D/0PnC91TkKKZ47z/IqUAWxPUZdGGFh22uIiycLsDInKsVwHYGRzkGVnn6ylOMSGo73aG4GFFLvMf1N75V/T1Z0RsXdJCa/bLhoSwFYp5TxlmvIAOclxeZj5WvfcPejJUa7UQFbM13q8bIB1MlextLy7LquE3RvJarpy99h9k8HtJTyPjlGW/uuVPGqDba41vovPui/YqSm/7HFEs4kxtEN5MpD9RBOEVkxo6FFJeRxTNV0YWKPaXPj4Og0yjYaiYTuVNkbVq/TwW2tphbAHrEuzuBUJAGtj0kyxgryldAK5VZ3t9YBuUa86HE5MruIuHTn0sZ0Wez18ZV9MjXwji/kurlm4/AQBYH224Gi+qogiWvQSMAGUyA5Toksu/AcpGYkiEVtQTYVRlPo8nsZ/ylBwnO2uix2alYb4A8dUbqztReuVtYQURKveSPjUzHgrPzWQ4vkNjm71Fp3aaxcOoEpJAZhSlVvIl/UHBArqBSLCjexx3G1is/8j+rLBxh3X1a/lJwJEkIGT+jNTn1B3x9bzB8VEBr/fL3LFXYvqvancAcmiWV3ypE7nU2vfJhdec4PuySC2EkNTOsaBV0sZ2HHnofc+Gtr9grzloJ+5PgqbrHjGWETOdGwbLvTg6O6yZfcfilC7WLTT2ukYUzbuiCrwSyA1zQ+9z5WiiIekApem75IiSMHKbuuK204TW5VFjEtMiJJq4biPIibNrgVfVvEqFc9QVJfwCsudjoE4muLooWFSNKlATS2biPY+U0IjjWOW6a7sFWD12Rgyc/Wd7plJiTpn8yXtsyWIrsWgvT+F6jYWW2vBzr01r6d/gyde99VMvPhpH/kvBaVpMO9YbQjiaZiyQU6qPUdVRKzjZWtbwQ1wYnz7nTHB9Sz4puHoIG+1w41awobZC6YM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mount: missing MNT_LOCKED on propagated peers in
  attach_recursive_mnt()
- [Medium] mount: TOCTOU race in do_move_mount() allows unbindable mount
  on shared dest
- [Low] mount: inconsistent -EINVAL vs -ELOOP for nsfs loops in
  do_move_mount()
--

commit 4a3419e190aa2e446ec1e2e59eb418dd008a5c64
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS

This commit adds the MOVE_MOUNT_CLONE flag for move_mount() with
MOVE_MOUNT_T_MNTNS so callers can recursively clone a source path from
their current mount namespace directly into a target mount namespace file
descriptor.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index b1de3a7eda399..8ec9d82547f5e 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> @@ -3841,31 +3852,31 @@ static int do_move_mount(const struct path *old_p=
ath,

[ ... ]

>  	if (d_is_dir(new_path->dentry) !=3D d_is_dir(old_path->dentry))
>  		return -EINVAL;
> =20
> +	if (clone &&
> +	    (d_is_symlink(old_path->dentry) ||
> +	     mnt_ns_loop_target(old_path->dentry, target_mnt_ns)))
> +		return -EINVAL;

[Severity: Low]
Should mnt_ns_loop_target(old_path->dentry, target_mnt_ns) return -ELOOP
here rather than -EINVAL?

Later in do_move_mount(), check_for_nsfs_mounts() returns -ELOOP for the
same mnt_ns_loop_target() condition on cloned submounts and on non-clone
move_mount() calls.  Handling it separately keeps mount namespace loop
errors consistent between top-level and nested nsfs mounts.

[ ... ]

> @@ -3915,25 +3948,47 @@ static int do_move_mount(const struct path *old_p=
ath,

[ ... ]

> -	/*
> -	 * Don't move a mount tree containing unbindable mounts to a destination
> -	 * mount which is shared.
> -	 */
> -	if (IS_MNT_SHARED(mp.parent) && tree_contains_unbindable(old))
> +	/* A shared destination cannot receive an unbindable mount. */
> +	if (IS_MNT_SHARED(mp.parent) &&
> +	    (!clone || (copy_flags & CL_COPY_UNBINDABLE)) &&
> +	    tree_contains_unbindable(old, old_path->dentry, clone))
>  		return -EINVAL;
> +
> +	if (clone) {
> +		cloned =3D __do_loopback(old_path, true, copy_flags);
> +		if (IS_ERR(cloned))
> +			return PTR_ERR(cloned);
> +		old =3D cloned;
> +		if (beneath && old->overmount) {
> +			err =3D -EINVAL;
> +			goto out_cloned;
> +		}
> +	}

[Severity: Medium]
Can a concurrent rename() slip an MS_UNBINDABLE submount past
tree_contains_unbindable() and onto a shared destination?

LOCK_MOUNT_MAYBE_BENEATH() holds namespace_sem, but vfs_rename() on the
source filesystem does not take namespace_sem and allows renaming an
ancestor directory that contains a mountpoint.  When crossing user
namespaces (CL_COPY_UNBINDABLE is set), tree_contains_unbindable() checks
is_subdir() on the live source tree before __do_loopback() runs, and
copy_tree() re-evaluates is_subdir() afterwards:

CPU0                                CPU1
do_move_mount()
  tree_contains_unbindable()
    is_subdir(mp, root) -> false
                                    vfs_rename()
                                      moves ancestor of unbindable
                                      mount under old_path->dentry
  __do_loopback() -> copy_tree()
    is_subdir(mp, dentry) -> true
    clones unbindable submount
  attach_recursive_mnt()
    set_mnt_shared(p)               <-- clears T_UNBINDABLE

Because tree_contains_unbindable() is not re-checked on the detached
cloned tree, attach_recursive_mnt() runs set_mnt_shared() on every mount
in the clone, clearing T_UNBINDABLE and converting an MS_UNBINDABLE
submount into a shared, bindable mount.  Re-checking
tree_contains_unbindable() on cloned after __do_loopback() and jumping to
out_cloned closes the window.

[ ... ]

> -	return attach_recursive_mnt(old, &mp, src_user_ns);
> +	err =3D attach_recursive_mnt(old, &mp, src_user_ns);

[Severity: High]
Does attach_recursive_mnt() leave propagated peer copies unlocked when
attaching a cross-user-namespace mount onto a shared destination?

fs/namespace.c:attach_recursive_mnt() {
    ...
		if (child_user_ns !=3D user_ns || cross_child_src) {
			lock_mnt_tree(child);
			if (child =3D=3D source_mnt && cross_child_src &&
			    list_empty(&child->mnt_expire))
				child->mnt.mnt_flags |=3D MNT_LOCKED;
		}
    ...
}

lock_mnt_tree() only sets MNT_LOCKED on proper descendants (p !=3D mnt),
and clone_mnt() strips MNT_LOCKED from propagated copies.  Because the
root lock above is restricted to child =3D=3D source_mnt, a peer copy
propagated into another mount namespace owned by the same target user
namespace is left without MNT_LOCKED.

An unprivileged process in that peer mount namespace can unmount the
unlocked peer copy, which calls propagate_mount_unlock() and clears
MNT_LOCKED on source_mnt in target_mnt_ns, letting propagate_umount()
unmount it and bypassing the cross-user-namespace lock.  Setting
MNT_LOCKED for all tree_list entries with cross_child_src &&
list_empty(&child->mnt_expire) closes this bypass.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D7

