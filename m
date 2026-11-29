Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D86A1606A321
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 00:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HEUXOmMF
Received: by kanga.kvack.org (Postfix)
	id D88306B05B1; Sat, 28 Nov 2026 19:28:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D37D06B05B2; Sat, 28 Nov 2026 19:28:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C279D6B05B3; Sat, 28 Nov 2026 19:28:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 91E1E6B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:28:14 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id F2070807F4
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:28:13 +0000 (UTC)
X-FDA: 85486269666.13.E9D6023
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 47253C0003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:28:12 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HEUXOmMF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795912092;
	b=gCzr7V/PXs9/HFQRZGM23TJtx612GEZO9C8qzd9ucBOas3fR5K3iculIfSLy63h1fGStyE
	mJNJnZkzo2NKX3MEqH92uMDQIe0XKtJeOiJoHoJNxVyHtgoOYF5gXqDvpYvR39UbxUm+EC
	bWALmsVLEtSj+VIQqq4lu/RMHn22dvg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795912092;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=68ZrrXp9LTUlXDDezLUtddhU27+VEeyGo8xIG15K2Gk=;
	b=f7s1NXVH6KgSChwWy2pzhU/qJpXwt63FAmsf1OBgIvSwmUbrYhnjzHE6380wz0y+3r/lTw
	P1gpMgVH4uwDgcxHYZpBI5mpGp/qBJFY7mtAT59YtURg62H1Cf0xKNXROgnGg4GXAwlTsI
	JSJLpMpNWboKk+2ElZUZ+wDo2Nf5pok=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HEUXOmMF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7501340A7C;
	Sun, 29 Nov 2026 00:28:11 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E11111F000C1;
	Sun, 29 Nov 2026 00:28:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795912091;
	bh=68ZrrXp9LTUlXDDezLUtddhU27+VEeyGo8xIG15K2Gk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HEUXOmMFSVPQEm7qyDxVuZXdhUMP+HO5IiMJ0CclbEPQvtDk8ZotzV3qE+C//ej+W
	 bzJpKMCQfJ4iE8ikY+1ZgDe9kcSwG/e8Phw5OpYvj4h6uCFpnOyIjanFaNgDZgzrIU
	 +vH7sh8ChRHJpgmJ9GVV5Pm3Wrur7pacRFpcz0lhsv4Rm0IpnOdBjOWVevwvHvYfc9
	 +eQS1dkhKAT0HPOGQKp7oFNqk562tFPBduHBrvrYs4lVfPwpQKgq1/34B/adKzDh5I
	 rEzxwlaJSdOjyI0WToCOsK2+lu/xos5hv6d+ItG2891XA4Yxdc0iHLplVH0T7aUyk2
	 B3w8kjukhc6+Q==
Message-ID: <sashiko-outbox-239193@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v8 08/29] mount: Support MOVE_MOUNT_CLONE with
 MOVE_MOUNT_T_MNTNS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jarkko Sakkinen" <jarkko@kernel.org>
Cc: bpf@vger.kernel.org, linux-mm@kvack.org, linux-security-module@vger.kernel.org, "Aleksa
 Sarai" <aleksa@amutable.com>, "Alexander Mikhalitsyn" <alex@amutable.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Andy Lutomirski" <luto@amacapital.net>, "Arnd
 Bergmann" <arnd@arndb.de>, "Christian Brauner" <brauner@kernel.org>, "David
 Howells" <dhowells@redhat.com>, "Eric Biggers" <ebiggers@kernel.org>, "Georgia
 Garcia" <georgia.garcia@canonical.com>, "Giuseppe Scrivano" <giuseppe@scrivano.org>, "Hugh
 Dickins" <hughd@google.com>, "James Morris" <jmorris@namei.org>, "Jan Kara" <jack@suse.cz>, "Jeff
 Layton" <jlayton@kernel.org>, "John Johansen" <john.johansen@canonical.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Josef Bacik" <josef@toxicpanda.com>, "Kees Cook" <kees@kernel.org>, "KP
 Singh" <kpsingh@kernel.org>, "Lennart Poettering" <lennart@poettering.net>, "Matt
 Bobrowski" <matt@bobrowski.net>, =?utf-8?b?TWlja2HDq2wgU2FsYcO8bg==?= <mic@digikod.net>, "Neal
 Gompa" <neal@gompa.dev>, "Oleg Nesterov" <oleg@redhat.com>, "Paul Moore" <paul@paul-moore.com>, "Pavel
 Tikhomirov" <ptikhomirov@virtuozzo.com>, "Serge Hallyn" <sergeh@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Stephen Smalley" <stephen.smalley.work@gmail.com>, "Zygmunt
 Krynicki" <zygmunt.krynicki@canonical.com>
