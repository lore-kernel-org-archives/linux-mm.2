Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CB78A606A323
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:05:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mzz+XZ11
Received: by kanga.kvack.org (Postfix)
	id 7F0C66B0727; Thu, 17 Dec 2026 19:05:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7A1C46B0729; Thu, 17 Dec 2026 19:05:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6DEBA6B072A; Thu, 17 Dec 2026 19:05:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 356456B0727
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:05:26 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id D7498C0515
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:05:25 +0000 (UTC)
X-FDA: 85555159410.05.96E2DA9
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 3B26AC0019
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:05:24 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mzz+XZ11;
	spf=pass (imf28.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797552324;
	b=1dqW3yhFOr2uLj1aDT12JOjvNz4t8Jj9nipm02Dt6O19j/u9vcpZ9YrJQuV/ftE+kAR6f4
	LVjC6QWZ7irQ9za/+4kAW56rDJG5SIPAoJkHSChWyVe4uttcsY4fmEimmM0DrAWrjp0rUX
	Y4xu26gCDweTzTvr7i2YLrhSWo251pU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797552324;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=trkDGsdN7inXcvHIjuE6l4bBL+tnPljFlkYQEvSN+nM=;
	b=YWBqyoEiD3mG6FKcwVmN16oxoYlZcSiUPkmm2M6B+tYUsDxOezs32Rw/QxThdlVVHWTdgs
	UkJLXHQQFQVHIzwQd4jUwQ8ndtDKT9eLT9I9o/7M/oovkTlfqfHR5oBXS/Kq+0x+yQfD0f
	O/ZfCZGod9QfDMGz0U8ZoigbxWLKWeY=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Mzz+XZ11;
	spf=pass (imf28.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 895AC45A44;
	Fri, 18 Dec 2026 00:05:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E28A61F000D9;
	Fri, 18 Dec 2026 00:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552323;
	bh=trkDGsdN7inXcvHIjuE6l4bBL+tnPljFlkYQEvSN+nM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Mzz+XZ11sw6kscg4MEouJkIXa46m1Ee/TMnC9/hRfALGfnEmsU/ePk/8BW67KAjtg
	 aYZiNx38GKbSQQrO1tv9Ou8c/nCezCy31hFkI7Hk/2XsI9z0sxwVX5BhCvxILOf01+
	 hLJ4Zg27Vpjvhgfm7Ciaw5rPPy+RdUkuptPYTZ1cM3mnx1FlkIHaz/5M0bxRVWMSSL
	 CatmkcUyO2f/+BSIFJZ2FV1U4vcodK6M5gO4pbOu4eaFnbEqnnP2Xe69oDMqZS9+M1
	 ZzOxZ0d+XK3odx8SamWcgR1Pz8x0HLWjO7QrFM8PU4ZtgB/J+eqSzvs8COKe6NF65k
	 +McBUCiJA5gzA==
Content-Type: multipart/mixed; boundary="===============4651477930893269299=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <4d5c0a9c1f5041df36f1cc553182789ade465f69d273031b724bec5d82fa02bb@mail.kernel.org>
In-Reply-To: <1cf3734e49c7f41e7367467eb93b15cd5ee58775.1797549893.git.bgardon@google.com>
References: <1cf3734e49c7f41e7367467eb93b15cd5ee58775.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 04/36] bpf: allow CSS_TASK_ITER_WITH_DEAD in bpf_iter_css_task_new()
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:18 +0000 (UTC)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3B26AC0019
X-Rspam-User:
X-Stat-Signature: b7h8bzdkpibro6owkegsraupeyb1h6wi
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797552324-4151
X-HE-Meta: U2FsdGVkX197qZkmFsWFkb+/vvMliOj8cTWAxHXhm1Hh6fKe91D3ZH5MM/nZUXKLLGrYuFMvkG++j16c5isTGdhGKrWJtJWb/hipPn1Brp85d4QYDK3OKbhu3aTfLUmC9rMEtgESQ6uzEtonBsbb3aizG816ogbWTwzx7Qg7a1/RYgkDnRJUPwMU+4c1f5it4sL/YAyt2s2701m6VoI1Fwreg5HOtqSkJSROPogUudu5oA0BG2IGGT4nj0PkrkMgStJPNKGvs5rEN/7THKh3+JMJE0QfurfuGeHIeSLrFjnxalSaVBocwzcwVEtncYL/Su8yTOjo3VutK8vS/xD8zfVsgDwrzZGL/0jYTRyaBK12GVD2FM9McJjS0FS+zNxeyfceiCWTfLK3s8JT68IC9ROjaRkjmr93VufnuE0qq+pX3ig2QWQejOFYFS1kUrVFHR2XgiYdAmo5ts0wZk1wxx8YtJ4msRhP9tQH4mAvFiuiUFN+jehdzezdueXqx4chZakxb4zC5Lfm+Jwjn1sX1V7Pi9y1PeKo/nFLlW2pWk38ec0Iy1/jlA1a5r2DVTwrzBkaHR3vR3eVydhEmn2SmrX3DNofDni4fbAyhnBVeT5FtXI7kfcPSTMmcwbHiiYyW8YQ4pqulhdG7fNMpEibbc9RfyXf32TR6NfIWnM9iBXV86I6G/0A5mEmTdZox8IccRkET6NkQMJamVYJk1sOlw3U08kMIlygs84j8w6I8iTraQFAOPSPXBZupfWdMm8tN62mbNdO+rRxFa2IERQyXy3lNwD3YrzvM6eZoLQEOlcRF/9xiBBWb1hxNMe57kgrVKX6rA8H2OVREntx4fJ3qHfpkOk9MfgbfspzohrnqnCNS9uN5vlaDHZmt1fso38DvlGXbm64qalZKuB6wz7vdUWuSygSRhv26HA/EoFY9LMxQbRy5v+pViJ6N7oUUJDlSpmfJ9U2VpfgfEUf43S
 x6NU1Htu
 dOw8Ee9z8U02Y7aP+WOYi7DJLn9ifZjh11JX7f09f8v98mQgRNAst6IGOV/uO1Ljm7owWVFGhG7JINLZYExNoOoT4B//d8V5rsLdCpERwb1pw7UztuWblDVXv2NRNPkPqpCN7lehK3MwWmMP2OoVs+o05VqGmL/6avw/3NW/KoJmor2SsANMPj1e8gv4J5JyJPxF5FdRcVeYZDTRQH0YSosVkGw7AWC2zIJ18UjLFrdZOKL7+lZy4ppl4op+R7jryTAn0p48ReZCwLp0SM9UMmb62Up1B8YTpTaFeXDPglQX4dxizHvL0CTA5aBGtuuq2mpl0+dNphNwTyahhNgfbogjV/BqENPyb0adef5ag1iKhfbf1RaVTbYr++MG63HWuRxfVpsfXit8IuMmpgt0z/f0ejTqxfHJ4WnCBK3swGvASLVMtv8paiqsGubj0Zfx79tWd4TIdlPKjdetn9W12Alr9POIyOmHlEA8pLZ7Mp1coiuqAUZZsZtmfvLObxsVNnB51TSZV//LFqcWiWYMct6VFnAAQf8sMMk7jYySRgDGheda+ibT5Kt8a53H8we6iecUzjC78E0B7Utlzst5BLrqQ5GFyQklp7PPUC10QehVZt9dlCQnKrkWe+felDAcAQhsEAtEt+r8o+ZYjIrZB6lP1qfda36kFgiB5c5PLgvdlti7rQ0/SFZHOG3G1VuYuZDWXzQ29P+E9NML8O3/0MOHi41mwGo6tDiLstU85exmrx/rMagfHsN0Iqdj6zGDnwizpDLNRd6MErd8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4651477930893269299==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: allow CSS_TASK_ITER_WITH_DEAD in bpf_iter_css_task_new()

TL;DR: Nit only: the new comment on rejecting CSS_TASK_ITER_THREADED without
PROCS in bpf_iter_css_task_new() doesn't say why, since cgroup core allows it.
Explain it or drop the comments.

> diff --git a/kernel/bpf/task_iter.c b/kernel/bpf/task_iter.c
> --- a/kernel/bpf/task_iter.c
> +++ b/kernel/bpf/task_iter.c

[ ... ]

> @@ -1083,14 +1083,14 @@ __bpf_kfunc int bpf_iter_css_task_new(struct bpf_iter_css_task *it,
>  	kit->css_it = NULL;
> -	switch (flags) {
> -	case CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED:
> -	case CSS_TASK_ITER_PROCS:
> -	case 0:
> -		break;
> -	default:
> +	/* Check only valid flags were passed */
> +	if (flags & ~(CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED |
> +		      CSS_TASK_ITER_WITH_DEAD))
> +		return -EINVAL;
> +
> +	/* CSS_TASK_ITER_THREADED should not be set without CSS_TASK_ITER_PROCS */
> +	if ((flags & CSS_TASK_ITER_THREADED) && !(flags & CSS_TASK_ITER_PROCS))
>  		return -EINVAL;
> -	}

this isn't a bug, but could the second comment say why BPF rejects
CSS_TASK_ITER_THREADED without CSS_TASK_ITER_PROCS?  cgroup core does not
impose that rule, for example __cgroup_kill() calls:

    css_task_iter_start(&cgrp->self, CSS_TASK_ITER_THREADED, &it)

with THREADED alone.  Or could both comments go, since they repeat the
checks directly below them?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============4651477930893269299==--

