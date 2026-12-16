Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B38AA606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 09:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j55PhDlz
Received: by kanga.kvack.org (Postfix)
	id A51486B05B2; Wed, 16 Dec 2026 04:46:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A293A6B05B3; Wed, 16 Dec 2026 04:46:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9180C6B05B4; Wed, 16 Dec 2026 04:46:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 1898B6B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 04:46:00 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id CA696C02BE
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:45:58 +0000 (UTC)
X-FDA: 85549364796.25.9965429
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	by imf10.hostedemail.com (Postfix) with ESMTP id F2C5EC0002
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:45:56 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=j55PhDlz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797414357;
	b=yC2WThvAjPCDhZEf6GfeSh0KLMpsAsjj7csz9fv9OS8VlQXqMMEEJNhm0VeQ319vaKqIQt
	TL4WAF8jynQNP5g8MXhmHceVmfCOY68JitJu1Gqv5zRj+U2aXBAb/02qyze6A8Ca8tzix8
	D5UqamkD2+wrtnY7uQrjo0eQYWdxCL4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797414357;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=TVuCeCKkh0ZPBX74/q9OuQGNKB6iiZPqi9x5eByw4jE=;
	b=zypm7upYueLIIoCbXYLSyTA+apHC/PZ+UmRjf1cYimXOaPeRR9Kd5XhJv/VCz4IpwzlH18
	Uj3Idp8Xy4xQYKdgNYe1jC4HUVl6trLqwA2yjhY5FZTH4J3/Q7dUegiBvjTTtGYMVER9Cf
	AiatyRSEIRr3UVz6X24SYN/FEgaP9HA=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=j55PhDlz;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf10.hostedemail.com: domain of chenwandun1@gmail.com designates 74.125.227.129 as permitted sender) smtp.mailfrom=chenwandun1@gmail.com
Received: by mail-pj2-f1.google.com with SMTP id 98e67ed59e1d1-3b83df6aef6so907119a91.0
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 01:45:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797414356; x=1798019156; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TVuCeCKkh0ZPBX74/q9OuQGNKB6iiZPqi9x5eByw4jE=;
        b=j55PhDlzftmj7pBVK0WSE6lA/GALiKUOt+KflKcuppRiIVXa3iboqIdWXnTHv2+agN
         XWL2U+7HKHUIaBKl3hXZwmlBUtFnR9zBV1ywmXt3mjUCn4Xa75wPVUSCcDBgQrepJcO9
         c6geKMS/Mix5AgjN2jxaFZNxB6f9uzJMmkUhJQsYlSpFEuRe7Q4kwZCUqz/7Wiy3WvPi
         1vdrRAj5iAnzLkgyEnrzlUmvHtK13wXTx4VmsxDh/HTlw7nEmE2SwKGu5lAlIU1rarfl
         7Mgpxk6mc1+5zLoQcuAf3KK4AGEKTQAJMdWwRjWyaSCn4ornuodx6V40ror8DmDvtp/G
         nD5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414356; x=1798019156;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TVuCeCKkh0ZPBX74/q9OuQGNKB6iiZPqi9x5eByw4jE=;
        b=FiPLjdENGAbHEo/BnjO7c3G/7CqKHU3+YxCVOb1hZ8MSw8CRgSx1O8mtUpvpI5kx/2
         W5sjaHMzZNSwR2puO7VvSlas/e36UOHQgF8zdyo93Og3otfVhl/vRsTk9sj1ffQL7A1f
         e2mVZutlEyLTKW7hjmeP5IlqayJsz9NhgyvgqOU62WrA8SCDdW+XL2W+0pchQIE8NGGi
         M5qxhVTBoKOGIrgEe23SZcFw0hvWs62d2x89P5NsgesP2MEZ+KU4BdtbmiYDLx+ZcH0N
         TGZB1LxdQVCXfOzScfJfRrB275VmZLRYJ4PdijWaR3HVBn8f7lDzT4sMXmunPMzT7UDu
         TZWw==
X-Forwarded-Encrypted: i=1; AL+hErE/d5bzPTpSe3o/awCJOKFthbQI4MnGPbFL/1W1MS0HbKN6bf0UcgrJi5sPFlP4NDZ+UbzecbS4xA==@kvack.org
X-Gm-Message-State: AB4q+uFD7hoJ/C1YHdyGLX+WOxvF/de10kvmhLEJYy8NMtQlEeTlj92h
	mu1HyZ6NEF7M7pQ0klbLcOlyQN7H48YFawUeYQJLYQJQAr+Df7tmHTsBOGX2cWF9YVpifxj1g5I
	=
