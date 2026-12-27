Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 02F64606A31F
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 02:35:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0mATFzj
Received: by kanga.kvack.org (Postfix)
	id D03C86B05B6; Sat, 26 Dec 2026 21:35:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CB49B6B05B7; Sat, 26 Dec 2026 21:35:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BF13F6B05B8; Sat, 26 Dec 2026 21:35:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 8AEB96B05B6
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 21:35:18 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id EE6A3C03E6
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 02:35:17 +0000 (UTC)
X-FDA: 85588196274.19.5CB21AA
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 69674180006
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 02:35:16 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C0mATFzj;
	spf=pass (imf06.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798338916;
	b=pXTad18lcclHxcJXDi8SZbeBbQF1zmE1QiN/725jyGbKkxSS+gheOBQ3kJjWnhXdMSY2Ho
	6RC6pTH/D/eHXARNbWdFl8eiPfFhBzGhe2feBMSihLeISZwqj25JtubDGXUnwpBdy4mZ7I
	b74kGYbXTorHd57LMS+wgzmI9X2Ushc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798338916;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Ttz5Meuqlr2MVOawahlThMqpd+sVrWfNmoB4AcW1Vu4=;
	b=zu8g9iHAYpItRngj+yn0mfHpb4shTl0STa/YYNS5AsphlUoTZAwbjd00lVoIp4lSqXQGNK
	30GMY+wkWvF7fqXWRbihHfV49O8HWubHcVosaqE5aFjC0vvRpwKJ03EtuSzsosjJBuqBIS
	uuDOQJu/h+/5dtvrg6HEBDHf/nBb6Zg=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=C0mATFzj;
	spf=pass (imf06.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 054DC61209;
	Sun, 27 Dec 2026 02:35:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 737771F000DA;
	Sun, 27 Dec 2026 02:35:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338915;
	bh=Ttz5Meuqlr2MVOawahlThMqpd+sVrWfNmoB4AcW1Vu4=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=C0mATFzjCPWBGQMJp4LLeJL5am12qfowCi55TwbafSCfGA4qvfla2N37UVV3c75fU
	 HNZAmy83lqwV8ezLsEdcZhAa8Zcw5A7xshQVsPaZq8s1aUN7xZGlFWcqY/Rgrd6Z/j
	 WrVchG3KrUpZXtHOuekeVuKYj2GUiodnaKdDZg1e7Dpvma8C7PG2xnZBg/eSdVxaVv
	 Y1De1G8E6BNq6NMPfVulVjYshTS+0CKl7MYeCbyEHjuNhwf8bvL/+wAWckg7/LX74P
	 3hj067hLJ3BgeI+GCjSFxNSUt+rUP5hUCxn27sUNmFkywI0afz38ECcyyatZEsI1Wo
	 0wF9sjSgMvf4w==
Content-Type: multipart/mixed; boundary="===============2564820463876873386=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <f820af78d8d220fd5b3f665f6b2b0bd27dd1202575fc50a6284ad69e7136162c@mail.kernel.org>
In-Reply-To: <20261227014533.2705394-5-surenb@google.com>
References: <20261227014533.2705394-5-surenb@google.com>
Subject: Re: [PATCH v3 4/6] mm/vma: add trylock_next_vma() for iterating without mmap_lock
From: bot+bpf-ci@kernel.org
To: surenb@google.com,akpm@linux-foundation.org
Cc: david@kernel.org,ljs@kernel.org,liam@infradead.org,vbabka@kernel.org,shakeel.butt@linux.dev,pfalcato@suse.de,jannh@google.com,rppt@kernel.org,mhocko@suse.com,hanchuanhua802@gmail.com,baohua@kernel.org,wangzicheng@honor.com,ast@kernel.org,song@kernel.org,jolsa@kernel.org,ihor.solodrai@linux.dev,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,yonghong.song@linux.dev,emil@etsalapatis.com,brauner@kernel.org,jack@suse.cz,adobriyan@gmail.com,corbet@lwn.net,skhan@linuxfoundation.org,rdunlap@infradead.org,surenb@google.com,linux-mm@kvack.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,linux-fsdevel@vger.kernel.org,bpf@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 27 Dec 2026 02:35:11 +0000 (UTC)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 69674180006
X-Rspam-User:
X-Stat-Signature: xhtee9ofxa3z7jqk7s7xmicdie5s5r63
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798338916-372231
X-HE-Meta: U2FsdGVkX181ZzHmNqwt8MFNokdhjPRGYMjeLvZFpn8F4l51tRRX4FkZoLOT6fcXMF+N+jccW705HRFLJPzlFwiyEJReXaeJOgRKWrT6nv/6KPyWiaLzeXD909AbYYHEG32zcEvFH01vaiWkxxcVixHRkfeGOxDpJHNH34f9IFSi4PPBVgzjuCPr/EE9z6n5vNMSEl5csCQ/TFoZnlFhqoHsN9fbV4YYkbMpXJIJTgSQS3bnPQjqKfOyb42PHixWWZaaj/ugm/1IGxXe14zv6MjxICR6jdlhlDBqDE+nvqn/VaCJ7yZCfkSYLCtQGQeg5M9N3jwzCuflqL+AjOkDFUS1iD4uV3Id59a0g+mQ1ZVsYclytu+SMGAGSWj1uHK1JrUx8w7I8xkYEKbI0AnSYBFNpL8UguYoz8yxSlMBPwZPwHSDIYhnG9Upb8mgXsKu2YIRzOM7k3+cx06Lg9bsfE78jsRTyroVIdnWYNygaTLnAjtRDehbLP8VSHJu+K9xfz+25NUotq8cv3XF9D1Ppc6Uw7bID7Z5cLljAFxzlSvJ1MWxbC5rC4RMV90HYbbPK9bTf9nPeLa06SGOAXkJwLc9SE6cdvRfzBwGzO+8SILfRgLEuTMVsNOun5Rf+hmvYZfNKBF7xIF8ClmgYzyzVu/VkQBYVYKBF5SrK+3oy6ta+FwTTSeVpxtL9EQlZSA1QxqWeUATLxWLlm0CvhE9nlv3HFIVkNtJVecdOs9He+/bHdABWj3P5Vn5v63hAeXiltJ/pItdNnFj+sH2NP6Ya87yOag4ZfUReHITe3BYRpNjc5XuUqDPwYmDJLd+c0LEerQ2V4vAVR/U5JxpODT2uZZ8hBlZok0lP/1r1GlJOJJksw0UyTKRVjHilpVlYBUv8O6nmtXc1JRHN2FKP7n/FImnBIkZtstoWK4uN6sU3yWnQ5BdLpDhf4FVoNOfWujt7vGxVD/DzRZ20riqYB/
 CTWS2fzf
 b5MksHlTPylyvp2MjuzUjSOhPL+qxXQWIlR2KsBP55CPghwwlRw59404JBfdEk6MupUyb1n6uRsOoUqoukoyBKZgHAX0wY8Q+Md6SAkshOTRufBK6ylZTS5vb4fbL4Qfvfb4jqEhwdZbCLdmc6t9ONXPy6YQaL4Rrp/OXQMGayzOCd3ks0ONsEHiEkUi3MyKR2e2+sNvYQ4fdzA17szXq9qpx+Y26IgGejzqDzYV0no3U1Kk2WXXDtaJ0eI/iNNwxq2JDeFlgclibhi5e/0jfaF7sbgidsWK+ZeDMrLtIHzyV5/tdLJNmRof3eGoUBsWUiWu4ObW+vBy4PTuPQ+SbcFd65sErPhrejM93p4ntlKOyy2TGFdDaavuM0WKEurToVaKiwz7GBpgKmbkIseQG9o1U3eqg5l3Qaqu3D6e3DyoeX8vuzE8Hv0FAHl6dvmVF29mTp5LTKX5lisVOhSIL/V54lXT5bbIvNoEKHwqbcmR9otPCIBgKlyk3JPi2ejCKU6rc5U/OY319IRW2fUBRp0am5N+4xjjNSgjjXA29g1eqtDbpWpbzPCKGch0tVi7DLUhctIHT4J6xLBbi/o71vwIF4nZ+VsG9HFZuGHhExSvjzPpcdz2cJg7qZXKgPBwdyInKAZgpwSKhgq1YKOZSMVh+iVPrxfXx909P+IWg5vkw3fEu7ZhFrwftzxKd6750bshR08C+koNZGkoWMzuDMBuhp6HAnz29lWlVxlZhP7h5Si74JOqxL3MWljH2/+wYTicut3oz0AbSR+PBHL8q1NcTK22BA7WipAjN
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============2564820463876873386==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm/vma: add trylock_next_vma() for iterating without mmap_lock

TL;DR: Commit message only: the closing "subsequent fixes" sentence describes
revision history and implies the benchmark wasn't run on the committed code.
No code issues raised.

> The BPF task_vma iterator cannot use lock_next_vma() because it can
> be called from contexts which must not sleep and which might have
> interrupted a holder of the mmap lock, so it cannot fall back to that
> lock.
> bpf_iter_task_vma_find_next() therefore reimplements the lookup without
> the fallback, by walking the VMA tree under RCU, remembering the bounds of
> the VMA it found and then looking it up again by address with
> lock_vma_under_rcu(). It reads vm_start and vm_end of a VMA it does not
> hold a lock on, has to step by PAGE_SIZE when those turn out to be stale,
> and has none of the checks lock_next_vma() performs to avoid missing
> VMAs when the address space is modified concurrently.
> Provide trylock_next_vma(), which is lock_next_vma() without
> the fallback. It never drops the RCU read lock. To avoid ERR_PTR()
> returns, have both trylock_next_vma() and lock_next_vma() return an int
> error code (0 on success) and pass the read-locked VMA back via an output
> parameter (updating lock_next_vma() callers in fs/proc/task_mmu.c).
> Where lock_next_vma() would take the mmap lock, trylock_next_vma()
> returns an error instead:
> - -EBUSY or -EOVERFLOW if the next VMA could not be locked, with the
>   iterator left at that VMA so that the caller can skip it using the
>   new vma_rcu_iter_last_end();
> - -EAGAIN if the VMA tree changed during the lookup (leaving the slot
>   or locked VMA at or behind from_addr, or potentially skipping an
>   earlier VMA, checked via vma_outside_or_skipped()) and it should be
>   repeated;
> - -EOPNOTSUPP if VMA locks are not available (!CONFIG_MMU).
> lock_next_vma() is now a wrapper around it which adds the mmap lock
> fallback. In lock_next_vma() the vma_end_read() (vma_refcount_put())
> is now called before the RCU read lock is dropped when falling back,
> rather than after. This is safe, vma_start_read() does the same
> (calls vma_refcount_put()) on its own error paths.
> Convert the BPF task_vma iterator. It keeps its policy of skipping VMAs
> it cannot lock, but now takes the end of the skipped VMA from the VMA
> tree instead of from the unlocked VMA, and retries the lookup instead of
> returning a VMA when one might have been missed. Also return NULL in
> bpf_iter_task_vma_find_next() when data->next_addr exceeds ULONG_MAX, so
> 32-bit kernels do not truncate the u64 address to unsigned long and wrap
> into lower-address VMAs after removing the prior 64-bit comparison.
> Chuanhua Han timed the lookup and locking in bpf_iter_task_vma_find_next()
> before and after this patch with a debugfs benchmark over a task with
> one-page VMAs (the worst case), running both versions back to back in one
> kernel. On an Intel Core i7-14700 (turbo on, pinned to a P-core), median
> of 24 runs over 8 boots [min-max]:
>   VMAs   before               after                change
>   50023  3736 us [3719-3788]  2176 us [2157-2210]  -42%
>   5023   344 us [342-346]     199 us [197-200]    -42%
>   523    31 us [30-31]        17 us [17-18]      -45%
> With turbo off, the change is -41% to -44%, and BPF task_vma selftests
> passed during testing. Subsequent fixes for the -EBUSY/-EOVERFLOW
> lookup-validation path and the 32-bit ULONG_MAX guard do not change the
> uncontended 64-bit fast path and should not affect these benchmarked
> numbers, so they are kept.
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

This isn't a bug, but the last sentence of the changelog describes the
revision history of the patch:

> Subsequent fixes for the -EBUSY/-EOVERFLOW
> lookup-validation path and the 32-bit ULONG_MAX guard do not change the
> uncontended 64-bit fast path and should not affect these benchmarked
> numbers, so they are kept.

Once applied, "subsequent fixes" has nothing to refer to in git history, and
the sentence also says the numbers in the table were not measured on the
code being committed.

Could the note about "subsequent fixes" move below the --- line, or could
the benchmark be re-run on this version so the changelog only describes the
committed code?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52041955563
--===============2564820463876873386==--

