Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6774606A31D
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bWhfguCl
Received: by kanga.kvack.org (Postfix)
	id 3FD336B0733; Thu, 17 Dec 2026 19:06:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3D3DD6B0735; Thu, 17 Dec 2026 19:06:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 30FA96B0736; Thu, 17 Dec 2026 19:06:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F162F6B0733
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:06:03 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 49CA11A04A7
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:06:03 +0000 (UTC)
X-FDA: 85555161006.13.2749B06
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf28.hostedemail.com (Postfix) with ESMTP id C10A7C0019
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:06:01 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bWhfguCl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797552361;
	b=BtKQgUlKkZ5d5ZGnDuWHXzfJKhXnbal8P4hkZv+5asYP72y+7cLsuQS2YyKQEQ51c+5UhP
	YnF0NZN1Jnk0upPEWvpPADM9/F4jTe6q6vr/Q9ea11aD7Pk48GtpYf1ZddmjiLsxic5Bxq
	JP09TVkTNfW/O7njH7uLKsFOP3vWZC4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797552361;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2qYDbaDQcOSc5OTGngcizq+hnmbXWethNRUvN3xkLzA=;
	b=mvAcWoGn7NskM5UWOHadhzVk2xoIu0t8CyO0e6lpfFd/mChXLlzaxZ8nvwk4ycdm1Lkk/L
	XyD1rqTQjMuqYmUmpKG4q0cdrFzWKyzSgJTXAR8/UjJ5Vqv90n5O+39vnsE+hEqzcAHtIm
	m4y7rb9pHQB2LuLUYeaHjw+QwlMxTZ0=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=bWhfguCl;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5FBE961927;
	Fri, 18 Dec 2026 00:06:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85A4E1F000D9;
	Fri, 18 Dec 2026 00:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797552361;
	bh=2qYDbaDQcOSc5OTGngcizq+hnmbXWethNRUvN3xkLzA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=bWhfguCl297loHR+8zvNtCsKwgkfsEIDCPTk7BS0wV1FcWAuvvu3uMv6foy+PXluE
	 28QVizzhv9pzFFFF80d0pfJYsBDjstVkok3O2+VYFJqxMTVxkjfwyR6lsWwbnXsxTv
	 nsIiPysQDoszMMF1aTttRtYJ6jBkEY7N3KCltFcWg/r4j9JP2kybhfJ8qxcIlnQe35
	 yoE3kDJFOaa9gGRxy/UBvxsCohzdPQilhPbkEiT7EZ5o0OCTEDXb4CcXTNmYyJZY9L
	 a1kLWw9eRd2xckVc+33Xl/Iy/S+qrSE2LqGOkRDSD8n3cMzbvOpdPwhj9e6apaxMHV
	 lzFy4NVEPl2eQ==
