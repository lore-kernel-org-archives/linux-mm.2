Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0098C606A31F
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 02:35:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfDD3eX4
Received: by kanga.kvack.org (Postfix)
	id E150E6B05B4; Sat, 26 Dec 2026 21:35:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC5196B05B5; Sat, 26 Dec 2026 21:35:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D027F6B05B6; Sat, 26 Dec 2026 21:35:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A32D96B05B4
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 21:35:13 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B6759403E7
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 02:35:12 +0000 (UTC)
X-FDA: 85588196064.03.A33DD09
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 25B6040002
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 02:35:10 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OfDD3eX4;
	spf=pass (imf27.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798338911;
	b=C2YGQpfNEK5VhpOKddW6rtXNacUNGvIpmyieqDINsgQbjUPBE/Vs/5TV9UppvLdOxqIur6
	0tgETz5LnQAnkFq43h2mzqbpWp2Sv95Dk7pp/weu2FxtaLw9/31LpMcwnqWj0hQrY9sz/C
	of939hcn+izAkZF3Ic5EcQfrxCGF99Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798338911;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=o1ybT1S3ZL+xBvHfvzEnRJ0exp4wbU5Yl6UenyZgQ8k=;
	b=Qjo2bzsqKbB9FhpLeIQ3et+j59kU2XuH+choqZSiv9v91jLw81BSYzl/2BlUEWHyTtet0h
	tQpohHBPwbiof+R0Rr/7y1Reg6jiMY5Y7W0dsAWrx9bYhUVyriSy6l0M/OVI+U70GWH47i
	PoAKAeqUuz4m60V2x/Cizm5F4Nt+Ioo=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OfDD3eX4;
	spf=pass (imf27.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 9332B44208;
	Sun, 27 Dec 2026 02:35:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E8301F000DA;
	Sun, 27 Dec 2026 02:35:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338909;
	bh=o1ybT1S3ZL+xBvHfvzEnRJ0exp4wbU5Yl6UenyZgQ8k=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=OfDD3eX4TdPeb8VNi57kYL/94mwXIxXXWIjaT71GJ5evCnn3r9EW9HTpHwvNMUyB2
	 d9O1v7E0FJaSu0yLllmlpmRD7+QAHPyPIooBJPpMj/wRgeIfTZzfMF3lGsLsmtunRC
	 7i+OILpXfy87SPOF/hyPv/sD0Ho6SrKfvuYdmvZ5nQiE43mF0OwEKN3pgi8TWMyhv5
	 SS1xraOiILsIACn7yZCwUKoqEOiDgZv7sepO62iqpFJh4RgWU0+qCC4nP6jOwTXqm1
	 ysoq5zUYrr5X80bng23exnDH29GdOXsNr3ZOiYv1pXs4N/UJ6dBBX3UWzPCZNLMyG6
	 +o2b/RnXMkCNw==
Content-Type: multipart/mixed; boundary="===============0288350351501767214=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <92503398b263dd92e342cbcf2e00c98fbcfe4ffb32e933a2013c2c86e54d0d8d@mail.kernel.org>
In-Reply-To: <20261227014533.2705394-7-surenb@google.com>
References: <20261227014533.2705394-7-surenb@google.com>
Subject: Re: [PATCH v3 6/6] mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers
From: bot+bpf-ci@kernel.org
To: surenb@google.com,akpm@linux-foundation.org
Cc: david@kernel.org,ljs@kernel.org,liam@infradead.org,vbabka@kernel.org,shakeel.butt@linux.dev,pfalcato@suse.de,jannh@google.com,rppt@kernel.org,mhocko@suse.com,hanchuanhua802@gmail.com,baohua@kernel.org,wangzicheng@honor.com,ast@kernel.org,song@kernel.org,jolsa@kernel.org,ihor.solodrai@linux.dev,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,yonghong.song@linux.dev,emil@etsalapatis.com,brauner@kernel.org,jack@suse.cz,adobriyan@gmail.com,corbet@lwn.net,skhan@linuxfoundation.org,rdunlap@infradead.org,surenb@google.com,linux-mm@kvack.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,linux-fsdevel@vger.kernel.org,bpf@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 27 Dec 2026 02:35:05 +0000 (UTC)
X-Stat-Signature: xstt3sfdfcqignw8s3sz8m3s9feusm6g
X-Rspam-User:
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 25B6040002
X-Rspamd-Server: rspam01
X-HE-Tag: 1798338910-482597
X-HE-Meta: U2FsdGVkX1/9qXTtkHDZxIpvWJk01V48xPR24hylhTeEu+dSx6i6ymMdYrVSvcqeqgTUriNY4yeyqC6AqIii4ugAxe6bVHII9kKpJf6woEDCRU8rsQHBL5E4I97WgQ8pejbso8Gqpp0faY1LTNyRjsue0Lh3ulKW2yf0edElV5qIuiWhwFGq3CrQNkv8pisUlI/mo15wBXixx80UIu2x5ehDQqeltUW7dPjwGXX9kZKvX7CCmeWDl7dZ/bvKF5WIP6BlLDOn1VDtMfg5TDzCFnYmcX1DtMDtJvPwV6n4YQBl8wqRfKuQ3KXzmYBt/RxNjMw3KlBVpFhGsLZNsa2larw2q1Av5Or2JObaGm94bgldyS9DfLcgGmVVnwawjr5bUtlf1M+LTX6IAcUfD/kHx9F/m/OWzsVgE1P/DUTQQlasKNkUEjJe5pttQy0Om0jfBi+hHzSu1u+K47ldRSr2JApNuH1B3XuKlHVfjiHnyCzdhsGbKkbB9yh6+7aSZ3A9gmPCDvJ/VEsgMr1/3OceqlXuyT3RxprEPUIzLT1bDZoqUbzvqLAe/7CfoxwXGZIL33QbsWa7LW6+ksz+4ePtEf9HOc3R0/HMMtvxXLPfuCN/8fD/ObHCh7l8tqxVsMPZEr0VYE1fgcbKkKUf831ZppUmOdpc7sbgVJa7H9Ie+VNscjTNSDYw3+jVd54qf4ucPSEISkUQiqEAljm2LsuacXSawHYN1IbjkuXvBnqY0YWTodA0xSEhXslOfBXH0nM7tg3GKsHRnoAxmYt0HuFyin66GgpABrs3fvQ73KmfgHR2uGlW2OrFzJKippD8ulXX82U6gYUn0yNCmqY6szNtLKWYh1X/d7PdrNQH1yzypykqSBE0fgKxqTH4RMa72HBwX5yrOpPM+RhuR7jOM/QwnVF6qecFepObTEB6hkbPbvhPNunhX1rm+XQOkbC0/zaAP14T7ZrW7tnySlNHrXi
 4eTIMQwE
 OEJs0e8Ts8hqj/2eRoGZJyaz4DJCDWb43LluiCDy/VLv3oC9UTGdL6xbvBs3mbvD1vpxZ4UAUVVPwVPG5Ny6RSCH38mDK5QntOjNqN5faaFD6IeDWFc0KnmREX76rP/+UCMXeWtXuVTne5+72YBpNjv/qjgoT7ZN743FmSGqPBFMt2Nn0uUB2NeIDxjiqT4B7n7ltalYX9TP0VInL4M0vtvoF7bZfxmgYcc1NByG+KYqpV3TiYZ1NQuelJusakyLKaYrQaUlKvPg0wqx7CRJO66OqwjPM0r+SRsLmwWk9kjRNDTOumFiKDPstK/pckQDOG4gW3bEo/vzqUfMGNs4B+FFvWjQHBRPhmeylGxDOHJMhjFPsIaNeLFMEIH/dO5ZCDEb8B+Y6AAx9jdtMKJXd92XkepmYF+Nmlz+Bu9kHHdc8FTt2CKVERGe1yk6HDZ7JOaHiiDridtHUgYlpLUnip6s2xHDXDIIK5GtbU67BjiQEo873IdztIQhkhWC447JKXFkgCZdEK2E48zWryJ/e+8Da570s887m9Xt2feYSGJRU644LLEtLVpzcw3eFg5D4PM5lts46EdO+tPLq4vYk525pmq3WvgxThq+3j3OxYd7JAd9QT6E+LNxWV6Zl8x8+zc4VrOmIw/bAqKePGw8/Gx1q4sIkkCbBeen2VCll1XJY1fXB+a1zhcXmzLZ2P6N1gR+5yIJlSCU2v5GK1CtAGkPg4Mu+1+GaDVmy+2OcdP4Y7SUEJnh85PwIhFOQypPpx+h8ZTaxzSh3oT0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0288350351501767214==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm/vma: add struct vma_read_context for VMA lock or mmap_lock readers

TL;DR: Commit message and kernel-doc claim procfs uses vma_read_context_init()
throughout, but fs/proc/task_nommu.c still sets lock_ctx.mm by hand. It works
only because priv is zeroed; consider using the init helper or narrowing the
message.

>     Use the new API in both places. The stack map code loses its private
>     locking helpers. procfs drops its private locking context and helpers
>     and uses the new context API throughout.

[ ... ]

> diff --git a/include/linux/mmap_lock.h b/include/linux/mmap_lock.h
> --- a/include/linux/mmap_lock.h
> +++ b/include/linux/mmap_lock.h

[ ... ]

> +/**
> + * struct vma_read_context - A VMA stabilised by whichever lock could be obtained.
> + * @mm: The address space the VMA belongs to. Set via vma_read_context_init().

[ ... ]

> + * A context must be initialised via vma_read_context_init() before use.
> + * vma_read_context_unlock() releases whichever lock is held.
> + */
> +struct vma_read_context {

The commit message says procfs "uses the new context API throughout", and
this kernel-doc says a context must be initialised via
vma_read_context_init() before use.

Is that true for every user of the struct? proc_maps_private::lock_ctx is
now a struct vma_read_context for both procfs backends, but
fs/proc/task_nommu.c is unchanged and still sets the field by hand without
calling vma_read_context_init():

    priv->inode = inode;
    priv->lock_ctx.mm = proc_mem_open(inode, PTRACE_MODE_READ);
    if (IS_ERR_OR_NULL(priv->lock_ctx.mm)) {

m_start(), m_stop() and map_release() in task_nommu.c also read
priv->lock_ctx.mm directly and take mmap_read_lock_killable() themselves
rather than going through the context.

This only works because __seq_open_private() zeroes priv, so locked_vma and
mmap_locked start out NULL/false, and because nommu never calls the context
lock helpers.

Could maps_open() in task_nommu.c use vma_read_context_init(), or could the
commit message be narrowed to fs/proc/task_mmu.c?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52041955563
--===============0288350351501767214==--

