Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BDC8606A32F
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 03:54:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IJaptpsA
Received: by kanga.kvack.org (Postfix)
	id 183066B05B3; Fri,  4 Dec 2026 22:54:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 159616B05B5; Fri,  4 Dec 2026 22:54:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0485F6B05B7; Fri,  4 Dec 2026 22:54:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D284A6B05B3
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 22:54:22 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 66DE7A8082
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:54:22 +0000 (UTC)
X-FDA: 85508561964.29.D494DFD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id B54AEC000E
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 03:54:20 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IJaptpsA;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796442860;
	b=kRErYCLm91tK686zAX2KP3EvRX3QGNPrM1N5lYz5hoon901yTJEah/bsVpcpHdjlxReczj
	oqaPu9ksJx7P6QchkhkYZ4SmYQWCgHVBgfWMIZg6Kqq0/mbO3co5NjcaQSp0SNVUVxmyfu
	zuZf+0rcA0O7Zz6MY8oJWV0Li9MKQJw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796442860;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=3XwwMJ7YpO7n8cIgKvjEkSNkrfG/gpEaWMLzpr2s6Iw=;
	b=SKpaFuS9U1rfcMQmTVMrWXU9P02/kt7g5wuwo/+bAnfNIPq1ALr9R+JVmRmG/m9uX3v7IL
	qvnRLiQiOOa/CTYfe4qwO93TcWpQo9xgO2e0Qh2TNzxHYnKPCtjguWyKugBkg/uLgxJXv1
	U+tokr1vCxaj6qr4xHWnOg8FMh1orRo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IJaptpsA;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E45FD41227;
	Sat,  5 Dec 2026 03:54:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90C8E1F00936;
	Sat,  5 Dec 2026 03:54:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796442859;
	bh=3XwwMJ7YpO7n8cIgKvjEkSNkrfG/gpEaWMLzpr2s6Iw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IJaptpsAmpNsaKN21fZ1LeKUBVGC/nBOntY8YGdlvAblPzFOUzaM4UFG3tR1wLkVC
	 9/5l9qHM5iG4i4JXQcsA7V+NmfYRl0kcwBqT8nHyYm5/uTWQbkHOrPDpfhj5PYRHBX
	 QEOF3e/SREIqlFzD4YA3RvvcBKX3S+OboiuBZ+0OkDhTEuYPzzQ9d5Qjzo8nJ/qhce
	 +iCIMFmm2VioC1SmPCM8/zRDf8H9xw0mN5VJTo7POJjobj7SpN9G1mFLcIbmfIo7SX
	 JXMj+4aJs1i/jgQT+9pq0MW89oukiDlYHV6SPpUZV9kkcaazi8O/OvfB6JTcq0lIcW
	 Oh2+MldLrwJYw==
Message-ID: <sashiko-outbox-251018@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v10 24/28] bpf: Register run LSM hooks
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
In-Reply-To: <20261205032633.1702772-25-jarkko@kernel.org>
References: <20261205032633.1702772-1-jarkko@kernel.org>
 <20261205032633.1702772-25-jarkko@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 03:54:17 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: B54AEC000E
