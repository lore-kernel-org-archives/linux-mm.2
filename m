Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DFBDB606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 18:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lgutsPup
Received: by kanga.kvack.org (Postfix)
	id AEDF66B05BA; Wed,  9 Dec 2026 13:56:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AC3FC6B05BB; Wed,  9 Dec 2026 13:56:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9B4E86B05BC; Wed,  9 Dec 2026 13:56:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 6C9D86B05BA
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 13:56:18 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AD806C051E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:56:17 +0000 (UTC)
X-FDA: 85525349994.20.6A20DBC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 0B4884000E
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 18:56:15 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lgutsPup;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796842576;
	b=xqq1RIsZd/X3Wm6sj1rDyEldvi7XJFoRcjkkD8ZLdKsDEvS1ZbBLDOopQzozO72imiBrJh
	h9RrcMHHuIxIdgKtPUdjZc/3jz0wDY6ZIO5UkQP0VcGEwf2CuXd1PAv8D+Fu49R8bYMBxP
	jzYVOLviwhlfOHs2jFg1sWoMpKCsEis=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796842576;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dbFEVpqT8pPELACbq7Bce+XowJT2rBMn8izJ+DOgkZo=;
	b=gPufIPja28JO6HebnXmR+/pEYkH73SOo0ZVlyrPvJpKgQwvLVxPpPrIj4O10SMiUxxaqAH
	HQWil5k+TKNln8+nfO9dbKu89yxaAIxeTFh/vYSjdToRbZvi6n1lGSDzj2NyYrJ+go+TcZ
	Ql2KqX2HPKiuJL1H5yXalDCp4pWsyiE=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lgutsPup;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 905F961931;
	Wed,  9 Dec 2026 18:56:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1581E1F0092B;
	Wed,  9 Dec 2026 18:56:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796842575;
	bh=dbFEVpqT8pPELACbq7Bce+XowJT2rBMn8izJ+DOgkZo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lgutsPupVKU8/bbZNORanE4hNqjOhmuMacgCF58ZyvIQSz8ecX1vMVZEhPLYi7Nh/
	 EDN9lUvTzOuhk0/iuBElVqwXG3LrIcaAKRmcjLrWI6NmNDHVv3SQDeyLwaWpnggOew
	 JOB72csoMNhyMIt09fzJJvgaKp1q4xRhbCv6GI04CeGXFgc9jhJ4snpiz0KzR0P8Y/
	 x52dFEZGrqQzRa+APhepKrYzrcIZEs7BcJH7I9E3qNYK+hNsA60JqJZQ+APzG3EUD6
	 3JEwpQwDiYo+qjBua6R1bylxjIbp98+8biLyJPhJtZWOcGRVubkd5iQenanTF7bgJR
	 hhtJc0rzcHAwQ==
Message-ID: <sashiko-outbox-259398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v5 13/13] Documentation/bpf: Document BPF OOM
 handling and kfuncs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ben Gardon" <bgardon@google.com>, "Alexei Starovoitov" <ast@kernel.org>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Johannes Weiner" <hannes@cmpxchg.org>, "Michal
 Hocko" <mhocko@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Roman
 Gushchin" <roman.gushchin@linux.dev>, "Tejun Heo" <tj@kernel.org>
Cc: "JP Kobryn" <jp.kobryn@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "David Rientjes" <rientjes@google.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Josh Don" <joshdon@google.com>, "Sweet
 Tea Dorminy" <sweettea-kernel@dorminy.me>, "Chuyi Zhou" <zhouchuyi@bytedance.com>, "Yafang
 Shao" <laoar.shao@gmail.com>, "Lian Wang" <lianux.mm@gmail.com>, benbwgardon@gmail.com, bpf@vger.kernel.org, linux-mm@kvack.org, mkoutny@suse.com
In-Reply-To: <20261209183232.2129429-14-bgardon@google.com>
References: <20261209183232.2129429-1-bgardon@google.com>
 <20261209183232.2129429-14-bgardon@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 18:56:13 +0000
