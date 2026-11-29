Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19A81606A327
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 00:11:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JKsh+Sgx
Received: by kanga.kvack.org (Postfix)
	id 2B4716B05B1; Sat, 28 Nov 2026 19:11:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 264AF6B05B2; Sat, 28 Nov 2026 19:11:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17ADF6B05B3; Sat, 28 Nov 2026 19:11:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A26DD6B05B1
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 19:11:13 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id EF4D8407CB
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:11:12 +0000 (UTC)
X-FDA: 85486226784.22.9D1D638
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf01.hostedemail.com (Postfix) with ESMTP id 3CCC740003
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 00:11:11 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JKsh+Sgx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795911071;
	b=kujA2Hnovo4AQnOhOq7oXZyw/axqSvfSz3bcNCxBtOkdi4VXf19hvVUT7UwuZFH9Ak559s
	/mc9l4T1VQefGFAdgrHuAS021MS/n4y5t5pK5RWSE+SYIy+Up3trb/UqJGCnI816LJHemG
	TRH/I8AywWeelx04m/CtSqdntt4WNa0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795911071;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8T6m8x5OfcBAjrNh3r5xoitt1DJwqNhtz660bzbXerw=;
	b=7MOTbYULIbRHFK+bVIytkkwmB3lRGlmXHIJDX/KZQsfZDGS4jyCdyZ3BkKrNA9DfV+Ew5L
	/E/L49Wgs7oZHqifGlLUTp1hXvpTZzSryXfk5jPctBL3vO5bdd706gZ5VURYqdlG0AIwFY
	4oO/fV0BtoXy736/odmfvzqtmmjliwM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=JKsh+Sgx;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6AC7E42DC2;
	Sun, 29 Nov 2026 00:11:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF1D61F000C1;
	Sun, 29 Nov 2026 00:11:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795911070;
	bh=8T6m8x5OfcBAjrNh3r5xoitt1DJwqNhtz660bzbXerw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JKsh+Sgx2kUginiZ0eACv4ffq6uI6xlYSOyGQsaz2OA+HIwTfIPonsiIq/ObFFsod
	 hrArhPtqFX3wiGUggArjwbGTn5k73aKaQaI5GlYkdY3qW/l2/OmMMQq2x5La48gikd
	 afW3ar2Af1H/Q+rQ/IS8dASk3kzsIqkzAOqIiohvIrDVRMw+fiLDiRA4Om0XNHk9Dv
	 8VCHtMd18rRfBSW8pvY8u+UT8uOAIa3JZf1XWj4A4YC07/6GplE3KI/mTYk0XW3J+I
	 W06i/8+AuIjGeL6YE6jySadH9TzByOkXTWLuTR97an2/Zk0WowtacG4vryi+q2TnFV
	 HftrmNTlGTBPg==
