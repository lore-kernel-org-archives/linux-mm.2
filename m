Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE9F6606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 11:33:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=an7XK/Lb
Received: by kanga.kvack.org (Postfix)
	id 4EAB06B00EF; Mon,  7 Dec 2026 06:33:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49B9B6B05B0; Mon,  7 Dec 2026 06:33:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 389B96B05B1; Mon,  7 Dec 2026 06:33:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 100996B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:33:47 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A016B1C42ED
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:33:46 +0000 (UTC)
X-FDA: 85516977252.15.85037C5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf19.hostedemail.com (Postfix) with ESMTP id 0F3691A0012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 11:33:44 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="an7XK/Lb";
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796643225;
	b=cpfC1lBPVALt3Xgx8By8RHWg7wlcGFdaiAeIS0r8pthn/UtiMAnUSyoe0d5tYWi5cAkCBV
	Qi5ity4Jvi7ttzNje8vIdA3jCVqcvCU269QjUmPsqR5lMrSV/drMAIWNo/flLx7qExjhTE
	8k5fWXt3Dl05YiuH09DJT3n5d2ZcfUo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796643225;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=W2V9lDD+lLJSZrJNWdadit33H7NxdLmGwIy8rw7BL3w=;
	b=lQa1MwbtWFx6D6q6QAAFT3uNKKSp6RiQM3GGSVq+1jXt2px7hioxEFjDZXopFeFGTFTcaZ
	E/mVHYAf2FBcvDn8H9MWMJHhtoa0P8ruaPBSDPShan97WfEdVTncaH7B5bSV0e43LmAYvZ
	UD5rIWZeouXGmWAKt8PemoC+asX2OSM=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="an7XK/Lb";
	spf=pass (imf19.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B77C861E4A;
	Mon,  7 Dec 2026 11:33:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A72B81F00A12;
	Mon,  7 Dec 2026 11:33:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796643223;
	bh=W2V9lDD+lLJSZrJNWdadit33H7NxdLmGwIy8rw7BL3w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=an7XK/Lb5gwvqDTfYIowGBSwQdBzMeLJbeSs491a+GDL7ZLBX3ZTDTqyq+dBAfPxC
	 /KyBpXzxp8hrBeJQdib1rUhH+EKniLla7Pof8DvoLK8ZVxD0dJg80H5r1PFB94JGPE
	 WPVxQoatnjXwRMcnMMix74OmEHmA6VIZT1gk2+VIvZBHXk66SVx/Edfc+SzYsddVpM
	 9CFPdCMFnocEh4Z+8lpqYFCoeXcJZtaNF9ZmHNJmkmzxUjHliXu8mrj+rhtnsWB6k2
	 ZC5LZOhKZwhpaRbd/KfHa/MMdNELbe/2UbXKkycdwn9QHERHuov7wUh4azJh9NVJlA
	 9Rpntv0cVYj2Q==
Message-ID: <sashiko-outbox-253911@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 22/29] fs: Support FSCONFIG_SET_RUNFD in
 fsconfig()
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
In-Reply-To: <20261207044042.3902629-23-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-23-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 11:33:40 +0000
X-Rspam-User:
X-Rspamd-Queue-Id: 0F3691A0012
X-Rspamd-Server: rspam03
X-Stat-Signature: iyu1yxfiix36q4cjdxgzidarjgcgwrgc
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796643224-921328
X-HE-Meta: U2FsdGVkX195Xbt+5SdS9HnOQ/pa0UgnXkvn2UMHzSMw283L9tN+Dn/i5a9V/T2UCehYlJnDRKZs+agJ1kEeZDssL4bu+LoKl4/XFZqGz0vgJJpyUaxybxlXY4sh1qW8mx3wVxFyhJMC+kK5jfgWHctAkx5KZjWQW5D9hJ7xIZnoEcDtIwd0h+cH1EZw5rfIrA5a3PjTPgjSKxBEOL7lU4IEpr/Z6g+c/lXXv9/quPVYH0xStdjoCpxsn7LQrUhtdpNtd116VSCbDQycofYEoMwnXQLA1qwO2r7T6dIebK0Ouzjf1qAJz8pJa75VX68XQQbTj19ZcespTzobNy182YbKyoBIjpZSNOMrDvV5JhMcSXdOMdQ3fH1UujAzURMlSzUSS4GY5g2Ci1xm4EV84mOvBa3VesYPP7XqABu12KMjzS9dqi1yCLhhiJRrwZRZ7Zs7hbYuVRGuxsiIEzvEywxwdh3nxb2vtt8/rJBnADa6T+WwoCgvbLWpi7280HjArWgG9pDEpfo2vK1eAcGXmYTiABUKzF/KWpGPWeIA6snpXuOr7HWNp0fFz3Y98ysyIEmdJeuVUk0k5BbdJDvGzaynrBSSjZoTL64Bu0KKKj39l+Amo1qpNkWBuBvmCGB5qfUiRl3EUreOU+beYAbbRiKUtyi0Jx4eVwjg33UKDZcSWB0HJ9KNGK//mZesf+NPgFPLny0fGXFsTKiR1GmVxzhscWiBhi5gKyyWfpqH4i0JCKObM9iBQL/qvwL0i2RSpM/gc50ug0ubwegmFsDJQK4lZH9z/iZeZXvyv0LzfqQyxzP1olb/6fLrUh0XfVx7lvfzpy4/ONB92zM4B3OAthXli4Km9/6BqWK35yPuziCXnQGL/v37OdG2NWz6OAfDlzy8b1dlVauZnZowhQJUGHxISLx4Ox9VMMqA8HAdGiLiqVv2WNJrUrRnUq2fAxWJ1/FZHRbkGKuJdjdgoS5
 Ahw+ISTw
 ZSvfcXC0ViGyeZiv+zFN9ivbCnbcKLlsJTSgkNhTQFTdtZg0XAxpEBAodXQ7sM0gzHWoqfZFGw9x2Xbjy98Q3PYhWgFBMUD5h/OxfGFUjPWmb8fw0GdCPrGOVbdCq52A9jEhnPhg6tjbP93cxZR5zKVfKwqI7oj8pIBntuSN7OVPfFeQf3AHcp9U/4OIogmd7UsfO6CY1aIIJmULG/3Ndhw+ISs3OVsdg5iMnrOijl7vJdTsmwsiEDA7hKEUdTsaK5E/fnGlAqzRIVJeZeL92S8oXdchm+lIiVoOMSD/pWELgHLnQ4wVFB85FUxleFoayaDVCjHwfWphd52/AIOFwszE1T+ZAiKPlsSfzR4PcYdh/Wt19NkXpOB91HbQejSEflXTquFLuxBkQONc28Q9twarVUqHVaaLwIfWaMWjBBAwjfYpyFJqjJm/K+nCrkGmAKIG7idSOjDY0zMlucczTcaej8BzfO6nsPb9s0x+PPRU/iUV9b/RL8/6YDaUxO9Y9AywGkJi2osE3Kn3n+fXmDv854WxEXE38jAIe5RPXfgRgV1LDDHqAoHhUQmXybDLaUyxcLkklGPVI9UNZmVRxBxAknhKs1gXOhEsoqFj7vL6dTg3ogsfO4+NGzjAuoZL2QEvG04aHBS8V5C4fgfRhY311ux4vRjtbw1Cj49aTIyYGG+YEuJOMthWaluFeyOozv13ugMoyaOAMvVR3dgQqog0EnrfxFu7Mn1KJjKDfhwcfKVuCXltkOzF/9fXKdj/zsO7jWBpUCbt7VKmP0ufdplo+whvgYgHihrV7g6MSHa5tL6QSTn6s9GP2mDs28FFrAiBT/gk12+QMUt4MhpeLUHlnK7swsPMsL6k7JVsyIWLnMRmuXCr3yHpUcRj7kCEWOMi8nv4qbymDGb1HX/EWrKHJcj3klfk3qzt+ADJhO5jLN0+mXtGZPc6y5A==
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
- [Medium] fs: missing security_namespace_use() in fsconfig_set_run()
- [Medium] fs: missing ns->net_ns authorization check in
  fsconfig_set_run()
