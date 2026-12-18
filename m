Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5424606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 02:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=oS7XNf/T
Received: by kanga.kvack.org (Postfix)
	id 6ED286B0763; Thu, 17 Dec 2026 21:07:10 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6BB9F6B0765; Thu, 17 Dec 2026 21:07:10 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5AB9C6B0766; Thu, 17 Dec 2026 21:07:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 0223C6B0763
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 21:07:09 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 0E8E41A0578
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:07:09 +0000 (UTC)
X-FDA: 85555466178.08.FE56DDA
Received: from mta1.migadu.com (out-101.mta1.migadu.com [95.215.58.101])
	by imf30.hostedemail.com (Postfix) with ESMTP id 33D528000E
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 02:07:04 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="oS7XNf/T";
	spf=pass (imf30.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.101 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797559627;
	b=gBc7uDbavg2P62y3m3H4DDOnauqyOus9icfCaAplsv9isYxnblqsy4yHsSsYK4z2QHCcik
	1wCpSPmHxMBHZYlWw04ZpgfLsapWNX4tRzZfiOaK2B1GuRECxmyD++Fo42WvVkbcDOvkOv
	Y+2NyHpvKCkFpZSyLv6+fTeFGXx22mk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797559627;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=PMhPsp6FByPh6Y6c+qeSLShGGhzOxeurdRgh9SPzeSo=;
	b=W0Ymck/MzCyRlsYlGXDAG9G5cDCd9UPR5qv2BMnCD+CfWTyIcmGoslVfa6tSgu9udOmx2p
	YhlksaIUk/q6Fp9NuXNjRB8sPPe32Ve7WBMozGO6m5ob8t9yihuYsSfJfyDxfGtQEQVGyW
	t0q9FpZ6efEmRz7U7mkzflTIDHHacPg=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b="oS7XNf/T";
	spf=pass (imf30.hostedemail.com: domain of hao.ge@linux.dev designates 95.215.58.101 as permitted sender) smtp.mailfrom=hao.ge@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=M83HxjK+iGXICw5QQxAxxKWkY437Gi9P8xWkpM6ram8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797559622; v=1; x=1798164422;
 b=oS7XNf/Tp51Qf6YsG6MNFAWHM6AmztnQNdnQKWfRlm2dVqcgCqpqTZZRMbsdaOIYOxuENant
 tHI8p6WTmCFRbPa1MdQKQfnkopwHV9rzC/nJvSMzz52pQdMMrwxpKKYysaCN1KuEz7AseYZFh18
 99Ze6NU3PI4nqU3evVwh1t4s=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id b3bb17e1cbc7bbe8;
	Fri, 18 Dec 2026 02:07:01 +0000
X-Mizu-Trace-ID: b3bb17e1cbc7bbe8
X-Migadu-Flow: FLOW_OUT
Message-ID: <14211ecf-a2d7-4c04-88b3-33b9753a25c7@linux.dev>
Date: Fri, 18 Dec 2026 10:06:54 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/2] mm/percpu: avoid unnecessary obj_exts allocations
To: Suren Baghdasaryan <surenb@google.com>
Cc: david@kernel.org, dennis@kernel.org, abhishekbapat@google.com,
 souravpanda@google.com, tatashin@google.com, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, akpm@linux-foundation.org
