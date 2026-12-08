Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D7A5606A695
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 16:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fZt9r+B7
Received: by kanga.kvack.org (Postfix)
	id 00FA16B00EF; Tue,  8 Dec 2026 11:48:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F01686B05B0; Tue,  8 Dec 2026 11:48:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF0816B05B1; Tue,  8 Dec 2026 11:48:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B84046B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 11:48:46 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id C3414160151
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:48:45 +0000 (UTC)
X-FDA: 85521399810.26.5602912
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 045B41C0009
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 16:48:42 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fZt9r+B7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796748524;
	b=ghQy9NNtlRltZOGru5i8Am4K4i8MW/fXzS+rfzwWFm3VtMYkYZ2CUskqPZncC4I+kK2Wip
	N2olzaAvM+XiGI1fgfVvco8nvoPFkCkcYvbu9lZ6hmMbIuYtbUgbQA5C1cO7UIHCZFVa1U
	crU0tkK66Yc52B1ZBO8HUK3skizZAFs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796748524;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=rNs5qDwnsnUaUF3xRv/W8EtfrhSF3iDKmvzGBrmXciU=;
	b=fAUeBb4AZncVqEw0Sv4TjFVZA+PJsn+ybG/fyA2AtkcYsEijpjxMCfMeOyr1asQI2c0KzL
	PotwKwBJ0spchdnDNKeqzrY2WIl1Uqd6uZuHy+fCipF16Yz9KsguevTVZBXS6pbEotl66S
	nIKGmKOtxjCfpVwq7s4WElyhzPJvTlU=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fZt9r+B7;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf18.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6B36C408A9;
	Tue,  8 Dec 2026 16:48:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3ECE1F00A11;
	Tue,  8 Dec 2026 16:48:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796748521;
	bh=rNs5qDwnsnUaUF3xRv/W8EtfrhSF3iDKmvzGBrmXciU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=fZt9r+B7UCQ23FbNn9IJPnotemMGjpSxPkUBLBiSK4G8coIjgo6NI7WS3xkCJtRAH
	 Xv2eYytolGTZUiGSrbTHoet3H/e8fxFOYHSrnYMuVRcC7utghzi7Bk7++hW14rsLj2
	 i1cOiCjjhWy/DsFluL4iBPkD60y2OH79SRlaDqUxzItqoJ/pCZqNULjxuzcGf6PutE
	 l4imWBHhlll8T+bf8zTlweegEn4AnXwilAhG04FgBW3tXef6Qv/O5LGBlUlcnlJvL4
	 2vhUSu1PgRvZDAmnAtkH2pZcy7pcIM2n0GNLRi2rFWOhvxfPPNeNu9FqVly0PwF8J8
	 WTFJLuBdunjwQ==
From: David Hildenbrand <david@kernel.org>
To: Hugh Dickins <hughd@google.com>, David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 "Jose A. Perez de Azpillaga" <azpijr@gmail.com>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>, linux-mm@kvack.org
In-Reply-To: <20261208082841.24611-1-azpijr@gmail.com>
References: <20261208082841.24611-1-azpijr@gmail.com>
Subject: Re: [PATCH v4] mm/shmem: don't allocate the replacement folio with
 the folio locked
Message-Id: <179674851943.1387304.9056097039547206747.b4-ty@b4>
Date: Tue, 08 Dec 2026 17:48:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Queue-Id: 045B41C0009
X-Stat-Signature: 1hn3qp4uxmkr65dtb9csuda18rj8tp9q
X-Rspam-User:
X-Spam-Status: No, score=-14.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796748522-586679
X-HE-Meta: U2FsdGVkX186Nr9eUIZvvApyZTRU1QR8CCZNbGcadopNnFndT/rC/HI8CaX8WLoTfgMZg00N0rgRt2f/sjl+XG/YjCzRi5RlKKcB70mWkFSF8RbojoX9SJd+yldVwAjsf2lm+U382r/Z45O9p/h8Bwj+QfdovLrJ14qd6u9rmpOJUxwp0JvxD/3CNSnSBSzKjgklTrzhdySvTWZ4F/9frvFUiPH82BHom+8w8N/aZQCUVknU+o4vvNG6nirIEY8BGRPj0tSd95s2BbCoCnOh9Idn+ucrIZoNXUtftxOMsGkVSNz92nuehWCUJdoviAeRCG7W9mqLAw9u2VJeYjjypZvc6Ef1PN9klWb9r2HlnAonGHPVoVEFn7fq1gJ+rv5tevV4NgsGp/n8bk1efblhezVk0OtxIovgrRPNopBRmKcMbF2g7ixsIMce+E4RyCr4Gds5FCv+ACeG6qv6mPEPO/OFutWfv6A9npUmlOfuJzt02i9j4+Bd/BpH1bbNxRWldoI53Dxjz7Sp2Cunt14seHfgwlDigRnQD7ULzWENE/jz1AQJijQE08Vjg7cDequzC0JF0XW3NrgvJsKz99GJqtTkgz4TvFotEZUwgX+ydOz/YVda2OE1Hx/rrKhR7qzunYByI7gsXY/d5SGW2cxDQGL9Vru45ouih7a6kan7Gv/+zHPPPlpQ3p4fXDYKGFltiZCPmHHs4iAeMqTgDhsWefeQn8tYKAm8uNOk5ieZYdTM6wb56s0cdv72252ytigtx8CVnRNGrtGSZ7aqe5hJv6ul5t6xaDrAQNqyr+9nTP32PDt6r3UjwSIOhMNIMl7KGJGXEfX2BfEu0CWe8Tg0lcHxgCk8583IU/LK3RoA25WPwWGcVFQEYp6KoPkoQ2jFGkkQPJgcrYxV0+tTnEm5l9WLxB/mF5jt6x0FupuCXQxmtxv9eNob8B+Zw/j/tLUS0pHFCa2Jone8tzj0G0Q
 rIhGJAqO
 UCCjqcWEQ4iKCtX8itCdBO0Rb4lE+DOeEaHlz6VVBhPsQemexa9geTYBAnAEPobddsVOF12JYeRr/N0gAxfnlGZDLFdZKxmfroF+TXLMRbEIAGOxLSLGZ1SsULbprwM3OIX7o+qiXh6hPGTMNON1jh/3QwjQbti58jGEpsX0uUeBO+gJBVuPJoVvR/m1EYBmF2V9DPSpLeI+p40jzgqg8LBmw6WKUGGEIWxJCCKAUDay1q54A5poK1DXEkO/5pfVoYLbknqVf736KhosaJg1+2GJSjNBJRMYOoPDgmglyXgzJkS6LIR+no/MUZcIUsRZtwpn+OciTC+MgZSUDpcROdY2WFzGVOP9Rke+mm3qOt1h6X27W9cwI8xudJveV2Ee8E8JwYHO+LCas2P5Tk4P1dC1JoGsQRn6i5WD16TN2lNdpoUAWzJhcY1bv9ztrEs7iawh8pvNaVpvdxE2tRatoWrEMQQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 09:28:25 +0100, Jose A. Perez de Azpillaga wrote:
> shmem_swapin_folio() allocates the replacement for a swapcache folio in
> the wrong zone while holding the folio lock, usually with __GFP_FS.
> 
> The zone check doesn't need the lock, so allocate the replacement before
> locking the folio. The folio can't be split in the meantime, since we
> hold a reference to it.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: shmem-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/shmem: don't allocate the replacement folio with the folio locked
      https://git.kernel.org/mm/core/c/d0426356

-- 
Cheers,

David


