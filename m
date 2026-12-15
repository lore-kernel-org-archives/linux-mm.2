Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 20AF1606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 12:55:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eoYhAGHf
Received: by kanga.kvack.org (Postfix)
	id 405716B05B2; Tue, 15 Dec 2026 07:55:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B6926B05B3; Tue, 15 Dec 2026 07:55:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A6CA6B05B9; Tue, 15 Dec 2026 07:55:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 0ED026B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:55:02 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 04D73120656
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:55:00 +0000 (UTC)
X-FDA: 85546212402.27.FBB31DE
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf07.hostedemail.com (Postfix) with ESMTP id 53B7740010
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:54:59 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eoYhAGHf;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797339299;
	b=6c71qcljICEJHcj0eV48yknna02lJ2yGFCCvYLHd3W8eaBTvv6ffR3nZmaOCzvKIcfIsP+
	+qSbYfDmpdlLOrme0NbnIl0RigPopq48QKP/fOvcN318uTmRPPXdL5qjwuN+JckvhFpON9
	N067lW50gXZnllgtVmuSUXyLNC5erQ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797339299;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kqJNAiJDuQo1wV6GtnI8apa76VkjEWpq9aPwURZeSNY=;
	b=OImOMlm2y9Ptp5w6wNAtZGRs7DrEnVYACTwGQDNhk4WsB2BTqw8I+xL5Ph1jmiW8Qr/wrc
	59r6QHjpWpXYIc9ZR+Jq6ZNOLWVdcSWG54rgB1aPsNypmwPK7kSWcPgcTWNL2vkFmzAyGj
	XPTJ/ellWy4JuBbPu5HvrBCfS2S/a8s=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=eoYhAGHf;
	spf=pass (imf07.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA0E8621AA;
	Tue, 15 Dec 2026 12:54:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DB051F00936;
	Tue, 15 Dec 2026 12:54:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797339298;
	bh=kqJNAiJDuQo1wV6GtnI8apa76VkjEWpq9aPwURZeSNY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=eoYhAGHfjZ9avCIelh4rB+heZpWb3zwY0XGKSCJy+8pp/pkng36FKfkPjt1/V9K9u
	 DAb/kjaeuBeNUzpJL/BcuSLI+gmWn4tMSW8fbkKu3NZfm5KQJgYj7ZVIPtE2+72UxP
	 QNo1wfCRb4JbyQCIEP2Vbp1c5WCtEEofuz9VeJn/pM8wfjVAVMCy1SVCtoPe96vJr2
	 nI2sRJLymsM9cmWlLDxCMbwyXcR9zQXPzn6/J1uFMCS9JNe5WYzF74VGOkFJjqq4s8
	 h/KhnSvkiqng0RSAZ78wVCGm90qg0kNpZMQaukWG36Kfj3gZhofNLvzFV1J+CRlhNI
	 4K5Vv1NNtR50Q==
Date: Tue, 15 Dec 2026 12:54:50 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Christian Brauner <brauner@kernel.org>
Cc: Peter Zijlstra <peterz@infradead.org>, Jan Kara <jack@suse.cz>, 
	linux-fsdevel@vger.kernel.org, Josef Bacik <josef@toxicpanda.com>, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>, 
	x86@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-riscv@lists.infradead.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, 
	David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, bpf@vger.kernel.org, 
	Linus Torvalds <torvalds@linux-foundation.org>
Subject: Re: [PATCH RFC 08/10] mm: give mmap_lock the page fault wait type
Message-ID: <ayE141yVBHzTEt52@gremlin>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>
X-Stat-Signature: 1z963iuzzo1xes5jguhfzwnpikk5cg7b
X-Rspam-User:
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 53B7740010
X-Rspamd-Server: rspam01
X-HE-Tag: 1797339299-874528
X-HE-Meta: U2FsdGVkX1+8eZCNGyt//+prweGcws/EPirJzTbbyZ0A6LqwZ2lcXIZzQkLoblWPO09APZ18KaGAH90HFe6YCyrbQE6fPJ/1rqRvG4Vqo3aRmJwQPaNMismu4ghiWL3HjwXTv+BMiM9Po0RXX5eXT4wdNO35wR7s1SBDvEVspUvgFDsI6V98iZD7rHYF5rEjb41hLb4h+0q8aU9z+IYGvdHakJVYGd5a/s+0sdcAQeuwuxVgQhCQVUskQYJNru6XRAXp47UNF+e/JV0Sde9WlguB62yLejymFQtCBrkDvSPVroFI6qUtgVp+3/BQSYg8pFvYETug1sSTDtyxb+gD28hxCK/VwzGtOsN0lXN897lzXZJMIrwtqAmLpI4vKgoQWdgTODfeT4lEOq/GhsqXEMBZrr3x5lzPKoMRTv4sQnFjMe/L6Gw7R9eDzjkLXOipn0SdpvT13W4pAwwozASoisUHAsDns1qNCoBNN1gPekaIglpasCkLvX87KSjTLrUVdhdSzWHyqD/Kv07iTHSTF1bQKeTfVYr6AkDKZQMsfh7QdUXWeHDlGZxsaXL3zBUEJTDhVkFnNbyI4QJ3svYkVXC4vuTt2nMVA2rPdilU5Ag1EtDrZURBLZxRAJBrJa02mxNUv0QVG6esezkzXcnyneTWo2+axeBlFtq0xVE2U/pRqQCO6oGejGgkE2Luy5kHrtcCO2OygtWe2lMfOqqcgE44x6pImaO/V3F7grhoMQ+dCCCqcqpDSo25SJxi5mcZnxWeUp547ORXLouv86KyTeotcVlaZzIoA8XnDDTZGaELknYkuGWrEvOBF6ZW8DibdMAX9dSJbcTqRKP0OivpHIP4OYxGAmRSqMzmxnkKX4BXRj3xq55yAm7+qCmzk3ESAgecLQ5TQ1/xPOP+aN+69rGckGgzLXC5VI+iikhgKspodGagujxM1wYcG+AqwxuJLUsSEEBEFcyX/SrvmQP
 2hAwAb30
 qbDD3OFwWk5KPoNI+8EC3VtLFD+q/Zh4a21D73Whsr5wstIiTq51vBTQRL8nVqrGzZSdUJLvjdSFr9hHbno9FmoTVNMunbf2mkO1l0dLvDcdtYdPQCfi+Sf+Mt248CD8GxACDWlq80pkZx8CAG9qmhRc04ShdVHGKxT3ZZX5AJnobNWTwAowdY+tJ8mEioXt+UQ6fohxJbWjiEFAQp6hJc/wgHO54a27yOo0YvpyUtL/Q9AjtYZuEwWWlkJr4GZVygEcqA+LzOOWt+3WAhAI/r8Y4d2FkU+t7lTkVAilXAu4MZnRI3Og7BU1IwFPZpeDKNIdjGLsPoQ+ePbjgRDhMu5irN0ML3SbGeMuoRU81Rjj6HtGvZLYBVWMCxXu5Gp7pQ+s4288wOAls/UFm2C8er5wfhcJdaSktKtBtbNTvBD/NNnHOJctPkidMFLwDB7DrrYoIeEdCj3wj9/AUtvdWpmBKumwmW0fUADNAXs7FUpy+l3dhKcyn48orRQSeOK+SaKiulNk8EzuVl3VZA33fw1EbiHfkOf4Tn/ybwq7XwgAJhyQ=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 07:38:21PM +0100, Christian Brauner wrote:
> might_fault() takes mmap_lock for lockdep and so does everything else
> that may fault in user memory, e.g., gup. And whoever waits for

I think 'takes mmap_lock for lockdep' isn't really quite accurate, and you
_really_ have to mention VMA locks here, as it's what most modern systems are
using for userland page faults now.

might_fault() -> __might_fault() does:

	if (current->mm)
		might_lock_read(&current->mm->mmap_lock);

Which all the userland faulting should call ahead of taking _either_ the VMA
lock or mmap lock.

And slow GUP fallback for GUP-fast in gup_fast_fallback() does:

	if (!(gup_flags & FOLL_FAST_ONLY))
		might_lock_read(&current->mm->mmap_lock);

So really just needs clarifying that the mmap_lock covers both cases :)

