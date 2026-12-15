Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A2CCC606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 12:43:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QLN/JC3V
Received: by kanga.kvack.org (Postfix)
	id C27DF6B05B2; Tue, 15 Dec 2026 07:43:12 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BD9DA6B05B3; Tue, 15 Dec 2026 07:43:12 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AEEB66B05B4; Tue, 15 Dec 2026 07:43:12 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5CD656B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:43:12 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D85CA1406A9
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:43:11 +0000 (UTC)
X-FDA: 85546182582.07.C6CF8F3
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 22731A000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:43:09 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="QLN/JC3V";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797338590;
	b=7hKhhh6ZZFHAQFw9SLRPwWg2LpM+SRtNvkzt4RgDALV54HO/Vzeizrrps9d894sKf+plr1
	q5TIKwxUNVqK0nFYq84i9uORKDyupdq92WuJD0/x9YfzKOmh72WGBnUHKK5QDEQ/orRPo2
	RXXVLEq1+BzYweTVQaGdsKDroJ3+MmA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797338590;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sfNsPwpYo1s9ciXmF/Y1C1FK/AUDHE8HRdfnzGR64q4=;
	b=J+H1GtojRBXlyR+jhRXCK1m60I8Ss2r4hD0ixQMNMmKBM6fU0pHpBGbm261OOJNWzz/AQb
	D8pZRt5DajNWufEnBoU0/WzPt1w844a4YI/zsh+8DWrIKYRi/o8f9gBqKPJzVaRp+e8D24
	/4XFFLoXO9UhBMfgw1xPV49gP1EPFOg=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="QLN/JC3V";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7A15C600F5;
	Tue, 15 Dec 2026 12:43:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C50A91F00936;
	Tue, 15 Dec 2026 12:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797338589;
	bh=sfNsPwpYo1s9ciXmF/Y1C1FK/AUDHE8HRdfnzGR64q4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QLN/JC3VuvRzp1xAY7h2/Oj97bJ0QsOQ/zTm5QBeYcRumCYB9mqY5gAzltpILtUA/
	 qDp3n+uYT78yHnC+mDWEp4L80g7Oy3EGjmIYBzSrJfzjFsY7J02Wb8eWEK8iiXr9Ib
	 ZalBQJp3Rywd5Eit6AsNJab+xyHcXtE6clpTMnH83RGSt0Rq6hTfgdZfuTrcLkRfVf
	 Fdr92zpfFy3EbfE0HNOD/EH54uO4kUufnSDq+B4eOm4YhNkeGCPGXBshvJ3+TzrXUd
	 Nj0qvTniMMAh7PWVTkZOCIUI9SpqM7/MPieOKMYi0NugKRovTd8ePCy0lfUqleJDUb
	 Z30OQkmaJDlEA==
Date: Tue, 15 Dec 2026 12:43:00 +0000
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
Subject: Re: [PATCH RFC 05/10] mm: tell lockdep about page faults in kernel
 mode
