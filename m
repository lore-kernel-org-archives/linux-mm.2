Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id F2ABB606A68A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 10:08:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m6e1WYA+
Received: by kanga.kvack.org (Postfix)
	id 1C8236B0697; Wed,  2 Dec 2026 05:08:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 179856B069F; Wed,  2 Dec 2026 05:08:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0678C6B06A0; Wed,  2 Dec 2026 05:08:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C21D46B0697
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 05:08:46 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 606A71C25E4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:08:46 +0000 (UTC)
X-FDA: 85498619052.16.A62A1CD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id CEAAB80004
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:08:44 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m6e1WYA+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796206124;
	b=czf0270kgLqJNbsCrDkJU7BDbmZcZQkSvUiBW84k0sLrVOiJsq4hHTtr+aSuKX9e+bRcWk
	/12F9gWMYlwO75/L1lsX2MALE+h/ow15ClyvP5FAxO42vu4z9+RLVfJutmOpomwuPAOlo4
	ZxRjJ5DwUDwhN3GYSE7dcxMlAr20cq8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796206124;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=q2Kvc0IYljwYUznE2KORz9nhVyEdkoeblsjTfxwjcc0=;
	b=W0Rk840FrRZuoHecwS64IoT+yprWT4LrU4Hd/6CryheX1/VFQJiD76JKHD1JAt+Gjm/T0v
	nsOMmKYTHyDOtr0CIFtlQExOOX3t4t8sV6zejMCFDhvH3YV1Xn86oDKnCQcX427cgRN3WI
	+AFBgBW0tcYKKYoD7H2ZBTNf+jxgjIE=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m6e1WYA+;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of jarkko@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jarkko@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with UTF8SMTP id 5457C62567;
	Wed,  2 Dec 2026 10:08:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 94DB61F00927;
	Wed,  2 Dec 2026 10:08:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796206123;
	bh=q2Kvc0IYljwYUznE2KORz9nhVyEdkoeblsjTfxwjcc0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=m6e1WYA+nnCmAsBsTH2haRhLOVbzxu1YlvQw/o9RK+5QXtvYknkCqtNPo9Y8sQd67
	 AihOIZyd9qgPucsVftgtmBVXiiAODlhXHOktOzuaaYdGOqbeupIYd5Qhhhx72JNkQi
	 8582Mb6AI8q6b3O3Wc1qhSAU8AE3jGsZ2er/xsRQ6u0tcefK4QjvpuN9oORwAQuFqS
	 8EAh2CWS7cFtY4Pe5mNm1dMVA5jvV2GIlNRfLIg9Lr7VKqGOkmaxN7l/KekE+huLT+
	 X4CIl6Fv5fyO7JCMJR9YlI+3qPibQM/cs1/LgNtbIm9AUA22H3SGPepyCSS/qbkMIv
	 ewfHq05BbbulA==
Date: Wed, 2 Dec 2026 12:08:29 +0200
From: Jarkko Sakkinen <jarkko@kernel.org>
To: fsdevel@vger.kernel.org
Cc: bpf@vger.kernel.org, containers@lists.linux.dev,
	linux-api@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org,
	linux-integrity@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-mm@kvack.org,
	linux-security-module@vger.kernel.org,
	Aleksa Sarai <aleksa@amutable.com>,
	Alexander Mikhalitsyn <alex@amutable.com>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Andy Lutomirski <luto@amacapital.net>,
	Arnd Bergmann <arnd@arndb.de>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Ben Segall <bsegall@google.com>,
	Christian Brauner <brauner@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	David Hildenbrand <david@kernel.org>,
	David Howells <dhowells@redhat.com>,
	David Woodhouse <dwmw2@infradead.org>,
	Davidlohr Bueso <dave@stgolabs.net>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Eric Biggers <ebiggers@kernel.org>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	Giuseppe Scrivano <giuseppe@scrivano.org>,
	=?iso-8859-1?Q?G=FCnther?= Noack <gnoack@google.com>,
	Hugh Dickins <hughd@google.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Ingo Molnar <mingo@redhat.com>, James Morris <jmorris@namei.org>,
	Jan Kara <jack@suse.cz>, Jason Gunthorpe <jgg@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>, Jiri Olsa <jolsa@kernel.org>,
	John Johansen <john.johansen@canonical.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Josef Bacik <josef@toxicpanda.com>,
	Juri Lelli <juri.lelli@redhat.com>, Kees Cook <kees@kernel.org>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	KP Singh <kpsingh@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Lennart Poettering <lennart@poettering.net>,
	"Liam R. Howlett" <liam@infradead.org>,
	Manfred Spraul <manfred@colorfullife.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Matt Bobrowski <matt@bobrowski.net>, Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	=?iso-8859-1?Q?Micka=EBl_Sala=FCn?= <mic@digikod.net>,
	Mike Rapoport <rppt@kernel.org>, Neal Gompa <neal@gompa.dev>,
	Oleg Nesterov <oleg@redhat.com>, Paul Moore <paul@paul-moore.com>,
	Pavel Tikhomirov <ptikhomirov@virtuozzo.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Serge Hallyn <sergeh@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Zygmunt Krynicki <zygmunt.krynicki@canonical.com>
Subject: Re: [RFC PATCH v9 29/29] MAINTAINERS: Add entry for NSEXEC
Message-ID: <aw_uHbrZwtRzu1s5@kernel.org>
References: <20261201031002.593830-1-jarkko@kernel.org>
 <20261201031002.593830-30-jarkko@kernel.org>
 <aw86AMDZZdPft3m3@kernel.org>
 <aw89-6Z7cNQXs_zr@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw89-6Z7cNQXs_zr@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: CEAAB80004
