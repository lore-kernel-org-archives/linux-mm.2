Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 78B8D606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 15:17:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EoVfDopm
Received: by kanga.kvack.org (Postfix)
	id 9C9336B05B3; Tue,  8 Dec 2026 10:17:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 97A696B05B5; Tue,  8 Dec 2026 10:17:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 890916B05B7; Tue,  8 Dec 2026 10:17:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 64B4D6B05B3
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 10:17:44 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 03AB780C86
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:17:43 +0000 (UTC)
X-FDA: 85521170448.03.87FB4B9
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 53165C000B
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 15:17:42 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EoVfDopm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796743062;
	b=0pF+z4x6GVaPs2s27syOEirTtHeX/P5tJ06tjzxhnP7/C1OKz+YaDisaqzsFgbbbWhK3qq
	PmtwfNw5j/i10dMzw90VPY1ygxdvhbVWVTwxOFIahg1ZqMP8zFCzyT3RC5v2dUWJOeXqtY
	pdSR4kSEHw+wTXH/60lQ1oyLqWVtFiY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796743062;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FUErg1rvzxZA3PY7+rG5uzRzjNb66ORA/uw1gQbidTM=;
	b=se+oNFjwQH+HKdeXI7LyKNhNYCDtPsyZDOo3xs2JFgPdWALUqtr3fOKRpOciT7bLOqLto2
	Bedv2ZaSVxl6d6aJRx9v1wI8OrX3TwWC6LM1jt0PUsdPrWZNN5z6LPEzjZcjckeYSQoMVD
	5ii2n6Pqm33ZmelZG3mDF1GeeL+RX60=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=EoVfDopm;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D136E61DF5;
	Tue,  8 Dec 2026 15:17:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD5031F00936;
	Tue,  8 Dec 2026 15:17:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796743061;
	bh=FUErg1rvzxZA3PY7+rG5uzRzjNb66ORA/uw1gQbidTM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EoVfDopmdfSvSgnLdSxKyYkXH3IX/XizbCaFSqvAgHi7SwEQz6CaWQKAQhbf13stI
	 6qcU6YbQBnP4Dka+Qo8pbyoZNvgOGBnmxvE33OtVRm5KxWeqgkIYUa3NGiIg6JW/yE
	 9GN0Nct33/w2xC2ah/lBupk7K0pGIH44G8x4bDF7JUAdcwBaP7OZ+4zuK7UP9hHxTK
	 8iz125nvZ0lA47Ehy0ZNwA1Wl4wkoolEU2WCjeXf7HanvfWi3jlvLxSAoiPywrpI2c
	 BE9k9OVCl2DwX5mLpUfhi+iSHoANKxXQBGIc9fcGeN3RJcSiJJRUHj0zECv2O+7NsH
	 nMCG52h7A7M2w==
Message-ID: <sashiko-outbox-256872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v12 17/30] runfd: Add RUNFD_GET_NSFD ioctl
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
In-Reply-To: <20261208144501.1176622-18-jarkko@kernel.org>
References: <20261208144501.1176622-1-jarkko@kernel.org>
 <20261208144501.1176622-18-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 15:17:38 +0000
