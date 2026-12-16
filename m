Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B2A0606A326
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 17:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=t54Xgzpa
Received: by kanga.kvack.org (Postfix)
	id 6734D6B05B8; Wed, 16 Dec 2026 12:29:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5FC936B05B9; Wed, 16 Dec 2026 12:29:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4C3DA6B05BA; Wed, 16 Dec 2026 12:29:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 20E556B05B8
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:29:36 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 2AA5BA028F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:29:35 +0000 (UTC)
X-FDA: 85550533110.12.DE20478
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	by imf30.hostedemail.com (Postfix) with ESMTP id 31FA88000E
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:29:33 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=t54Xgzpa;
	spf=pass (imf30.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.171 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797442173;
	b=YKsyGGQEQPPtIcyN4aDkGjVrBcsIzOlNynY1WZqgjSjzOyw00tX3e7YOElPtfuhF9GEPp3
	1J/zCAQZxD/e8xakvJOoRdUS16eC6BU0j4+Af/GTm120HSb7IabirrW17ZDij5WjULo+wI
	wcNPgs79kP5GcoJo/i6NQC9yakEOH6k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797442173;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9cOJowtQZSwdLnwLMJkBeuBd283kIYDs32F6A1DRpR0=;
	b=1BjmipwH/IcqyJeDHzmYnrsFJR/hEh2Jk4Yuy9aPvas7npuBbAc+3xOAAiX85RWn38IeTh
	oYq0zHY6yGVfJRiiMzoz+g3JhOe9BxKtHW12lM2X6EewlLR7MA04CISIuOxUNWpag7Uwc3
	D5Mm79GsdwGrd7sS219KbxYsg5hvn8s=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=t54Xgzpa;
	spf=pass (imf30.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.171 as permitted sender) smtp.mailfrom=gourry@gourry.net;
	dmarc=none
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-94bc68130cfso202999385a.2
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:29:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797442172; x=1798046972; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9cOJowtQZSwdLnwLMJkBeuBd283kIYDs32F6A1DRpR0=;
        b=t54Xgzpaldl7o2Pu9aPP7tBz+Q0tC9rnEc/JM0RBfuj0Jp+7rnQ4Dvd1o/l5j8rpJ1
         H/6ZpXfPkn/nbYfWKKwQP1pbd1tkk0Q4dKU1SF4uePjhUXgis3eT2qhutlt4UgsJmfda
         jzBXUB+RrwSgbp+/WVfmESuY+y+i9bMj0+dXZRZsJw95M07O9EPSrBeb3vBRYeAiETpo
         rYhE1Cw1kz73JZKJdQ+TV0MK2tfd5JbIiMZyZMkgN/Ni+HOlgD13xBBv+peQHsA9gMZ+
         Wv8q/qePK8lnGx/sLJrc43L21EQDgaSC4zTZKNCqIPA2nkpVVQJf6Hr9ZsKVaT45jMW9
         rBAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442172; x=1798046972;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9cOJowtQZSwdLnwLMJkBeuBd283kIYDs32F6A1DRpR0=;
        b=YLAa6EMpZiP6hDku4U+DoE9wzRflkeqxXb0kYZNNNaKs96r6QvN80nc26Xw2pT28fr
         VwONQLSzqEilxNiVyM8GcR8KgqZLz8n9iPiTxzDI6+QE5K2tbF09qCQEUA6fyDj0QHyF
         /WMtCWswQ9rCCrsQyh5SJPlL/CMWl2lZwdfYSWeTBhyDhxZ0nn8WXgO8lw1HhsGaqueK
         04c7VqoshhypThTCEcN00jX9/51ZIHiJtz4w5KlDdkJsh4kajLlqab/VmzUxmoVQ5bIx
         wnln2CmeIFoAobqXOJDSgG0N/HXllHabyoiBv/spLEkr7u2TOXgleSPn9EbxRxRRNu9q
         6Ybw==
X-Forwarded-Encrypted: i=1; AL+hErGUagJ3kVOXMES6bGbrrwluc0sUYPV/dXRHkZc/l70LP1qTbOrqSzfYZbieRt7zg07PyINvzyJF7Q==@kvack.org
X-Gm-Message-State: AB4q+uGCm0yeXUL8j5teDNUB3FUElJNrx39MFu4CO+4Z5yHArHBJjHVr
	ymMgtnwJTr7HKnEEAXKxn00OgqoJf2vsUu2C3oSddq4T6Jez76FpH39HI2npxbMUmnw=
X-Gm-Gg: AZFdTZfJS1/kg326LblOaOyOXepHgGqVs336DGUuZq5plgGf+K3Lh7J39wyZwtKXS1K
	0Ik2gM+9HZbM6Vh3xt7UTzPIhVaqd7FKwp+kJEawaeODQp78kQYJ2SfkxRQxa3Nx8SRa7QFBzL1
	m0CdjTBGNZhpzsZPUrzfbLRo3+6LU+jw62owiG/75ea5Ra0i+33cuqZEa2GTZHGIjReDDKXOd8a
	crEa3+HNA783eRHDBo2tUauVzFR6XmckXHqMxxOnP1S5C/MwQl8hC54ZJfY55QmxcBFKcPt+5uK
	u/Ry/IZSpwSv8wLHmrvxmyykE7Oh40Dfh/wEHpBwJzoCKNYt7FST1Kzp/0No4bEJJoXN7ek8vdc
	8dhBZvSBgwjqKFQzy1jV3WjPFl8oFSwZ9PsPNze19/M8MBMYTKk8na1ryttEwwcDpul9JLVwJHq
	Eo8lJneXkqeRx/TKCNYaeRdqvP/Y1UkBXP61kiyI7XFwWuYbc2Br9aE17Di6W7J7Ch5Yc2mzJsX
	SHQV94g3zhDI7Vj2z4ot8pYy3QTqhzZ7wsGEa1Ynj3sHih78ijhRaYpnJMMzEAl8BcbDYTsgknm
	qbXvzXVGx8YAfE5sBoU44jOScAzAQBPbbDVyJyoR0GVdcaAKbsDdj4F3xIX0KCy6pHYhYZqQZWW
	kdfrObgG8Rh3MXMzt6ACwYvA2ZUk=
X-Received: by 2002:a05:620a:1a03:b0:94c:9e44:190d with SMTP id af79cd13be357-94d80c01c5dmr527343585a.72.1797442172354;
        Wed, 16 Dec 2026 09:29:32 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3aa7f91dsm223665485a.2.2026.12.16.09.29.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:29:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 3/4] fs/proc/task_mmu: stop PAGEMAP_SCAN walk on
 partial hugetlb page
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Andrew Morton <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, James Houghton <jthoughton@google.com>, 
 Peter Xu <peterx@redhat.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Andrei Vagin <avagin@gmail.com>, Stephen Rothwell <sfr@canb.auug.org.au>, 
 Kiryl Shutsemau <kas@kernel.org>, Zi Yan <ziy@nvidia.com>, 
 Ying Huang <huang.ying.caritas@gmail.com>, linux-mm@kvack.org, 
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
 Sashiko <sashiko-bot@kernel.org>
