Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8BA65606A683
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 05:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cd7WvD2P
Received: by kanga.kvack.org (Postfix)
	id 986CC6B05B9; Mon,  7 Dec 2026 00:29:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 95D326B05BC; Mon,  7 Dec 2026 00:29:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 89A0B6B05C0; Mon,  7 Dec 2026 00:29:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 14D596B05B9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 00:29:36 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A1D741A081D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:29:35 +0000 (UTC)
X-FDA: 85516059510.26.256E5D0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id 0A3CC40003
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 05:29:33 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cd7WvD2P;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796621374;
	b=JF6W1aXt8prp3RM+HrekfXpzedWvvHl+KqSpYWRxJEqmOTPaFKe2nJHxN2fRd9vtIldALq
	GTtAG7YQVuqaEJeP74SR2swcNr5n9+WQoFwO+vnBR8bkBjSZ2xrmWH6JEGMdRBOocGE0F8
	xuM1tloHrc2khFyJTOJbxiLkCHd76Xw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796621374;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=69ZKR0ag2UxGQfAtTdugkZg/BHnLQEInrP3SJtbTtZ0=;
	b=z0fBx9mTGtZ9Vw+EhlpaRYj3v5IGtSzjPbfde47RnwmxwoQpZQhnGpyPDfHGaEEH37UGfZ
	V1KRanf6U8lo4lV1PKvdKke15qGO0FKx+ococ5W1aOU+8crO9l8V0FGOQvH4nFTdR1LnuB
	srevOeuvhSwqJfh8SaLkvxlP7GxDhKo=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cd7WvD2P;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9D3A960E46;
	Mon,  7 Dec 2026 05:29:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 14C5D1F0093B;
	Mon,  7 Dec 2026 05:29:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796621373;
	bh=69ZKR0ag2UxGQfAtTdugkZg/BHnLQEInrP3SJtbTtZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cd7WvD2P9eH96uMORZMOsQVrontFT+URqi+pkx0nFDuGJNP2MWq1C7wPIJlFuZj9V
	 R8hbrzwT9o7Q9vhoLwBWk/YcbldttZofe+aJmVm9e82ZVxqfu9c729nt0TFBgg42Oj
	 JOqknUGSiS1jfeKoPaQKWk0NlWtbzBie6Ci9M0SUeA9Akc56e6TFDVdoNiOO2mOMxt
	 f4//zny0LxGtifx5g8NKvI6ufpJF5k853xhDvxHkJfW89wHNIxFH+m+1eNFmChXbcT
	 xQCUA7pksjnY846jQuIX1ZUvaSP6UiVpWUIgiXwnL9CCoUd1aToMUjymUdKuSbDOUH
	 2kEOnuIxFpppg==
Message-ID: <sashiko-outbox-253360@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 03/29] mount: Add mnt_ns_get_root()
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
In-Reply-To: <20261207044042.3902629-4-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-4-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 05:29:30 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 0A3CC40003
X-Rspam-User:
X-Stat-Signature: 3zcr1w1ue5erhc9hipwcuwfxsnc1y7ae
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796621373-478909
X-HE-Meta: U2FsdGVkX19nicrr3W49f6j33XKlTHrmz7urGtN243XwRHwJwgV4+UYmw1audvk9OkcQstuRr+LTogjQQm1CFLa/gFHjVQ4O/5K0LpztGbmJGdB24r7wW8of5QZlt/lK8Ej7N5CLmR0aCYS8MNMXULaKwycVAgKtVEdAxQsHp91sOwDr4u1M989pYfKdoP6OfMdKEBoWs/XmIOGtHrBdkLhn+z2IFEafOmqUTgSI/jVJxTqjjiquMfCT0XQx8fslK9bYMGUXDO96iWXeUvZtmPGkOXB9Hr41N7AGvNddeSye+fDBNKQNRyUAtcu+3K3hs+Rxzpj28sGFtioFvEVC44rB2YRGXk/MQ1yj42WQfFAtIgAROns7E9jSZKgS/n91Uza2zWuko33PyMja8loNA3OULfouXiN6wGkFPnxCnf2e+/kZ9sN/dUfjHu+5zGc0Davy4XJgrmn4/CXYslOd7x4lXdMS0hQh9heD0i5CwYb1A3L22nvseaMuvSbBL2ISVvaQTLgyMs+M5qu3kWI7Rf0j5gQbnwYm1uppz99Rl2zWEI8OCLjSDROs8Ndk4VxRfzCcqqBI9QCx438mDHUZH6epYfjTKBkJF4oqLOQsj29BVdmOXmtbKEIseSgp08UMike2HLsbFF7EkMmRw857brnruY+zez9tV4NEXOOE8hTMhbOLkZHE7ROC0tgLPaZYodevN7rXgGtAwbI7PLMETUaG4wxHEDwuDaL6wl7FO4WZ0Nqk0ZTi8/I3lgT6nq3H+3w2c+eRjpRvLZ7ZnwzOKjfdWcs+qF4zhnX2MJ0NBInptuECOiZvsTSfvLvUhRetlkqiJWA4wc9A1YhyvGJ3SIVRdMpDJAaeEh+jtwOeA8gcb2RRazzFw/iSK46bu9VQ+AWbuavIkmwgLyuop9eqHopZwfptdvTIQ5kXRtrvxxluW9/TrbU6zta2b3wUlIu4VB/od5njfenoTfXFjJD
 YyRWNoy2
 P3vKkFB6ETzpRP0Mb2C7M8qnR0tqpiC/ncD8ZoFE8Sc0lOwgpneSGaDbhA1UyFHW1rTZiXvhN9b1jjmzv+ygThf4jSAOoj311OPsqqOoMa1xrXIUtLSbb5G8V4bUSLmWXfCgYHcEx1Dc4tSnXAkRzelx4Lg9iFJt70+o1Gcv6nQzv9wNLFVh51QtDASL2xlShX/KNCPgvSFDau6fHKJPX9zJ9EPAvL59aoMVjSK5QXKuY/OzdUgOqxsbq24MEtGxC/rtnneqkT6AdOGjLjU/p3vNeqOQP434NDpLEn/QFrIUI9DcJeyUWPNcKtJKSSym7Vl+QNY4QB5DVKoa9EvNo4spbIC3ukOsCdJhyYk/8eCuwHOaetbvrvK7+HmbIlcTCeJ5LjXB973Aae8qNMMvlmdfWstsWTYLx0EMeBJCpGGSMf/nA1ycEs5y8ISTF9KHxbqaArdKLx4EbdJnaLWP2sBVRHr9W7OcsHS5kD7BbO0f2ulsp2bZJFox6qbsJcH9to9A9tROWnaiiyvEzWgsOmBgNARmEvQQfVLfvWquIsmgcsatTTgX3hh8HNf7CnnOBehHdO3eQBsZEmSeLb3no6luwlnLkorgvgBtf9p1iEtZrUqORv9Zf9AnwHy5/a22rE33E4udRDgjQSZ27xVA+8u69BCXoywh8qdsPBqayXt5UUpnje73lLhrsOhNlpZ4TzswKFDy+g423lmlgA3WcWCTUhkdWUMpg20w+oTYCzi9UXkG52fstk0Kx3+WrIFD299PbcliG2DwFfgX/kbwgctgZwW3homEIicKbg5VITRsX49QvOFQyhLkHsu2Mn1W/5fC3SN6lrC647OfPRMG0S+LFQiZjvPIhuJIOzF/rsjJKe+gf8aOBeDWtAv6mbHQY/eUaSSns7lqQS46CJBAO4iUJFQV6umZvGLr3V4+DCxvsA6+Ac0mGUvODWg==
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
- [Medium] mount: mnt_ns_get_root() can return knullfs cover on
  concurrent unmount
