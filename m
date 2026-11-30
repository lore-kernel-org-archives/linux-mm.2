Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1BC1A606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 16:14:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z/6sA+EQ
Received: by kanga.kvack.org (Postfix)
	id CA2536B05B2; Mon, 30 Nov 2026 11:14:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C7B186B05B3; Mon, 30 Nov 2026 11:14:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BB7CD6B05B4; Mon, 30 Nov 2026 11:14:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 99A776B05B2
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 11:14:23 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 30796C0B31
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:14:23 +0000 (UTC)
X-FDA: 85492282806.20.450B79F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id 1EF1640006
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 16:14:19 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Z/6sA+EQ";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796055260;
	b=R6GZkBS6fY1z/C478rba8GVTSyb/JlALOA8NIH0NJBG9gZmJPRMdEEPtP7OLfdEk2utjt8
	2XtbMIm9rLUcOp6jeGrjupTtnnk2MUpujPqNP7vLaVGQQ6Gwlb6Nqb1NQWfhT1jY84kEsT
	mfIk+lRcoiUn32lJ7vlMXOiv9Yik2qs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796055260;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n3yPeXd+yzKvrZQwxUiV+J1BaKn0evyxllHIREv/7P0=;
	b=4u1KWmO3xHyixg7QQ9G7BIENj7qkTZrKsgChnEEPaXa44qhz8pOAlsd+msE8denzQ8Y72e
	iH5M3x42n6Meti4GyakhuYLhqONZ3V+B+EsajQ71puSozMsARWpza6KSWANYxEKhluYuWG
	RI3Nnj1aHx6PJ0GnFe5SIn6t3R4RXn0=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Z/6sA+EQ";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of brauner@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=brauner@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4BAF14115D;
	Mon, 30 Nov 2026 16:14:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C42C41F00926;
	Mon, 30 Nov 2026 16:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796055258;
	bh=n3yPeXd+yzKvrZQwxUiV+J1BaKn0evyxllHIREv/7P0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Z/6sA+EQ76u3aVIgAg8efdEsZIkwZ9jB8Cq63QcGNlgceIc/xZhGveWvD5Ogk79AG
	 X/g9TNjL8V1f3IEyWzRVidKVRhIfmCfGgEPND0KusQ9zTWRBNbVTqh5MHcoTnylrIm
	 P+UxbvzJeI9yNfqPxtRaGS/eOoVn7KoyPrh1/aqcZFi5KIAbJjscZdV4bWnfeYvvbs
	 vG3EFOxHFXk/Xo2B86K+3GoCMV7+NNwsgsTMFw/zO6j/aEFAj9p/MXINSYcxuGNZ26
	 YxwBluVkF7zbYcBk7kSS0FjlMuO9Rlr+kgM2PYhB6pz6ir3G5GJ8uGxGhVAK1K6gH5
	 ilsJ+BTuiGMzg==
Date: Mon, 30 Nov 2026 17:14:14 +0100
From: Christian Brauner <brauner@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: me@amir.fyi, Andrew Morton <akpm@linux-foundation.org>, 
	Eric Dumazet <edumazet@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-mm@kvack.org, 
	Muchun Song <muchun.song@linux.dev>, netdev@vger.kernel.org
Subject: Re: [PATCH] mm/mm_init: don't shrink large system hash tables below
 low_limit
Message-ID: <20261130-parklandschaft-barhocker-riefen-42cadc405795@brauner>
References: <20261123-mm-hash-low-limit-v1-1-8a803aa8ac70@amir.fyi>
 <awgtymEawotNXV8f@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <awgtymEawotNXV8f@kernel.org>
