Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 8D9FD606A696
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:23:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CB4HjuFB
Received: by kanga.kvack.org (Postfix)
	id AE78A6B05BE; Tue,  8 Dec 2026 10:23:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ABF676B05D6; Tue,  8 Dec 2026 10:23:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9FD7A6B05D7; Tue,  8 Dec 2026 10:23:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 70A216B05BE
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:23:09 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 0B984A0BBC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:23:09 +0000 (UTC)
X-FDA: 85521184098.18.459BC52
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 5329040013
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:23:07 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CB4HjuFB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796743387;
	b=Ssb/N/gsHw/7JY0BuMGGtYAOuKvXeiFVm79WUSGqgbGVyfuS7iTdshylb6k/Pw1ISVXD5J
	GaoZ/DF3GipeHzPw9Fv1z+IphtM0n6w1Us+/q5W+7/vXJzdPVd4whAvqfCkYMm6LNfSuBA
	I3RVk9K0L6ZBRACyQPp96qBOa/xJg6Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796743387;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dc+sBLsXhAYcK+FdPcKGcOp2W7Tk4U1K3VF4wMAO720=;
	b=aflmDmqImBu7Aqvtyne9/b9G7WXp5qIMK0NNMQn1a63LQ35H/7uYGMnR6/v6/DiZFqZL5h
	rx1fyLWe26wqe0/cvyszLVRcMRWz7GaYCOI/dPwq+xN++81WL17IBcKbjHIgRa055z3BSo
	8uvKofqVOIaWQgawqQQP9EoqsR02I4w=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=CB4HjuFB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AB97F62668;
	Tue,  8 Dec 2026 15:23:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8760A1F00A1B;
	Tue,  8 Dec 2026 15:23:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743386;
	bh=dc+sBLsXhAYcK+FdPcKGcOp2W7Tk4U1K3VF4wMAO720=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CB4HjuFBYkMQGicshMtLD6I+VA0jwtDPcS/nos2w4/Ph3DdjGcgwPBb7LpynflHtA
	 GU6j7UPt3x4b43dqS8FxUfxT8/wfYCVLJRyJSpXI1Ky+qdn0ujbQqtb6orB1uslMIO
	 CHJiEP1F620+ASTLGlRg9qY8SRrvwjlcxzP8QWsdMJq0xn8PF+6s+OclSh2Uu+3zPL
	 N1XuAaB1X7zF+kezPLAZRVsZqliMF+lLlf14cUDOPQg1ye5gKNgiDhsA630qvm93u7
	 VuQNeg4EuYOJu3hfisrPrivg9RSfOt1u6zaM2PddxAJTwht3zUHxteCKpaBLvPOMvi
	 FszlL889DmCZg==
