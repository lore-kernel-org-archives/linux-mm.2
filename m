Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 626D9606A31F
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:17:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S8h6luao
Received: by kanga.kvack.org (Postfix)
	id 560846B05B1; Mon,  7 Dec 2026 01:17:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5378F6B05B2; Mon,  7 Dec 2026 01:17:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 44DE86B05B3; Mon,  7 Dec 2026 01:17:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CA1326B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:17:40 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 5D7531A07A1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:17:40 +0000 (UTC)
X-FDA: 85516180680.13.D67F639
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id BFC814000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:17:38 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S8h6luao;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796624258;
	b=ZG6iy1xd4bJcxkgpdwjYtUq9y7dCAIsJcQsjWMbulcMWMwECBGnnJOAGvOFiaplHQxS8ke
	fyjl+kZny8IwsdXh+6DB5McMor9CXrmqdaRmThdnHEq113hLYc1GDuUnzduLU47ZKofsM/
	1QXk0RC+RUG6EVmXJHz7Ute+6zInD7Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796624258;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xcjQhgAFYsocbLdnjhPM0dzoJRh61CzOqKUcTH65NEg=;
	b=QRFo/GVBRtbv31is9QRF06TJGd/ZErKNx6SemNS21qcC7fhspSjCN1TKsAYjKaDQWR7chc
	fxwE64bQk6slKpImc89pkCMRTL8dFFA4SqnFZ2JZOZLybPNCULORRXc929AwfQX699horU
	w9srBVL1Z5iQO8dunJ+WVoctQbOVM5c=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S8h6luao;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4625E618CE;
	Mon,  7 Dec 2026 06:17:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D2DC1F00A11;
	Mon,  7 Dec 2026 06:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796624258;
	bh=xcjQhgAFYsocbLdnjhPM0dzoJRh61CzOqKUcTH65NEg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S8h6luaozCHe0TcAnYsSTInAszo96kuddMUcdBfeyXnldAmZiYG2E5KMDK+5ZRDew
	 Bj/L375N/ACPMKJ+kJ3cig9S4HFRzZDmkXEKXJcLx4Da/bY4ofzCfGRqY0lLkFZWVp
	 39UI+uQzepivovZlTXMZIiTZUTlLXhFqY5Scmsg4jKaad7zingduZ++QxThQUFjT27
	 5tCpaytWHZaebVbydSarW9bKxG+Vdas+Z8SK4Ypy/pUORQktYBfs3OhBvftnoTbvJC
	 ZI/ooS0dfGR6LYwpOPvWXyOBtCLZwY3eRtarXwRkyDgvRC30Rq9EBP8nBcEYo9JQ0w
	 sDg/oiSvl5/jw==