Content-Type: multipart/mixed; boundary="===============6787312446339207124=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <ba665517ad93ff732f25adefa545b235b2bfc8c3a23270ba9e2a2cde1f0b6521@mail.kernel.org>
In-Reply-To: <669265cec6ef1c346e2ba018d7bbdc2d1becd594.1797549893.git.bgardon@google.com>
References: <669265cec6ef1c346e2ba018d7bbdc2d1becd594.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 22/36] bpf, preload, oomd: account for clean file cache in threshold policy
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:05:56 +0000 (UTC)
X-Stat-Signature: 6jzancw9hn4qxoyq4tfd4g1m1uiqu8em
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: C10A7C0019
X-HE-Tag: 1797552361-699902
X-HE-Meta: U2FsdGVkX1+JUnj6H6Md3EFLhATW8pL8+Nbi2nKlldjzH2IjjfHL2PiMrOuu3LWN73wVoBN6WHWZGDAIU5wqU5rxi1s/vclwjLalSWJySyd9jmvaoMPfoRXD0P5MikL18IBkUYa48132O+voEbAW0bpgctfdlWMHPqlF2ejJvzO+1/2N7Wgr+iYWc1E6fn99e689iKkAD12I3Up82gwaQ41LaKjoaR2yGhHJjHp+qPyz8h/Uii1SUP6bB0izZxILncTWQ6JyJrohDTuVHxYsDLZg9hPZ8y/HMgrMMQT0tHg8w7piAC7L+qyRgq58kIZrCsvFpbLQUpFl5KPQ5fU0bWKeYfh4jtt9KVjsxRpc/Bxnh/1wfapSpdJL6qh7i4ZCM3CTLeaPGTs3u31FjrldjDd1VwJTgOd2gqa42uS73O532yEpER1kE/G8v7R16lNHkwEvVZ1C3pOYxG7V5EVS8UUM059K244rJYmcKeVTmQI+dpeXCP7zcxkwwdSkDuB/d4v465TmgahZZdOJpjpC3AuDumXgzlqxyydrIp2Na5G1uI+18cFz47D+pjBe7XzLHqcqL6tRr9DAvKv2ySqPrYS0zgSmZNe8TCUKqAm1D0hBcsPZ1IYF+N6CwFCdnIL9zhwLyd0Wbq30F/PKDC4H/A0p/urswjbJ982pN0rflDSR7Sb0VDk0q61Iul5Hz+/1EHhxwH4LTP1uYs/VmozmqNpMzXHq2U30BDuQoXffAvA5YZ31B7l/RafoYxd7zsedW6Vf91109RYdN/5x+tttc+nCRndwiLG8OQ4FP3dncoP7AzZmYAS0uz1fisuwemlMIXs5YgWV2LMDZG1y+iM/JN41av4FEQ1RxwRIAMGARP86LkzieOLtbs43DPMw653GyhT4n+UMLa1fQiMSegK69x0jt3ZAd6n2Wj1+btVS3si+JIGZV3KB3+l4JRmBSeKuBI3SH4vtzvv52gBWpFX
 A0j1qhxp
 EZ1IR4yHQbd3nVmbAb2uUGpcfD3C6533gRMFgI8TxEPj/knBYhDACR4SselctKH2/P0c5BuF+5z3x3gb76KzYxBugSZpmTiqeL5zZYv5omymOqENZ5k4OoHVxzXEWnMKlihc9nIbhbRDruHbwz4LWVzI4NCoUeWqbMy7e5dp/kiziRLGNmQqNwjAmtPFTNBiV3RygOWf5M2CbePMiGXs540aX9ktBtHSXQJYaZVEtiL44kALAytdqmefuMlqDz6AuS1GaglaUUJi0yXHnpbcC+4oaT3R+4MD9xcvvDMNJoDqEEt74bw1Rmgk8Qgny3xPwfG+XXt7Ven/unZxYf00Q0SWWaDo07Wop4EzgkS7vqtyEdFOWgxklvsvvkt3uvkn9VSckyBxGjmxaOL8NMkH5PaASFkMSFX9pVXVwRaD/F7ZlCEnTagNXAFmARFPja3mtqLYs4q2IUiStArE+ncPrQhXSMjS5V2Z5DHSmRd2/FqJfNTGy7nJBPCLTQJzX6kjru8sK3h25z4R+d41d0Hz0r1uNn3hIjhBba+BJg6Cd6YygmsZrxt1OKOp4XLdlw0Z6LFj4ujKRxlJJViPnc+NOZKkPMpsdgGCH8biqfQJVydr21+IwOeY7aoAFyXnthgJN51cH+tmaWOCWTchGKcaTvZBXA0U1ku7BP7i0kvGmpyuh26zpxS1pgqeHgaaI+sYaTAWv9J/bw7lKd1em7DcBC1NiaQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6787312446339207124==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, preload, oomd: account for clean file cache in threshold policy