--

commit df0fb427619d94b7350dbc9c8697379ae13812a6
Author: Jarkko Sakkinen <jarkko@kernel.org>

mount: Add mnt_ns_get_root()

This commit adds mnt_ns_get_root() to resolve the live root path of a
mount namespace via vfs_path_lookup() from mnt_ns->root, returning
-ENOENT if nothing is mounted over the initial root.

> diff --git a/fs/namespace.c b/fs/namespace.c
> index aecd05ac01705..e762174ea2e13 100644
> --- a/fs/namespace.c
> +++ b/fs/namespace.c
> @@ -6708,6 +6708,34 @@ static void mntns_put(struct ns_common *ns)
[ ... ]
> +int mnt_ns_get_root(struct mnt_namespace *mnt_ns, struct path *root)
> +{
> +	int err;
> +
> +	err =3D vfs_path_lookup(mnt_ns->root->mnt.mnt_root, &mnt_ns->root->mnt,
> +			      "/", LOOKUP_DOWN, root);
> +	if (err)
> +		return err;
> +	if (root->mnt =3D=3D &mnt_ns->root->mnt) {
> +		path_put(root);
> +		*root =3D (struct path){};
> +		return -ENOENT;
> +	}
> +	return 0;
> +}

[Severity: Medium]
Can mnt_ns_get_root() return the internal knullfs cover mount here instead
of -ENOENT or the live root?

When vfs_path_lookup() falls back to ref-walk, __traverse_mounts() runs
each lookup_mnt() step without holding mount_lock across iterations.  With
a stack M0 -> M1 -> M2 over mnt_ns->root (M0 on empty directory D0, M1 on
D0 with root D1, M2 on D1), a concurrent rmdir can leave a cover on M1:

CPU0                                CPU1
mnt_ns_get_root()
  vfs_path_lookup(..., LOOKUP_DOWN)
    __traverse_mounts()
      step mnt_ns->root -> M0 -> M1
      (path =3D {M1, D1})
                                    vfs_rmdir(D0)
                                      __detach_mounts(D0)
                                        umount_tree(M1, UMOUNT_COVER)
                                          M1, M2 marked MNT_UMOUNT
                                          leave_cover(M2) on M1->mnt_covers
      lookup_mnt({M1, D1})
        __lookup_mnt() -> knullfs   <-- returns internal cover
  root->mnt !=3D &mnt_ns->root->mnt
  return 0 with root =3D knullfs

Because __lookup_mnt() returns knullfs when it hits a cover in mnt_covers
on an unmounted mount, __traverse_mounts() stops there and
vfs_path_lookup() returns 0.  The equality check against &mnt_ns->root->mnt
misses it and returns 0 with root set to the read-only internal nullfs.

In clone3(CLONE_INTO_RUNFD) (commit "fork: Support CLONE_INTO_RUNFD in
clone3()"), this installs knullfs as the new child's root and pwd,
stranding the process in an empty read-only mount where every lookup fails
with -ENOENT.

Resolving topmost_overmount(mnt_ns->root) under guard(mount_locked_reader)(=
),
as current_chrooted() does, would avoid stepping into knullfs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D3

