Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 852A8606A323
	for <linux-mm@archiver.kernel.org>; Fri, 18 Dec 2026 00:23:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTuyPpCl
Received: by kanga.kvack.org (Postfix)
	id E35C76B0604; Thu, 17 Dec 2026 19:23:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DBF7C6B060C; Thu, 17 Dec 2026 19:23:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB3356B0611; Thu, 17 Dec 2026 19:23:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id A8C5B6B0604
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 19:23:47 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2ED2FA04FA
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:23:47 +0000 (UTC)
X-FDA: 85555205694.26.AF00F2A
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf02.hostedemail.com (Postfix) with ESMTP id 90D2980017
	for <linux-mm@kvack.org>; Fri, 18 Dec 2026 00:23:45 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mTuyPpCl;
	spf=pass (imf02.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797553425;
	b=2eWS95SgJzsxn3/AoaSX/IKy22vhHZW/u7aY9EAVA4zwj2b9Ye3Xj2svZXVLSlSNToVhtD
	rD7vsNBmcSFi+kNuTsLKLnU5P4yeuyA/6wenyNblnLPwaUyZNp5AX8KFQRNDrMQ2U24WUr
	Z3k6Z4xGR+Vxn/h/mCC/N8wtL/9nZH4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797553425;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OsOyL0XDmbWb2ycW7QjHlxlnlbmW9AO9Und15pH/IFE=;
	b=z7vb6xxM8KM20+w1wZFF8xFSnwrKu4E3O072tiN8z5NpT39YtCWJY33xfdnvadBRnLakfj
	6J+6mSOn9U4KZssseUGxG6JkFhGSZ/f+zJif+zWhdzdy5kUMQcfoaLLBRAICEKcLxWZsHb
	Q810ihXIhW1m351/8ms5+tHABPDuK4Y=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mTuyPpCl;
	spf=pass (imf02.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C75BF60236;
	Fri, 18 Dec 2026 00:23:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8281D1F000D9;
	Fri, 18 Dec 2026 00:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797553424;
	bh=OsOyL0XDmbWb2ycW7QjHlxlnlbmW9AO9Und15pH/IFE=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=mTuyPpClz8ci2/ki4A088AyzFZKc273BoW4k9jPIr0BUYINMAQFJxJQYHOCnTTwN2
	 RRv6hhKuBh1qbXyDLl1dVmzkHcq8KgURVZt/VptV+M5bdAmf8FxBdbmWj7DYnynHLc
	 0vZ6A5Z/ufKSjZ0SBM6X96rGE5OW1DZ/naIN/MC0RMJJxq/uMCUQocWmvCg4WSBGpd
	 mO/LONvtrgBdirAyoqw3PMhvdvkCL7BPodvuNrJzkSWH0mZVkxOinMK9bT8UWZXn8Q
	 ZKlYBh57LKS53q2cXM54cF9waCgNCOV7oRvIiLFppwu3cVmfOVkf2xxIwt2C7C+Ez9
	 /mV5cDZ7Bb0fA==
Content-Type: multipart/mixed; boundary="===============4164189253753465947=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <debb60712b39a3609b6d4362e4564439ce49fc442c305d4025c7bcd05fb2fe19@mail.kernel.org>
In-Reply-To: <dcf3fedd1f6b0e24506b5f69b29e2489abd9bed3.1797549893.git.bgardon@google.com>
References: <dcf3fedd1f6b0e24506b5f69b29e2489abd9bed3.1797549893.git.bgardon@google.com>
Subject: Re: [PATCH bpf-next v6 18/36] selftests/bpf: Test userspace-initiated OOM termination
From: bot+bpf-ci@kernel.org
To: bgardon@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,akpm@linux-foundation.org,hannes@cmpxchg.org,mhocko@kernel.org,shakeel.butt@linux.dev,roman.gushchin@linux.dev,tj@kernel.org,lianux.mm@gmail.com
Cc: jp.kobryn@linux.dev,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,muchun.song@linux.dev,rientjes@google.com,surenb@google.com,joshdon@google.com,sweettea-kernel@dorminy.me,zhouchuyi@bytedance.com,laoar.shao@gmail.com,chris@chrisdown.name,peterz@infradead.org,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,mingo@redhat.com,benbwgardon@gmail.com,bpf@vger.kernel.org,linux-mm@kvack.org,cgroups@vger.kernel.org,linux-kernel@vger.kernel.org,bgardon@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 18 Dec 2026 00:23:40 +0000 (UTC)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 90D2980017
X-Rspam-User:
X-Stat-Signature: fcjefwde4azfhgjqks3nqzd3w5688u4y
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797553425-421715
X-HE-Meta: U2FsdGVkX1+qocAy4hjYxGq/bkxrmQgyEbDhaajFzp0/jT3cHyFmyf/Gj0mm2nBxyeS315nVtxnorZDxToZ1lDTABdRodlY4UfuSYlo9zp2HavoCCfW1iGsuEkQQC2RUAKNMg2BdS9E9rllXqY5WSkD+4dFudsKu/YZcuxqMBGvK4q3mwlzrA2XqP6O6/rl5zoTRDs9ONmRqB8KpL4vnmElR+obJOK7B4ENPbQg8x66W5s7XmYbmOBPLp4BvbOg5tTFxjPgbS24rObaFBTFa84/YkBOJ5agvmuYekTitX6DPxtO64dPTRhEM7SRpaIra0r269hItFvGPKG8vvqJPYIduD7rHfJ1KH3J8JSb+e4eoz99qJX9Z9d24FDmRdGjqCUxb1GoA7WuYZFmfXQn7KseWVo7RNfnGUxMal1JSRFOBX+hI3rEzjW0/GeD39k7DYkFgCPC9A9NXKBXykb6kVYCZDVu0z4W54Odc1Uqy3+aqZEy9SMB75ECV9rAoYZqZVinTfLCaRE1wqFA0XJVJkodd36LpOlCUKTgM4Avnw6PU5TiMhP87H/6pUZGtF3E6EEw65LMvUxWy1BgFtSbyKGm/0zuFKf2UCmYcXxUgWanVA0zQef8JkU+quk+2ASfTk79X5Y74C6ULwOJXA35Xw5Rbeq+jCoRZgJQaYtBJZ4exUzD0UiL373W9QrJI8Vm6dV485h91fvjMe+bEcMpmJaVFAozU/RT/JoOinxzzrwb+/9Auo/byYWqc23K+wYVd8qziKDvLLWEJOzmuiioOyyS1aB0l5wgUqo2Y5C2qNmCN6acxNfUhKJjJDukShBseuXgaTPJcGhw+gvVtZuKS9NEbSvgHhNir1RnnIdmeJHVGgGXzXjxnrVx3SbS4/i0Ker5ErMwc3xGg2wtCXjGBOX8gUcpuw6/x+1rznfgQSJJJbcvprdFQkgcuCwf5mxxNxFWGWZ4xfg5mVn6YG/9
 +QwUK4uV
 ESmI+doKkP/+qlaE7jk1DaGtFUYCoEPWgYToswX5l5pN9zAcymSWYXBVL4cdYuS3JnY95o/ud4lG0XqdVTbNbvRwLTEgxoriNzQvtzhRKivYIgP7JJU6+nmHqdDNvY0I+HG/0qwZpk+tV8Bzxtwc9mnwq0qxs7qlIffN74tIjp2wIavK/XyH0uyl4HznXVmgN7bYJRwD1RK9B+zVbnc2kmGcPxci3QaVi5RsgNvevFpU/zIntRIPN19d6L11ylSCv29SxKxxUCL/hWQ0tmS1hERBwE/w0iwZPXBimmWPE4uc6esFBoCukmgjBJRUy31q5YFfET09exNDOjxysAPNa9SMOMPFvd0AdUd40fI4DT9FRYmuOj1bVRZEb/ZNfl4w8dPQxenQbIo6Kdjddpr9rJQar3tpbZI/ubAPd3Y/F/6RO8+ZWz9IET+V2pKeEr1uPqOk0avHBz6BWnATbwbP49IxHuveUJTsZ2waJknwekPOgd9eIwa/8O6EmHu+8CUxvEakyZCSmGbf2a4vD+fizk9S8jp9UkNfzfBlD5zGPHiNNRzY+efCpNninTTrf/3e0MAKS056bAoZTU7zstrAmQJVXERSLEwfPqIxRCk8KiB3iKb9TLWqhaVb3i9QOOCjERlea+P0edwhKEpHBRL0dV+EnN8DxhaaVpriG8lKHzQ6BKsMW60OInE7AIWBcLmzm/oF5oVfoN496qihml655KXwQdA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============4164189253753465947==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftests/bpf: Test userspace-initiated OOM termination

TL;DR: Test nit only: handler_calls and handler_skipped counters in the OOM
proactive-kill selftest program appear unused by any subtest; assert on them
or drop them.

> diff --git a/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c
> new file mode 100644
> --- /dev/null
> +++ b/tools/testing/selftests/bpf/progs/test_oom_proactive_kill.c

[ ... ]

> +int last_kill_ret;
> +int handler_calls;
> +int handler_skipped;
> +int handler_misses;

[ ... ]

> +	handler_calls++;
> +
> +	if (!oc->bpf_declared) {
> +		handler_skipped++;
> +		return 0;
> +	}

This isn't a bug, but are handler_calls and handler_skipped meant to be
checked by a subtest, for example to confirm that a terminating subtest saw
no undeclared OOM?

Nothing in prog_tests/test_oom_proactive_kill.c reads them, and the commit
message describes the !oc->bpf_declared pass-through, but no subtest
asserts on it.  If they are not needed, could they be dropped?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50186363312
--===============4164189253753465947==--