Message-ID: <sashiko-outbox-256882@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 25/30] security: Mediate run creation and entry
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
In-Reply-To: <20261208144501.1176622-26-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-26-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:23:02 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: gnokycg9o9mu9wi385t6fwyu5oqezxro
X-Rspamd-Queue-Id: 5329040013
X-HE-Tag: 1796743387-925678
X-HE-Meta: U2FsdGVkX18wFBG7gF1zq29HtAu0EcHDky8GuItDxj/icDvujT4bsl9ZCyt2dmcHOGm1WC8gaTPDFCaFdrc5dlQdgDv508u9McGArxJAB53fNDFUeqECRcU9bHXY8xbT9v4X03uYJZmXxXh2BH4Ix++kvflTMtRujFIndpFObD95gYRWoAfCa7a6g2vcRuoO4LomyAL5PZVDVsBRbo1h97Q7H9m6uQcUPDeGVVJD5IO+IPc9z000Yzago/hM0WCIUHeTaxuXj4bHi8k0o+DIJfUwVoFnq+8FYWd77+0Ed7KGoF+tovsBrwp7Hfs29Xs37D0/PSU/DMwxUOO3X5bdDuPoG1uM/+e6GQjqHFxKC6G010wrwDyfA2w6CqxjUlR0R4VXgFFk0mXpYsNzuat0iFAMVKggCLzAx+xH5VLJPujRHIZe3iz7gXMk9GqN8dHa2FNLwc1mzne9l7dfxX5LSkq7UVJrZ4BbBefwtES5Vfd2wS+Anc9Mo6uLnBE8RwK8kQf75q/mn4hJ+SIQmcelZzxOsTPIRylZXP3GR2QcfBO3PaqAhB+2AxYGWx2QZ4gmMnzGu4F0YIlS+hEIADhSqNtKeKOzs/osZvRA6j7/wZ+tuqeH/Zc6JEwVD/GKFRE0UlGf5uASDuz+qPmQ8EzHoHIfY5PPHRBbwxvzdFogdMYctKSHrA85oRgsvod8Hu5U8KfSOXQgIOxxR2I00MGSMHmWo/X23RzCeyrXa86a5fQc16BzyfXivR9mrFjg0S2F54bXMLtp38xb0ceamuMdDXTSZv1NRNXpsa9Zmjh2dzeCl2gHoublc0Bvs3x+o+3p3epU8FKhw56ZbnfTZ2UxcaKRlVuAFX+SLu6qEPoQ6NKhaCqwts2tRvS/PsOSetQ4B/xeW25a0BnqqkUAKnMCBrqFdK/eER9nNQYow6kZudAZVsMwP7dGDlRfA0QsJYyNqwz/qRfKw0qCYb6Pr4r
 rVj0S21y
 YJ2VNOSuz2ibTPj5hbEPVyo5DqoOh0usr8j92lvn9RAtx/cfCAONd8wQZkppDyog3+4nUU3Hq27hIoboqHqPN5ufjW8HXQcPH7PW6louqfupcElEnj5pSUHVSsrl+1r6MKWLwbw0UeaO63So+nQsiWRNYCsnP3qB0MUozmQLOXk4z9UX/tyXWzvM8Z2KmZRb/gqmnaeI2Zfa7RPPUEfxRlRa3VnbMC/8VglMuR+8E6xGzrErKbaR+/a7WKLM1ky+f/ffvRAtsXhrAuhxsJ04KH625g1jWHpWePLinxgGYglxffOZbldNhx+9zFeuUeIFA5jFp+jWKPkuvSkUJLUN6UnkMdpZvvByophYBrc9vQAXl48UGdZlhSErR0+JLeakJzQeVVyooGwI0vsfapF2fJpJ6NUiDv3h1/6RHiouIvkkxlvtVqiiAFgG0Rhe7DI1bEjcphH+1PJrFL++pLZr+k8bW2KXaSzdQgZXNwYwUAz5DKbUCsgohY/MP394TZ3y8Nhj+0IemQ6V/ynujdqBt7VMzZucG8fUo5u+9XmgeBhYE6d+unFCdtxfAt/EkySHkbHRSI+g/0Mvg5inuRsGxhZ2B6fXtAf42ENtFmzyntHw9RYg1JKYb9f67LAfKSs9uNYKjTHWmtXXg5ZvY4KDsJIEVkmGUKyVo00KpVHohOEUk90mpO5ynFzQgG7VYiG4un68K603qKeQ/aJwIGsjivSYaYvkZP+Q/pjfEyOMWqIaoTx/6h4lEFRySkXGETT+Wo0kFFYBT7EhYQWGd3wwoTITXVpcd9hX+rg8QVHqPP13ubhVeNpkY5/kkY0+VuweUAkXr0Fw72yFqunhItSZwWYpDQg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] security: security_runfd_alloc() delegates failure rollback to
  caller
--

commit 15bc0b2464e99691344cb07a0ef59134ac63a84f
Author: Jarkko Sakkinen <jarkko@kernel.org>

security: Mediate run creation and entry

This commit adds the runfd_alloc, runfd_free, and runfd_clone LSM hooks,
wires them into run creation, teardown, and clone3() entry, registers
the hooks for BPF LSM, and exposes read-only accessors for a run's
namespaces and creation flags.

> diff --git a/security/security.c b/security/security.c
> index b7d57ca7197e3..a9be3bc01f7de 100644
> --- a/security/security.c
> +++ b/security/security.c
> @@ -5820,3 +5820,46 @@ void security_initramfs_populated(void)
>  {
>  	call_void_hook(initramfs_populated);
>  }
> +
> +#ifdef CONFIG_RUNFD
> +/**
> + * security_runfd_alloc() - Check permission to create a run
> + * @run: the new run
> + * @flags: creation flags passed to runfd()
> + *
> + * Check permission before a new run is created via runfd(2).
> + *
> + * Return: Returns 0 if permission is granted, otherwise < 0 error code.
> + */
> +int security_runfd_alloc(struct run *run, unsigned int flags)
> +{
> +	return call_int_hook(runfd_alloc, run, flags);
> +}

[Severity: Low]
Should security_runfd_alloc() call security_runfd_free(run) internally
when call_int_hook() returns non-zero?

Other paired object-lifecycle wrappers in security/security.c (such as
security_namespace_init(), security_file_alloc(), and
security_task_alloc()) roll back earlier stacked LSMs inside the alloc
wrapper on failure.

Delegating rollback to the caller forces runfd_create() to keep a
separate err_security unwind label, and security_runfd_alloc()'s
kernel-doc does not state that callers must call security_runfd_free()
on error, creating a leak hazard for future callers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D25

