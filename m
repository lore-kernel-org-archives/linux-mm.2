Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0F96606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 10:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DA658hZW
Received: by kanga.kvack.org (Postfix)
	id 16C286B05B0; Mon, 30 Nov 2026 05:51:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 11C3F6B05B9; Mon, 30 Nov 2026 05:51:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F27ED6B05BA; Mon, 30 Nov 2026 05:51:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8F8976B05B0
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 05:51:19 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 1AE1A1409A1
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:51:19 +0000 (UTC)
X-FDA: 85491468678.01.C509DF8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf26.hostedemail.com (Postfix) with ESMTP id 3D70E140007
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:51:17 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DA658hZW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796035877;
	b=jkEzYL4LuqhvnhQJIBWhb1IoHsOhVlEzf4qOu5FizK7eyBAWd3/Jguyx7YnsXCFAnlNKtv
	MNmTr+h+ZukY79xzE4DVtUDief4ZzAV/bNF0APWEcnZCv5VN3o3wqmUznBuOTlJQvoR9I/
	JVQxmcuyDzVF+24e9lf4coFmm2cBHik=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796035877;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LAdx8Rd+91Ewv2z16xb9KWiMt40o2WvxjWyR9VPOmnA=;
	b=isV2oB4F9VkK0vlGGl9516V0e7rnQCTez1cXEdf0fFAbZcIdISMWNPq8Z+Y+yseQsZB7vp
	TP6HnbyC+TKDnkeZ4Qo5qx9oDqGZsRAbR+XAuVyGbBagMwoONJZwDGRqL0qPnEm0mTDKiP
	ycp2N8MFinlCl8oYRx9GCT6nhwq24gg=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=DA658hZW;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 81A3B410CD;
	Mon, 30 Nov 2026 10:51:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7B9A1F0092B;
	Mon, 30 Nov 2026 10:51:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035875;
	bh=LAdx8Rd+91Ewv2z16xb9KWiMt40o2WvxjWyR9VPOmnA=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=DA658hZWoWsFAPbZT9FmaP6+xPOj49Gr81/agtoiOVZ1F8MlHI6CpH2usKQjl7PNB
	 Z+HhZWaA7aY6ZC004LPL2YQlwtS2loIb4fnNah/OfxTaGUVichGQf+M3a8IKX+mu9e
	 xVeesx3yasgrDCf1BWItsdyY1hHSZQ7qSjvkkFZWcXGdsDVC8HCL3swv4XXH71ZXW3
	 N9KkKX19nbeLFcL8pyARsYEi9W3x03gQzBNjOcsZSQCsL+KO2kg1XnXMYf/ktA0eEu
	 ZHmWZzVexU6USfEus35z+6sjrOpe/tCRrYxTvxbVZ45V4wzFkUIQj0nJQoA/emRAuN
	 yOuyAx3MoKAag==
Message-ID: <8826337f-c30a-4453-9894-1b0d532fe94a@kernel.org>
Date: Mon, 30 Nov 2026 11:51:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/3] mm/memory: don't allocate in finish_fault() with
 the folio locked
To: "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>, Zach O'Keefe
 <zokeefe@google.com>, Hugh Dickins <hughd@google.com>,
 Lorenzo Stoakes <ljs@kernel.org>, Kiryl Shutsemau <kas@kernel.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>, Dev Jain <dev.jain@arm.com>
Cc: "Liam R. Howlett" <liam@infradead.org>, Nico Pache
 <nico.pache@linux.dev>, Ryan Roberts <ryan.roberts@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 linux-mm@kvack.org, Matthew Wilcox <willy@infradead.org>,
 Jan Kara <jack@suse.cz>, Johannes Weiner <hannes@cmpxchg.org>,
 Rik van Riel <riel@surriel.com>, Song Liu <songliubraving@fb.com>,
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
References: <20261127091344.113688-1-azpijr@gmail.com>
 <20261127091344.113688-4-azpijr@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261127091344.113688-4-azpijr@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 3D70E140007