X-Stat-Signature: f8kta58hwdda6bhuaqxywy79ikrkdswn
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796206124-246022
X-HE-Meta: U2FsdGVkX1+U391SZX6kwsxGSDhXMzmKsXbT7Yv2kQRtjlcQX72tNsNt1YYk7Wf4ywaVc6GrjOrvJx9cIVD5iJQY8HHz9kzWvD+lxVlv4cpBaInQBUR15Ky4KYdZ38M5tPi4Nu5pddzGJTOdwUzuul86PsVPhXN/SGNbTXOvEW71nJ4DgqByJ42PiYY64odyPhQ0v8M7bLlUS5xBZc+NhFscziUfva0VxJdZRCcqBchIpYWkdpMBLee+YLAzWkNMOqNf9qhiG4rS01NwPYf1r7L2C+RCtP/GtcyUTiVTFxPv2y25V+xXiVUJcvZp2PfEq94F8MbJ3DkNHrplF0kf54vnVQeI8DiLHK32usXXNP7fPjH1Sl/+RJ7KQBjfhsFa31atU3jdflZBxy+odM5024P9SuwFHRbpVATxn7615bX3dSFo3vSHFeNYzmw+u45B0Ve/mfNf8Rn8gN2U1WXP/cYbMmCuViu2Rh7ZXYJLKNcm+f603NaU6fdAZGwBsn5FhQEuHhVn4K5Iia30oY99YqGJyTL585hDI27w32Qjq2w/7us4tjkK65uugGUF9oeFh0SJJqVLp0KFSXeAOlNqJQCiCzVZjf9zaa0AQhDsrN2CrPFz1XmFO4XRB2hZeKXcPn2av6ZgdwsmHe/LzFa9blhHOijkgJkMTig4652h4EPmrOO8ZgJPZe0ATM3tBc+3/s8qwVEeUqFODYAmg7lJOOU0cQgTuInwc2OdL5+bZ1ybplwpit1A4NqDobG+ggSDXEq5GoZGsJWcDoccpmNiWurn93/paCXEN0TNUJtaPDjdIwHKCub8GUIWgFICTG9XhfHr7KspQp15dDX71DTSga7DK/+ZNcyWaGa7tB5Qh28kysPR2QoVQ2LIyZQ8AU2AJ5OFULBxKsU/2+QknJ0UWC9VM+BrWSrbOkGLCTCk3FAcsLRbxvnXp+X3mGQnVUte4iw5TW9rj3kFUA1fGsF
 tKocVgAB
 mu+Zhu3XxeiRhYWM2iKWuolecZ15Lm7lsXKiePde0gMnt5bdx5EudL0qOnsPHvWmcjXaTHg1JbgYeG+cQK8HfJxnJS986tjjPznjOHJaptyifh1MnK/IuPBngGQ0mJGL+0FoPRTEsHl/duRHIwqQQ/k7TrpfYsEI+JKuBFnSEG3b8hsJdl5yoAkL1F+cg5BAYzKE+ok8usls7CM4pLnNzpO7KpTgnEgbnz4M98VZkLQ8lgd/RwlDv+EIV1suAl5JKHe7JCtMMz819A6IqUH7AIXZdRPiB9881ABe4m7+THpCMibkdJglnjQiEOMYxvxARON4uB5tPaHUwzJv18wmPEGb12+DKXU5qY6cWz8SeUHJTtbckuNHCFCBqpT0Uq/NkLz4oqKjU3TgA3E2kxjSaqC1ZemM0mQVW4hNp3PrqlGTK8d3Uk56cqin41hgpJvZeV7+xX3nUCGr7dw4ZMoNllrNWDe3xSO02v42f17vqv/BET7Sgor3X4TXlIJHRuhU/kSeMfgjNeTfoS7I=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 11:37:04PM +0200, Jarkko Sakkinen wrote:
> And if the patch set won't fly, I'll discard it without second thought.
> 
> I can measure this and if the quantitative facts fight against what I've
> been doing, then I can at least fail with a peaceful mind :-) I also
> proactively want to prove myself wrong, and there are odds that of that
> being a legit outcome. That'd be totally fine by me.
> 
> The topic is complex enough that I rather trust in measurement than
> arguments (including my own ones).

I ended up doing a trivial and non-portable wrapper called nsexec-cells,
and instead of deleting kselftest, I ported it to use Cells uAPI via
in-kernel syscalls. The commit was renamed as

	"selftests/cells: Add Cells test suite"

The code for kselftest shrunk to about quarter of its old size.

I can run it either with Cells-enabled kernel or, with nsexec-enabled
kernel by issuing:

	nsexec-cells tools/testing/selftests/nsexec/test_smoke.sh

nsexcel-cells traps Cells syscalls and sysfs using SECCOMP, and
executes syscalls I introduced and pre-existing syscalls, such as BPF
LSM shenanigans, which is a sweet spot complement to what I've created.

I've now peaked the source code of Cells a bit but it is not comparable
to my code.

My code is not specially awesome kernel code but I mean... Cells is just
across the board quite bad stuff. There's no other way to put it.

It's now so that I finished the job; and Mythos finished the slop.

So we'll wait for it so that we can let it win this artificially mounted
context :-) Love this reality.

Br, Jarkko