X-Gm-Gg: AZFdTZf0RfDNuOF0JWUpSBXPg+Gp0AhYKYa39C19cN5ieQ0BCWmzx/98ahqRtlkaH70
	wiGCnVPLQTtAhzwlRS0Epqmvg/XLHurJjVLv+IqsKNqeg3daWVbCK81c2kqBrmTkCpdcInAaB+/
	goQCY7fKJPxp2BZJGuHC65IjL41CG+A8D0pmObA7AXZmHf4HpHPU23n+5Xs6RDHWyabJ5MN33FS
	JTRiYumapWkEZ2NBpdcUGk+UjmG2biaCQ0pRtOdZqHlvfjFf53XJa0FoJTX+xwvb/OcqfyjVx/E
	H5GjhgaNfe6HkRy5Z0BNwn2BNIDEGUKnOAtk2naIKxKIsYJ8dpFoMjgS3syKic6RprznSoa6CBB
	0MiUUfVSRMDc2YuOh1TLsUN0kAetvSVeNa1VY3c3tu/B7GFuzQ3HZDjQ9iL+YY4udNjAXA1qz8Q
	BVWYRYF3jaSQkA8QqH8lRXO4lmAztCxOpLbUhXhbNS7ovoJxy5DBkKbmHs+t4xHUCskHhhLHt/G
	uO7Nj0LAgWor/bJA/t/P49krQCNbf6MSJfntO4Q82b7iRvBaSF/vFl5JXRTv2PLQuXjKLBuH/AB
	4y5IKwy0xyYhOXDmEKKvRweaDUEnncjQfMhWSzG1/qlnWW2Wag==
X-Received: by 2002:a17:90b:57eb:b0:3b7:e593:a19c with SMTP id 98e67ed59e1d1-3b94c9f98ffmr1332585a91.37.1797414355695;
        Wed, 16 Dec 2026 01:45:55 -0800 (PST)
