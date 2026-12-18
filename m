Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 24FE5606A323
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:24:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mbQNijSM
Received: by kanga.kvack.org (Postfix)
	id DC2316B0746; Thu, 17 Dec 2026 19:24:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D73186B0748; Thu, 17 Dec 2026 19:24:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C61AB6B0749; Thu, 17 Dec 2026 19:24:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C81D66B0746
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:24:40 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 541141603FC
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:40 +0000 (UTC)
X-FDA: 85555207920.23.CC8B702
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id A465EC0010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:24:38 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mbQNijSM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797553478;
	b=2yv1zBlCe6IdIct5bB0LOW42pkWQ2iggeIOPSMucU2d+Dp7b2mQYbeZiDRyx8Yp4vQE50b
	eRMnUArADQHosKugcMklSp2RGYcrNxhRukxcoqjapgbe+dEkVZw7wnEfzgEOkqOSHMVMtk
	jd7N4EWPKkficI8OOyXCFu1fkYhDYS8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797553478;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZFKVlkDvAvM5lqoT5L0irdttijEfxuCAiO3x7dLx3sI=;
	b=o9hRaxd2d8BAKpoMNu1SZ6SIlrA7RZMQZV5+81U8U5m61wR/BsJY7yewr30ewjw8KFgBex
	/PFtuuqAO/XQnrUzYO0tuxOtM/UaMxODEa99oSDMgNm0IDmHoEd9CD0MABJmgmo5j8BKqI
	9+K0qmd0unMhZ281VskBMvzNYQwVKZ0=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mbQNijSM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E988A45923;
	Fri, 18 Dec 2026 00:24:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A890C1F000DA;
	Fri, 18 Dec 2026 00:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553477;
	bh=ZFKVlkDvAvM5lqoT5L0irdttijEfxuCAiO3x7dLx3sI=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=mbQNijSMuDNOPzKqNDnqMXNHITajpl2Dm7MGbaib0zAYr76A+SjxBgTIHBD6N2xHe
	 akse/w60I0/SMp9rv1d8+T2ZPwirRYDiMTHV6qcM/cMzL4KjNB0/zhM4SxQ153dgBP
	 X+C8IcGTnEt3UONHwv7XGGnnJH2hR5ZLCKHEFON36L4tgXjZv9WxSSOwcAaM/qJw76
	 dkv5bm5CPxZIr4ynb2Dbg0qa7eu9XHL3uAYA5GnvFT0zcpU2JyCi+q++bZpUe02j1e
	 v7SuJJGnLsmPdsLoCTQoaMIGoKjiBM0ZR3s6Y6legrC3c7jWVSfIQ8WQh0Ngii19qT
	 klr+J8neasjNw==
Content-Type: multipart/mixed; boundary="===============1329345685072232567=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <96e7426690d4ac07c90c63958fdd7516280384e8b09eebfe04ecbbcbf1e68299@mail.kernel.org>
In-Reply-To: <ee9bd9c7dce7aee91e314e7f44480b6f3088fe13.1797549893.git.bgardon@google.com>
References: <ee9bd9c7dce7aee91e314e7f44480b6f3088fe13.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 33/36] bpf, preload, oomd: support runtime disable via enabled parameter
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:24:33 +0000 (UTC)
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: A465EC0010
X-Stat-Signature: o7msuxcffhkrkst43ndrageucerihda6
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797553478-391591
X-HE-Meta: U2FsdGVkX19XxZ+fvPU65Apud0Gm4XJ3iUYKBRGszXH/XjilWhDbyHpwrbVd3rdmqnBCYwVIooJhLs8sBMHQzlSoonTqZARkC8k/IQUjNbxxpyvF1KbQ6vz++KohK43vfVwDEDn+cc7hE89kIZNUhesrOVSzthkVKQ7tJBOXQ7AYJvzFwEmnSQ62DODdE1MG5apH9wyFmxt8vX72DL34KFhwUua44vaX7ofgNLHMLBhqj74WjRrkolWEkE2Pu1TdNKnc/o5Ge2unsKSnCyuwFrz+2exaXlqfLi1+w4NFGTkMowksNLK8A5U8HgJtuzsZDAUw7o3I+FD4NdJpn5rvc/btI7GYa3oe+LuLc8xYK/SMTmWy/9FFGvhgT4xfr1rcGfsyMgxhz8Gav9Hf+kepeRNeLf7uW6DYIMzE/xultmhIq9Q6GN4L+8qkmzTq/06aVQaAkxS0AzvI7P1V7rwCY4kSuV7rMFCBnlKn4ceky/qgaZ6eOz89cVwxhxlZqqxuR9tnoJgdXIfNV8r+e29vntUivkmmL6irbx3SwSvQSF1V2WKX7G7BxZz57C3lsOYBa+uDbpT9+737o7WfsnpZpWUCdGwQhmheb13WfQ3gGuJdP3me5cJKEXd5e2QFV+CLpZOZveqnFg29Za24B6/yccRrzvp+gtfMo8wpI3z4xFwSUfbK+AVsySHRpAU3nIZkAPI9WAKg/z1D2YUNHIEYu/AZA1M2LPd2XTbMbFOQwZHJJ0Inmz6/b414oOoCDz5T+MnhF8iOxdFS2uK8epDvzgtD4TCAXeZ3Deyn/ZlQyOK7txXqE7gX9YvvQGa2ytqWDlWqohaHETETjQRUUhfoLm4jJtmh1ji6jKbDFKw3guJj5P9jLirbKws5dKX1i+rcw7FH078CNK7UmVLmkUstrkaCoIKEpcGy69LKT1al0lpXacPPjrSlR/9Nym5NrWbWpvfChz4vVi9DiwocM9u
 irV/Q5FN
 EH1nIo/+QDqtm+85S+xLHcYWjfa1/f6Qv/Bxzvt6lQQZjIPWgYfI+S21IXdyMhEfjYiYjXM1sgHK9wVV5gLNxIvGSMkUpf8QTbfQiUEbW+ozeQ2w3CQ82rxMJ/oz3t4j0Oq2jFcLNPqRWbM9zoNABhA9Au+G2hKlEtvXuPFBm3bHa8AFQ569Al2hbm9lQ4o2m40EkArFwy8jlS097GNH3DHEzYXoMUSpD/t75UpYQQUsQLgZL77orRQa+WcsH1XxFPjWQc96whFf3/qtaATgei2hu/pityw3vMVAlfuEQn9Kyj+/zH1/ZAiXaEgSq6qzKtgPZMBE7pqvE72o91AKlQPXE8NCszajL1D6Jr6L+BL4YTDmQK74LdNj+75SUkFWHeHI9/hdVCmSvFFIe47AbAnptvpnnOpBmOo3VgI6meV2+qr7eXKf6VHUyNCYgjgTL6Gw361nuv8q92b9/+8sNbSh9fTIKu6FyKeKHdEkkqq3znig731qNp3cactJikW/kNggq4yvQcZygRSOEx4I2hp6yTl3ALXnt7VSRhXh+H4jzWephOvk9LIKZw18AvIGu4UScx1qqSCWPavO+gF7QGt1p/OGFzYqzcn9LUEiKsZXsASOMD9qNBmMDdALrczs+HXGM366fYlc6zk9Eb9WE9m3IKQRrb90AGcvSX9P4aKjulJY+kGclDOgCt6sqOewMh2XkveMmTDZlSgWXJKilCK3vSA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============1329345685072232567==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: support runtime disable via enabled parameter

