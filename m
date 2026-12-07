Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F3D9D606A322
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 07:25:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GAwe8VvA
Received: by kanga.kvack.org (Postfix)
	id CAB666B05B2; Mon,  7 Dec 2026 02:25:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C5B8E6B05B3; Mon,  7 Dec 2026 02:25:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B26306B05B4; Mon,  7 Dec 2026 02:25:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 438996B05B2
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:25:43 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D40C91A082E
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:25:42 +0000 (UTC)
X-FDA: 85516352124.29.312E73B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 41931120002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:25:41 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GAwe8VvA;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796628341;
	b=BzQZS+iDkBo9XsqH+D/UZKkZOFoeH/aD7BQhT5E/0sMjCKpjlLV1YMctPNYnttHthIqrRq
	mOSbpGqPJPP3ImGOoKkZfrucJNNPn4S4pI6c+pmVngVgrEHu3c6+Uh8xiQLWNKlrno4N/B
	sRZ4SOQjASoEJwbBcQyVQ2AcNmGIhDs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796628341;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wAlKWmQgr0YHOJU/Auj7N3EoHFLErP55TCTQMpRVO9U=;
	b=CDMWbMm0IC11WZf+Mqc6QP17INzNkKRbfu6KqDJzKNJy3h2p52iHMjsFgNzJIzXbG/Ph86
	lNrI20thFk1Mbk0LETjWMFy2maTsTat3mDGxpqeJ4daB0MGZLbTKiQiNDVMAUkII8QJwyN
	3V2j9tNZK5pzcEyd90qIsE+qgYG8VcI=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GAwe8VvA;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9539561D25;
	Mon,  7 Dec 2026 07:25:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7921D1F0093B;
	Mon,  7 Dec 2026 07:25:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796628340;
	bh=wAlKWmQgr0YHOJU/Auj7N3EoHFLErP55TCTQMpRVO9U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GAwe8VvA7I4R6NRhDQ26YTdm2qsOmjm0Zuyomlp1GPaYicjhPCwORgeai6wCJGc9D
	 g0wUZ+yP0v7U2sd+RNZqZN5rJSkWDtPXR0um+NxPRx4oQocWjU6QlH9KbO/0YhU/OR
	 sWCUsfVrtKrgzckmWOIn4qJpTdVV2IKRzbUPQSGBLLNdIrmbyYfNb9IDghL/WWCNU8
	 ge4mnAvkyInXvpE7UwHQV3KYBtb2GD2LybcgQ/s7sXflx5h3DMolQJk1Ulz6bYLwOL
	 6Mp6Z1JP6448TB/bJL/iq8kQadxIiwjnVyYnCiITy4m+K2hd4b3mrR5EVwDZmDfONa
	 kTIE4JTi3pWUw==
Message-ID: <sashiko-outbox-253486@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v11 10/29] nsproxy: Expose create_new_namespaces()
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
In-Reply-To: <20261207044042.3902629-11-jarkko@kernel.org>
References: <20261207044042.3902629-1-jarkko@kernel.org>
 <20261207044042.3902629-11-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 07:25:37 +0000