Message-ID: <sashiko-outbox-253390@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 05/29] mount: Support MOVE_MOUNT_T_MNTNS in
 move_mount()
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
In-Reply-To: <20261207044042.3902629-6-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-6-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:17:34 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: BFC814000B
X-Rspamd-Server: rspam03
X-Stat-Signature: tgonjimc4irdn4eqbzn684t64ey6jysx
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796624258-683132
X-HE-Meta: U2FsdGVkX1/w6oIU0CVbUwFcyi602Vh7duzzXuDjHMabyFCnv5sYqSVuGIT++2nW3lsg6DCX+2urg80ocZFtuEIznQ/rNdB8MBiyLTK3fxScbMMAPiztK3WaHFK+BjvVVw5VBaQmro57DwLj56PMiDjl/GdUge80Lno4mfTaCGxdRRSAT3Vgz9Rb54mFHjXzB8NCrP+bhPNOznH46pPzv5tXqBwKJTSkWdF3mRKhEK44tPPpTY5B+o+M/CHDfeugzN4MPsfZEPQb29qDEX5pU7T2xfRrAVNh/QnrAtEV18XBIKevt7nuKyNbAmVki6W8HaZoUu2/+w7rAq9Ad7grrBRmHmdoyRDWf94ZS6aSk6wsZNYo4mbxX/KZalwUSx8aS12g+WAYW00LLz4Kg+PK2vyzgCyiZQw/kbNfCZi4Y4VuVaUv1vlMrR0IglMbXjccBTk8tOLuDI5SP93WdKTIXUMeE830pXjO7EoymT09ho0Zz3jts09nzF3VX08UXHxL5j7HtzEay7+49Ghaau0piJryO2qeLGCYFcqLRAI4ZWUJwrjhvmw8cEDdzypHkg9Mjco4sXaMTxI9pGCC6Rmp+CKEoOsd3L8EOEl4Y+D4ng6ZoRkU6ulV7FvYix8NvcAcLHPzLdhq4U+0Wv3Sv1DGyNr033+WeuxlyXW585sR6yYCrgYF2b50lKfOQ5cn3Ac0uhlgfzKjvEozowHNzKWwdO1iBHHQAQ8IZx16GcO7f2t+5tnh9kNWITfsuyYYmCBNTT886a7ZJxVpza5nR26+HMzJ9t3KG8JB5K6KhmQsCsoLBnuEjyP32uFy+zPB5NCXidSc5e+tXv2r4PPC+rfUNMjRV+WbyC5GjF35xPutp3V515VQdQoZcH5xlDPEzY2vVjF4FnJky8p4shIPlQtIhONr8RMsMQmG7MbXxNchsd6s4VknQRqdau0lkd7RMXY2g8DG0xN3VySThVw4UTB
 ktLQIG+7
 WkC1eb33YfWvHefX4kw670DKqx4g3uIlCjQUs55re3MDVKz8zuOITUOFLtCgP743TWpJ4mh0CLQhuEoYIqAkP1TqDwjutNE60NwKke+MI3hGoBWL9KAI4nEGjvoUBq4ZQHtcbJ7JRuLv3Mjx7L6utpuagEWv+4/UoLAvBogXpSLstYspDWPMTf1QMTBper/8hja96UW9EdTOBJBXAcKLTTE2NMHr1j2p6DuxE2RbR1eNsNK6VMcAVoT6rBJtfKwvBv1/R8XGKjCZHt3svkSWusgIuOavMiL9qb2useJXPGHHB3Ce2czHBfHASAYDWAIOyjC3tOeQSUQpm8jMQri+DTComPZNiVWFWIwASCuKH4LKEuyavQ1FmBqWKsKcDp+5g+7ccbCtEy4Er+MohKgBfjOtBpVzuVs90TjaZdnIcP0ScTvwFF/zAYXbBwJxv5swOmfiHOjH8n3eJEgQFfJSUgJZLfIu9rB1mKcjlq37xbWTe3ULkIvzW/HzvyUWvHvkHhWqnM9Qo0azMCq+Kjzv0jUDGRHsUXS5B/8G5AkRihTYWiW0rHzVaHFnBhutC8RXBjZg3CokV3emmA27k0EJlJo+mjqPsYszYjYP4wzOAkhf1rHkO5OAJFvnpGyI4ncdE+CYJNCVYhYDFwuWfS/A1+NE7zj3KudYPIVyGIarFGWuSaXTMHVJWbXNl4lCSZrqXtmmD4wKCLIUZSagXQIv4hZ0lnJZ6r2KNGL3uKRp/L3ZAsRsy0U9M8L6K3iV2OIUV/Db7tCi9M1LMjb6p7uNd4GRzhUdgm7Ln1eQLM8Agn6taPxnt3o+yiXiMdvq9LHExdFEEyr7aAl0S7r4P0O56lrO/ZU3hcSwkUSoK7EH/7XRJ1agtDUEvyQwcp3ZlpUHnG1Dg6W0nSY0jDjbHfhRgBHZX6E9ypnpJLZwtveLRyf3WHWIMKu8u2fJXVA==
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
- [High] fs: attach_recursive_mnt() wrongly locks propagated secondary
  mount roots
- [Medium] fs: move_mount_mntns() bypasses chroot without CAP_SYS_CHROOT
  or fs->root
- [Low] fs: move_mount_mntns() returns -EINVAL instead of -EFAULT for
  NULL path
--

commit 87ff66651cb3ce223cba4b6229612d62a67b95c3
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Support MOVE_MOUNT_T_MNTNS in move_mount()