References: <20261217164853.3671152-1-surenb@google.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261217164853.3671152-1-surenb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 33D528000E
X-Stat-Signature: 9toszpkyznk8nqx1w9nd7bqto8po4poe
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797559624-167103
X-HE-Meta: U2FsdGVkX188Glffwquaq2vp0WJNsquO76/SZN6VuygNNDuaqYxnkeWQWKQqb9HIPogyxFuVHF4BFvErNJsLCFsrUqqiYZ7IzlXdvvfwnSbYbMhhZwgY5axUqbi7bMkJOT8sYhXIJtU5QsUt+Ztdas5XfBrJ1ff2MKkrLPTJx53TNzmu+dNrC843La+d+fcbW25GQXxZxT88EnC2hmkJ1+vVS1JG+8R7nJH54fzyF8/KWMGWYn77F7zthnF9LFJ/gMNAjJMDDJp2HbIAGB5vxomC/AfOpZv5InP5M/l2caW13NeAdBeDJtJrDNT4lJIgvA41bxK4ew1Zai3t2H1cLbLKqcLyq9AGf5CS2TyD2f9OMzkASDEVW+mo+yypNRq5enVIRKBps2y+DuSDdFSj5qve7dwDgcd8TyDMwkd8neDmuuitWh148aqlWXt+JHYZgnF+tM2xCrHLScwlGLM4am0ySsdZISzyjjoCvVISvKJc3EpO45tvR9Czsu3wJOX7E5Tto1SLh8Uo0G0/40lYgI+yJOP+lddHCEopd8MGxMXyMvzYM3wcRojAJkip/7yKxCMzRkwUOmMKgj7iY2aP2h9gK3BkLXDlHpwb48IfKB2ALAnuM1od+Z1FqOM7nVHofQ91E7yGUmbTmIIrmXReeKzzAv5zdgkNspzm5mPoMzxvKdzUafDvlUJtMLKJ0EE29XyOSjM+YZnXZdLhwA7/6aJzAZ24P8GMr4MWT6QWnnVvpFR4U3Ne1CEwvWgnvwolvQLqlfpNolWtt1YhbgDXAmE9mHzg1r/UHboKPUwrVDah+6ZgyBU0+ynTra3ObF6wgLl08eH7cbNpmZxuVoC+NPGP6u3DmaH0P00USBNAchd3MxxSZcEBA22gGFElutBdhGWbK03yhzwgCkIy7Hh2lgtk195eHnSVobrU5EyzRYcz651hdtA52hS+ZZg4Or/9NyQKLnRgZOWWkMTbc3C
 Xlim/U5e
 yaiHNob0QGncvVq7QUtrlM2ASHZGdRNLf4wyWADVSK+XJGfM5CyZ005tPRv0grN53Aq/+XeL9xjGWoxAs8E+y1urSpjAXQRfSMIhhfsfgU6Fn867nqGFrxan076GpMob9mZV9V86cNLnu012B4so5C8eXSZKx5lLWcqBZx+0I7VWioIwjKYwMcolEcsithllPpju/9BTRmTa09xi+b2LP8KMds1Q8ajBjk1uTLNf0h8cWGThBM+beI+MdN+fks41LvSAUSWiHMkcLYsmxmhZtpBK0Fnq37jvLib1IOPRAbrE8PaqA/VEhN+5cSLe+u4A7nmXQhvVX8iUQqaIzWjvrMrDAYiURKrvyzKCLzetYyoOoI5FpLIvp2fZfTtGZzKsy7+GU3QCmOuvhINW4HpUbxln/3Zv6xk+u00ZQUsyxanqkU5XCxg9di5dPdRrRJYV3e0q2XwMxWtfhlf/OSb420pikqqdrIQmoTkwwIsf1CTn8W0qONe60Ia3ZUT0AFiONuACFsoXyI2RdCmV6SyVPJdSICQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/18 00:48, Suren Baghdasaryan wrote:
> When CONFIG_MEM_ALLOC_PROFILING is enabled but memory allocation profiling
> can't be used (it was disabled via sysctl.vm.mem_profiling=never, not
> enabled by default and not requested on the kernel command line, or shut
> down due to an initialization failure), every percpu chunk still allocates
> an obj_exts vector. If kmem accounting is disabled as well, this vector is
> never used and its memory is wasted.
> 
> Prevent these unnecessary allocations by checking if profiling got
> disabled instead of relying on the config option.

Fully agreed.

> 
> While at it, move need_pcpuobj_ext() to mm/percpu.c where it is used and
> refactor NEED_PCPUOBJ_EXT-dependent percpu code into helper functions to
> remove scattered #ifdef NEED_PCPUOBJ_EXT blocks. This cleanup is performed
> first and does not introduce any functional changes.
> 
> Suren Baghdasaryan (2):
>   mm/percpu: move need_pcpuobj_ext() and clean up obj_exts ifdefs
>   mm/percpu: allocate obj_exts only if memory profiling is supported
> 
>  mm/percpu-internal.h |  9 ------
>  mm/percpu.c          | 69 +++++++++++++++++++++++++++++++++-----------
>  2 files changed, 52 insertions(+), 26 deletions(-)
> 
> 
> base-commit: 0e0e2f5d12322892964a2717c1b63ab239d6ec71