Received: from PC-Lenovo ([122.11.210.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm9146320a91.14.2026.12.16.01.45.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:45:55 -0800 (PST)
Date: Wed, 16 Dec 2026 17:45:48 +0800
From: Wandun Chen <chenwandun1@gmail.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Suren Baghdasaryan <surenb@google.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>, 
	linux-mm@kvack.org, Wandun Chen <chenwandun@lixiang.com>
Subject: Re: [PATCH] mm/mlock: fix mlock tracking for large folios with mixed
 PTE attributes
Message-ID: <ayJdq71zL-ZT_W6l@PC-Lenovo>
References: <20261216-mlock-conpte-issue-v1-1-88ef438f6e0b@lixiang.com>
 <cd0cb914-16dc-4cae-8bf5-4769b447e850@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cd0cb914-16dc-4cae-8bf5-4769b447e850@kernel.org>
X-Stat-Signature: t8wnz7im1uorbgsy1d4gw6sskpffh383
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: F2C5EC0002
X-Rspamd-Server: rspam07
X-HE-Tag: 1797414356-292355
X-HE-Meta: U2FsdGVkX1/BOmPOsjnuQNLDwfPG2F120mqein6U/12mHXALeB4CHDgN61fYV75hoBPxP4G5JgHvhBC4n3ocrqgNYDQh70V8JWOas4AZFA2hbFowk05t0jI/aoje3uEdM1+m0bW+NgcUUKgI/MDS4KLq1HBO4ZHDUx/YgYkkUCZGR66OHgVfCn30nWZmu7gtIg2zeII4mCiQL0iSWEBiGaQbiKWbbzarBdOhhGHpZxLFnHQ1DhoO/ilZKoJHOTr8QsiEZE9LmJhFZxyWf0ILx++Ih9c2g5t6olQwIagmodE+K2UfAEU8+6Dk89TUuR148qMQqrlfRwFFJNGJhi++zzIjxs7IwdLRTCks9WepYp+7NRbGrFxTxPmu+JFJVpGf8GKCoYtBqIunOVSHUXQF7lSuNXL4t3PnPhuREPruPwdIOlu3LNgaCzafrX5Q8mV9nCbs1wEzED/6WiefMwwzhlMZXm6rHsGZIoOQwh35IHcfOgEfc0I1ZnWJ9e1+u7pG7c/M4wEOACcoCLw4Bi32EET0Ib1xYZkc/fOpMzcEQ0XNozv/tXgqCaPmfTzsS2wzruo7754H0idtey18MN9t75s2WBig6S6rsXy+A6KIVD9ML2SMgKjNBCyVNkYKmAv0finqnbL9Z3T8QBAVY79J/CkMYDs20yD3iJvArbkqh/0BGyCkhCpPFLwDLWWNC+r91bIkrzCwFVX6WBz22aJu0gjCJyVnMh4uVLCGF3BzZ1CbxMXSSxk4VzCGDDukKnj3LsBv4evmzaLsY7/oA+dpgk84FIfAA1gHm54E0rtga+nGXhyDACnee0YPFpOplA5sYGIV94/tcwdSM5VMCuKpeXxknMsHIZNVxNIr9otq02Q1Tr+YsoBCyxGG6FMBhNTWsM+J5h9YXJDiRcUxThwpInriyPr/KwjiRvGSAmRJCjJLH8vJMuwu8wCp3VWYBBevyC5H3YGpA++gSjXULhC
 RrmHQCLG
 UO8LXRHT/OqYUKx/m7eDlrBs9GF1vOGSnMFLddKQA2HABqPxtnmsMc9begp0yQkRdi3jCkIQWOvZqm9X690NDvSeJlWUihT3lglXgcBV5P/xxEeQCPb2BC6Wxog5XjFhf/LSNkg6xdDa7zTCaNnju4UhxJZ1IzWgdp6b/4DNbYH9+KnCxwNkcFdYdcO/z3dtQjRQAMfnB+5iO5inmw9Y9ysNoH7s2YjRSrHTqUcukqJ6bX6mKIObcyEkcoKtdOLZXCY5MmlgYFk/67r1e2614H9Ma3ZnDwWaTdiU3XHUtlFWDb0XJP3tAWRa+zXJhA9ForgKzFLbZATkYchryYfoKCVZAdjGC0r6MLGaLrltBHPhiJ39BF77x2Yo08fE9Uyk1jPjAkVhEeLqQ9Bto9lXBwj+a8ud+YyUtUk92QIX47cudew0fs8y0n42Q+Gquq+vWRtKYUmiAsVQzpfX2Kg0MEw48raJibq3Ji2g/cdrgmfSxKP3xsEKg6URhfpodPJB2UfLrUawtnaqCKppvXSrtBiqMeAsh5HPDdJlMRrsfJi+NM3ygLwgUSs3LkX5LsV9aH8CxL6d1GhJIX3Cqb/9TuaAKgfW1ib4idmwbUY3jveMTZ9/2v87nT+ZVsHtYBrJkKHReKYS4k3n9vqQ2VHF4yH7Mz6WcEcVm5PqjjZtJRdfNR1oSV5hVYftp9b0TVKggUK5OH9YY8xkGV6TIJ8II8T4xJFr5F0Tbety73ZTUBXt3UkJKhn0AfjZ1BnFP1jyx/3CCzI00HAlIfmvR5jw2kg8Nxy1lDGNsq/OoJiqpIf+t/OFzRmgxB9zoFDD5NU+HldgX
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 10:06:46AM +0100, David Hildenbrand (Arm) wrote:
> On 12/16/26 09:56, Wandun Chen wrote:
> > From: Wandun Chen <chenwandun@lixiang.com>
> > 
> > Commit f742829d32e2 ("mm/mlock: implement folio_mlock_step() using
> > folio_pte_batch()") reduced the number of ptep_get() calls in the mlock
> > walk by batching arm64 contiguous PTEs.
> > 
> > folio_pte_batch() stops at PTE attribute differences. A partial
> > mprotect() on arm64 can leave an PTE-mapped large folio with mixed
> > PTE_CONT bits. Since no batch spans the entire folio, the mlock walk
> > skips mlock_folio(). As a result, mlock() never sets PG_mlocked for
> > the folio or adds its pages to NR_MLOCK, so Mlocked in /proc/meminfo
> > can undercount.
> 
> Why do we care about these corner cases?

My main concern here is latency for real-time workloads in RT kernels.

Without this patch, a folio that should have been mlocked can remain
on the evictable LRU and be migrated by compaction even with
compact_unevictable_allowed=0 (the default in RT kernels).

When a high-priority task faults on a migration entry, it may have
to wait for migration to complete without priority inheritance,
resulting in latency spikes.

Alexander Krabler previously reported latency spikes of up to 1.1 ms
during compaction on PREEMPT_RT [1]. I came across this issue while
working on a fix for these migration stalls [2].

[1] https://lore.kernel.org/all/DU0PR01MB10385345F7153F334100981888259A@DU0PR01MB10385.eurprd01.prod.exchangelabs.com/
[2] https://lore.kernel.org/linux-mm/20261216041725.3378564-1-chenwandun1@gmail.com/

Thanks,
Wandun

> 
> -- 
> Cheers,
> 
> David
> 