X-Stat-Signature: f3xdky668kqxj11f7kf7g31eehsxa5ci
X-Rspamd-Queue-Id: 1EF1640006
X-Rspam-User:
X-Rspamd-Server: rspam03
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796055259-962313
X-HE-Meta: U2FsdGVkX1+eEB5RkftevW+W5Kle6AbnGmsTBXwurlgjNthrAglB/4zhbbpUlj1V5xTrkbuvYzHTBkKZgu9x5FZH8OdPNpanzRQIe3AlBbk5MQN4kMqKHfPyjACLMYh9c7xb9yuKypeIUZ5XPJf1i6+pszxd8remdam3nbQXHOw9Vw42qWTgecrdQUgRCaTuSOphlZYOkaAJb0J3nkyHieYh4batdvo2wMn6Zm8XR+MpwS4kw/RnAY7uxzy6NwskVs/AlmMc5/XGKX9wikjQv/S9U+rDxvakPEWGkZ5wnhr8dsjzfa62BrusNRJJTScctIowj4+Af6+3g6j5GgeKE9zSd/Ax7nsO7R9IRGeQVMSBKli1YB+IMMC8tYgZPm3vfGS6KuT9tXfGTK2aJhAGm24ZAmn5OyJZ6Hm0c571StgN3xmN7bgw5HgHtp/7k00YWQV24A6w/Q1KZL/B/B89KKDuhCH+xCfGkOKnZ9qxtBMLMlir7uZGpzg6xv5lOr1P+ie55V2FCeL56Qz9qxuJAxZMV8Gxao7/lF6WcrqM8gmvNjunQpK31cUuEEWOa+Ut1lXjb2EfqzBCNCjF8phFZq9BPfLfeq//VbjQbpfR9WllEJABJ+uhaxkjGU9oaEht4LZHT/1VfX4W+4vjLd/wTpt8LP0St5Q4++Nz4GSOMVGHOaHE/d1vGucyp4tyY8uJJPsa7DyoI5rKKuq6MOr+lCPaHpiY8J5TlnZouQoGxbDQm17mPicTx1GuoGAc+c5FF5Y2Bg/H4pe5fjQiG44FmItONiSdaxFPgyZduOnYP/OWX9694Jnr/qCaQ7BvEx2FH10Lw/vPmSmIGJYLbRqNIobLiPHbZvgR1bbc8q3uzkFLeajEYRi806p7Acd1iUq7KOP2eHevOviG0rr0e+KLF9X93PmWbkqJwjO9DdAg3+NUHScfvn4v3Fa+/40aALi9ie96UKFQMUOONl7l1vd
 az09C2dY
 hiVVAZFxn9u2X7hxvaGTHVlpk0BuiO8qh381xjmRBfCKNnxqc5H52NtJUkCK0IFe6u5hJXRZ+ynbEk6PxulzwmbWxw4QAFTwt79NfDGHIv/aQq0fVs1FOkB16LD0Bs9sYfyEZFmNKL/MUgZI0TCPc2IOOrpNmqpuxaNCgcyDt++vR8YJdcJiQY86dJcSIkVn4uPNujcNftY1BIk0CztHac5Xsr8nOfnQeXJyMH+Mq9Z9KHJtKF76+pTAgTXUR4euQm3ndzaBMeyZucIYzNjrLNTPOYvN8BvUOYGx0+cGcS8fFzzu+MeLygGexnjotzurcS4lNNlulnZRummfR/azydV4rfx6oBNzFHWoDhOe0q9h8fkjM1v/XyIETi3Z84UoyxCHDk6f7bQUp+nHoaJEUvJrB28vhgXrom2pNyG1UB8eP3ZtDaarRIWpikpkQZVYDtyBfj7OSjFWFTo1mkJJTHvS/OZmr1UNI71UgI21FP2Ff4pKe1TvrI+sqbFUufQtNynP/6C37pxWoQb73DdRLz5CG7jweBWjVyQrpDQ7j1JLHDsUwTCJogp0BByonGIMRpghT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 03:02:02PM +0200, Mike Rapoport wrote:
> (added Christian)
> 
> On Mon, Nov 23, 2026 at 08:15:49PM +0000, Amir Hosseini via B4 Relay wrote:
> > From: Amir Hosseini <me@amir.fyi>
> > 
> > When an allocation fails, alloc_large_system_hash() halves the table and
> > retries until it is down to a single page.  It does not stop at
> > low_limit, although commit 31fe62b95866 ("mm: add a low limit to
> > alloc_large_system_hash") added low_limit precisely so that callers need
> > not check the size they get back.
> > 
> > The TCP source port perturbation table depends on that.  It passes
> > low_limit == high_limit == INET_TABLE_PERTURB_SIZE and neither
> > _hash_shift nor _hash_mask, so it cannot learn the real size, and
> > __inet_hash_connect() fills and indexes INET_TABLE_PERTURB_SIZE entries.
> > On a single node system hashdist is off and the table needs one order-6
> > GFP_ATOMIC allocation.  If that fails, e.g. because most memory was
> > reserved for HugeTLB at boot, the situation commit e67b72b90b7e ("tcp:
> > use alloc_large_system_hash() to allocate table_perturb") was meant to
> > handle, the table is silently halved and the first connect() writes up
> > to 240 KiB of random bytes past its end, typically into the TCP
> > established hash table:
> 
> This is hard to read :/
>  
> >   Table-perturb hash table entries: 32768 (order: 5, 131072 bytes, linear)
> >   ...
> >   Oops: general protection fault, probably for non-canonical address 0xe480dbf6b420b3d9: 0000 [#1] SMP KASAN
> >   RIP: 0010:__inet_lookup_established+0x168/0x5d0
> >   Call Trace:
> >    <IRQ>
> >    tcp_v4_rcv
> >    ip_protocol_deliver_rcu
> >    ip_local_deliver
> > 
> > Stop halving at low_limit.  If the linear allocation still fails, retry
> > the same size with vmalloc_huge(), which this function already uses for
> > tables that are too large for the page allocator or when hashdist is
> > set, and which does not need physically contiguous memory.  If that
> > fails too, panic as before.
> 
> So, AFAIU the gist is here is that page allocator fails, let's fallback to
> vmalloc_huge().
> 
> The large hashes are normally allocated at boot time when memory is not yet
> fragmented, so it's very unlikely that page allocator would fail.
> 
> But there is another question: do we really need physically contiguous
> memory for the hashes we get from alloc_large_system_hash()?
> 
> AFAIU, we can just drop the alloc_pages_exact() case and keep memblock for
> HASH_EARLY and vmalloc_huge() for the rest.
> 
> Eric, Christian, what do you think?

I think the dentry and inode cache are unchanged by what you suggest.
Tables under 2 mb would get mapped with 4 k pages instead of direct-map
huge pages. That would affect mnt_init() and move it to vmalloc_huge().
Would probably mean a few tlb misses in lookup_mnt()? That needs to be
really really fast on mount crossings. So if this doesn't degrade lookup
performance I don't care that much.

