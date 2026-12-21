Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9A8FB607205A
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 18:31:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HwIHbtOT
Received: by kanga.kvack.org (Postfix)
	id 5E65F6B05B0; Mon, 21 Dec 2026 13:31:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 597D46B05BD; Mon, 21 Dec 2026 13:31:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 486D06B05BE; Mon, 21 Dec 2026 13:31:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 1ECD06B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:31:00 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A394B81633
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:30:59 +0000 (UTC)
X-FDA: 85568831838.15.ED260A4
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id D30E212000E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:30:57 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HwIHbtOT;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797877858;
	b=GM804vMhR/BOci0a7TkG/n60aqJGH+uHaCU+NZQnWermtI272piBnuIu2hpLNrn9rgKQbN
	ad5MEUwwadz4NFG4nyHjK6FPpW7sVoq2El9OoAGmzqlxsFf6OFcNuH4YMtBU+bR6y4i523
	jOWC1plfcvc2O7EWsBoeToac8Ipp8Xs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797877858;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=2y3XL021f30XuXsGQofsxTjSBGrE+7Jk0LUz5Zrtp2k=;
	b=t2UoN0FaDkpXZQQvhPh64IzR4f/89qGZ6v41EpfECCUE3SaNqwY+ySQvkf+aSqT6V+nSrb
	gx67SFJKg4Bg3N/GUIIjQbu0ZH5A+v3ZaseudkXvBjUT7XDUndA3VGxJrdBSotH/AFRViU
	6G2fn99fuCkg4IJ4rDDwEVGICqZQ3mM=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HwIHbtOT;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1D92841293;
	Mon, 21 Dec 2026 18:30:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B4D21F000D9;
	Mon, 21 Dec 2026 18:30:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877857;
	bh=2y3XL021f30XuXsGQofsxTjSBGrE+7Jk0LUz5Zrtp2k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HwIHbtOT4fPrqSP6M7DFMXQwnBCIL3j/MAyeS91FaO/RhrpDjrqBwEIQW4KMJ0weo
	 c2reAksRas/tjBcjxDAbqHtL1i66aTdDDPTuZuv2/njPjqVITq/I1qh9ZDKvcl7ci+
	 kk7mkpNibzQ50Ta9Qcg+9uCzq4J9xBEkv9PzTfibUmfzQ6MHGZc6K0fp9jxglQT2/7
	 D6eqm0TWyl2+XyoZoFRl5rQTRahCi7wsC5a3a5TqCFFyxe5gG/2MD+rbtX2eV0v2Zm
	 Iod5E/pDZquWQk7bahQGd1N3Sd82FqC0MLki4YST4r4P8K33dZ7eMDzzYdEKW0VDcH
	 Zm8ygLF7Ppf9g==
Message-ID: <259a9410-9a68-47db-9b51-d66efae34aac@kernel.org>
Date: Mon, 21 Dec 2026 19:30:50 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: migrate: avoid blocking in
 buffer_migrate_lock_buffers() for MIGRATE_SYNC_LIGHT
To: Julian Sun <sunjunchao@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Wilcox <willy@infradead.org>,
 Douglas Anderson <dianders@chromium.org>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Joshua Hahn <joshua.hahnjy@gmail.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>,
 Matthew Brost <matthew.brost@intel.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org
References: <20261220133856.3478257-1-sunjunchao@bytedance.com>
 <20261220213229.7d546adeaa064fd2d916d3ca@linux-foundation.org>
 <0b9b1747-2bb7-431f-bd88-801de933eebc@bytedance.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <0b9b1747-2bb7-431f-bd88-801de933eebc@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: D30E212000E