X-Rspamd-Queue-Id: 53165C000B
X-Stat-Signature: i9bbj41zfe4gx8o8b8igdk7o3fcp9w7j
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796743062-174028
X-HE-Meta: U2FsdGVkX1/DiuPefUXopTuKHbzf4Psp4NfbQSd94L8EhGwdlTCrHACs1JzJoF4vpM+tbPrMAIJtF7JwY5zcgcfgP/x4ulIMqbdiBVeb6dKjObQ7VcNtZmGxQFG/Dc8SFtKnvfp3i6SKy4SKDc45xM2pFLyLu5ZythVz9lD3f3WLfQiCRTkUXS7r+iM99zEix6gU9SmmT4fc6SxL9AEoVswl6ZjlXFNEMdHDLsxx6kN+sOBlrl4FVcjVtWtJBTL+hSGeNOHRP5svC9xTImrhl6AM44lVCt242IPxfmuubW/IG6CykXTzD3RY9u3VH+JkiglzWYwggu6hd8F0Y0ZAvAE0/VGSIaPgyLnNuqIJGv/+MslRUXmhTsMulB5vjKRYDqYdQdMoHosutU4Pp6L8hMOEG2Mf27QJRWilmEQXjWI3MYsH99saU/zKn2L7BBOalXtpK+y/y+FJPq8qLPfmCxqY7EPze3ZYqSUqiHbmWNCPChkGoGDsZTaK+wq6SiU5LENBjFYJTKtKyrm/1WO7jRXuFnbiq0cWrP8fU/4iLxYEs6yXkwx1WJ2fsPuc5n8B4+RQLUYZmSkGk18SQg3nHj21nj5niiPm86Pzmo/GSMr2KIQiZPbHK9fyqbQQlnmDnGLdJ0y9v8TGFj/OxtbM7VjErOesBjrKvFy3BUVj1Wpwsi0bXJe0wvq+hHnwWqvLcALmpHOpgwT8iqApKZULXX1UDwwCTthT3B96tVKH2G7MO9drguSMnaeu9FaOP3yY/dY0hTeVxt91u5HOOCcdygDfNrmF89wgEvhrFlDRsQOpGiZLmleDeuwymqM1P5sZE4zi67voJ9JNZPhvZ0mSs8ZpW12ildGPEk5pVCjkg0Rehge/eRb0SJrL/lNp3dOUYloAEBloTY5vXN9bIZ0Tck7UbRV5mn7zekPigt6GuyVf3tXfm444UqdPScA7arpAlkaRiBW53YhAsUVmV/r
 J1wxopYc
 oLYl9G6HyTlWloYof4MHRQNR+6BbtnGMOUd/7InHjhnrdHKq5TfI0pflrXlF22G2csnRr2NrUuzDVZ7KyP1FREEYU3dfCAU2tUrSNjetxMa68G0LHikyp7kosFCzB6B0VBL6Xs+/CQCbO3ZzOCqY3PsyBwob8HEZbsMJUhr3XEVnlpm9a/RG7ErWUX8d4SPFoTsDwEG9RwdkUZ41N4BaD9tU7F5819c0oSBtBxvUbuHr8OeeqFJCiiNJ/8tF/zmQr1kEO50xFQ2oJxnwmkVXUCSrRUw0o21rMngUdJ6u+5ZcS8VwPpvdUEJw5DIRJrP8GufldkJHPKmQD80ZEz4A6f1ng6rJ/aTgtfo9zdOmZ0ONw865H3i6nIYJs7qJk3drl55rkFLC+9sUIEBpO0djtJpoFG3APbRlDeGpCEGC0KjufwKc937gi9nFaNHV7ggO0RR50eklW57/rXuPD/sujexklsEDXtgQfDp6+vijET9z+ALCnGeWFPejdHbR6DCkwna1p7fdzmpoYeX5bmFkBdBzeOhrmprqswKCh2ZYwE8bKu6ozmT5ZhNthuk2JlPD8ddqNDjQItZMZkwC+8FrJtf1jwoqiOdjVq8lombSc+S2HhzQS6Qw8JUdYRpKgq+J9MpsyS8hPxi8MVwImsPj8Ted7rj2C4vv23a4U2AX9nK3sU95iBk2z+2kxDfaxA9Prm9NztcB+Qnjij++iwCo1/hxzrjRImyVf6W2ih5lH5uNRNGxFaJhj/Zq8qsqTClabDQhezes7pJUrCZUXY50JFZlIheQ1N0zXFwqBz3ReAvaahVUOIdG/LTV+dUm3zqyevx1cdXUPQjkYlAwMn3kkTfXxPIztZ3k873Ar2EPhy/iqv9LXrQZ/b3E2SuFRB1TAbKwUfxXaZMe0Ip4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] runfd: missing linux/proc_ns.h include breaks build in
  runfd_get_nsfd()
--

commit 1f9e91c970fe79e1a639ecb574de64a54d054d61
Author: Jarkko Sakkinen <jarkko@kernel.org>

runfd: Add RUNFD_GET_NSFD ioctl

This commit adds the RUNFD_GET_NSFD ioctl to open an O_CLOEXEC nsfs file
descriptor for a member namespace of a runfd, exposing open_namespace() in
include/linux/nsfs.h.

> diff --git a/kernel/runfd.c b/kernel/runfd.c
> index fae612eab7c0d..36e127fe1a657 100644
> --- a/kernel/runfd.c
> +++ b/kernel/runfd.c

[ ... ]

> +static long runfd_get_nsfd(struct run *run, unsigned long nstype)
> +{

[ ... ]

> +	if (!is_current_namespace(ns)) {
> +		ret =3D security_namespace_use(ns);
> +		if (ret) {
> +			ns->ops->put(ns);
> +			return ret;
> +		}
> +	}

[Severity: Medium]
Does this dereference of ns->ops fail to build with CONFIG_RUNFD=3Dy?

struct proc_ns_operations is only forward-declared by the headers included
in kernel/runfd.c, so ns->ops->put(ns) fails with an incomplete-type error
and breaks git bisect at this commit.  Moving #include <linux/proc_ns.h>
here from commit "runfd: Add RUNFD_SHARE_NSFD ioctl" would fix the build.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208144501.1176=
622-1-jarkko@kernel.org?part=3D17