This commit adds the MOVE_MOUNT_T_MNTNS flag to move_mount() so callers
can attach detached anonymous mount trees directly into a target mount
namespace referenced by an nsfs file descriptor.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index 8039935db8d85..5c98b2c5c25a3 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> @@ -2725,11 +2742,22 @@ static int attach_recursive_mnt(struct mount *sou=
rce_mnt,
>  	hlist_add_head(&source_mnt->mnt_hash, &tree_list);
> =20
>  	hlist_for_each_entry_safe(child, n, &tree_list, mnt_hash) {
> +		struct user_namespace *child_user_ns =3D
> +			child->mnt_parent->mnt_ns->user_ns;
> +		bool cross_child_src =3D src_user_ns &&
> +				       !in_userns(child_user_ns, src_user_ns);
>  		struct mount *q;
> +
>  		hlist_del_init(&child->mnt_hash);
> -		/* Notice when we are propagating across user namespaces */
> -		if (child->mnt_parent->mnt_ns->user_ns !=3D user_ns)
> +		/*
> +		 * Notice when we are propagating or attaching a foreign
> +		 * source tree across user namespaces.
> +		 */
> +		if (child_user_ns !=3D user_ns || cross_child_src) {
>  			lock_mnt_tree(child);
> +			if (cross_child_src && list_empty(&child->mnt_expire))
> +				child->mnt.mnt_flags |=3D MNT_LOCKED;
> +		}

[Severity: High]
Should MNT_LOCKED be set on propagated secondary roots here, or only on
source_mnt itself?

do_move_mount() unconditionally sets src_user_ns =3D old->mnt_ns->user_ns
for MNT_TREE_MNTNS.  When a host process attaches a detached mount onto a
shared mount in an init_user_ns mount namespace that has a slave mount in
a child user namespace, cross_child_src is true for the propagated
secondary root child, so child receives MNT_LOCKED even though
lock_mnt_tree() deliberately leaves propagated roots unlocked (p !=3D mnt).

With MNT_LOCKED set on child, umount() and move_mount() on it fail with
-EINVAL inside the slave namespace.  Furthermore, if the master namespace
lazily unmounts the shared parent mount with MNT_DETACH,
propagate_mount_unlock() does not clear MNT_LOCKED on child, so trim_one()
and handle_locked() leave child permanently mounted and un-unmountable
until the slave mount namespace is destroyed.

[ ... ]

> +static int move_mount_mntns(int from_dfd, const char __user *from_pathna=
me,
> +			    int to_dfd, const char __user *to_pathname,
> +			    unsigned int flags, enum mnt_tree_flags_t mflags)
> +{
> +	struct path from_path __free(path_put) =3D {};
> +	struct path to_path __free(path_put) =3D {};
> +	struct mnt_namespace *target_mnt_ns;
> +	unsigned int lflags;
> +	struct ns_common *ns;
> +	bool is_root;
> +	int ret;
> +
> +	CLASS(filename_maybe_null, to_name)(to_pathname, AT_EMPTY_PATH);
> +	if (IS_ERR(to_name))
> +		return PTR_ERR(to_name);
> +	if (!to_name)
> +		return -EINVAL;

[Severity: Low]
Why is AT_EMPTY_PATH passed to filename_maybe_null() when move_mount()
forbids MOVE_MOUNT_T_EMPTY_PATH with MOVE_MOUNT_T_MNTNS?

Because getname_maybe_null() returns NULL before faulting when
AT_EMPTY_PATH is set, passing a NULL to_pathname returns -EINVAL instead
of -EFAULT, unlike standard move_mount() without MOVE_MOUNT_T_EMPTY_PATH
or other invalid user pointers.

[ ... ]

> +	target_mnt_ns =3D to_mnt_ns(ns);
> +	if (is_anon_ns(target_mnt_ns))
> +		return -EINVAL;
> +	if (!ns_capable(target_mnt_ns->user_ns, CAP_SYS_ADMIN))
> +		return -EPERM;
> +
> +	is_root =3D to_name->name[0] =3D=3D '/' && to_name->name[1] =3D=3D '\0';
> +	if (is_root) {
> +		if (flags & MOVE_MOUNT_BENEATH)
> +			return -EINVAL;
> +
> +		to_path.mnt =3D mntget(&target_mnt_ns->root->mnt);
> +		to_path.dentry =3D dget(target_mnt_ns->root->mnt.mnt_root);
> +		mflags |=3D MNT_TREE_MNTNS_INIT;
> +	} else {
> +		struct path mntns_root __free(path_put) =3D {};
> +
> +		if (to_name->name[0] =3D=3D '/')
> +			return -EINVAL;
> +
> +		ret =3D mnt_ns_get_root(target_mnt_ns, &mntns_root);
> +		if (ret)
> +			return ret;
> +
> +		lflags =3D LOOKUP_IN_ROOT;
> +		if (flags & MOVE_MOUNT_T_SYMLINKS)
> +			lflags |=3D LOOKUP_FOLLOW;
> +		if (flags & MOVE_MOUNT_T_AUTOMOUNTS)
> +			lflags |=3D LOOKUP_AUTOMOUNT;
> +		ret =3D filename_lookup(AT_FDCWD, to_name, lflags, &to_path,
> +				      &mntns_root);

[Severity: Medium]
Can a chrooted process without CAP_SYS_CHROOT use move_mount_mntns() to
resolve paths and mount outside its chroot?

move_mount_mntns() checks only CAP_SYS_ADMIN in target_mnt_ns->user_ns
and always resolves relative paths from mnt_ns_get_root(), even when
targeting current->nsproxy->mnt_ns.  In contrast, mntns_install() requires
CAP_SYS_CHROOT before resolving from mnt_ns->root, and
grab_requested_root() confines lookups in the caller's own mount namespace
to current->fs->root.

With an open mount namespace fd such as /proc/self/ns/mnt, a chrooted
process that retains CAP_SYS_ADMIN without CAP_SYS_CHROOT can probe
directories, trigger automounts, and attach detached mounts outside its
chroot jail.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D5