Message-ID: <sashiko-outbox-239173@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v8 09/29] apparmor: Mediate MOVE_MOUNT_CLONE as
 recursive bind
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
In-Reply-To: <20261128235808.2369970-10-jarkko@kernel.org>
References: <20261128235808.2369970-1-jarkko@kernel.org>
 <20261128235808.2369970-10-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 29 Nov 2026 00:11:08 +0000
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 3CCC740003
X-Stat-Signature: jrm5mprquohzskqobx3imrwajbbt6mmk
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795911071-145545
X-HE-Meta: U2FsdGVkX18U+oFkVcOhpTbLW9NgFGM5M2nkDFwQICagJC8z8520YqPZ+ie+20nAU53aoAE+YW7hZwUrBeRgUvmbpoLX0HTa4Fsge3jlJ8uaQ5YNoR2bMahJcF4blWzEfO1qQwhLHGNzx7WZdZwcdj0i3V+ntwY6JnvtZrqGicrqq9nhbQ12ylCbCc2St71if/KJouffhGy+9zEx60+kNDfqrq7PCChCZapp7tW7/CdTy/ihb3fy0iT9WOQ6cjXLgbPaawb1LThO+YnGzSRUVnvGSPcezWOfXqLjSsnJRrWTSABqw22K3w2v5kCqwh2AE5iKaGVgLaunVfuU9jLbPNPs8J7pfmCA/LD+47uJY4W4uITLECyerjAgk7xbnXTTUxiv2pCGQ6uATbDbGtbxmsPzq0pKFYvYWu583o2VrRmBodq0N/l7uZAxPzZdKMw/0TGdE9Vxi2IMaDHyD9dYyVB1yOdMR/64v7b0F50WNy6qmLpiiSKS00NYsh7eJGdEf85g2LN62w0nsdGERU+Azhy74uc3FH90DxKWrCpYZFwL0Sc00n6L0FWI0oGspQmncxw4mtS9GynbceHLdYYcvzCNkTgWkm+mi+5CpCX/fmmR+RC9BcW6TLqhcKL1YGXXcJB2CtWyantwBVBDxkqvpVzkU099Bb7NsbkAdAYwUqbEGOMqze941KxqZ1zcb0aJUVuxL7WBS+XI1GFs5MC3p6r8n7KCYrOkO6z/2sThaIrbvgpLeU1bus7AzjgPRfgWI8lYgc2cNzX3hvAHY12UXlxZrUoYjoJB1o5w7C1bJhZYj/vS110hWV/UoUirWWoprkjKOAlnfGhrjgJI6yRt+injs3fLJo8J+vo7FWUCfUwW5l28UI3yBhLn4ivanICxjmmxWY3v2yhXzqIUeB/22mJbKHyAWruEsaxHbOyxE77DV4lcRXMIUh1qAC/Ppjig3FwkdcG/VSRo0w5CXHa
 W/sd+yzA
 zbF2vWFimRgf4iF2Rz+aDf/IsCAMqJmOEmhiGkiKUwZAz43aQy7pEPLZFqypLiYy5bultvPgvf8DgUbYabqBrXb0LeLDYc59YBpdWCsxEXSkn6rXssPYc8OFudgBpwphnJTE4G14X9gVNlcGbgQmCH0ULg4qD4JaAqrsvuWmMwAFLx+TfpTE5Avldd7HwcOdQX4GQdkzKEn75Wd8kED5KLBsHLDk2kD3GPTuDfPQuQ5IUHgiEE8fQJ+Pcm5rm9mtfuU3NW8Ko7A4SXRsbxXWw308iySDG0pUCT3gHTELs7yWuf1n6GwtvcsAj+atNoxLhs9HJECIFJhrdCYzS8N6F39rxzK6MpkEPpMZG1YY81T6CnzOouKfdkLqkoUtWxjCeGIL8h06KcwPTR9horwbWmap9GyCZbcMd8blA8GjcqbkoVs6dhjlajv7PahrkYoWiWelabGdyEJ5VidGOvlChNYA11nfKPbrBrjSxFyC0rhZwQvSn54xW3Tnky7mYfFih7JXyaIBjpn7/Ng/BUb0p573YGQbGza2oy1Jtwze9HIifISjc6gOVQOoyiImSQ5i9hXzLzFGoIma99qUBsNKa1gy4buneLUqk0NO6d4cg0dYEHtXhI3rbCH0HO/HrN8v5xAHbhATyWOjY4y2yvuxUeg7uDjlsSaeJOApjJn1OQbbCvXupSKYC8h8AS5p7pXcalCyfBqzGlzTvuiAOduMz9+kVxBg7qTdxLU1euYkAJ5Uw+XRdCVmvFssbIEL0hgNXT/4m35vOIgeqOrvs6m+DR7U1lll980GcWTUmsf0rCJF847xvk3Oin5kKVrw14ftUf4X/T2n/O42ZWiThYndFuJefEWWYbKkG9dCVJ6m8NTdxVCIdt8S9nmFUjCP/qRGuMNvJ1AJWNfnXGEnqPCgZIB5wWUcTUwyuZ8L4cUYSPh9zZZdYSXiXkDc1sw==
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
- [High] apparmor: aa_move_mount() fails with -EACCES on foreign
  target_mnt_ns to_path