- [Medium] fs: run-bound ramfs and tmpfs roots inherit unmapped manager
  fsuid/fsgid
--

commit 168145c4d3c2f57073cb472b8f88aa2a662e13e0
Author: Jarkko Sakkinen <jarkko@kernel.org>

fs: Support FSCONFIG_SET_RUNFD in fsconfig()

This commit adds FSCONFIG_SET_RUNFD and the ->set_ns() fs_context
operation so callers with CAP_SYS_ADMIN in a run's user namespace can bind
a newly opened fs_context to that run, opting tmpfs, ramfs, and devpts
into FS_RUNFD_MOUNT.

> diff --git a/fs/fsopen.c b/fs/fsopen.c
> index 70024870fefa2..309fe43d3e834 100644
> --- a/fs/fsopen.c
> +++ b/fs/fsopen.c
> @@ -41,6 +46,68 @@ static inline const char *fetch_message_locked(struct =
fc_log *log, size_t len,
>  	return p;
>  }
> =20
> +static int fsconfig_set_run(struct fs_context *fc, struct fs_parameter *=
param)
> +{
> +	struct nsproxy *ns __free(put_nsproxy) =3D
> +		runfd_get_nsproxy(param->file);
> +	struct user_namespace *user_ns;
> +	int ret;
> +
> +	if (!ns)
> +		return -EINVAL;
> +
> +	user_ns =3D ns->mnt_ns->user_ns;
> +	if (!ns_capable(user_ns, CAP_SYS_ADMIN))
> +		return -EPERM;
> +	if (!(fc->fs_type->fs_flags &
> +	      (FS_RUNFD_MOUNT | FS_USERNS_DELEGATABLE)))
> +		return -EOPNOTSUPP;

[ ... ]

> +	put_cred(fc->cred);
> +	fc->cred =3D get_current_cred();
> +	put_net(fc->net_ns);
> +	fc->net_ns =3D get_net(ns->net_ns);

[Severity: Medium]
Should fsconfig_set_run() check that the caller is authorized to use
ns->net_ns before assigning it to fc->net_ns?

runfd_share_nsfd() allows a run to hold a network namespace (such as
init_net) owned by a different user namespace than ns->mnt_ns->user_ns.
Unlike runfd_check_namespaces(), fsconfig_set_run() only checks
CAP_SYS_ADMIN in ns->mnt_ns->user_ns.

An isolated task with CAP_SYS_ADMIN in the run's user namespace can bind
an nfs context (FS_USERNS_DELEGATABLE, NULL ->set_ns) to that run and
pass addr=3Dfe80::1%ifname to fsconfig().

nfs_fs_context_parse_param() -> rpc_pton() -> dev_get_by_name() then
probes whether ifname exists in the foreign network namespace before
FSCONFIG_CMD_CREATE checks mount_capable(fc).

Checking net_eq(ns->net_ns, current->nsproxy->net_ns) ||
ns_capable(ns->net_ns->user_ns, CAP_SYS_ADMIN) would close this gap.

> +	put_user_ns(fc->user_ns);
> +	fc->user_ns =3D get_user_ns(user_ns);
> +
> +	fc->run_bound =3D true;
> +	fc->run_mnt_id =3D ns->mnt_ns->ns.ns_id;
> +
> +	ret =3D fc->fs_type->init_fs_context(fc);
> +	if (ret < 0)
> +		goto err;
> +	fc->need_free =3D true;
> +
> +	if (fc->ops->set_ns) {
> +		ret =3D fc->ops->set_ns(fc, ns);

[Severity: Medium]
Does fsconfig_set_run() bypass security_namespace_use() when binding the
context to the run's foreign namespaces?

runfd_share_nsfd() and runfd_check_namespace_use() call
security_namespace_use() for every namespace in the run that current does
not already belong to.  Here, fc is bound to the run's user_ns, net_ns,
mnt_ns identity, and any namespaces consumed by ->set_ns() without
invoking that hook.

A process confined by a Landlock ruleset denying
LANDLOCK_PERMISSION_NAMESPACE_USE (or a BPF LSM namespace_use policy) can
therefore attach an fs_context to those foreign namespaces even though
setns() and CLONE_INTO_RUNFD would block it.

[ ... ]

> diff --git a/fs/ramfs/inode.c b/fs/ramfs/inode.c
> index ef91b933d4e61..f4b7c9ee2325b 100644
> --- a/fs/ramfs/inode.c
> +++ b/fs/ramfs/inode.c
> @@ -319,7 +319,7 @@ static struct file_system_type ramfs_fs_type =3D {
>  	.init_fs_context =3D ramfs_init_fs_context,
>  	.parameters	=3D ramfs_fs_parameters,
>  	.kill_sb	=3D ramfs_kill_sb,
> -	.fs_flags	=3D FS_USERNS_MOUNT,
> +	.fs_flags	=3D FS_USERNS_MOUNT | FS_RUNFD_MOUNT,
>  };

[Severity: Medium]
Can a run-bound ramfs or tmpfs root end up owned by an unmapped UID/GID
from the external manager?

mknod_ptmx() in devpts handles fc->run_bound by preferring the run's
mapped root UID/GID, because the manager's fsuid/fsgid may not be mapped
in sb->s_user_ns.  ramfs_fill_super() does not do this and still assigns
current_fsuid()/current_fsgid() with mode 0755 and no uid=3D/gid=3D options.

When the manager's fsuid/fsgid is outside the run's ID map, container root
fails capable_wrt_inode_uidgid() and chown_ok(), leaving the ramfs root
(and !CONFIG_SHMEM tmpfs, which shares ramfs_init_fs_context())
unwritable, un-chownable, and un-chmodable from inside the run.

shmem_init_fs_context() in mm/shmem.c has the same default for
CONFIG_SHMEM tmpfs: without explicit uid=3D/gid=3D options, the root inheri=
ts
an unmapped manager UID/GID and cannot be chowned or chmoded from inside
the run.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D22