X-Stat-Signature: 3c3pewuaaeg65fps6kx4xczeryn9myc6
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1796035877-493938
X-HE-Meta: U2FsdGVkX18J8/B41Fmg37dX37XQrckk2ZIEC+PG1IMAPOK8oIH2R68vPU/bgoRFTbQut7/E8vQsj4qAuPlCKoK6fVu+T1mFCSxdYk20uF8ah+seAkA4mVN/+oMZI/CORvQoSznS3VQKYWJcE6AKryYD8XZyLvqmK9HoP4nJrsxLneTTNKc+N4Mag4cX0F8U1O+6cjM52hDO/KyPrSTUb6q05lFiWKbn+gy1VkolJFnXZU24alQgC6OcGiTrIW3WJX+4TC6UnZFNrVgzzxHxsj/Dw03GQDDYLNJEFf8hQm4R0xbFIOZA3fzaiwhyEMO9lbQe4Jsu/fG0/dhsZcDX+20wTMfQSK584zYsRe/6b7aL8mswfvQZuhGtWAChRYaeHf5MIBKMoPbT5QpGW7FPzDav29YPaWIRGYCCgH6Xq9GB0hL2VCHekQx1ZYZkKMRK8pzTGWGAp7os5woCWL5xkAD0SxJCCeesdEaPTVpObUHgn/4uOfC86BpQan1v4/9wzEgKkqFK7ElHMpIVExOwYSADv3OW3tqZ0li3c5+txg8t5meX9FlS3JjsJBphYtbSryIRqHoG+EEb0/t3AmFAak55Svy3/8ua97qRWHqBSxrJP/PnHhhOljWZfPWDk5IOtWCkkWpd17mKIASLA2RhiuMxuw77TPOkDcEpUWokMl89CFLUC7YrNR79kooRmmRzka/R2WSB9fVHJTHbDV6vLu4kVgVathjdl/oeI6pXRjgnrwBJC3kAK1BPVRgGLaYxLTvlbfpIQW94Gcp0i6EE+ctrvRysoTcakjT27kk3gYSVF/KcuWevxdbCASZajIwByxL20Binah3q+RSX0w0ib6xaHi2W+IujKyI5ptgt22TAb1/EPtnP7/nEjgr045FSeQ1gwehj/ne4HxI4W7nMzhtusXZupjphrV7ZES/rs7zxaUKk3C2RzRypQJ36vQJEzesh20EaCjoxy4BZBMp
 0IJ13+q9
 r7S6ZQ3U1bwnb05ahLmolVq+vhf+uJSjvO5bTDCfAcfahWaB73JzkkdtaDOts2zTF+2iiT3kmCT780z47dlrAWCzprhoL104yNVpIAl10vTITcL8Xjj1ZdOuiPQyF/klrbgUKeKX017ru9wsugy4qFMlK1MDQV5HzrREuOeD0P9vdkkooHwMtNquXw7T/LqWdi4PhKzIs/jNVu9ZwxuNJin7UMQfyRn5p7jLQ02V7n4dQjgRgh1wgSapmXBiSEk+DcMzyDp9qBKN1+00Uun5bTqX1sYCs2VOnvbUWu4Z9OdfVJnvX9AmxevJfNTiW6NmqeOft37qig7g4toWEEmOsNPEqfh8dLNRAC24g4npEvElAGjDg7AnjeqYRyGkbanI1pWP/lU9nw0ejrmc9ZOEtLwCHXSgMZzKAK0AeFXDiaapq7Z7gbpByMjf53mZPWL4M9Le7U+FWqEuswJEaFyaefa+B3i7UNDr7Li+R5Lp3lAFqp8gJN2PTDzcmBjymXl6qIpUe8f5jwUHLTppsM15NiQaAd/YT7eQ8RC9l5NX1AQGO9sb9L9F3JoHrtMPSWb3w2VXat87fAwqaRd0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 10:12, Jose A. Perez de Azpillaga wrote:
> __do_fault() preallocates a page table only when the PMD is empty, so
> that finish_fault() does not have to allocate one with the folio locked.
> 
> Since retract_page_tables() no longer takes the mmap and VMA locks, the
> page table can be removed while the fault waits in ->fault().
> finish_fault() then finds an empty PMD without a preallocated table, and
> calls pte_alloc() with the folio locked.
> 
> Allocating with __GFP_FS while holding a folio lock can deadlock in
> reclaim, for example the memcg reclaim deadlock on cgroup v1 described
> in commit 63f3655f9501 ("mm, memcg: fix reclaim deadlock with
> writeback").
> 
> If the folio can't be mapped with a PMD, return VM_FAULT_NOPAGE instead,
> as we already do when pte_offset_map_lock() fails. The retried fault
> preallocates the page table before locking the folio.
> 
> Fixes: 1d65b771bc08 ("mm/khugepaged: retract_page_tables() without mmap or vma lock")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jose A. Perez de Azpillaga <azpijr@gmail.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