--

commit 0fe740e3c444486594296da1a53a300752de0fc2
Author: Jarkko Sakkinen <jarkko@kernel.org>

apparmor: Mediate MOVE_MOUNT_CLONE as recursive bind

This commit passes move_mount() flags through aa_move_mount() and maps
MOVE_MOUNT_CLONE to MS_BIND | MS_REC while keeping from_path so AppArmor
checks both source and destination paths against recursive bind rules.

> diff --git a/security/apparmor/mount.c b/security/apparmor/mount.c
> index 4ed7b9136bebf..8d3db6bfdfb61 100644
> --- a/security/apparmor/mount.c
> +++ b/security/apparmor/mount.c
> @@ -423,13 +423,15 @@ int aa_mount_change_type(const struct cred *subj_cr=
ed,
> =20
>  int aa_move_mount(const struct cred *subj_cred,
>  		  struct aa_label *label, const struct path *from_path,
> -		  const struct path *to_path)
> +		  const struct path *to_path, unsigned int flags)
>  {
>  	struct aa_profile *profile;
>  	char *to_buffer =3D NULL, *from_buffer =3D NULL;
> +	unsigned long mnt_flags =3D (flags & MOVE_MOUNT_CLONE) ?
> +				  (MS_BIND | MS_REC) : MS_MOVE;
>  	int error;
>  	DEFINE_AUDIT_MOUNT(ad, OP_MOUNT, subj_cred);
> -	ad.mnt.flags =3D MS_MOVE;
> +	ad.mnt.flags =3D mnt_flags;
> =20
>  	AA_BUG(!label);
>  	AA_BUG(!from_path);
> @@ -441,12 +443,12 @@ int aa_move_mount(const struct cred *subj_cred,
>  	if (!to_buffer || !from_buffer)
>  		goto out;
> =20
> -	if (!our_mnt(from_path->mnt))
> +	if (!(flags & MOVE_MOUNT_CLONE) && !our_mnt(from_path->mnt))
>  		/* moving a mount detached from the namespace */
>  		from_path =3D NULL;
>  	error =3D fn_for_each(label, profile,
>  			match_mnt(profile, to_path, to_buffer, from_path,
> -				  from_buffer, NULL, MS_MOVE, NULL, false,
> +				  from_buffer, NULL, mnt_flags, NULL, false,
>  				  &ad));

[Severity: High]
Does match_mnt() fail with -EACCES on to_path for every valid
MOVE_MOUNT_CLONE call when the profile does not set attach_disconnected?

move_mount() only allows MOVE_MOUNT_CLONE together with
MOVE_MOUNT_T_MNTNS, where move_mount_mntns() resolves to_path in
target_mnt_ns, and do_move_mount() requires from_path to be in the
caller's mount namespace while target_mnt_ns is a different mount
namespace:

fs/namespace.c:do_move_mount() {
    ...
		case MNT_TREE_CLONE:
			if (!check_mnt(old) || old->mnt_ns =3D=3D target_mnt_ns ||
			    (old->mnt.mnt_sb->s_flags & SB_NOUSER))
				return -EINVAL;
    ...
}

Because to_path->mnt belongs to target_mnt_ns, our_mnt(to_path->mnt) is
always false in match_mnt() -> match_mnt_path_str() -> aa_path_name() ->
d_namespace_path().  Without PATH_CONNECT_PATH, disconnect() returns
-EACCES ("Failed name lookup - disconnected path") and
match_mnt_path_str() aborts via aa_audit_perm_error() before
do_match_mnt() is ever reached to evaluate recursive bind rules.

Also, because a valid MOVE_MOUNT_CLONE requires check_mnt(old),
our_mnt(from_path->mnt) is already true for valid calls, so gating
!our_mnt(from_path->mnt) with !(flags & MOVE_MOUNT_CLONE) only changes
behavior for invalid detached or foreign source mounts that
do_move_mount() will reject with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261128235808.2369=
970-1-jarkko@kernel.org?part=3D9