Message-ID: <ayEwt50fJJelS42B@gremlin>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-5-0c9180dc78a5@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-work-lockdep-nofault-v1-5-0c9180dc78a5@kernel.org>
X-Stat-Signature: 5bj8shc5gtwnipj8qf3c7kaujodwqoip
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 22731A000F
X-Rspamd-Server: rspam07
X-HE-Tag: 1797338589-938424
X-HE-Meta: U2FsdGVkX1+CMTLhG15AFMOfPkqTjwQKd8T8WkMuM7reIwsK79nPV+3uEyYBIXGa+eaH83NiRHskfJhjQzEG2Nh5hT7mVE/jaVAQE/hMzMJ++EWx4uluau0Jx7LpkNFHAD3BNrIrNGZgrugZTPo9OGPUMQ0b/ak1iPjXZ7Q1JlflLnSqhWaWIKN5I37zPl40ing7ZJvKOErfOqzj3rzYh6wJ84bXzCwxpYjdWPMuj6t7kNdG6DZwNkPU6Fo5E3E7HdAQjMcqElwuFQRWAaGk4vbHbZoLGO+J04ukpcvCbDQuUTD/vZfMtFO5VnxlJ9//iYk9wftKgui3adIIe3eQUlN24tTUHTBNZ12LjqlX+cvnszhaCe9/tQl5JW/kDFHcbmywwzl/CZ0/o/azHh2nuVjuNd3tZHOLacdGlO1DpsXuaDP6Eene+EdzfD8IGSZJ65id+ratQ//kCd8SQE+beSYIlaXpm+8p12QmA27nc3r+12JHw1VYV5nTyCiuaSsV6drmMRJiZYzYbvQwSiNn14OXBm3i+2DF5HdmSX2agN5/3trgQ+OJJNmDOoUD0q0NTTlzGBXBr3nZkZwLjTLuKTqh1cxr+SJ0PkhXWE2d4Ld/LFXoUNuwpnGin6oK8Q7xXrpSXfT/HD1gkXZjrjYLQ6Eai3uuxQSNcGUAh7qcdhp8RuGNyp+bPyaqlf8eFhflmuDvBs2RBK3wJ6MaYAMbUaYF0NnLfLbBr6SCDLK5X635V4zB1A466rwP/9YOU+FUyiWBINITeB0WaJGzfKniCY1kkrDZkAeZhbz6yQBx22SgMThP1WLdE1P1srCygywaG/to7zJ5v8vhc3Q3appyig8s5cGfwlKu6xo61ckr3+LqjA1ARrSeHGXdT87lC4t+A8PVn1eTlLhwBRQvkmLQ/Ew/uEdeqvOr4gIH+lshfo14jsG1GpDrt8BJV4xeXU82O5ESrqkvTM2bTesKIXJ
 gDTEhER2
 aZ+HBYsVfbpMJhQMmkRdDldkPD8FCLfW2ohIUdUUyQPuDAe9da8a3/zyosq47rdueXvBgmVC+WBk2Zd/VHoBU1MjLpyfyYBhgtbPWNENFh3f9yJYOUcdsi493iV4q2M4TuiPAbbTNKJ6AAicSzF9PH5FCL/nCFPE2Ed88U8wr7UOtpqYDIhUVyg+1WZh+fme38jTPuc8lViHTLA3LAWqSefhPQK6RcFZLR8oSskg8/BoDHt6mqSsEqsdI+xtRX5BDZ3H8MHU5ecXK0lz4AriSi7yd0hQrucJTwf7fEXbxbEnpLWQVZMP7PUeSvy1mvp8sRgtP9Zalw/NUl5WHg8qrfWwAbvkoOBojyeKcBgiAfmUan0L2j+/eIeQ7yVverMRw57638NoKmbGNwqlh6mBs4S0gEivDWD4ed73J06UVNOUSEeGCgG8OPwpmztcWXZDPjgw4aQ6N8GMN6xjNJi09lHsulKAnWWnENkvPNFTw/iIbh7WkoCOGNOwqPw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 07:38:18PM +0100, Christian Brauner wrote:
> A page fault in kernel mode takes mmap_lock with mmap_read_trylock()
> and only sleeps on it when that fails. Lockdep doesn't record a
> dependency for a trylock. So it only learns that the locks of the
> faulting task are held across mmap_lock when the fault happens to race
> with a writer.
>
> Use might_lock_read() before the trylock. The fault may sleep on
> mmap_lock after all.

It's only really by convention that kernel-mode faults take the mmap lock
via get_mmap_lock_carefully() (though I don't imagine that's going to
change).

But if VMA locks were used this assumption would break, is worth saying so
in the commit msg in any case.

>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> ---
>  mm/mmap_lock.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/mm/mmap_lock.c b/mm/mmap_lock.c
> index 83b7d3ded0dc..9cf9706c872b 100644
> --- a/mm/mmap_lock.c
> +++ b/mm/mmap_lock.c

This file has listed maintainers who weren't cc'd :)

> @@ -536,6 +536,10 @@ EXPORT_SYMBOL(__mm_reset_vma_seqcounts);
>
>  static inline bool get_mmap_lock_carefully(struct mm_struct *mm, struct pt_regs *regs)
>  {
> +	/* A fault in kernel mode sleeps on mmap_lock if the trylock fails. */

Only if there's an exception table entry.

> +	if (regs && !user_mode(regs))
> +		might_lock_read(&mm->mmap_lock);
> +

I think you should only do this if it's not a kernel bug i.e. only if
there's an exception table entry.

Because, otherwise, you get a confusing, spurious lockdep report ahead of
the oops every time that happens in a kernel with lockdep enabled.

Also obviously, you can't sleep in that situation:

>  	if (likely(mmap_read_trylock(mm)))
>  		return true;

	if (regs && !user_mode(regs)) {
		unsigned long ip = exception_ip(regs);
		if (!search_exception_tables(ip))
			return false;
	}

>
>
> --
> 2.53.0
>
>

--
Cheers, Lorenzo