X-Rspam-User:
X-Stat-Signature: 3owazus1kjuasc75ki8a44he79mf6af5
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796442860-24401
X-HE-Meta: U2FsdGVkX1/TScvvQkGqUoLlracafFefd+O55DXiOX00N1NrCVgBDHZR+SDtCD73adPke6D5pyIjz8vrhxEzwAiJituvvKiFYICP444WmSsR3aRdci8qUxpu7RISVAuQ6Nt8jE4K+5gtrh0pMMFfYCfAXgf/sHxn5SJMyzIfBqopSrQKehvXYr9haevZwjIYMXozfKr0poMuhezvzqldj/Ca5CpcbLW8bKeTs9NcnMrX6/b5nl4UiZcZ50pvSJPO6OUWCltEKnV89LTHrpDpp6nfBxx54xFTkhtVmgf2fuBih6pwtsu5/DDuNX/iD8OM4miwanIbcVNrQQojDobfocXx2fpyuhfpymxSVXK2Sn+gWyQodIbrYxfouWNPIyz0KQbsD7VTjFF9/LLExRjEjX9LUJF1rLDuw9bu0Da/qyu6h45ESdbDJ8/BpGz+rELMhHC3EbSauPL0RA/OhaiDag6bN9MKK4YtFnc8AKuiD2BuPBsI/sNjpG3zb7P36YU+f7nm1w/CVE67bTIgi8zgq7bsCgVKgPFFmoj/iNVKsGYmfhhOSGj+6rQx9eM2Ow6t8PldsJz3pQ1e6vR3j70mjc7IaiVki7/UtWeDu+6LKTrNOgX5hPU26bV1eQFkdG2Om5Kxkk5Bb6tnEy9HDl2/CzHzlpWga+2TTOJzlKog1PKjzWEyJSwekIwIN0iMsmjfJGIjc4RMIC6qy1NIrAoljXSUHnGCrFlHWb4Elc0NMD88olqr3HDfq8EjJB92Q7MZcvl8/5rQEAYs/iwrCbxVk0/wOscoX8Z9Ihu6Mb9iG8maNid0jtzw6ROSHA6MoNIBUOEmUnKHX+dOLv7IuWOOz2jq0snXr84f3kQQCcnINq2dcpLBDtPU6aB9YNNp0RGPVnpy2U5iT2iaRu0duKslShTZTUwEdHFYzccExAzkHScNzSZIU2D8s0WyFtVCVbuYoep2Dqedo14AFAaNXit
 GjGC4V2t
 Q2cXEOOoWf9t8Pabu1qnMtwYUIMOtOI7h5ksQvst6xSidNhXBtdN8rVQ/8iZpyaiX2IEIXhbXaxHstGPGauj4Y1E4wINHrDC+1UsiYOh2NwAVdNmFNu5IlNxgpBz7CMfmpJVikzPXZBMFY3rQtXwjtynqqJ0/3CS5yohAjFgb5XlcMQphYeQ8SDi2bF/krH37I0+x05gXvTxGXX77PeBz6YsFb33wrVoY9IPmttdRDccl14vKJeuXFCmWS/6mzvbeO97y4OpLIFv8jTlM8GbAj549yWfDyj+V1+rcXSWyKRQUVsEYQHwYlM1njB5kTX5kxByJnnZL5/RcC6OBWxuflDCc8PG6H5r6VsFEdOjsw9e8i6/q13o+mUe5oVO0QTdSQNcM+Veygcoq28XswDPmv/2rAo/YruyU9I5SEHW0yCX7pMGQBQuSeP5tmvAj/s/ryXMP3WlHQD26p8gUCWcREaRNeuW1yL81LxM8oiG/fS98dMa5mGDtLS8l2ePSgCs9IEykk98flpwljdxL/Mnep5xp2AfG7xovva9O8A4av2dKbBapo5M9Nuu87IvTTK7t0llEbXQ8b57cmsNXcc6UdnPIto3KZf5vigBiovpujqxg6nbl7EJBeUaDQBVfr2BmcLe+CeowwAXpf9NLDOfDqlq9QaG432aFj4hdalL5c1NKsgLXxdjdqwLVAWooZPlPco6QX66aZAcXKQOqIVtXv7qOOmkdZbV5QZbOXOeyqiWNAAUGzHl4VdffeJMZk+VZXc36sMOIC3G0DA+bqISWFmMVVzYLvvJlqmi+6c2kzovNsAuHw11Y3IhvffwldU+1BXC7ULS/cenZXl+8SJWx9seXJZfyKMnPlOfIs1e5oFcD4e63DIKhDUlMQzye6/D3iLVS2llARScuy4c=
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
- [Low] bpf: unused linux/runfd.h include in kernel/bpf/bpf_lsm.c
--

commit 18ecb711d622c12bdb132de0bbfc99e9963d9f28
Author: Jarkko Sakkinen <jarkko@kernel.org>

bpf: Register run LSM hooks

This commit registers the runfd LSM hooks in the sleepable and untrusted
BPF LSM hook sets under CONFIG_RUNFD.

> diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
> index ae23511fd811b..f41cebc1af4a7 100644
> --- a/kernel/bpf/bpf_lsm.c
> +++ b/kernel/bpf/bpf_lsm.c
> @@ -16,6 +16,7 @@
>  #include <linux/btf_ids.h>
>  #include <linux/ima.h>
>  #include <linux/bpf-cgroup.h>
> +#include <linux/runfd.h>

[Severity: Low]
Is this include needed?  Nothing in kernel/bpf/bpf_lsm.c uses anything from
linux/runfd.h, and struct run is already forward-declared in
include/linux/security.h (pulled in via include/linux/lsm_hooks.h) for the
LSM_HOOK prototypes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205032633.1702=
772-1-jarkko@kernel.org?part=3D24