TL;DR: Writing 0 to the PSI enabled parameter may not detach the tracepoint
link if another process holds a reference, contrary to the commit message and
parameter description, which may need rewording.

> diff --git a/kernel/bpf/preload/bpf_preload_oomd_psi.c b/kernel/bpf/preload/bpf_preload_oomd_psi.c
> --- a/kernel/bpf/preload/bpf_preload_oomd_psi.c
> +++ b/kernel/bpf/preload/bpf_preload_oomd_psi.c

[ ... ]

> -static void free_maps(void)
> +static void psi_teardown(void)
>  {
> +	if (maps_registered) {
> +		bpf_preload_maps_unregister(&psi_preload_ops);
> +		maps_registered = false;
> +	}
> +	oomd_preload_detach_and_put_link(&tp_link);
> +	oomd_preload_put_map_uref(&wq_map);
>  	oomd_preload_put_map(&threshold_map);
>  	oomd_preload_put_map(&monitored_cgid_map);
>  	oomd_preload_put_map(&cooldown_map);
>  	oomd_preload_put_map(&stats_map);
> -	oomd_preload_put_map_uref(&wq_map);
>  }
>
> +DEFINE_OOMD_PRELOAD_STATE(psi_state, psi_teardown);
> +module_param_cb(enabled, &oomd_preload_enabled_ops, &psi_state, 0644);
> +MODULE_PARM_DESC(enabled, "Attach built-in BPF OOMd proactive PSI trigger at boot (default: 1; write 0 to disable and detach)");

The commit message says:

> - detaches and puts the kernel bpf_link reference (reactive and PSI),
>   freeing the link_idr entry instead of leaving a zombie link;

Does writing 0 actually detach the PSI tracepoint link?

tp_link comes from skel_raw_tracepoint_open(), so it is a raw tracepoint
link, and bpf_raw_tp_link_lops has no .detach callback:

    static const struct bpf_link_ops bpf_raw_tp_link_lops = {
            .release = bpf_raw_tp_link_release,
            .dealloc_deferred = bpf_raw_tp_link_dealloc,
            .show_fdinfo = bpf_raw_tp_link_show_fdinfo,
            .fill_link_info = bpf_raw_tp_link_fill_link_info,
    };

So oomd_preload_detach_and_put_link() skips the 'if (link->ops->detach)'
branch and only calls bpf_link_put().  The program is unregistered from
psi_avgs_work_tp only when that put drops the last reference.

If another process holds the link, for example via BPF_LINK_GET_FD_BY_ID
or 'bpftool link pin id <id> <path>', then after:

    echo 0 > /sys/module/bpf_preload_oomd_psi/parameters/enabled

param_attr_store()->oomd_preload_param_set_enabled()->psi_teardown() leaves
the tracepoint program attached and running on every psi_avgs_work, the
link stays in link_idr, and the parameter reads N.

The reactive policy differs here, since its cgroup struct_ops link has
.detach = cgroup_struct_ops_link_detach.

Could the commit message and the MODULE_PARM_DESC ("write 0 to disable and
detach") describe the PSI behavior more accurately, for example that the
kernel link reference is dropped and the tracepoint detaches when the last
reference is released?  The documentation added later in the series
(9eb5ffe41ca6) also describes the PSI write as detaching the tracepoint
link.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============1329345685072232567==--

