Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5ACC606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 12:08:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kIV6YHFs
Received: by kanga.kvack.org (Postfix)
	id 1C6656B00EF; Tue, 15 Dec 2026 07:08:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 19EDD6B05B1; Tue, 15 Dec 2026 07:08:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 0B43E6B05B2; Tue, 15 Dec 2026 07:08:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D6E936B00EF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 07:08:58 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 80F55A85FB
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:08:58 +0000 (UTC)
X-FDA: 85546096356.20.0BD4B8B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id B64DF1C0014
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 12:08:56 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kIV6YHFs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797336536;
	b=wMdALZsEDVvo1uoPQc07memzSRlprlvNbE7PWOw27ayWUrkviyb9+WDxyPkY9/lWpIZO0Z
	U+U/AvlOcmAnAcelScr/GA1DSMYhzHNtLHk1L/HJSuSdqt6lQDtdz5vcJ4BOuXZPoURqOO
	EyjlqeMayWyEMtRRKiQ/8XQM23k9cfM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797336536;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gpIsFFTSKp93cZjmB9e7R7qa2BTTCG9zjv7J6HlYbRs=;
	b=a2TXwJgz3J1YxC3I+Ayis6YYTovTzQvNnSEC4NHeNvVAy1ki9VULcWPetArkHAjCuWoadf
	lVm1Kyu1Dp2kgRzLRX5JPn5e+k1yuCu7Z8AbkDcnj+fuCGN+WkukgGqu3eXlFWMf5hFY6u
	2RysyMC3Kn+KQYxbnq5WeAYeCr3DHpg=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kIV6YHFs;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D576D44135;
	Tue, 15 Dec 2026 12:08:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC13A1F01564;
	Tue, 15 Dec 2026 12:08:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797336535;
	bh=gpIsFFTSKp93cZjmB9e7R7qa2BTTCG9zjv7J6HlYbRs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=kIV6YHFs+VP1zZLmbVUCB0jAqZ7GRxfwdysG/8t2IBpj+0FmQo4xfsLgAjw7FigIQ
	 NYYqWB3RE3TMldbe7DUVFDN6Ye4YSyEposCvX4sqhupabJXRfPS9qq8gUYXWABVsnW
	 sF50O9dqDnLFh3FOiUrSxx36gWVEGLjPdl/G/S30gHcAWLRTfvBvKbv2vQ7QZaP3dO
	 BJOR6oxySx4b26GrcY5K/r38qiN+974ZeFzfMe47dYu7QfndVkkTdA+SIaWLp39+Tk
	 Tr1jNvnmeW0kLtKnYIDRJTedRtoUWDtavAN1A+8OxYAlf3uvkKNgbcn6szoHXTMA/4
	 qbg9rc8glfjVg==
Message-ID: <1df9aa0e-46c2-4c2e-a465-d0835d55bf0a@kernel.org>
Date: Tue, 15 Dec 2026 13:08:48 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] mm/memory: Flush stale TLB entries before installing
 file folios
To: Linu Cherian <linu.cherian@arm.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>, Ryan Roberts <ryan.roberts@arm.com>,
 Kevin Brodsky <kevin.brodsky@arm.com>, Vlastimil Babka <vbabka@kernel.org>,
 "Liam R. Howlett" <liam@infradead.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, "Jose A. Perez de Azpillaga"
 <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 =?UTF-8?Q?Cenk_Y=C4=B1lmaz?= <cenk@deepfinresearch.com>, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261215065636.3559103-1-linu.cherian@arm.com>
 <20261215065636.3559103-3-linu.cherian@arm.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261215065636.3559103-3-linu.cherian@arm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: B64DF1C0014
