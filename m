Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 87BAA606A333
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GBH/cTqA
Received: by kanga.kvack.org (Postfix)
	id 3D3EE6B0729; Thu, 17 Dec 2026 19:05:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 30E406B072B; Thu, 17 Dec 2026 19:05:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 24AF36B072C; Thu, 17 Dec 2026 19:05:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 667FE6B0729
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:05:32 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E06AFC0514
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:05:31 +0000 (UTC)
X-FDA: 85555159662.11.5D54483
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id 55DC7100010
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:05:30 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="GBH/cTqA";
	spf=pass (imf14.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797552330;
	b=DhPS6oljJ9CUdjW5Q/RGJlkFfeVTLCGWa392aVvEOEA4xprZc1gBpHAYtavjePhecjdi6G
	INHyUxjGpXMGyVGwSfO0Bn50kxHFaoMSZY/DsXL0W93UCswJ1s6mkvIys5ou0dOMZpgbpC
	giY6vfJxog7CVuWM98zKrcF6A+Er5JM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797552330;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FIsD8yheHZJzuX25s36V0BM2oKCn8X9yfNo4L9obR68=;
	b=u1t7L4Tyn1/ND+4sWWyv7pEyDmggDpTjHqxgM9SzfHyqWITOHBr+yRBwujupjp81cJHWWa
	FkamGk2HNxeTh/Z19N6Rgvo5sdDnyyqng/D8STsvagzJYrecm9g8sDv70OxJdDoFmE0YIl
	ZYngA6SvwtBMf7lVSA6/7L62Js2SWi8=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="GBH/cTqA";
	spf=pass (imf14.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8E8E245E3C;
	Fri, 18 Dec 2026 00:05:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F4351F000D9;
	Fri, 18 Dec 2026 00:05:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552329;
	bh=FIsD8yheHZJzuX25s36V0BM2oKCn8X9yfNo4L9obR68=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=GBH/cTqAwAZqqZb/31rQ43nSMmRP4LNVEXlw+/XTjvdWhNRxGtP3OdT/CHaHQo99h
	 THTKAR7csbUZNtBtRXBAs01tX0oToV6v1HHHRqmX4Ckwt78tZh7bgCdrW+BLQ2btch
	 HZPRMk6KIlBhfQI7MIb8d0gqdypul3DAk34zkkqzQXfhNclfJOj+gPZ4LJKnUpOLSz
	 C7hwNhVf1/uNKOmruQtISR/6Cc0mqVqxlZRrYXYvzgVhN8J8PyJLBlhnd8bOQRjK8S
	 XeU+Ne/XOP15NToVOV555dTcCb78F6NTjjfqCPUM+ao2zcX9aDZ5LkxdxqxzxRLy48
	 gxh66HFVbuOkA==
Content-Type: multipart/mixed; boundary="===============3284758353390661394=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <08cb7d05b428438e329b8b21d64b16fb6531d32024e67b135fc70d4cbc81ca97@mail.kernel.org>
In-Reply-To: <cecd2073ae585566bf9aca3f1fabc2ab3dbbdcbf.1797549893.git.bgardon@google.com>
References: <cecd2073ae585566bf9aca3f1fabc2ab3dbbdcbf.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 25/36] sched/psi: add a tracepoint to psi_avgs_work()
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:25 +0000 (UTC)
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 55DC7100010
X-Rspam-User:
X-Stat-Signature: r7du4qn1xgbe5aw6xadb19dpdxt7p6tq
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797552330-348540
X-HE-Meta: U2FsdGVkX1/5wM8nAd4G4EYaNcesh3mU1ltfI+YkNubCGHP8LaUds+kSPQu2S44vBVcjjNk2kkiIXr6YMno+C4JBGM3eDMcMv9WyVlTcqMbVIvhoQHE1g1yz4397bMpuV1/nWWF9G3wLMKLQxaQZ8GvbvSrXdoibTax05fE0mfgatUqeiYt7lmUlhaUZncbnhOtt4CZNkXyntS6HODQmo5IZpsrRPmtQT1d/g/YF9UK2t5XCIzacOnJ5KlOKsGHrSboGgEmwzADKJ4v0Vjsqvlu7mCkKAstW3pZNYOdwUpXQzZZtxLPo3aBPLL7zpfeRGMJTQ7EMdxW7Odp3/buMJ93ru8uM5phD4OGQ37j6Te3KEsm6lgSQNPYcdIUQAprV9iihJqJg3kcTkHzlWf0/yeLLtp81doyauwY9FiXCm1fRdn+bo1hwcdMIaXKMMJyY1MZQoGBBZO4lsZvbjHB9aHHpZ1ZjJ1v/FzHHekRC7GLzcVGS2eyT83j9YuoVen1vBohdCIkY2aikYMwVnx1Ou0g942QPODndxt0EzDJCKyntXBbDUUmfccXdbX82QDB147QapoHjwh4aZlag6eeylgq5mrXDzKLp7FKoQlqmfFOmek7KfqZLLWnbhp8GI5JZOC2SxxohjTdLIa+NYImDY2WBTA61IQcNsPxH7s9S/x50lSbH+WNyXSV5CZvjyHZ6zGXOTvJKXj1RprHJWc3qu6YKr69a61xjvQyNdCnif5zHgkTb22U9WbWUrECZtKgiohFAVixmOV0+0TW2UMaPMG5neT4uxlzDpiThSFwVhf3RbuvQNxImO4opwpMJF3wL7zE9jMQU+bODAaqhnQQTnM4SEvnOr3cUmlqkby80ulFdzPrPyk9hTyGHhQx7VXPIGnGANo2NGInivLz5bUhfuPjEn6x5S8MDfZ+nvIbgmvaqO6Zf6mztQZC6ozqB+d64igtkUc8km6Sg8xla8Xz
 w40yEmrX
 3CkSbWq2mw2gto7qOkFwY04B5uwy66LoqvuRTdkZ5lrGTQ6RrsE/ljk35/8do6SEVRvWhQdrPvawNzLeVB5+ehqzEcJUQ/8gTCYZ0HLn9o1WOpvdcos18y12YgztsDSUCl44vboQRsu25cp952SFRRsK08ZFw8eLDg68B3xfhTfq7Tlw4Mp8CRKgNUzt+jzlTJ6/86g0TCXmd78SPEAAO7pS7PjwT08/eFXEFy36iilN1vSUFZJ6G4BA5ibSHDpYSHqRmlt7vtwZVlp7LK9kr8fHOyIu5TN9n/ITmvn1PFlbTopLyb3GKaLFhPX+AfZczlqEqjL/+nd/M1ui/kZ2mgPcsTr7p8XjiwjOVcD7jIGkAaHXoZ9d4+c0RIKMZr6qhX9RFEMZzghs+nq0leBUiakKrEpx5y8q32lncQzbkj3QSZJTZ7teeigeU9xY6xdOlF3Aj2Vt68T7Kw/Ld8EHkm3y47HnwIQE7qokIIxqsoxF+ZF10v6Nq3kBd3tsuOSBS8adexRVEB6gaGbE4hhqJfLLKOojoJGVUVBoBGTWGuwRpXfUTPSRkrvLBy8p/CO9vqSrEfGhZYhVIXDDoscKGklAMhWtwwsgJPNeLSvKiT8WOu/UeTkeYOoc/b2h+HxLdhDA0qIKUz9iXmAXwzOU3Ea6ka4b9MGE0Pwm+jBl/GKMoY4MwKt26oNDETY/BGAF1xidfvWCJHlppa+p3QxdIJmpLNiQwBUPCVXkFsgOIcXEtDlde5SI4CWgU00h+6AnVvhBDT78IO0tBri6YRm1Y4EnP4r/SYDKvrnXs
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3284758353390661394==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> sched/psi: add a tracepoint to psi_avgs_work()

TL;DR: Commit message omits the cgroup teardown reorder of psi_cgroup_free()
in css_free_rwork_fn(). The new comment's rationale (psi_avgs_work() seeing
freed parent->psi) looks inaccurate. Suggests splitting the hunk or Cc'ing
cgroup maintainers.

