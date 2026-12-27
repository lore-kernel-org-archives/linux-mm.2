Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74B73606A324
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 02:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sskj4ruw
Received: by kanga.kvack.org (Postfix)
	id 031B86B05B3; Sat, 26 Dec 2026 21:35:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F24CC6B05B4; Sat, 26 Dec 2026 21:35:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E61786B05B5; Sat, 26 Dec 2026 21:35:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id C23E26B05B3
	for <linux-mm@kvack.org>; Sat, 26 Dec 2026 21:35:06 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 3075B403E6
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 02:35:06 +0000 (UTC)
X-FDA: 85588195812.25.F851533
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id A5200C0008
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 02:35:04 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Sskj4ruw;
	spf=pass (imf22.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798338904;
	b=O65wgVUIt51u3+1nlNo1yl2Ocl79/gdPjiPRel+1/IvyZppFxpKcKSpYPB0xZhotkBXBkF
	WQkM0HoIMdWa0vurffQGYtfWtVkHAMe8Pih9arlrrgCX/tg/0sx15PGaKCvgF21De17/xR
	d51o41AuvxYows/gXye0S2te5jY37K8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798338904;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wSt1cgsVzgy0MERMfZE7m5Jt9RY4c1Zo9Lxvxqz9hks=;
	b=RifovAGIAduZihuoqMaNHbpg4ACVy5i8Fwlg1sO6NXZhZRbtKQ0Fv4Hdm5T0Au/Ev8cAyk
	GKclMRemhmGlOlIKjfmpoEQpTRw4M/ZWNYIOF8LRy1yDBCMUNYP9iAK59rYyjMjTU2h91o
	5rV22GBqEV9iLrCuwVD8/sX1Mb5rMeg=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Sskj4ruw;
	spf=pass (imf22.hostedemail.com: domain of bot+bpf-ci@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=bot+bpf-ci@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C982600CF;
	Sun, 27 Dec 2026 02:35:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A5661F000D9;
	Sun, 27 Dec 2026 02:34:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798338903;
	bh=wSt1cgsVzgy0MERMfZE7m5Jt9RY4c1Zo9Lxvxqz9hks=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Sskj4ruwQsyYEaQj6mhPHg9x86NRWCf10RlxEH2NMfHtgsMdG8xHilQSYMniQrc0d
	 uBji/4Lumc44If/6CkEVTXMEY4swUhUG3j13FHNiCTz8DZORd5s4+br4j3DVhYIz0C
	 2z5b9HXRg3F1+Fgr+6mGGCS1bg4QNQxpt7kYCnWFh6GDdwrfQOSFTkWj0R7g+txB7r
	 nhjlRV5NzTSrkQ/O2qsfHwgd2VLhk3YEbIe5VEYI0ye/Pk0ZjuXdwO18lWuCYJQl+F
	 /59pp8KdhLd9FbcnyaX/yFNOgc7fqRHa6x2tTHH7ZaSbMsSwoZSmmllzOHCAlpr5hr
	 MKtCTyMl0EOQw==
Content-Type: multipart/mixed; boundary="===============7315274342346506069=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <8b5914058af23b0fb506785785cedc8a421c8bb27084a219564e94cb8e7f2223@mail.kernel.org>
In-Reply-To: <20261227014533.2705394-6-surenb@google.com>
References: <20261227014533.2705394-6-surenb@google.com>
Subject: Re: [PATCH v3 5/6] mm/vma: add end_addr parameter to trylock_next_vma() and lock_next_vma()
From: bot+bpf-ci@kernel.org
To: surenb@google.com,akpm@linux-foundation.org
Cc: david@kernel.org,ljs@kernel.org,liam@infradead.org,vbabka@kernel.org,shakeel.butt@linux.dev,pfalcato@suse.de,jannh@google.com,rppt@kernel.org,mhocko@suse.com,hanchuanhua802@gmail.com,baohua@kernel.org,wangzicheng@honor.com,ast@kernel.org,song@kernel.org,jolsa@kernel.org,ihor.solodrai@linux.dev,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,yonghong.song@linux.dev,emil@etsalapatis.com,brauner@kernel.org,jack@suse.cz,adobriyan@gmail.com,corbet@lwn.net,skhan@linuxfoundation.org,rdunlap@infradead.org,surenb@google.com,linux-mm@kvack.org,linux-doc@vger.kernel.org,linux-kernel@vger.kernel.org,linux-fsdevel@vger.kernel.org,bpf@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun, 27 Dec 2026 02:34:59 +0000 (UTC)
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: A5200C0008
X-Stat-Signature: 9rd8shjun9fdoht4gi11upd6eu8181xk
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798338904-255438
X-HE-Meta: U2FsdGVkX1+IXomaVtG4/S1nGcfSXLFH9bMlAncQ5Ak/MQaLi9RiQMXdBweym6c2mB34T0lbtgSxxSns4MhXe9XVVT4wgYcVkOmRMUKfV7D+71/ZHxOXvlcTQo2PvusHECPlZk33s0AHxrRau3HNyLpjXFPSt1eR80gk4HyB08TyqWffUG1ci8JNR/5Ij5Qmv7PLwkKN+FvT35Q5vMMVAt1w2W31pcfuOcf3OSHHhMWHNlx9jlHds4AyQ694TnWhh3ZhlT95bBECvBZ55ItwHTroROsFwzg+6+gOGHdc4H01lkI9dfQqFKdK9iyeK4JflPbWeuXtKQjymWDiATFzEd20eahsO1x8DZCYu0OjASuQ4NsVpecF5vCZjgRosLNG+ptE6GemJ4lGE9vogJzhSQziF7FAla/d18vw52l0mIa4NqowzXzpbP8HSw0URR/qB6McpboZAJq31CHZCs6RrTQ2dYL6IH2bDv4WD/L2F/f0LzQ9vp7Jer1AuvklZUnqD/XpbvEgGSeiku+nhnx5d6iE+uz0Ho/sHoUMfOzeRwHCSrNhKYH6kwQKN90J6et021MZbCdVDoBBQy4+/3afTi+MQFTHMv8AdYOhnJ94dl2Qbh0fCT5owlRULyt+qAgXYnmIyexc2I/1omZQQq/dE8kqMl5eQK+An32i8ICAhXxdpNR81RiIycp3TcPqXKvji0hsUaJrnsDOimXliFfKpHyyr+GOnI4RS5aPfvm0kBDE2AOT/RkNXaAF6/uStjOxczlAdf63XVRXrDpDoYPVWEn/sjj5eqGQdKuxXJIdSURocspAs4T+QBNFuLdyFg8eJaHE1SB0gKtAvkaor1wB3RLDT+YwZIHCzulhgm2kYvp1MCeH/+p8gjTf5D8eBc6IwsexNxL/ZFRcxo4A1ffBVbaLXybeUXlFPpJ0zCiM/5O2CKHoXsR9dNK1dL+VFh4aEKS1T5eAoTy89qXW07q
 4EtphCdH
 cyrQ3XMihnMGmdaznIA31aWPyhV2cSNAfcHP7YtBWDFrtEpGty8slCQs2T3oSSPOpR/wobe5OUG7GwjOZ3sTEGaCmS0Rwrnmautii5UqgIMzTADIcWaI2ohU02xA3OvVgW9l+EgclDspMgamRbEp0gfHKIie19OVo2y9fDJbhrTEAA74cdbfjTAvauGF0PzX5OUn6UVCALNTkV9v+lHxkMPR2xJbhCVcpP7zOkx0ARu1ljWYtssjpwdMnA5HMRiWoy38yXqklO4/Y377NH+ap8dUmZqqvSUk2+8gQ6bkJcbllNzEjCcqhXNie5BAUhRYq4Lan6UpvdR28eCfUnpMQMzetK6AATU6mHdRJtxYB+8JF2vx2rcn9bL8lnWmGGGd/PqVC+fSEHRpnptNAlXj9/8pFFrJwpZJX8a5sqngYAr7mtTxk9DVgDlcGOuchxN1EGYqZvNhPOW/BD58JuLpB3DvwqZGZ+TLD7dN0Se+wQ6jYM0KcUVlPEIg42pp9FoXbfes4yj/Kwm9Ze2N7V+9WEIPZmJJRDi3XL5hjNgp+7tn5HpdIDUXA5LplI0uI0OOQGq7m4nXhcjpTd82RGUjvbJ8LdcnlB2ByEKu4s3oko4eU5OR4WHxn54j5JfO0Wi2hmQA3DgA5UyVL4/hVzKxXbcgB+P0xomSefAKKfkgMWXgGowQAfUG4CkhlUhQIsRcf5LtuLd+w4etTQ3fA0b2i2qF6gSs0sSJJyDK710Ev+aUbNzgvbUWWxF3A0+/KY+vdHX1MFkO1crCElj0KiPXKg71+EIvfzE89iyix
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============7315274342346506069==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> mm/vma: add end_addr parameter to trylock_next_vma() and lock_next_vma()

TL;DR: Commit message only: no caller in the series passes a bounded end_addr,
so the changelog could name the intended user and explain why the caller can't
apply the bound itself.

> mm/vma: add end_addr parameter to trylock_next_vma() and lock_next_vma()
>
> Add an exclusive end_addr parameter to trylock_next_vma() and
> lock_next_vma() so callers scanning a bounded range [from_addr, end_addr)
> do not acquire and immediately drop a VMA read lock on a VMA starting at
> or past end_addr.
> Return 0 with *locked_vma = NULL when from_addr >= end_addr, use
> vma_find() instead of vma_next(), bound vma_rcu_iter_may_have_skipped()
> to end_addr - 1, and return -EAGAIN if a concurrent modification leaves
> the located slot or locked VMA starting at or past end_addr.
> Update existing callers to pass ULONG_MAX for an unbounded search.
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

This isn't a bug, but could the changelog name the user that will pass a
bounded end_addr?

Every call site in this commit and in the following commit a8ffc50a6fe8
passes ULONG_MAX: get_next_vma() and query_vma_find_by_addr() in
fs/proc/task_mmu.c, bpf_iter_task_vma_find_next() in kernel/bpf/task_iter.c,
and the new vma_read_context_lock_next() callers.

That means the bounded paths (the from_addr >= end_addr early return and the
vma_start >= end_addr check in vma_outside_or_skipped()) are never exercised
in this series, so it is hard to tell from this patch alone why the bound is
needed.

The second paragraph also mostly restates the diff (vma_find() instead of
vma_next(), end_addr - 1, -EAGAIN).  Could it say why the bound cannot be
applied by the caller to the returned VMA instead?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52041955563
--===============7315274342346506069==--

