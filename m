Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B2320606A324
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 13:42:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ItXnWMho
Received: by kanga.kvack.org (Postfix)
	id 4E5146B00EF; Tue, 15 Dec 2026 08:42:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 496996B05B1; Tue, 15 Dec 2026 08:42:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 385E06B05B2; Tue, 15 Dec 2026 08:42:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C95F46B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 08:42:05 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 5A14F1206DC
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:42:00 +0000 (UTC)
X-FDA: 85546330800.05.6C7A33E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id B23B214000F
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 13:41:58 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ItXnWMho;
	spf=pass (imf09.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797342118;
	b=tEMZufnbRSdb7kqlZvZSnnevTlZLSFPQL4T6wGj+6LnSwP60TeaD3FEyD/SXPPYZPzcduR
	0tIXCUfeqKu1GbUJftiXlwCfd+kYalVKNfqDxzfJaWfyNTskBQ+Daq7OUrH38WaskqMxT5
	SyNJBCU17aLEFkLgbK8PFsgp9zshTXU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797342118;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=OAzzWF/1usjQ84J42uMbnmEmycp1cZ87SRQrs4jt2xE=;
	b=p4N4rDB/h5Q/8L327JSNQ15HWdHB3woC4z6P6JIvv8UQb7xAKp/+UneZg20otWPJDBeVc4
	qFAuBUcRWjm1DfGIARARexWijnF8RxXvWt0ZMDkBJ2UyEwJKXueQ1c5HeN94ohb+RSdJbJ
	GP492v9fGjhb72HlpjeFdfGKtbCbfAA=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ItXnWMho;
	spf=pass (imf09.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E2A6861883;
	Tue, 15 Dec 2026 13:41:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BBB91F01564;
	Tue, 15 Dec 2026 13:41:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797342117;
	bh=OAzzWF/1usjQ84J42uMbnmEmycp1cZ87SRQrs4jt2xE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ItXnWMhoTEFcmXQKml4jsE5TDZUPmtrLSaCBhTczFVeaxNpaeKUF33REyA2w7PW94
	 Rwi0yLMH/8RNBM6vYh7N90n3G5J4JE/aDroLC26aGB2p+M+POQaajL1cnPvIc+cpWz
	 WFT4dx+le2o98pHe992VSQWQVD951MEF+oDamybr7ajiNob3FK0JdqDeFh0AalfJ7+
	 eCZM1cZpPBFhZxkRS8Ul/VCtwCJHEHcwHovRcGRiLbiFSWCKCHCEtzARJmtO5gfuLR
	 3dadDMht2CITM6YSnPRTnGZzv6UrDrjaFTbapPolNK747ww3I8PSL2n4vmth+qPTRZ
	 OETK/mq2eVaoA==
Date: Tue, 15 Dec 2026 13:41:49 +0000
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
Message-ID: <ayE53ie-R8kvX1Sq@gremlin>
References: <20261214-work-lockdep-nofault-v1-0-0c9180dc78a5@kernel.org>
 <20261214-work-lockdep-nofault-v1-8-0c9180dc78a5@kernel.org>
 <ayE141yVBHzTEt52@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayE141yVBHzTEt52@gremlin>
X-Rspam-User:
X-Rspamd-Queue-Id: B23B214000F
X-Rspamd-Server: rspam03
X-Stat-Signature: yzu5m4ifsz6a7hi14kaoqmk89nc7qtgg
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797342118-848443
X-HE-Meta: U2FsdGVkX19fpnI1vjh2IZlcWp2aLb4xBnZ8gwHi09fOK9Ed+tZgQXO/ZYqamyyyb5Lhv5MQWJK3D/nVosI7o1Vw2gHvzx6iNAOlGdGCIhaRDHoXWyieLd6cycNlDbVSifN3MDlwEuYNwgo8gf+s8tjSHGOZLEoXgVj6iYqi6dm997mc3T2c65tdJO9jT+B0HMt4evKjt0rT3HlKzYEt3uv9b7IqbiAwflOz6OVgI5dAfevtbjOaUIGIfuG7QVEQlOjia0s/Te8Qx0ne30ZOmJvvhP90dMhidLCdwXK91UE5uS+67p9V0g3WFjOCVHvbKapZMRO3nNzRadtpMwzltZCdX0y9JAGnwkPPaj2LiG16KhBH1kcvhV0jeIJz2nnnvd15MRS2TGo0yxBdrRLjdda7K22XSxwJCNQiTbH/6rpbPcWPKPHqKIpFvTuu16cicJOqAL7ATdn2d+Z9IIFi7LbGKcTydf+/QO5X6D1ldruEgNgHEK3nrevQ+LZTyxDyKiyagNJeKKvax8zVaQv4W9loIkyAUiz/RFh7U62mtZ3dzizzs787fQYr3ZSru1DrW46gPUvE61tnSUKspIjn4KD3sXd7saEdN60ySoBycxepMnBNZQ5AXyaY6wYz1FfqsoRV93TaeLWvx7evWWN56eG8DpUT0PLy8tMe6e9stbmcN5cawi/SndXQxMQl08opeB8+83FJp93fO3v4nh4Uz4pt2B/czHkovF+anGweDSfmREKVo7asJ3YiXuzQmkBwi9kUxIqoLYmyp/nMkjUTW6L1ZueH6EcAeScdl8Nbyt5mDXdnAO+eUPjiWpOuGfUnrZBvgaFOYYuI73KDAMa9ByVvBf+usAOhBfuWDapc5aHulRlRKSwafh6E2l/EDQvUTz0le5DkFdhjZsSuDoUPOgNB5ROScp5UWqldJfe01TYX1cdTPNZDndB+/7oHpXwBD+bRR0QgykPVWAJ+SMF
 te1Fhoq5
 ijxsPl+ozf6DdVFwN5FfXX77wpDColioFQH4WokjYS8Y39YH98RtLStBHzEj5r9nU3zKDWo1MBnCo+9joOe7RrpG/nkMhHMhtSC4+afXcbr/I3jlxU9PKUqEu+EbFV1lRi97X/QZCW0bi4w+pEru+enD1Fp+svM4d3OZpBXD2LvbmPxKQ0yxPh9gMJ/ZznKX4pVUfaZ2zXjepqLheCdqlBRQCW2hI3Q881qA0ZqUz+7EPT6iL04b/zLk9P1B4AbkQWaCTBj2p6T1v+CeLcIZbIovuSGWmz4ltF8oP2WzjbojhxOKtVfczUmOb30lyPoNH2H3jW3wTJyLGpBqalxi6pjgP/2SOSBNp40H84H1IfK5kzja5KtpyJVsTLbKykzcZ12Iiyyq3+owaFLMTWCxrhgG5bSIEom0IpVI1B8N/pTBuMaon9yT0WMx3M8fi60KzKm8XeCtUJR2IGQ5WDz2zKqL128K1X2eSjdQUrsse421Bty73WKWhzZ/19QnZHLtgNpZrCJYVHQ6CK2HLbNOEGwsh+g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 12:54:50PM +0000, Lorenzo Stoakes (ARM) wrote:
> On Mon, Dec 14, 2026 at 07:38:21PM +0100, Christian Brauner wrote:
> > might_fault() takes mmap_lock for lockdep and so does everything else
> > that may fault in user memory, e.g., gup. And whoever waits for
>
> I think 'takes mmap_lock for lockdep' isn't really quite accurate, and you
> _really_ have to mention VMA locks here, as it's what most modern systems are
> using for userland page faults now.
>
> might_fault() -> __might_fault() does:
>
> 	if (current->mm)
> 		might_lock_read(&current->mm->mmap_lock);
>
> Which all the userland faulting should call ahead of taking _either_ the VMA
> lock or mmap lock.

Oops, no, wrong :) my fault for not checking, only for the kernel.

>
> And slow GUP fallback for GUP-fast in gup_fast_fallback() does:
>
> 	if (!(gup_flags & FOLL_FAST_ONLY))
> 		might_lock_read(&current->mm->mmap_lock);
>
> So really just needs clarifying that the mmap_lock covers both cases :)
>
> Actually VMA locks do some lockdep stuff themselves, but the read locks are
> all trylocks (and the canonical way of ENSURING a VMA read lock is to take
> an mmap read lock first then drop it after acquiring the VMA lock, and VMA
> write locks require mmap write lock, so I think the VMA lock-specific
> lockdep stuff can be left alone here.

OK so the series is about kernel locks, but I think VMA locks remain
pertinent in that it's both about 'will the lock holder fault' and 'will I
have to wait for somebody else's fault' and the latter is where they come
into play.

You'll wait if you're a reader waiting for a writer, or a writer waiting
for a reader.

And in this case we're considering only kernel-side so it's:

	| Our lock   | Their lock | Have to wait? |
	|============|============|===============|
	| mmap read  | mmap read  | No, mostly*   |
	| mmap read  | VMA read   | No            |
	| mmap read  | mmap write | Yes           |
	| mmap read  | VMA write  | Yes           |
	| mmap write | VMA read   | No, but yes** |
	| mmap write | mmap write | Yes           |
	| mmap write | mmap read  | Yes           |
	| mmap write | VMA write  | Yes           |
	|============|============|===============|

* If there's a queued writer the reader will typically have to wait for
  that.

** But the kernel will then have to acquire a VMA write lock to operate on
   the VMA which _will_ need to wait.

So I think TL;DR this approach is valid for both from a kernel perspective,
actually.

--
Cheers, Lorenzo