X-Stat-Signature: r4x93n4pi9qgu754nop9qs4xkxe89x3i
X-Rspam-User:
X-Rspamd-Queue-Id: 41931120002
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796628341-307148
X-HE-Meta: U2FsdGVkX19IIcTiCiO5xNsiYGn+IZthLfAAAo+H7lOGeyCPgf7ZU01lvekRjmoVhLFMU7Zv0sH++pZPGpzT17Z90rxs1YX8vIYAWaMJx61ZJaLe792y6IKmYjc8ErK0fwjVNgNdlQ1bhL8+o5rtSRWqJoe7Loigp6syRXmOfQDyWy1epBnpXDDx0xUA4bxBbLfIyhXCZHVv6+uJ+kzwxdQM3POloam0HOCburPnDNTlyVlDHNXwkXNzOrljnVhV0YSkFh8X96dnpyFCWI+TpEXyZf3E9K0ow9z7hscH9W7Hp+UrehYSVHFWRj89gqqHA8c1TmEfaJ6eHlv1zzpM2gpZx2FzgWx8gjG8MuruRf4Wc0cUWJKYY0HqdaCDYt3J3NxxLs+5PGRPPTwDgTyYwla+FdyHj6pI8tAr8WIz9fhIQziGn1Sui5O3Pmt7Fgi7P2vmrbKhrFaeugqRBv0LqhgSt+L/eYbsZsdUeDEEl8XjLpokg4dU5NaBzCHqKoMVh1pDM+eQ3swoqoEqzwjm6HvJUM8UG0bv7eI/JOk1BCpYu5VwVK8TlvXMbzRgdH8J0PYyDil9pv0MCgE5wwmMqL+HhATj2CaMFQSmmY8RFNRkXptp5EB9UB3FtqRhQzCJPZsJamRepU1XGl8LG/bO7WwecEQzwbNG8zudUXrhsgSbAAdkXSsCzJB5aVgUk3OHpJBfRKRF9LlWRWnLQVXMBcz6QW/yKcoZbPr3vViskhNnTON6LgUu/zqs9QwUkm2G9ruDzp4QLR+W0O83Ki4xFaaFbZAvqLDz1n3wNjBT+A4Bks9zu0cVnuPs27IEtfJcHYkkWPSPHn/RRGcxzStPZfZxYAGUrfCAaOGiuaf+vn2j/SLaWNWzKevSDDYMWff3GRnK5EBViODg7iMwxXhofppLHF9sMfP4UYEVAjxe5xcW0q+2EX3CDhBaxu2SGQfzHdXOord71byraPj+peh
 z6VzhROq
 Vxpn5TEJpgKVnkjNgdo7SwPlO5wp21Ay9E/5JkcMG/aNT83p83Gd8ZCiWPYpJvhkuHKKXbJH6MO9KrZktMWBZ/tNZr0Lk0EBVaFuEhVvgtN0Cl5M0bCT6sLbWuMTN2t1WNuMO0RSaWEI4Xk/z6qNWdzdk5LJp+afALzsU5bjDRaC+zWN4KLSP3mOrR95TXDkhJB0c0JNSEEwUdctMhwtu5d21WdFfrfcnH76Hzd+9S0fkSPAJ9z/rB4YA+Q+FCGxaZGZ1ZlN+n3/9M2dqTuBK16F2XZrOplOZBmR0txZNqB5aH5KdvevLwcRz4Sn/UFe6ZugIPP+ci6Pi7C0elHtqgsiQdgPKyAE1CAFeD8ow3ykRNdVxuImdv3K5sPiUTt0B3eK9AXUDI70FfLv7ExA/GbGamdQM/s8OjIilINQrc95n1TjE+qBIP9whqKpu52+C1nmff3VOVksIMG+gmLNyJHXbanAwM/hTNizYxwI71wsOqOTPrxHGhFxRbRGwTLWt6IY9gwEwSppYvd1WBencZWLi8rxJeF+r4smQRpNwT3rZrIvh+z9RSXRsl6inKv6/bxBz9vT76bBLlHO6ZTLj24uoIDBb18gijU9CQhBb7D4IFIhh4M3N6+Caozef12cpKH5vbMVXxMQruzC5k5lYZTnkcXsMjr9rKdBH3pVWy8Q0rakekU8CEx8Lbks0/MGuBlW4c9S2DWpCUXD35q3sprgx/lhJxVXqi5fvhTnxMm1crU9T66OGlbRSV1oywFmSod7ksCqiD+3QOpJZlhoJqiLJiWW4T8E5Vrzlai/TchjfOrpzL7h6nCpqhkzLZEANcOynSDNRqNr2HeJYQ30/v0Rt5Lv0SADNZjBlMlcA/ljWsB4kHu8cXvCVoSWd7vwgmp2DmPJQ78R9joFcsBeqtPPmsw1Dh6fu7cnjoER9y0HWzlU9tkyZvpoJjw==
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
- [Low] nsproxy: expose create_new_namespaces() without documenting API
  contracts
--

commit 1c289e7fe701fba4fc629451574ad60f75b9b765
Author: Jarkko Sakkinen <jarkko@kernel.org>

nsproxy: Expose create_new_namespaces()

This commit removes the static qualifier from create_new_namespaces() and
declares it in include/linux/nsproxy.h so external callers can allocate a
detached nsproxy.

> diff --git a/kernel/nsproxy.c b/kernel/nsproxy.c
> index 2dcf105e8ee2d..3c4161515c3cd 100644
> --- a/kernel/nsproxy.c
> +++ b/kernel/nsproxy.c
> @@ -85,9 +85,9 @@ void deactivate_nsproxy(struct nsproxy *ns)
>   * Return the newly created nsproxy.  Do not attach this to the task,
>   * leave it to the caller to do proper locking and attach it to task.
>   */
> -static struct nsproxy *create_new_namespaces(u64 flags,
> -	struct task_struct *tsk, struct user_namespace *user_ns,
> -	struct fs_struct *new_fs)
> +struct nsproxy *create_new_namespaces(u64 flags, struct task_struct *tsk,
> +				      struct user_namespace *user_ns,
> +				      struct fs_struct *new_fs)
>  {
>  	struct nsproxy *new_nsp;
>  	int err;

[Severity: Low]
Should create_new_namespaces() get a kernel-doc comment documenting its
caller contracts now that it is exposed in include/linux/nsproxy.h?

The existing comment only mentions attaching to a task, yet the returned
nsproxy holds only passive namespace references.  Freeing it with
put_nsproxy() calls nsproxy_ns_active_put() and underflows active
refcounts; callers must use nsproxy_free() unless it was activated.

A few other preconditions are also undocumented: tsk must be current or an
unpublished child during fork, because create_new_namespaces() reads
tsk->nsproxy without task_lock() and copy_pid_ns() and copy_cgroup_ns()
inspect current directly.

Unlike copy_namespaces() and unshare_nsproxy_namespaces(), it omits the
ns_capable(user_ns, CAP_SYS_ADMIN) check (except inside copy_cgroup_ns())
and the CLONE_NEWIPC | CLONE_SYSVSEM check, and expects 64-bit clone flags.

Finally, when CLONE_NEWNS is set and new_fs is non-NULL, copy_mnt_ns()
modifies new_fs->root and new_fs->pwd without new_fs->lock, so new_fs must
be NULL or a private unshared fs_struct.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207044042.3902=
629-1-jarkko@kernel.org?part=3D10