Actually VMA locks do some lockdep stuff themselves, but the read locks are
all trylocks (and the canonical way of ENSURING a VMA read lock is to take
an mmap read lock first then drop it after acquiring the VMA lock, and VMA
write locks require mmap write lock, so I think the VMA lock-specific
lockdep stuff can be left alone here.

> mmap_lock may wait for as long as a page fault of another task takes.
>
> Give mmap_lock LD_WAIT_FAULT as its wait type. Lockdep now complains
> when mmap_lock is taken or might_fault() is called under a lock that
> was marked with lockdep_set_nofault().
>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  kernel/fork.c | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/kernel/fork.c b/kernel/fork.c
> index 8b108ed37152..4ddea7118c6e 100644
> --- a/kernel/fork.c
> +++ b/kernel/fork.c
> @@ -1083,6 +1083,8 @@ static void mm_init_uprobes_state(struct mm_struct *mm)
>  static void mmap_init_lock(struct mm_struct *mm)
>  {
>  	init_rwsem(&mm->mmap_lock);
> +	/* Waiting for mmap_lock can take as long as a page fault. */
> +	lockdep_set_wait_type(&mm->mmap_lock, LD_WAIT_FAULT);
>  	mm_lock_seqcount_init(mm);
>  	rcuwait_init(&mm->vma_writer_wait);
>  }
>
> --
> 2.53.0
>
>

--
Cheers, Lorenzo