X-Stat-Signature: pjix1wzc3bb8jyheup6tsws3jnqwbkxg
X-Rspam-User:
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797336536-141162
X-HE-Meta: U2FsdGVkX19JVMBV5FlNw17h8W2CSQSyiQ+NAz3X4xEylO0Os4KJjgNbYF9TcBvsqhl4yxs3hnlL6/YeCmKOQAN8RkUJAzaEyrD1wtGLFBRGJeuBzrkESybV1VOUlvmz00iWekXFlH3TmNNNERvrkVwNi0h7Hohlk9gFqR7dCZQe9pcmM95KNR5ZeAWBLiGYQVMcBzqCACK/4j59i4MsfTXAkAe814KUOkv6rvpUjmfLM8lhDa6zsmwY1h68cxFjV0V0vmzRm/5Hi1O+CcBpEeWDLWKUMmhgTUgM7ltC7EjfrUP6n2994c2WCxSrKZEx7GazUEahyTBMfgTwQpMoDXv7EIrwe85bV/Fyw5qlQd/zm+VWZIbQWDLiNe5roJknQGSj3R0g+ibns68oBDecmDV9y/nM+KKiE+wZndyO8xRdScmG1WC49YbDCIVD2i2bqQealvH/PNaRb6zfvCctuEVpRMxDUuNOzPdGey2YGiqTfUeTYr6NeZ5z8gWb+65vTjsx/Nlw1BfcOSOfjOgTHXn8F475QqpZju/R3SqtaJ5+nL57sj4307hHWTV8K+LAK/boqFwjMEcoxZj6M2VgO2tB0Z7gHML4MTj4WSJOoFfp99Ky5q3y8j8F89tqDxDOHRI0dIjbB1WQvUB3F/yPSE75PmNgu+bkyM7T9V/5CAHlF42TC6Shk5sSPVjdlmZYhz5BkSb8OgRBTksSNiZlVwd8NF3plnEhdf+akii3hF0OCdiqR/EoGm2cDr9bizHeH4i86BXMvhuc6GM65x9Z0Bs6GjVmU14TyCPSJ7rHte9oNKpkFWxeXsMlObUEjGWASHTycHXlR4xkSbuX3/1FlX/wvuZheMW6VyjWc3UXaQMwy8t9oRi2pC7YwH3G+j8lmBX0JwC90fgXQG/LQZGqAcS+gnd4Eoq7yVksFpJI6YaapDSE8jTL+YA6H//LLWKoKYsAtdMhm9PB/U2oKaF
 9hnsp1Nc
 2BrLO7kQQWW8U8lo9sxFOE0mjgAylyCkwQDbIcZXf5CuDgjyJ3jzmuqeOYXOjfad1upmuvDKpiaRDXcXXTWDv9cRoSj9Cr6tz7Bx0mxBKEVTY7dP7x21pmt8NvTtifoNZ6TNjVod8GZrvlsZ1EL+wAa0ahAEDr1GApBpL+yIcVh15kX3w+RR/2SdiQL1WCqUgLK7ThyKvS3jHPTEzoUl3GqT7HDJUzxflwysYaSkESidBFCnsRpmvSlc2IMVJm9f83QE8UkOy7UMuDwmbLd1Mg9QoZMwy5L5v0XDJFEX7XGCjpwjXJF+cHawQvt79g5H4XasUN7Mhyytl3B/pXcKiDpiu50/WseoWJ1uAkrkr7RfyIisJ6jnoJ14qwoVY2UwjRqmneW0OujVcEDHbVCuDHlEWsjq36HoIanedvurd3JGKkZX8/AGLXgLQwqdkDqvMTYAjTmHUVo+oFwa43qN+/03FFq89JTkn92ZK09FK+f8eIKMQhIzRtlp+06+439Uzugmd
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 07:56, Linu Cherian wrote:
> A file fault racing with an invalidate would normally find the
> folio in page cache. But then, an overlapping invalidate could
> remove the now-unmapped folio from the page cache while the
> first invalidation's TLB flush is still pending. A fault can then
> install a new folio before the pending TLB flush gets completed.

Isn't this the problem I reported in my series?

https://lore.kernel.org/r/20261201-file_folio_flush-v2-0-994d587aec8e@kernel.org

"
Remaining Problem
-----------------

There is one remaining known problem that is not handled by this
series:

Zapping (e.g., unmap_mapping_range()) removes the rmap of clean
page-cache folios before performing the deferred TLB flush. If the
mapcount drops to 0, a concurrent invalidation (e.g.,
invalidate_inode_pages2_range()) will skip the unmapped folio and can
remove it from the page-cache before the pending TLB flush.

A page fault (except a CoW fault, see patch #1) can then map a new folio,
or write() can modify it, while other CPUs still read the old folio through
stale TLB entries.

I think that this is low priority: it requires two concurrent invalidations
of the same file range while another process has the file mapped, and CPUs
can only read stale data until the zapper flushes the TLB; writes are never
lost.

It could maybe be fixed in the invalidation code? unmap_mapping_*() holds
the i_mmap_rwsem in read mode until it flushed the TLB, so
folio_unmap_invalidate() could briefly take it in write mode iff the folio
has unexpected references. But dropbehind (RWF_DONTCACHE) invalidates
folios on writeback completion while holding an additional reference, where
we must not sleep on the i_mmap_rwsem, so that would need some care.

Something for the future :)
"

I don't want us to flush in random hot paths simply because of some corner case
thing that never happens in practice.

There must be a better way than this.

-- 
Cheers,

David

