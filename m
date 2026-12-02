Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19B29606A330
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 21:58:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lot7ZidF
Received: by kanga.kvack.org (Postfix)
	id 71BD06B05BB; Wed,  2 Dec 2026 16:58:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6CC7F6B05BC; Wed,  2 Dec 2026 16:58:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5949D6B05BD; Wed,  2 Dec 2026 16:58:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 348916B05BB
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:58:46 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id BF55E140510
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:58:45 +0000 (UTC)
X-FDA: 85500408210.28.0B2E942
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 2945E20002
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:58:44 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lot7ZidF;
	spf=pass (imf31.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796248724;
	b=slSvJ6QQOhQ2spI2IR/gknumODzP4JTaL23m750QtpfmPImzygi8lGmgw2TftKRVvJ1v+V
	84b25p2/7oLWCPs/2SZ3kQG4Yd47DeKe6C/XdE8mLxvCjiybq8aydMirdCCSzYRGgnKwCm
	GrJKPc6oKNY2CUByhbN7yEgJJNPDUXI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796248724;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=S09kykJdmDFLFJuS3jacApJ+XGnZrmO2Pq3rdmQXxCM=;
	b=BAutNqULy6RCvdO43xmJytqOhkMOb/e/3jjOziRzLeEA4CCIJofCAhJRrYcWNYI4J5smde
	mA/x+gA+Sav8RgcQedA1hjkFG1D/xcSUcBwgG7GG8SBdDLEJbQLYP8XbUTF9RYKuS/gUbn
	Taee4jHCnnUNsR7Be3TQsV7+UwEqrfE=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Lot7ZidF;
	spf=pass (imf31.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 78C70409CD;
	Wed,  2 Dec 2026 21:58:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BCA81F00924;
	Wed,  2 Dec 2026 21:58:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796248723;
	bh=S09kykJdmDFLFJuS3jacApJ+XGnZrmO2Pq3rdmQXxCM=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Lot7ZidFwvwhMkJdlRwdjWdVkkUapiggbpHCBig2KRMQ33frgHOEdcy2zxND2diDC
	 c1bD+WkUZFQeNfmPCtaEUVLYKOMI+Mnk+cKwsGqKM85hbjxr2eOh/KitZgyrO6EF1f
	 85bZU7OH7D353BVnhiB343YscizdGFBT+FGJjaTGD+tT7v0O5GHx0TfuA6nVmbMDRO
	 n8rvBn9hWNEySPxFUAyf0Qa3L4auG3sRpuQWs1nK/So31U3eOVm/wulQZTe8q3O0y9
	 OnTQHy8gzgZCGEcOXXeemIvHzRgmm7O9OQD15sVoYdPPT4fjKH7jMzsoDfl4SeuyxK
	 LWt3sDd/DfkKw==
Content-Type: multipart/mixed; boundary="===============9107379043587650691=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <f12ccf85ee76a86bb072a15f631391550558f55c7c87567f333d2544d6d05b50@mail.kernel.org>
In-Reply-To: <20261202210415.517651-16-bgardon@google.com>
References: <20261202210415.517651-16-bgardon@google.com>
Subject: Re: [PATCH bpf-next v4 15/17] mm, bpf: introduce bpf_mem_cgroup_raise_max() kfunc
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,muchun.song@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 21:58:39 +0000 (UTC)
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: j9myhuj3tpt8goy4rk1jt1j5poypn8kf
X-Rspamd-Queue-Id: 2945E20002
X-HE-Tag: 1796248724-197536
X-HE-Meta: U2FsdGVkX1/4q5Mz06bPCJTY5uS390VwWpduZodyTLoRT893gcDnYLbbkAfMTqED04lylZkeIY+eXZKK+Pch40yBxZIJzxumezieeuLnv6W1qsKZUZFJM9yAGPopLlyscWFL5qCuDzxpitERQn6GexqW4OG2X00U8+2SwUusT0OasD7F0HuIL0Fua7HTHmb5vJi8ZagGodcSgTouSDZHpJEMAyZMj0BdhPJfFJegd0TkbxvZTuCSG7uRC1m6OI43sm0ytzn2Lw+ldbMXkQHvs7hT7GIZXNxy4gF1kbpeFPQdAF2IpoHh0buxB2Malm2lOdg8qY6+lrCoWgFTJqliJ9OZScsstyOD41wQvxrtldHxsSayKQ4jeXenHiwchv6PaROaOr8vF+h8o2231CReWCAvHL+CDVueGL95NxeQvZOyHDrlDi6QHZYYZFUadKYPc1rDM4FyvxUsbLHphCHjDN7Stj62Q7qtoqGRgLP5XXJ07iwUZf36ACDlnxA/eobTKWoyOi4cxjtjWD9dCzbGsQcTUG68a7dn31mFtibz+FGMV0QaBdCFLPJTl1X91FFncoOD2rF/jm5pDkaSWtr7crxAHdIhtMIjEw99JASLGLSWdeAklyhQwtXiavkdJfBwEIoaeKnbGcHss/geMldGTe1vfSFBBNhbXtBnfgBseNJvUO9Fid74AJBkABPR2ccU1QAexcO7jR9YFgDACM58zjwFPPIFOvC1CwI8hA2CxfTjThqeCUfj+d8nS0TEltpt/v7SpwYH+wsSvGKwDzbkFJ+k/chUfcKbKmc048TrJyZUHT0JPHEnuMn+A6mLWd9c/tHQBxpXEhq5aXY7bTjUbigMYbbh7yRUJTnMWthcEK3jsSUycjWf+gEprMVIUBQbuRtF1Iq3H6OPnM543/gHytjYRYRHmCG8s5gBFWYkFoMzf0IFWHKvJqqBMJAGvMe+EPbI9pcPYfGdKHtHakj
 CYW86xqq
 ZqZRYCoFX8w2Ecn2vsJh/w6yFVHukTJH2erltmUtbrdYLnSdFM4vRp48Ll9oCpXWDCutTFhDRLkMaNvpQyLQM5Hb8qPtEP9As3q51o1SnKXh6WhfNMjMcfQcIwlco0HTlbqMANMSadR+yp1kpiWzuzCjS7i0B9K2Scah3oZ4ZEN1V2d7GOhT8Q83FD7btbhTLVa5LSiwVTd7JgUxTO1l0JH8/1JtJtZOUvOJ7KhfvLFdWuKFCy8naoI9svv2KYWgCUhPOusNjAIAV6HKl5AabGeTN3Jy4xR1a5PCtUiCCWZu5CqntvBvzB37srstBBSgRR5aVCpaKq9222s4sI4cAnRIkDCx15mPJuW75uxuWX4XIn9ABWFQRIvMkRRENGMSdth3X2i5WxSFFVp2X3iUhaI2lV78/uS6YShTh9l6GBDDVtAKQ97sur9Ab/2Wlb/P3DcbvT59UoCrB712itL8O5/Iaw+ueJrIFRXhYkUz8B3RWBzRUKfpBiSektbb5RmCRG4DuJ068i0bvtLrpR2jHTkEpcEHfV3WMq2gYPc0pPCZAioiokY9L37pux6cElacA/ClHd2/YKE+ZhD73qwx83Z07/vFzxoKz1R/DboVkdv6Xw4g8hDxNr2DF/OUWr1f7/A8D2/3lzsR94OGo1wLCJkbqNzHzCLS6FRNayELoG5TSrS1BIq1MNjjQkSg1w97aIaPHds27vRnL76D/Ra5DtTYOHFvNcUqXm+Y874Dg+fxNvBfuipOnGygXxr80/9dwdp/J+6HZAl9daWs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============9107379043587650691==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm, bpf: introduce bpf_mem_cgroup_raise_max() kfunc

TL;DR: bpf_mem_cgroup_raise_max() looks registered for all program types, so
any sleepable BPF program may be able to raise memory.max on any non-root
memcg, bypassing cgroupfs permission checks; restricting it like the OOM
kfuncs is suggested.

> diff --git a/mm/bpf_memcontrol.c b/mm/bpf_memcontrol.c
> --- a/mm/bpf_memcontrol.c
> +++ b/mm/bpf_memcontrol.c

[ ... ]

> @@ -218,6 +241,7 @@ BTF_ID_FLAGS(func, bpf_mem_cgroup_memory_events)
>  BTF_ID_FLAGS(func, bpf_mem_cgroup_usage)
>  BTF_ID_FLAGS(func, bpf_mem_cgroup_page_state)
>  BTF_ID_FLAGS(func, bpf_mem_cgroup_flush_stats, KF_SLEEPABLE)
> +BTF_ID_FLAGS(func, bpf_mem_cgroup_raise_max, KF_SLEEPABLE)
>
>  BTF_KFUNCS_END(bpf_memcontrol_kfuncs)

This kfunc is added to bpf_memcontrol_kfuncs, which bpf_memcontrol_init()
registers with register_btf_kfunc_id_set(BPF_PROG_TYPE_UNSPEC, ...) and no
.filter.  bpf_prog_type_to_kfunc_hook() maps BPF_PROG_TYPE_UNSPEC to
BTF_KFUNC_HOOK_COMMON, and btf_kfunc_is_allowed() checks the COMMON hook
for every program type.

Can this let any sleepable program of any type (sleepable LSM,
fentry/fmod_ret, uprobe, iterators, other struct_ops) raise memory.max on
any non-root memcg?  The commit message only names bpf_oom_ops handlers and
proactive SYSCALL/PSI programs.  A program only needs bpf_cgroup_from_id()
or bpf_get_mem_cgroup() plus this kfunc, and it bypasses the cgroupfs
ownership and delegation checks that apply to writes to memory.max.

The other state-changing kfuncs in this series are restricted.
bpf_proactive_reclaim() is in a separate set registered only for
BPF_PROG_TYPE_SYSCALL, bpf_oom_kill_process() is limited to bpf_oom_ops by
bpf_oom_kfunc_filter(), and bpf_out_of_memory() and bpf_oom_proactive_kill()
are registered for SYSCALL plus a tracing set restricted by
bpf_declare_oom_tracing_filter().  Neither later commit in the series
(the bpf_mem_cgroup_raise_max() selftest or the BPF OOM documentation)
narrows the registration.

Should bpf_mem_cgroup_raise_max() go in its own set, registered for
BPF_PROG_TYPE_SYSCALL and BPF_PROG_TYPE_STRUCT_OPS with a filter limited to
bpf_oom_ops, the way the OOM kfuncs are?  If the wider exposure is
intended, should the commit message say so?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46974333971
--===============9107379043587650691==--