In-Reply-To: <20261128235808.2369970-9-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
 <20261128235808.2369970-9-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 00:28:09 +0000
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: 47253C0003
X-Stat-Signature: wtj3jfr6op188cae6m6bw6xybw9mscwx
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1795912092-360629
X-HE-Meta: U2FsdGVkX18vIyOLyRcvte03aDJ0f2RwEudCMjqlIuuzI7DVk/UC5mTyqSHMlqkoeAS0C0FDzItne5jssIJ0nJ7JQrEMzRnAUaAc+puUNqUb/iUhS5wsHcaO0Z5TGDAXFYz9KSGAWTJsAzjtVJ/XjIcirWvC0EMlqB47e/cmtTYkUb7+2oNLR9SYPzKLZyohFSkr2udjttrVO8n/n/vmb8iFw0xfGRubAQj17nmd/X4aCIYf2swo3flMpKFbq6173TORHg6TUDrsJEMIJjKdpNUuNpjLSNpSlipz6FJyTePMCRndoqeX80HpkM1wZ/iG2vbIvuMlOl5n6tV0QUuq9zKGGNNCaoyoIfYQxgPMaCHmRTlBVQ1ehaSD0jXbdC/0uOO8MC7yeK7rhv0hKiEBBfwZ4MEtsXgZy2LcVUXrkCC5sPWEL/lJg9sGZzulgkm8XmGqiR2+nXnjeFWxRtijt1IfJ5ONBV0J7AUGykewktjmXSrH4DShQtLfqXA05ta6rQbTwlFgV9FPhEhJQyZWI9qm82I5hHsbpCbO8U+X1yQF/pbgfVrhpv1VoM2guCHkOVHJ2E6aiBU9Bm+rhaQhi2P8PI2SKfc22x2axjBwQ4U9BqZ2ko9AtGxw8eNU2lsECJfRm97rRrucNpW2Kq7fQOXPuVMWurFFHcv9Cpo2bdk6lIKeZleRPFviIfDnNJyvpMFznehcAvt/+5yqI9b4lfxE+9dSBmdqsIpD+Ljk8JX5UYCX6aEogT9AEW/RWtx97UFZErKxRxF5+xyzmmfPyx1E6pJlxWU6AafiZ85IdvN7ba8end/4ZV3qtbLuxrhob5iRikoE6FD2JqYmhepU+BXqnPN/VO+RcikISvIwskaq4scUnBLkdy8ZBhOQ+yK9oma7kepRdZROBCITNx2vthdNkXzOgFDdtcH3bsR5n8Ybu1+NJj4QHBoi7QOkAStsYZZ3QzibJR42y2dAetE
 /WOOD1pb
 neztfGUNphqushaMsbnJjl4n1HoA0HopgE8LfjL8xUoz4Ae/b6SaoHvstbnm1zccTMOszHcrykhQs7H+d0iqufFRrAFiudYfJwm6D/VvzH0YytWZcg4f2sGZtMD/HVVTeEGG50NxkY8BaUEq1d6Y7fnN92khvZ4M9OhF0kYRj9OZnECnLhEzoLgY/bGvaWhR0tivruVTbYLL/OlTTj7gWVA2Oma0Urdc7XRML2Re6BXOqQnzBknCsSu8R85h6ZjS9e5MzMKzA3py2wFEs79+3SIrkPzTj3NMGd3IbUWRhgyfjhxvWpZhEuCh/FFOnBF+e9lO/qfgwiyLKgLskpv5iQoOGLjA/8dAgUBCjbnbxS+uHn+sE8rSUlfeJkTSitJ2MPz4LwPLrjp2XQV7Fs+mKnhBSdQOmvu+/Og/+COz4AA9h3ZvVnzKq3UOiX+CKpPi0v4uhTZwuRlDkqsuJ6MTJFDRET8aBGuGKEU+7cXMlYlv4u10PhcdjGM+ME9/9MFuJtqnb29O7lOJy7oUQEhI7GyC4RHzYOGl40xmho4amTj5ni0wcoBnZlt8WEvGm1pE1QBEXtuHizEBwWoPWGjO+cRbYxExRwHru7dwwZMrhugTlvGWYr7oG7FgV/LXl20A8nEVTvWjMJY32ogJ4xFIYUpF7oDkmduOzt+rmWFxC5RTYxI1zCmJrs3CJ3d2rDUARYEltWtxVrNvISBBd6PNOV2zAihZ3+2sUcAKQQNA9hX3AJ5xBNXeLpOFsaaBigrMEA1DuY6l7vsn1e5c6OU2U4UZcgJ6QVxyCbC/sHCV3eXtw7Tso6kZjMfRuFi8gT0eOY5QFA4LhCT9jNd6OKmSU5OgCTKb48/yA4l8ppL/EJYI7ukCQP0i3u4r9CXxFedVipFyMUrxGVgqUefTpM1fdyV4OFqr4mvD3mb8KlBvA/y1XDZNrV8yc1yezrg==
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
- [High] mount: missing CL_LOCK_SOURCE in do_move_mount() cross-userns
  clone
