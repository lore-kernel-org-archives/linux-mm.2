Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DABDD606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 10:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuaoboMW
Received: by kanga.kvack.org (Postfix)
	id D78196B00EF; Mon, 28 Dec 2026 05:42:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D28966B05B0; Mon, 28 Dec 2026 05:42:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C17176B05B2; Mon, 28 Dec 2026 05:42:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 9CBFF6B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 05:42:17 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 261641605CB
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 10:42:17 +0000 (UTC)
X-FDA: 85593052314.18.31D4268
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 4BEBC12000D
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 10:42:15 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OuaoboMW;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798454535;
	b=sSyqn8CepKt/H0GYjMaYxnjOke4Wy07ZYAmw971vcekc3qTDmEFfMhDUycjkOCHOcqUYHM
	Al3GsPBe6fFa134HfRhhx5e0jBvl8xwbqzLWPXjtn5Z4oTpV0mJFC87HVhbM/uxR4JXz4G
	FJ9srP/60wgEBlM7TMFDLEBb0gK5Vy4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798454535;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WMCOrOR1/FfYm7h10caO6vhE+RzAreZ1QcSUMs6KPp0=;
	b=gtRbnZWA5f2b28VH+EDRyD6cfgNoKXDfJtNkpxET4yf02p0nOPCdW7M/PAzUGEH49TyZ4t
	pSMY03UamEkvpWYGGm23JQa85NRcqdA0gpetC/6yOQiim6yqoJOguvE2V6Abq6+Uh/uiBv
	dBfRWj+N/k6enq2RWk7BzKzsiWLd66Q=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OuaoboMW;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8A14B611E4;
	Mon, 28 Dec 2026 10:42:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D18671F000D9;
	Mon, 28 Dec 2026 10:42:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454534;
	bh=WMCOrOR1/FfYm7h10caO6vhE+RzAreZ1QcSUMs6KPp0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=OuaoboMWGRvppJ8fJQUbDRkW9EFHBwxzfyLHhvlbFkh9SV3My+kI7r/AmrxeQuPcO
	 MLH/6Bg89zDxrhJkY5mQtjZDH62zvfTlhvuDmv5QqJ1EP86wwhKVN1QNrXvqj1S5fA
	 HapYpWpc56sYdksfMGtN9JHqk2wGooVHNFQNTS3FKcpYzRv6SK+f0Ly2/NHHqhYZiM
	 6t0WRKXovzvOIv3eg0juPfdz7O2zvZmdyQw7vhnLxJWcVkGRZxGhtPboj3a9yiHVfR
	 dpskA+EE0YdgfyHChf3a/qHhGa1cVr/4MibLCFPluidFRnc0cSS0X+dUtZVdLIh9LX
	 pTNWwcwMCYYLA==
Message-ID: <de2097c7-69e7-4b65-985a-f53c3cd4b717@kernel.org>
Date: Mon, 28 Dec 2026 11:42:09 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm: annotate data race on compound_info in folio_flags
 helpers