X-Stat-Signature: bqw8d7bkt78mwkyf14yfwthzqduwfrug
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0B4884000E
X-Rspamd-Server: rspam07
X-HE-Tag: 1796842575-394729
X-HE-Meta: U2FsdGVkX1/pv8HMi6sfIwLeqqfNj0YD08137GmWewlImwj/xnwARdlY6KBf0Hxb3pCfM4G/6F/lWE1UI5LHNKjxGtqZRLrzdTnyzRr2atyP3WVvUt0DnPxrFq7ILNJBbGVU8afumdk4YOLwjP7eYToALlNZ15eDD56N/JYYHTlk1yNYoAuYwJsQGtVLPY4JF1rtQ+86ohis0IwpegPr9ez+y6yC2PIEUaf7CM1dHCzLVes7V/plRhPRy+YrTnAEWSrFzkvK8YqD9rU+FKklfMeLIAvrQ/YTLCdagEJrrs+XCKfUPfyVWXtDs/V3qHNaTI/pl3ePlLKC8yPt1D8gwRRSDYARK3iGsJQTYKVxEoHrD8JUrPfL5DnxW+zJeGwUlkSUXbR/25SYbN2446rUfC/9le1eDvcmiGUNVFaAcJNYPZcC+Hf67guPig5yjkuah+3FjxGUwnv7sjqzQIkMtzFiIiEoEJAn8Gl7Sq/LtcxBy1BS+UxLZC8grg/utDHkQ+CS8G35wX/6GN5Unl8WoHZOe5j3CKxMYljW+RjPWAlYd29DlgZTjT7kv1Md5NH8FimjNPdgEEJ3tL0Epal67xyHC16V2v/o3D5osqPUDwnNba2f4ou8T7T5q3DzFyHC2lUFrhbkIqdENWNG1IzqlLTmzeTAdv15NLhxFTSmasENKE++4+vUOu4OqJLSPm+3TzvUSksLX0oLpevaKBlJ3sOoJhmqGQJrx+7FvM8TpXCaTd1DdtwXMNJkEqgSa+Hs07Dyf8+0MS1+vJRZCK31fTYbSu+sa+NWngGKLU038DyMfjhZuPEa8aa4NkBsSKpBS7Gn0GP3AmwPbOtnAsQ2VRYRxj6GPwyuQNutRU3iGJ1BfkPQ05/x3vw2PB7mUZxAPD1mJ5Y1ihT0mMVpHZA6v1BU7L9ybCAfyp+/Tcj13sVbO3URnobiSfP35fEm6fm+kdfXgoBhebtTev2bLtt
 ZVtHAHPf
 xD3aLUVnhK9JNHjdANh9SRWju/W5BrkkKKLAKwhKp4N2EQhnTrQVzExcgAlltGRnsxVDx03Qu+tTcxJNtESKPlt7G66jWpFk2GHmVaf+pZNlkiYu2YCdMhG6DFqqvREw9qxQjwqsgWffeFtlYOursML4neG4M94Ql3TjSP06t/eTVxqX6Q+Pvz6gogcscOVp+Pvs3gQ8qLi9WrijuJhNANFuJeyL03rv9NmxAj6Gd/v93IkQicqy0a++Zcdkx4ZGjeSsNxGzYehQZyyWDOyMwTIXluv7hHzdS5IBil83xld6GFSiDsHCV0k1T0sl5yIMV97az94TLD8Pu9ioVYvB63b/bE7FJcJnPqDXp4+kv4iyXX/KqPFSBhC0Z59hcX0gDAAgcoXCnAXyb1UIJTWa9s3AEDkQEKmIWpKcLQzkeQ0jqlfOxnYKLjVbL4XaQffAdkAicejlAMgSIr9qrcAEXYkq7RqrsYdp4Xlc4rwWRKGao5HNVPxOUT6BCTC6jZ9AqNZHySMGIvfM4lfSreMmKZhFrUN8dKq8aXzTZe2i+zdyKwH6oiAfcazKNcx4/GL5uS2ABYOKMcqPxuCXw4LfavSviQHwoOXDN4SDMdzVU8BQ+MvFQTSjr4pNGOLl9THF9osLc29dUlxxywc4GqHr4NoyMtcJChCQgSu9LxWee7E/Gh7mmlpIhWH+9/D4vf25fCaCsvnhYgbpRhH0phPQuPFEQipNMdWhxyzlrh4kTnrAbiYllQoB+wOFsnjICLMn4+yBNNi9ri8T0VRJ99mzQMEx5O/e/fUuoYEPK6ppUr78Pd00W07NNg05FO4ctN8wPVmDmtG36SDNC/+82WFYgU5vaUg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] bpf: bpf_oom.rst omits MMF_OOM_SKIP check for exiting OOM
  victims
- [Low] bpf: bpf_oom.rst omits CONFIG_BPF_JIT and CONFIG_DEBUG_INFO_BTF
  prerequisites
--

commit 500135de03a31e5e113d0a869bc9f1d51af63de7
Author: Ben Gardon <bgardon@google.com>

Documentation/bpf: Document BPF OOM handling and kfuncs

This commit documents BPF OOM policy attachment, execution semantics,
kfuncs, and the built-in CONFIG_BPF_PRELOAD_OOMD policy in
Documentation/bpf/bpf_oom.rst, adds it to Documentation/bpf/index.rst,
and lists it in MAINTAINERS.

> diff --git a/Documentation/bpf/bpf_oom.rst b/Documentation/bpf/bpf_oom.rst
> new file mode 100644
> index 0000000000000..a4a5ac0f05ef1
> --- /dev/null
> +++ b/Documentation/bpf/bpf_oom.rst
> @@ -0,0 +1,117 @@

[ ... ]

> +BPF OOM handling requires ``CONFIG_CGROUP_BPF=3Dy`` and ``CONFIG_MEMCG=
=3Dy``.

[Severity: Low]
Should this also list CONFIG_BPF_JIT=3Dy and CONFIG_DEBUG_INFO_BTF=3Dy as
required options?

Without CONFIG_BPF_JIT=3Dy, register_bpf_struct_ops() is a no-op stub;
without CONFIG_DEBUG_INFO_BTF=3Dy, __register_bpf_struct_ops() skips
registration due to missing vmlinux BTF.  With only CONFIG_CGROUP_BPF=3Dy
and CONFIG_MEMCG=3Dy, bpf_oom_ops is silently never registered.

[ ... ]

> +To check whether a task is already exiting due to OOM, read
> +``BPF_CORE_READ(task, signal, oom_mm) !=3D NULL`` directly via CO-RE.

[Severity: Low]
Is checking signal->oom_mm !=3D NULL sufficient without also checking that
MMF_OOM_SKIP is clear?

mark_oom_victim() binds task->signal->oom_mm to the lifetime of
signal_struct, so it stays non-NULL even after oom_reap_task() finishes
reaping or gives up on a stuck victim and sets MMF_OOM_SKIP.

A policy that backs off on signal->oom_mm !=3D NULL alone will livelock on a
victim with MMF_OOM_SKIP set instead of killing another task.  Both
oom_evaluate_task() and the built-in oom_mm_is_active() require
MMF_OOM_SKIP to be clear before backing off.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209183232.2129=
429-1-bgardon@google.com?part=3D13