In-Reply-To: <20261215-sashiko-bug-fixups-v1-3-8973fe8293d6@kernel.org>
References: <20261215-sashiko-bug-fixups-v1-0-8973fe8293d6@kernel.org>
 <20261215-sashiko-bug-fixups-v1-3-8973fe8293d6@kernel.org>
Date: Wed, 16 Dec 2026 12:29:30 -0500
Message-Id: <179744217098.1830275.13523947604172975022.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 31FA88000E
X-Rspam-User:
X-Stat-Signature: ocz6shzktubmdp3gwc1w1z7wt7qdfwn8
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797442173-513366
X-HE-Meta: U2FsdGVkX18Ctf5/HakBob46dxrwiDSF+dO+999GsgNE+3t3vH2ymYEkOdmfNPx48sytUvH8bK2mJ4Vb18CaiNcCG3bpFphuzRkjVE8Qx4j2R/ZyIrMKjjEnw+Y2ouPXVdLXGF0eskLjb7juEVfufZdz1qQBQ2MslPNMa3e7SMghF88hgmHxuPSwMGKRKMJ1LJJl1ht/bcoZjB8i3QymyezDtmXMKAxBpSSQNyRHscqhHShdNxZ+rmjFolbMfBtEkdEKCw+OPRzIUJQZ7hXxgi+qB8TMt++wybpR7/RRzEuP+lUpmZjICfSINB2sPba3dt9ML3XE1TD2me44u7XWbLBp+5V/shwsWSCHE+34p4lAR73Tdq+JjvPKe/DV9hLAxgLxMqM/1UmSZPOoc1rx5WyivZ6DNcPiUqFDZEwAOp4Hf9y1uVUQPsg5KN8XnzivldL7+xHJlgk0dkT8gcYmF4gw+qsaRGssZ4lFhslj+XYw54P0zt2EYDFhtfoyKx0k0fHYAUjpjpoZmmbU22MlXmxJXBAkQb1HXnAKcup3T7I/V4X/U8kSg5JgzA0EChVRw7ckpAT3KAxlbX2grsPya6QWJmXmz9Hqj8k8jU5iRKwLFt4qjAmSiyYMJaNDdg2AqL4rb0wMWYuChGVAktgPdP/orr5aqmGzMRv1e/2VGCw+Q1WX+gcc36ggHiAunURSqriNk64GRl+LyY8fW65oBitkWiQgbZwJVnGoqzZNUhF9QQlsr/YKI3/8hMr4LO2OCr/TkfvjMSiPmhBNX8GtDFjvCrv0KwGhQxOSWWCT5P/W3IeaTuHIviHSsn3AjDlDI6AP3wCFcud96pa3ePKEk5lREmOfou3nxt3Naq35ZZe0amWXAnE0MZltbSjBHL3LCuzzhmHOPidLQk1lsgh5pl/YhSw5M4tgFpILLTbIPGao3vXHOPKc5uFvrDjud6LlUoT+BHWVAnXVDjfoDRb
 85Y/AvqC
 ePYXUgZvh9nfQFY7GZY/zIHz6MbWwGW/VGs8ngDanpcRVQSS/dP8j7EfWc3oO/3Yh/fkw0JF1T6WEITZSLPy6ZCk0zC+WL0PY4WeTDAaOCP6yu3a4/hb1C2AaZfpZX0fCxxbhQPNJulLNdB6i1Z/78lAzloT9MxE9SJGsVjn0nWGlDpqqCczHpVMQsHFY7MpI4VL8v8K8QIzQGSndbs7hypwilPD0PbancncW3jTv3M3JyhTYUCSgiHIiVIwbnYEIQLF4otaaSTCP5bHEmYjjW9NqHo86ft0GapkcfptmUrZs+x0L0PC5bBgzsWrKOviyYGfG+l/v8WTC7KGdP9zxWS+CaokB7qoI6VM8M7L+0Z4Dem1aNCdg52lYe9nnifxrHcBsFu3ewLOh4fXkoiCajCQ2xJPCZCvwn5gcxhL5uafwPp0VdOa2Rml6rHFQxIvYmqteeWKWJsgsAnrkuw2AQDSnooAg8DlGdqIc1uEosk+EWdntXB1i6HFJ+m161rKVzl4H0b9gtOR+ydo1xgtxw6+w78+ALm474sfLmh7tEUxNVs/RGN00Vde80jXOKfAd+wq+oZPbPWQaC1EF1d5STc4D1DvrPMFXVyrKWD4lb7IzXUJOi0t3CyATahbMYVwS6V5Q+JRb1GmcKRs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 14:22 +0000, Lorenzo Stoakes (ARM) wrote:
> When using the PAGEMAP_SCAN ioctl specifying PM_SCAN_WP_MATCHING, hugetlb
> pages cause a bit of a headache in do_pagemap_scan().
> 
> This ultimately calls (via the pagewalk API) pagemap_scan_hugetlb_entry(),
> and if a written hugetlb page does not fit within the remaining
> max_pages budget (i.e. a partial hugetlb page), it skips the range by
> resetting walk_end to the start of the page.
> 
> However, when it does this, it still returns 0, so the walk continues.
> 
> Subsequent smaller entries may still fit, meaning that pages beyond
> walk_end are reported and write-protected, and walk_end may then be
> overwritten such that the hugetlb page is skipped altogether.
> 
> Fix this by returning -ENOSPC to stop the walk.
> 
> Since the range was reset, do_pagemap_scan() would then retry from the
> same hugetlb page indefinitely, so also terminate the loop there if the
> walk made no progress.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Fixes: 52526ca7fdb9 ("fs/proc/task_mmu: implement IOCTL to get and optionally clear info about PTEs")
> Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

bleh, looking at sashiko and reproducers, seems like we need something
like pagemap_scan_private.stop or PM_SCAN_STOP.

since we already check p.arg.* values, maybe pagemap_scan_private.stop
is cleaner?

-- 
Gregory Price (Meta) <gourry@gourry.net>