To: Jiaming Zhang <r772577952@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org
Cc: "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261227101045.1829312-1-r772577952@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261227101045.1829312-1-r772577952@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: k49udw77sj9u96enorejmda491ad6ohm
X-Rspam-User:
X-Spam-Status: No, score=-8.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 4BEBC12000D
X-Rspamd-Server: rspam01
X-HE-Tag: 1798454535-749443
X-HE-Meta: U2FsdGVkX19rcM6XN+ll/KXYqXl09nJijE4XEnvstWgGarb/qPBJL122d7d9w9wRV7A58T2zT8LQxCZqCdGzqLExiiVKVQcSsd9wCWMbKaOZIOB7Kg1kMuanGcMp55Solwi5oWxToFuLpUMztMyPA2/IASdRKdHvNNwK0/2rSMWCJAnRGxdFj8tzhNYSe3fgi8BIo4RuT6sDrgWHnxdb9rGRFl7iyB46ENM2T0HehI1aD4rqo4z6P4AlrHMLipRdfU3bcGVhApTea0L51da1PipTGaEh7hyJCs6OQ4NfZa9Cyb8FYRWi0Lhewe4Fk8lMfF9Xz8UekPC31NDukz0ATMAFiAqlFWtd1zI6qcXBB5Tq3wY4vPXkExXD4UXwqVq93RiIKJxdrwHpoNzsxo0X+jpFfzk6dD+bV1ynOnDi+qbpmITd6/YAdp6DMV/cjoNjzwoU+kodF+HybVAIpqbmrgEkOhc4BLNuvoIlBYhJdSSC+FgQEOmpF/02qCMxyHH98ByZGCOYofDlhiTzib/hlebd0IooN76vqs3ZAGcfUisvx3RSerqoxWwuPDdOnjiO/kqNBRr42QZk8xah5r6gYI0eSF107HLvkrSoAHnjCaFuC65IxWFSfwcr7oUuH8PC3LS+PJit+cm9MGTEtxb8cbotFnLyxPLN5LdOBGvmRuFGezGRnl2n9EEdVX2y9wtPLyvAbyQmLBkL4jVM/oPUBCNnZIy8aSXJ225mkuwI9pSJddqIkR3pZl21LEA9XPA38MHb7zh0WIMfUhSU+gmaULcLUTjT9V1HImF+bsSboKCraOPyHMbD3r4Q2JhrnOCZ1BVnfnmW37AUHflWJibkqtgFxPTYFmzmvzg91chf90snWIvugwb6+A3e0LDAq9xnnn/OgiMcmKHoNmI2uexJmZFUM4Y53bP3ahtjhWedcNHCNFMAmurkyGr8EhSJr4KaswozVsbGV5gzlyQBM/z
 alYC0/nY
 l+Ut7UHtEMn75vfsSyfmbbu77jZjqavSNYKODHnFfM+LxZbhx5rfSfeO9kf5UKV1rcJvwfQ5UWN5eorI2bMLD0+9JEIZBL5sxvFLyRWbUPuQTwMsqzaT+TkN3qziz2nBlO3z2+D6aQoXLmQX+HhyuoRW50cCyzxAN/bLj2dOLWCxkt4fu79HJ3TP/pRlvfCDw3Ml41SOVPx4MY5WKbKu+qG7wupyj+l4sHPc6i281PyKV8edN6BUldfDaADBgmFbdh4FaSEK0uN6eU6vpWRlzBgcdisX5LYNkLnSfUCcwUMRz2o1dNzAiwYDOLDjpxnu6p2yY6Nr8dRTXlhRgZT5HLcSdTtU6KEu+wseyh0Cc3C2SvvJKAY4ojUVIdpa6P7HRMajCtqfw196lo1gREWGpn0N4cF96emaKGkp7L/XFtJ43GtBuuz+nMVhILIRRPCUHh7cVrvbl4j9dLfsAaXtelpwUYIqDj0cwb4JD4Kx06FYiWIRERvDA/s1KWkDrcwpA/JC5aE6kxy2PmTsC6i9rJxI1e+8Dkqb8a14//JPWGrSg2jw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/27/26 11:10, Jiaming Zhang wrote:
> When CONFIG_DEBUG_VM_PGFLAGS is enabled, const_folio_flags() and
> folio_flags() verify that callers did not pass a tail page by reading
> the low bit of page->compound_info:
> 
> 	VM_BUG_ON_PGFLAGS(page->compound_info & 1, page);
> 
> In struct page, compound_info shares the same union word with
> folio->lru.next.  Memory reclaim and LRU helpers such as
> lru_gen_del_folio(), shrink_folio_list(), and move_folios_to_lru()
> update folio->lru.next via list_del() and list_add().
> 
> Other threads holding a folio reference or lock may access folio flags
> without holding lruvec->lru_lock.  They call const_folio_flags() or
> folio_flags() and read page->compound_info without synchronization
> against concurrent LRU list updates.
> 
> For every valid non-tail folio, bit 0 of that word stays clear.  This
> race cannot trigger a false assertion or corrupt memory, but the
> unmarked read causes many KCSAN data-race reports.
> 
> Annotate the page->compound_info reads in const_folio_flags() and
> folio_flags() with data_race() to silence KCSAN reports caused by
> list_del() or list_add().
> 
> Fixes: 4de22b2a6a74 ("mm: open-code PageTail in folio_flags() and const_folio_flags()")
> Cc: stable@vger.kernel.org

Stable, really? :) I don't think so.

Note that we are in the holiday season, so non-urgent submissions will be ignored:

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

Best to follow-up after 7.5-rc1.

-- 
Cheers,

David