--

commit 0d1d8da112faced6c7bc49b0fc725fadd1aaab58
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Support MOVE_MOUNT_CLONE with MOVE_MOUNT_T_MNTNS

This commit adds MOVE_MOUNT_CLONE for use with MOVE_MOUNT_T_MNTNS so
move_mount() can recursively loopback-clone a path from the caller's mount
namespace directly into a target mount namespace file descriptor.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index fadc4c3b1fb2a..e60c589ae0152 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c

[ ... ]

> @@ -3847,6 +3845,36 @@ static int do_move_mount(const struct path *old_pa=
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
> +			src_user_ns =3D old->mnt_ns->user_ns;
> +			copy_flags =3D (target_mnt_ns->user_ns !=3D src_user_ns) ?
> +				     (CL_SLAVE | CL_COPY_UNBINDABLE) :
> +				     CL_COPY_MNT_NS_FILE;
> +			cloned =3D __do_loopback(old_path, true, copy_flags);

[Severity: High]
Should copy_flags include CL_LOCK_SOURCE and test
!in_userns(target_mnt_ns->user_ns, src_user_ns) when cloning across user
namespaces?

Native non-expiring submounts in old->mnt_ns do not have MNT_LOCKED set
before attach_recursive_mnt() runs:

fs/namespace.c:copy_tree() {
    ...
			bool src_locked =3D (src_mnt->mnt.mnt_flags & MNT_LOCKED) ||
					  ((flag & CL_LOCK_SOURCE) &&
					   list_empty(&src_mnt->mnt_expire));
    ...
			if (!(flag & CL_COPY_MNT_NS_FILE) &&
			    is_mnt_ns_file(src_mnt->mnt.mnt_root)) {
				if (src_locked) {
					/* Both a mount namespace file and locked. */
					dst_mnt =3D ERR_PTR(-EPERM);
					goto out;
				}
				src_mnt =3D skip_mnt_tree(src_mnt);
				continue;
			}
    ...
}

Without CL_LOCK_SOURCE, copy_tree() sees src_locked as false and skips any
nsfs submount and its overmounts via skip_mnt_tree() instead of returning
-EPERM, exposing underlying files or directories covered in the source
mount namespace.

In addition, when target_mnt_ns->user_ns is an ancestor of src_user_ns,
checking target_mnt_ns->user_ns !=3D src_user_ns passes CL_COPY_UNBINDABLE
even though attach_recursive_mnt() computes
cross_src =3D !in_userns(ns->user_ns, src_user_ns) as false, leaving copied
unbindable submounts unlocked and causing attachment onto a shared
destination mount to fail with -EINVAL in tree_contains_unbindable().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128235808.2369=
970-1-jarkko@kernel.org?part=3D8

