Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 177EF606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 08:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IetLgdCF
Received: by kanga.kvack.org (Postfix)
	id ECD556B05B4; Thu, 17 Dec 2026 03:19:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E77B16B05B5; Thu, 17 Dec 2026 03:19:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D65056B05B6; Thu, 17 Dec 2026 03:19:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A40216B05B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 03:19:54 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 3ADBCA7938
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:19:54 +0000 (UTC)
X-FDA: 85552776708.18.E409CC9
Received: from mail-pi2-f7.google.com (mail-pi2-f7.google.com [74.125.227.199])
	by imf13.hostedemail.com (Postfix) with ESMTP id 641B52000F
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:19:52 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IetLgdCF;
	spf=pass (imf13.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.199 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797495592;
	b=HrVhdIvYiBUnsh28K2/Zoc44nQFuGgLuwX+fN5PpiweqZ29yO98WYp7+ghLCWgjjJFo1y7
	KpR9YQxC8nPhcc8eBhWCl9RyIp+Ak4zti9oNxMoVlhhZfot6y7FXTxvX3ezmUzIGICP7d1
	sHv4Q2MC/PVV5QOe9K7GkdGo5m1BQMI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797495592;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=hWF1l7yFhGdneAnUO1EEFIVZFiD4ZZaD5y0+yBHV3TM=;
	b=R2LFR64zZF60Ra5Rd6AX73Ndk4UWIfq4RPt9JMZfP9+ehTZTJnGj4Gs2jK1yKNBibofQMs
	CnbyOeawYi97taQjyXi72I9ICuEpsyUABjTEb5GUcGH42MLltkqBby04evj42Zg3y3ZekD
	ZB2iLW9nOWZNZZep1xIVqZ1mBIFh1+g=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IetLgdCF;
	spf=pass (imf13.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.199 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pi2-f7.google.com with SMTP id 41be03b00d2f7-ce1bc87b94aso77905a12.1
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:19:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797495591; x=1798100391; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hWF1l7yFhGdneAnUO1EEFIVZFiD4ZZaD5y0+yBHV3TM=;
        b=IetLgdCFPyr91e7FjAT9czv4JSfTVf2HoU3/Jx0Tb0ThBIAONTdqoZEtbKhSUyL64F
         6eyveHuI6HF+mCHQ3Rvi9IrZvCjmvtT4x4YDb6JfgrFLVS+UQJd8Q7mgfGLmIgt4K6oL
         z2+ZjZxFV78S6ob/nrD2J9p0dRbsmRhCARH/05XGoIfJQV+wiEHkrwavQD17+12L3woo
         r51m89vuLyAj2wsaX66DfP5CoyBRT/GKO/K2J+oID8mq4yv8wLXnUW4NURKTIxD2qzxk
         VpfKqh3LyiKc66BUbSvFkntbBtD/CK0/QPzqWdyquHfxKV5Pvp42Cc3njXc33fm7+HaK
         724g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797495591; x=1798100391;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hWF1l7yFhGdneAnUO1EEFIVZFiD4ZZaD5y0+yBHV3TM=;
        b=RakCPT1j84UEDHX+ON2IAsv+FHO0QSTX6kj0ebfsqi3hOsQ+FGvN8JjkovGNJZOcGO
         lmsFSjvaIx/bsJ4CyM/Qo1giD0hL7mWCpv+k2RLYjGh4lm/ls6nAVNXd9/JJ9Q8MYzo3
         MHrrV2L7zdRiKYxewziKGIMsbF96ltVgPxNoQpWgw5L+WMYNOg6+xp2Wwj7axR8BOyg8
         oDD8U3ZG0vqylKbgweDJpGY85AJ6HYaRM3uHgtrUsGvchaqoZ9Ck5GVLSZl/vhdC6oj8
         l3rK0gZ1ewgjwgahlX5Jw97zkiZtrWxBhqubW6TBsOaPmikQRSl/LS1QbaTzrJ/I51O0
         TmbQ==
X-Forwarded-Encrypted: i=1; AL+hErENOhKbY6kQ5AgM2xgrjXyVesTjZUrk0UWuq9S2ZstoJoYOkm4lByYLw2BggXBOYkefUwGVolZH2w==@kvack.org
X-Gm-Message-State: AB4q+uFFe/x3wiyRpTXE6PK2eG/Sxd3fHvlR+l+J0+bu/2OpaFeiNF31
	1/H2zLUxd37eDYMRrd3S4q48kqe9Z91CFGMjm/Enx531kDDy5EkM9Maq
X-Gm-Gg: AZFdTZcws+5FhIGjk5jN30HEy1TZARuYxy6iLGb95yck9yyHBqp341LmeghxczP4iCJ
	li51OfXzfQRzpO2LaTuesgPlksCdPcDLLtYDyeau5eg6R0t8g8fQjd9FIuVFupEjCdzfaQCfZRh
	RZrDktB3jANFnUv9LPFKxbqzOP4JJ/7bx06CghIAsPlejvJH1d2nzCIrPQrivwg2x2+ibjCJPvt
	njp80BnaOuwFaoAbCaHbUIQEoAgsY1Gp8rehv4AbIjRhEYadAxXUgmDz5Zavxfce5FNpxXOk0y/
	2jy9yaRm8OGFIIpFixeD52QRce39OBKUVMTQIP0Cue3t0QJDSnr8U+hNu1Am6OUgGtUDgi8YU9Q
	5fMxHEAb1pHYlTXoZss+/D1F/AayOpNKSqUAdd+ZeYltEzMlu2NXu3n08gOfe5Roq1pbP8NkW0C
	Al8cVsZXHKjI7yBgnqZQc1Jb8mWOOSqBz62l5lR4qKXsZe9SHRvHDEgpDx8qNENYmfTKB8UjaXI
	04OpCUjlaDM7himae9c/XwOLyTb8uxetHasA/4gGNoCSyWHOckFs8YhY70I9cb9C65n1wR1ssb8
	FhsyzYmyVwvfipFRCaVUevQtjka76EmkzTa9gGqDUZX6i55mgg==
X-Received: by 2002:a05:6a00:2346:b0:8e2:a121:fe31 with SMTP id d2e1a72fcca58-8f20f85e569mr875899b3a.7.1797495591038;
        Thu, 17 Dec 2026 00:19:51 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79aed4dfsm7372555b3a.26.2026.12.17.00.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:19:50 -0800 (PST)
Date: Thu, 17 Dec 2026 16:19:43 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	linux-mm@kvack.org, Wandun Chen <chenwandun@lixiang.com>
Subject: Re: [PATCH] mm/mlock: fix mlock tracking for large folios with mixed
 PTE attributes
Message-ID: <ayOZ-rY-nNViDt61@PC-Lenovo>
References: <20261216-mlock-conpte-issue-v1-1-88ef438f6e0b@lixiang.com>
 <cd0cb914-16dc-4cae-8bf5-4769b447e850@kernel.org>
 <ayJdq71zL-ZT_W6l@PC-Lenovo>
 <ayJqj1bcFY_qdxIb@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayJqj1bcFY_qdxIb@gremlin>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 641B52000F
X-Stat-Signature: git59ibqyutzmrww3jkpjzz1sh6scodq
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1797495592-58827
X-HE-Meta: U2FsdGVkX19G4HVxtccNDGSfyyMe+kjnqoX3esOxpFFT36B+C0cb6uAUXCTT52504F6YwIZvR8vDSlziNRE+H02SVvNtWreqem6BVYV3oRYUn6JzRRzB3N7GnqZdI6z4Q6sb4uw+PSRZUHd6TiN6icLouBQhjqt9hXpu/btdhaNaBu/12JZbFf39iTO1Oj4EqFg5qnFeXsDDRrYp+O1M8nsb8oJ4cAvTIfNWhUlre6WieeSETS7IUxkgafGCmGdj0D7+/Quxte0FoEulUhjx2Enz65rA/JJUMAqEwe3uVBn0gdrY1UiLiAv9x/ab6fQsfTdNY2YqXl91bCdth0RnJ3BBbyq59F7IKYO6R6PrZNyfPXsg8k+KPDu1yqQC2rl14uzWvi5xCdwqr7YzBD4GIsFQUrB2SMnvsJl18OSTl5qd9W5jSdPbPGe0JiuWTOQ/Xu8tbiMxBCoVCgbQgUlwyAilnnae1SeWaPwoii18fEULmwoMg6bzP4uB9Nq1vAh6r3sNDBId7uRzEiwZezNSu6A9lygN1kfW44XTzeQIYxZjrLKeCRJFQ/LnTeWuqmPKfy0Sk+VZB7+bcL4pO3nTeLvIfS11gOXIHO35RabR0QY9T2ZNj57QFQDYDq4L2Mji5Fi+EWMjfhCXJSXmRHMKvgwnAhv7Zn4Sgx5VRQiakIPvyVFSjz0+GZpTlHLTorpxWZsXjVGNyA8u54RnY1NfWqwbREwiJhd6t2kKZHmqwdd+N7XOi7UygHWTCAMCQuCWyBNtjeut+xZuRxicnDyk/xvqxkSPK+3Tr12rrygxoTJZHd3RFe56SOjMDgKSMoqUd7bc7ZJaJLlSzVJxMTeJCdr2GjN7xMpQ7AFVjqZS7FCqNFW6Kcy1pftPGITNg9OTK2R7jwc4IlakyJtKtiL1vgE+J66fMTDx0lhNSS5qFIo/V6pxEZNHThDj9s+E3Fu+m7QmlvGFBKXSBT3WokJ
 fDEQ/5h1
 7SMnOHa5XyUK2nwgZrCxB2a2CtuGcqr+HW0mEfccbrJYRRBU8/mgtST8KegpNjRzO0084A9HmG6aKDnkoJ/ye0w4Pe+siAApCj2xIT2zaa1Nu+X296zJlZKhOyMnYxKgvQau/0go/83pKZaVEo1ANzWi3lwgZrOh0dUeFdWbYP45fa7H9jgS8Tfez+w228Ka/gVwE2dfICkxi5he+QzjGuGWAW6B27jO/NV7mm+USreMnZO6Of7w1/NkeeMAD0gcv8lVRBtkeMtGl54XcpKi+LiUFiA5/BvxHdXLAJucYmr08RFvpgLsttuFE9tgy5HcN9llvC5UG79VKTyCypNGcz3TNjK3IpbCfe808SpZIbkyJj0OKu2ZXR9Lg0RvorxNWPHIBrHvCDEyMDXSdLm89CALqC+CecflbtREdGXofuizyW0fwFMq3iQaecxZqJtouP9G+vJyIJqF5YGxNjuyIgotJlHV+iW7h+50huYUCJ+QDM/l8apJv4irRBOvwWqz9LUKqqLd6A+kuwW6kSza0Jrg/a5PowLT2xIwkU4uHm35p6/wSSqrKOhLGWwtBgAQXQv+adI1kvv8y6aFu2UqYHPBYT5gBxYXTmH4+lzNKqJcxCv3zLGReKKn0cb1PItV+YyJQrIrOq/NGX0bcVvZGnecnz0q+4zXY0Kkgqyma9xpJ5EM4X/haTRQArTHtPfH32DwiCCwEV0N89MqNvO3H1R+7MHC2gmU/JE73lUSZdtKK0o711/7tKH77aMGgC/+tTTPZ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:56:44AM +0000, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 16, 2026 at 05:45:48PM +0800, Wandun Chen wrote:
> > On Wed, Dec 16, 2026 at 10:06:46AM +0100, David Hildenbrand (Arm) wrote:
> > > Why do we care about these corner cases?
> >
> > My main concern here is latency for real-time workloads in RT kernels.
> 
> Really :) Such a concern that you didn't mention it anywhere in the commit
> message or the original email at all?

I originally intended this as a cleanup or a small fix, so I only
mentioned the direct impact in the commit message. I don't want to
overcomplicate this. This is also a regression introduced by an earlier
patch.

> 
> And in fact only mentioned... Mlocked undercounting in /proc/meminfo... which is
> something we allow _by design_ already?
> 
> >
> > Without this patch, a folio that should have been mlocked can remain
> > on the evictable LRU and be migrated by compaction even with
> > compact_unevictable_allowed=0 (the default in RT kernels).
> 
> This sounds scary until you realise that's _true of all large folios_. It's not
> like you're avoiding compaction in RT, it's just about the _timing_ of mlock
> here.

I never mean to avoid compaction in RT, I mean to avoid compaction for mlock
regions.

> 
> >
> > When a high-priority task faults on a migration entry, it may have
> > to wait for migration to complete without priority inheritance,
> > resulting in latency spikes.
> 
> It's one migration per folio, then never again, since remove_migration_pte() so
> it can't be picked again.

Yes, this is exactly what I fixed in my previous patch [1] for PTE-mapped
large folios.

If we can directly set the mlock state correctly during the mlock() walk,
why should we rely on an additional migration to fix it up?

[1] https://lore.kernel.org/linux-mm/20261113083927.2727599-1-chenwandun1@gmail.com/

> 
> So yeah I'm doubting this explanation.
> 
> >
> > Alexander Krabler previously reported latency spikes of up to 1.1 ms
> > during compaction on PREEMPT_RT [1]. I came across this issue while
> > working on a fix for these migration stalls [2].
> 
> OK and your evidence that it's caused by this is?...

No, I was just pointing out a possible scenario where compaction could
migrate pages in an mlocked region with compact_unevictable_allowed=0,
and any potential impact it may have.

> 
> You are also neatly evading the question as to _your_ motivation here. This is
> starting to sound like a post-hoc explanation for AI slop and I'm annoyed I
> spent time on this.
> 
> >
> > [1] https://lore.kernel.org/all/DU0PR01MB10385345F7153F334100981888259A@DU0PR01MB10385.eurprd01.prod.exchangelabs.com/
> > [2] https://lore.kernel.org/linux-mm/20261216041725.3378564-1-chenwandun1@gmail.com/
> 
> The code is horrible, it looks like an LLM copy/pasted some stuff from other
> bits of the code which are getting open-coded here. Not upstreamable.
> 
> And - in general - you _haven't_ answered David's question here. What ACTUAL
> WORKLOAD that you have encountered yourself does this impact?

I haven't encountered a real-world workload affected by this issue.

> 
> Or at least what THEORETICAL issue that MATTERS are you working around? (What
> you've already said above doesn't wash, sorry.)
> 
> AFAIC this patch is unjustified atm and again I've spent far too much time on
> this already haven't I?
> 
> Oh 2026, what have you done to my lovely kernel... (I need my holiday, and David
> said we all got one now so :P [0])

Thanks for taking the time to review this, Lorenzo.
Enjoy your holiday! :)

> 
> [0]: https://lore.kernel.org/linux-mm/78c81b25-b867-4825-babe-329090390415@kernel.org/
> 
> --
> Cheers, Lorenzo
> 

