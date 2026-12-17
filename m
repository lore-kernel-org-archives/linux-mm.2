Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A082F606A681
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 12:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IQp1Ddsi
Received: by kanga.kvack.org (Postfix)
	id 87AA26B05BB; Thu, 17 Dec 2026 07:49:56 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 84ACD6B05BC; Thu, 17 Dec 2026 07:49:56 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7616D6B05BD; Thu, 17 Dec 2026 07:49:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 14C7A6B05BB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:49:56 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 9930A801D4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:49:54 +0000 (UTC)
X-FDA: 85553457108.12.601E0AC
Received: from mta0.migadu.com (out-174.mta0.migadu.com [91.218.175.174])
	by imf04.hostedemail.com (Postfix) with ESMTP id 877EB40008
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 12:49:50 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IQp1Ddsi;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.174 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797511792;
	b=Ar1t6Q0B1F/b5tCGViDplV7tyoiExz+tGQ4is5cblxtxYhhohJoPDdY3bYfSzlmNF3M3CS
	0UuUZsCDgosjrxMlkVmZirQtwxUcIwtXAAyWcmfS143MVZ5yhmf1RIjlvV82q8M2bTY57/
	DDh3+nMsPhkEG6MOoKR6UFmLpkL/3f4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797511792;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YbcIA9M64L33eay6rO/6psvcxwvYjUxfBkTmnYPHkMs=;
	b=NaxUQS5rahjgGtT4bESrAI4G1lWpMYTdHagOsIq5AZvXA6ViRUPvCLT2hN0ElA0dKLOq8Y
	YOw3HCAdf+yj9A5+xJ3793OMMH0mN8YCfGiXy757AE7ufTm8hwP56mExm8ejF1n6xKq8Hh
	2RjZogskBc9OOIZnb43S3TOv698EqSc=
ARC-Authentication-Results: i=1;
	imf04.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=IQp1Ddsi;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf04.hostedemail.com: domain of ridong.chen@linux.dev designates 91.218.175.174 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=05sspAiKWAVbUBDVeTEcYhfFRKk9TTpGg5JPxheaBkA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797511787; v=1; x=1798116587;
 b=IQp1DdsilgpEoDeFBkBrlvNfWWA9KEQ8QROZtcqcIS7bqPEGN9fjnY4DdfirG61wqTxBV66c
 vEOCp/d5tRe2i2DaAGU+8X9fMK5ZWF1Vq8Jo+UIzLpDE6Nrdk3rx/pwhtMteW5AZI4UAL8PwVx+
 PUN3yYx+J4jIkF4ZpvrNtBVE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id de2ebe9df229b485;
	Thu, 17 Dec 2026 12:49:47 +0000
X-Mizu-Trace-ID: de2ebe9df229b485
X-Migadu-Flow: FLOW_OUT
Message-ID: <eac9f1eb-421c-4aa8-99d7-51a065fd31b6@linux.dev>
Date: Thu, 17 Dec 2026 20:49:37 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 07/13] cgroup: Rename the task walking seq_file handlers
 to cgroup_threads_*()
To: Tejun Heo <tj@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>,
 =?UTF-8?Q?Michal_Koutn=C3=BD?= <mkoutny@suse.com>
Cc: cgroups@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, bpf@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 Oleg Nesterov <oleg@redhat.com>, Zhan Xusheng <zhanxusheng@xiaomi.com>,
 Zhan Xusheng <zhanxusheng1024@gmail.com>
References: <20261215205342.1042564-1-tj@kernel.org>
 <20261215205342.1042564-8-tj@kernel.org>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261215205342.1042564-8-tj@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 877EB40008