>     sched/psi: add a tracepoint to psi_avgs_work()
>
>     Add a bare tracepoint to psi_avgs_work() to allow BPF programs to
>     monitor memory pressure.
>
>     Add include/trace/events/psi.h to the PSI entry in MAINTAINERS.
>
>     Signed-off-by: Roman Gushchin <roman.gushchin@linux.dev>
>     Co-developed-by: Ben Gardon <bgardon@google.com>
>     Signed-off-by: Ben Gardon <bgardon@google.com>

This isn't a bug, but the commit message does not mention the change to
css_free_rwork_fn() in kernel/cgroup/cgroup.c, which moves psi_cgroup_free()
ahead of cgroup_put(cgroup_parent(cgrp)) and kernfs_put(cgrp->kn).

> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -5768,6 +5768,13 @@ static void css_free_rwork_fn(struct work_struct *work)
>  		bpf_cgrp_storage_free(cgrp);
>
>  		if (cgroup_parent(cgrp)) {
> +			/*
> +			 * Cancel and free PSI before dropping the parent ref so
> +			 * psi_avgs_work() cannot observe a freed parent->psi
> +			 * via group->parent.
> +			 */
> +			psi_cgroup_free(cgrp);
> +
>  			/*
>  			 * We get a ref to the parent, and put the ref when
>  			 * this cgroup is being freed, so it's guaranteed
> @@ -5776,7 +5783,6 @@ static void css_free_rwork_fn(struct work_struct *work)
>  			 */
>  			cgroup_put(cgroup_parent(cgrp));
>  			kernfs_put(cgrp->kn);
> -			psi_cgroup_free(cgrp);
>  			kfree(cgrp);

This reorder changes cgroup teardown ordering, and kernel/cgroup/cgroup.c is
not covered by the PSI MAINTAINERS entry.  Could the changelog say that the
free order changes and why?

The new comment says psi_avgs_work() cannot observe a freed parent->psi via
group->parent, but psi_avgs_work() and its callees (collect_percpu_times(),
update_triggers(), update_averages()) don't appear to dereference
group->parent.  Is the real reason that probes attached to the new
trace_psi_avgs_work_tp() can follow group->parent, so the child's avgs_work
has to be cancelled while the parent reference is still held?  If so, could
the comment name the tracepoint consumers instead?

Would it also make sense to split the cgroup.c hunk into its own patch, or
at least Cc the cgroup maintainers?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============3284758353390661394==--