TL;DR: Nits only: the new clean-file-cache helpers and selftest duplicate
existing code (host vs memcg helper, memory_holder.h), and the CO-RE enum
guards may be unnecessary.

> diff --git a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
> --- a/kernel/bpf/preload/oomd/oomd_threshold.bpf.c
> +++ b/kernel/bpf/preload/oomd/oomd_threshold.bpf.c

[ ... ]

> +static __always_inline __u64 host_clean_file_bytes(__u64 page_size,
> +						   __u32 long_sz)
> +{
> +	__u64 file_lru = 0, dirty_wb = 0;
> +
> +	if (!bpf_ksym_exists(&vm_node_stat))
> +		return 0;
> +
> +	if (bpf_core_enum_value_exists(enum node_stat_item, NR_INACTIVE_FILE))
> +		file_lru += host_node_stat_bytes(

[ ... ]

> +	return file_lru > dirty_wb ? file_lru - dirty_wb : 0;
> +}

[ ... ]

> +static __always_inline __u64 memcg_clean_file_bytes(struct mem_cgroup *memcg,
> +						    __u32 long_sz)
> +{
> +	__u64 file_lru = 0, dirty_wb = 0;
> +
> +	if (bpf_core_enum_value_exists(enum node_stat_item, NR_INACTIVE_FILE))
> +		file_lru += memcg_stat_bytes(
> +			memcg,
> +			bpf_core_enum_value(enum node_stat_item,
> +					    NR_INACTIVE_FILE),
> +			long_sz);

[ ... ]

> +	return file_lru > dirty_wb ? file_lru - dirty_wb : 0;
> +}

This isn't a bug, but memcg_clean_file_bytes() looks like a line-for-line
copy of host_clean_file_bytes().  Both have the same four
bpf_core_enum_value_exists() blocks for NR_INACTIVE_FILE, NR_ACTIVE_FILE,
NR_FILE_DIRTY and NR_WRITEBACK, and the same
"file_lru > dirty_wb ? file_lru - dirty_wb : 0" formula.  They differ only
in the reader they call, memcg_stat_bytes() versus host_node_stat_bytes().

Could the two share one helper, for example one that takes the memcg (NULL
for host-wide) or the already-resolved indices?

Also, are the bpf_core_enum_value_exists() guards needed for these
long-standing node_stat_item entries?  The NR_FREE_PAGES lookup in
base_free_bytes() is read without one.

> diff --git a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> --- a/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c
> +++ b/tools/testing/selftests/bpf/prog_tests/test_oomd_threshold.c

[ ... ]

> +static void test_clean_file_cache_credited(void)
> +{

[ ... ]

> +	cache_pid = fork();
> +	if (!ASSERT_GE(cache_pid, 0, "fork_cache_holder"))
> +		goto out;
> +	if (cache_pid == 0) {

[ ... ]

> +		if (prctl(PR_SET_PDEATHSIG, SIGKILL) < 0 ||
> +		    getppid() != parent_pid)
> +			_exit(1);
> +		close(start_pipe[1]);
> +		close(ready_pipe[0]);
> +		if (read(start_pipe[0], &c, 1) != 1)
> +			_exit(1);

[ ... ]

This isn't a bug, but this child setup looks very close to
memory_holder_spawn() and memory_holder_cleanup() in memory_holder.h.  It
repeats the PR_SET_PDEATHSIG plus getppid() check, the pipe end closing,
the wait for a start byte, the ready byte write, and the sleep(1000) loop.
The parent side and the out: label also repeat spawn_holder(),
memory_holder_start(), memory_holder_wait_ready() and the cleanup.

The only real difference is the work step, which mmaps and touches
/proc/self/exe instead of doing malloc plus memset.  The copy also uses
write() on a pipe where memory_holder_start() uses send() with
MSG_NOSIGNAL on a socketpair.

Could memory_holder grow a file-backed mode, or take a work callback, so
this test can reuse the existing handshake and cleanup?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============6787312446339207124==--