X-Stat-Signature: 68dcmkqef5o67n55i7h7ts7ssunw89yz
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797511790-418928
X-HE-Meta: U2FsdGVkX18jskSvmVdFHKNOPU8LGEZ0sj3iQUhTUmbgvxSUAg81BlZkEcUH+ZTw1VyU+czuru2p2c4/bzYwt/F+b3xHiVNfudg2R1lkBSgf+1IJP79gSfwGX/OE7YzA9zL4LP8YbUOQ4CFQyD0wclUiIRRHN4jd3ddcUzvULDEASZLJhGwHo8jm91fyFroV5ireAb3RPgreZQxiEa/RFUXPTixGwRJxNJM3BMaVSXsEOKuRvu4qHTbkh3+/yTlMUeG2JEO5B8q7PK3IOAi10XTI0A1jF2vnN4YxWJEFXlMwQJvxrWUoHrIZ4Cgoi2Vv6SESsAarNwVkIyI6P+byJAkQYTR9bAo8HUr4TkT4h5F+Wa5+F6MKB+fg+xMBWdolzzCzGjrMZkTJwJL2slNE7ZdXEsU8O2EHyo6YSSCU1huLe9AiJ/ztJsBo7FtiqHz5tSz3DYoTiJGwJMGjzJQK6UfGx5bOmwFUDATNj/TaFnXa8COVAQgGEzb3uT8n+43EOP3yz4x2nAMek08mlvYcbmlQIrnKnMw+wnVSNJjm39mnrEzY8wDV7y5gkib80ZCuw9rq09PLXTvtiCWSu8ZvCdI7XuXD9O904pKzZ4Dg6nQnGw5w2h4QDnLPsC6tHWnCvvUwwRwcSlQCD7CtrWCV56bAVRZAP0bMu3ZO56ovEZpHyZJ2TwlNo3rXZ6cRThFw8slGMK7OVwgXACxeiLsb+OmEsVB3VStl9KrB66dmwG1lk0VleerkiI2kDwVejYNhgG9jzRwxfKSg5WQejcxLlGmCdsKcLIPVMPZURCAkTsFpRZnPtG3drcl/L9fG6SYSncTfYDzeoZA1lsn05wmXe5Nw33XjAd5uJQOHQ0wtAvpMhtX1qZRy0vyMXQdrxWT3OXiei7nyyl9r0NLduosriRT3KYVUtEam/hc35DY0uakmI6E50GBY7CZddZbYvfwcho/DpBrz/qzUEbpoZy9
 wco5lFIv
 L/CgLlRE0pNJ6pwvStGVudH/PPidBRteLrMpU12PG1Z0yuzdLdnAZ/6NPVf0Ih0Ng4aZ4fzr1lOFERHYZtnLwXRDh2x6qO6z9iK9vARa/scaizKMcD/592pnZXRvxOe205Zk6+Hyezq4DisOHbVLNj0olGlvekVl+og8/bF9KFigqaosYsF1mj3Te2G2gefuaP4z3DICQM2uWiVgtYxhHlQvVLz9CIC1uDL3FBlj/wKgBlvLlg70aTTnGCr+QD6fUcv/mtgSc99xO7MMt6t6a6wPZBbj1wk6djeed7+PIoGYTyXPmq8koVAv4axZOsKQxLdiwckvl4wUWdynrcCGJig4R+LiPsY4nTiNVK9+vWJHCD2J7K/7iUdmv9Mx2JFd4/ZpiWrBDnbH3oeP5RM54guItoWh270d0KSmBlTHG7+tCrIhBu7PCQATB7ANojeguWT8pa25IMOHS7kah+Of2xxmlyYLt5jN/fXIuuH911GGJIljiV3VXAD2SaQLgWQHzAk1U0h+GwSaLVJpjB7egQ3ubpszlgEMCRLivrbrItVD8G8D6NxRqJGZr7HFJXSaoi4raik7yh1mtUw8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 4:53 AM, Tejun Heo wrote:
> cgroup.procs and cgroup.threads share the seq_file handlers which walk
> tasks, and they are named after cgroup.procs. Rename them to
> cgroup_threads_*() to prepare for cgroup.procs getting handlers of its own.
> No functional change.
> 
> Signed-off-by: Tejun Heo <tj@kernel.org>
> Tested-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
> ---
>   kernel/cgroup/cgroup.c | 28 +++++++++++++---------------
>   1 file changed, 13 insertions(+), 15 deletions(-)
> 
> diff --git a/kernel/cgroup/cgroup.c b/kernel/cgroup/cgroup.c
> index d5618f6c5552..a6816c01550c 100644
> --- a/kernel/cgroup/cgroup.c
> +++ b/kernel/cgroup/cgroup.c
> @@ -5635,7 +5635,7 @@ void css_task_iter_end(struct css_task_iter *it)
>   		put_task_struct(it->cur_task);
>   }
>   
> -static void cgroup_procs_release(struct kernfs_open_file *of)
> +static void cgroup_threads_release(struct kernfs_open_file *of)
>   {
>   	struct cgroup_file_ctx *ctx = of->priv;
>   
> @@ -5643,7 +5643,7 @@ static void cgroup_procs_release(struct kernfs_open_file *of)
>   		css_task_iter_end(&ctx->procs.iter);
>   }
>   
> -static void *cgroup_procs_next(struct seq_file *s, void *v, loff_t *pos)
> +static void *cgroup_threads_next(struct seq_file *s, void *v, loff_t *pos)
>   {
>   	struct kernfs_open_file *of = s->private;
>   	struct cgroup_file_ctx *ctx = of->priv;
> @@ -5654,8 +5654,7 @@ static void *cgroup_procs_next(struct seq_file *s, void *v, loff_t *pos)
>   	return css_task_iter_next(&ctx->procs.iter);
>   }
>   
> -static void *__cgroup_procs_start(struct seq_file *s, loff_t *pos,
> -				  unsigned int iter_flags)
> +static void *__cgroup_threads_start(struct seq_file *s, loff_t *pos, unsigned int iter_flags)
>   {
>   	struct kernfs_open_file *of = s->private;
>   	struct cgroup *cgrp = seq_css(s)->cgroup;
> @@ -5677,7 +5676,7 @@ static void *__cgroup_procs_start(struct seq_file *s, loff_t *pos,
>   	} else
>   		return it->cur_task;
>   
> -	return cgroup_procs_next(s, NULL, NULL);
> +	return cgroup_threads_next(s, NULL, NULL);
>   }
>   
>   static void *cgroup_procs_start(struct seq_file *s, loff_t *pos)
> @@ -5693,11 +5692,10 @@ static void *cgroup_procs_start(struct seq_file *s, loff_t *pos)
>   	if (cgroup_is_threaded(cgrp))
>   		return ERR_PTR(-EOPNOTSUPP);
>   
> -	return __cgroup_procs_start(s, pos, CSS_TASK_ITER_PROCS |
> -					    CSS_TASK_ITER_THREADED);
> +	return __cgroup_threads_start(s, pos, CSS_TASK_ITER_PROCS | CSS_TASK_ITER_THREADED);
>   }
>   
> -static int cgroup_procs_show(struct seq_file *s, void *v)
> +static int cgroup_threads_show(struct seq_file *s, void *v)
>   {
>   	seq_printf(s, "%d\n", task_pid_vnr(v));
>   	return 0;
> @@ -5824,7 +5822,7 @@ static ssize_t cgroup_procs_write(struct kernfs_open_file *of,
>   
>   static void *cgroup_threads_start(struct seq_file *s, loff_t *pos)
>   {
> -	return __cgroup_procs_start(s, pos, 0);
> +	return __cgroup_threads_start(s, pos, 0);
>   }
>   
>   static ssize_t cgroup_threads_write(struct kernfs_open_file *of,
> @@ -5845,19 +5843,19 @@ static struct cftype cgroup_base_files[] = {
>   		.name = "cgroup.procs",
>   		.flags = CFTYPE_NS_DELEGATABLE,
>   		.file_offset = offsetof(struct cgroup, procs_file),
> -		.release = cgroup_procs_release,
> +		.release = cgroup_threads_release,
>   		.seq_start = cgroup_procs_start,
> -		.seq_next = cgroup_procs_next,
> -		.seq_show = cgroup_procs_show,
> +		.seq_next = cgroup_threads_next,
> +		.seq_show = cgroup_threads_show,
>   		.write = cgroup_procs_write,
>   	},
>   	{
>   		.name = "cgroup.threads",
>   		.flags = CFTYPE_NS_DELEGATABLE,
> -		.release = cgroup_procs_release,
> +		.release = cgroup_threads_release,
>   		.seq_start = cgroup_threads_start,
> -		.seq_next = cgroup_procs_next,
> -		.seq_show = cgroup_procs_show,
> +		.seq_next = cgroup_threads_next,
> +		.seq_show = cgroup_threads_show,
>   		.write = cgroup_threads_write,
>   	},
>   	{

Reviewed-by: Ridong Chen <ridong.chen@linux.dev>
Thanks.

-- 
Best regards
Ridong