X-Rspam-User:
X-Stat-Signature: ycajz4wkwc8tdkdr964c5bkwubet45ht
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797877857-822741
X-HE-Meta: U2FsdGVkX1/bMW4iqZdr6NqG+QhOEDXcrgnu/j1tPx1+GENMbGqIO3vGkwjm0dAaTPGVuidmXBUsQiIBDcqvS/FiPW1ofkJW26gTvcFyKaaxZkKesgkHITYHPOuM7VzF7ZFOwWb/4xNDlwxSFHGQzma/rzK1qwLdIO3nPhh/a4J1BOnGa94KEfLG8NFIZ3XFgStk6kjJCP+iKY5duRhp/Wtf/9SEiwgsvxEbOg4Tpc+uExiT617pxq8d77ozOcpk2yVwkNxPGxRr33cWa5UEXLC4yzXJyV0GloIoEkUoqDIfpixCierHecc5YKz0Fzyn3FFSqpriq4wnWPKvEN+DnHsGaRKJfInqbQIk7MetLBYQiv8xvC15ORQQV/TcsmcuZRBIwRlcUQp7EgWkdPgSyEKx9x2T2+TPUnTDvZbPqNL+tCEBquMJN0agiOPs4jIjMqOl1CLHWbblRYAlg2Z1ib9+IZomSUowzVSA5kg2TcpxYhTRl+S4PRfOT2l/9J9VcuCfSFASOjo0MET/hiKoUlRTYLBoidWGynlVZTHkcMevSaevc8eviv/D7APGjkdYjY/Pkyl5PjC6w1N/cxJOevDCHdp8Sti76/8cQzDKPX8xQFWsfkQR2b5Bf8H41/aHT+Lb7zRBpgrh6GxcU6EjwmuxG2eF7aV6ZRADLM15rdFp//ClkSJ6GsuFPl8tie7/KXM5e3+jhOeWHR28bFi+P7c5QRIQeuX3J5hvQ+sVxWxtnuRnUv6Tz7j0o6wbU2V2rMk4RrsS28zV2vtJsJNmExYjbUKBiqNPV3KQg3Nxul//Jcl5Xh43yU0F+RHGPYY0/tFTVtSDd5SUoy44K2vc6pOsiaX++fgP1roMvdXpAlmTRpgMe+QR8yrvdM/6mI/R3hISP7Yy3D8w8iniFi91xS1Pk253vDAqeUNCs4rmhLRkFEEJuKaURBWdB05w8FpVT7G9YRHOyHU1BZxarye
 esrpg81U
 a36R4TRe6rCZomtDrPs6DTf2EHByp6WDQK6tOow0H0WgZDE8/qUQyBGwxvDO7YRgCNPlgRVlNTmHV1JPo54DN5Sk5w6JDuFs2ta2TiVOwR/3vQpYYjpV1YSnh0TbpmwKfPi3yBkIP48HycFfxtc8mtDx7qEHW7Fa9XdodPKAugiRo/G+l1pA8CKzh9j+tMCB+yFdM7ppW7dV99X88DBkBMoJS12yQ4/BsetS0x7jPbmCs0BOwKuEqSy6eGZyKFRt1ryKA/CN2S8hZ8ZhiCx1odALyq01wXyBgUsdbpB5eJ3rHlC4Qr5MCfNWLNoosIOn0pVJrf3AuuMQ97utDOfWjZJI48GATplRf04Rzpe9ruHeveepYqAVZfC1JXpfx2/aGfcMtdJtqTEJS/AWqvL1mxRsrP0o2AoHYgLXlFDf+DWpaSM6u0+zgWQtPAEXHi3mITLW5mv3h3ru56vSIpwf5PsZTdNlGFqtlYS3WE40CZuEpWa8ElOS1xB4niyTotMyQ+indcR2BNe5pnvBtlwOaY4u47SSnSN2MRClA/KdWlUa3UErJ1iNL1L6itNX/H22x1qFYYCjMBnUAgxyWJ8GBaQ7GNYjXr6n1zaW/iZPvmOMKKhFxzIiGCmaSSk0eTvmNHgBGh6J25lXB1XiLpKSZwz2fBg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 08:38, Julian Sun wrote:
> On 12/21/26 1:32 PM, Andrew Morton wrote:
>> On Sun, 20 Dec 2026 21:38:56 +0800 Julian Sun <sunjunchao@bytedance.com> wrote:
>>
>>> Commit 4bb6dc79d987 ("migrate_pages: avoid blocking for IO in
>>> MIGRATE_SYNC_LIGHT") made buffer_migrate_lock_buffers() skip blocking
>>> on !buffer_uptodate(bh) buffers in MIGRATE_SYNC_LIGHT mode to avoid
>>> stalling on read I/O.
>>>
>>> However, dirty buffers undergoing writeback or journal commit still
>>> have BH_Uptodate set, and buffer_head has no separate writeback flag
>>> (BH_Lock itself is held across write I/O).  As a result,
>>> MIGRATE_SYNC_LIGHT callers such as kcompactd can still block
>>> indefinitely in lock_buffer(bh) when writeback or jbd2 commit stalls on
>>> slow storage.
>>>
>>> In production, we have observed over 100 hosts where kcompactd
>>> (proactive compaction and kcompactd_do_work) triggered hung task
>>> warnings waiting in buffer_migrate_lock_buffers() -> lock_buffer(bh)
>>> (median >600s, with stalls exceeding 24 hours), overwhelmingly
>>> co-occurring with slow writeback or jbd2 commit stalls.
>>
>> 24 hours in a call to lock_buffer()?  Observed behavior in production? 
>> Yikes, migration is an innocent victim here.
> 
> Thank you for the list, and you are right -- migration is an innocent
> victim here.
> 
> On the 5.15 production kernel where these >24h stalls were observed,
> none of those fixes have been backported yet (some of them are already
> backported to our newer kernel branches).
> 
> To confirm this is not just a 5.15 artifact, I reproduced it on
> unmodified v7.4-rc7 using ext4 on a RAM-backed null_blk with a 2s
> synthetic I/O delay (completion_nsec=2000000000), continuous metadata
> updates + sync, and vm.compaction_proactiveness=100:
> 
> - Unpatched v7.4-rc7: even with only a 2s I/O delay, kcompactd0 blocked
>   continuously in buffer_migrate_lock_buffers() -> lock_buffer(bh) for
>   4-10+ seconds across slow buffer writes:
> 
>     __buffer_migrate_folio+0x263/0x2d0
>     migrate_folio_move+0x155/0x480
>     migrate_pages_batch+0x808/0xbe0
>     migrate_pages_sync+0x190/0x240
>     migrate_pages+0x2c6/0x4a0
>     compact_zone+0x302/0x6a0
>     compact_node+0xb6/0x130
>     kcompactd+0x25c/0x3f0
> 
> - Patched v7.4-rc7: no stalls observed.
> 
> Because lock_buffer(bh) waits unconditionally for I/O completion, the
> stall duration is unbounded and scales directly with the underlying
> storage latency (well beyond the tens-of-milliseconds limit that commit
> 4bb6dc79d987 aimed to enforce for MIGRATE_SYNC_LIGHT).
> 
> Right now mainline has an asymmetry in MIGRATE_SYNC_LIGHT:
> - Read I/O on a buffer_head (!buffer_uptodate(bh)): skipped.
> - Folio writeback (PG_writeback): skipped.
> - Buffer writeback / jbd2 checkpoint (BH_Lock held while BH_Uptodate
>   is already set and PG_writeback is not set): still blocks
>   unconditionally in lock_buffer(bh).
> 
> If this looks reasonable, I am happy to send a v2 clarifying the 5.15
> context and including the v7.4-rc7 reproduction results.

Whatever you do, after the holiday season [1].

[1] https://lore.kernel.org/all/78c81b25-b867-4825-babe-329090390415@kernel.org/

-- 
Cheers,

David

