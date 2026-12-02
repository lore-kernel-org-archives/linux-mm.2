Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 85753606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 20:29:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GhGKEwgV
Received: by kanga.kvack.org (Postfix)
	id B5A676B05E9; Wed,  2 Dec 2026 15:29:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B31FC6B0633; Wed,  2 Dec 2026 15:29:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A47EE6B0638; Wed,  2 Dec 2026 15:29:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4A9E06B05E9
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:29:19 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id D5F06A7F7A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:29:18 +0000 (UTC)
X-FDA: 85500182796.20.3F65C9C
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf02.hostedemail.com (Postfix) with ESMTP id F261480011
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 20:29:16 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GhGKEwgV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796243357;
	b=ULgVyJnkoAdrrknQQ7B/vpZ2n0NlXk+avlFoFqMbIlJGvzXala/1cdffKN1Ea28HZT3fsY
	KQP96PkMVB6LFUvOMawjt0kBxnZJRYOxPNQT5cVUqOn5H4JALRadH+UaF4XV1e9H0no1k5
	jlNlQHfiA8kQIeXIDpXPlUnAUqiIstk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796243357;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WnpTB8H3JRJtbuJfI0QMw8RzB7mfJWHD1Kk/5lbV0dQ=;
	b=qRR6W4PAtDPQOZToACRgbswb8LTS+P9sYOyK8jdpzKCro2ruMlvWqlYGth7v2kJZELm+AQ
	sfDGret3PQ3N6xvciY4LhyIAn9zSsnGWeUWF/fw/AI0RaUkIQAVRumGsY4kh1NAVChVak+
	Wl+N3ZDYA46hL2C20DGvlj4nKBqpB4I=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GhGKEwgV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf02.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4698D40D9B;
	Wed,  2 Dec 2026 20:29:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D39EF1F000C1;
	Wed,  2 Dec 2026 20:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796243355;
	bh=WnpTB8H3JRJtbuJfI0QMw8RzB7mfJWHD1Kk/5lbV0dQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=GhGKEwgV+8iSlRw7UKhxgarvFxH+dRjQDxCqxz4mKrqOk7yPI3dpLxQRmhPfWeRY7
	 615grqi+D4hZ2Pqk4SXAC7Jru8HPkMU9rkUSCxdD6btK8pY4ytjo5izUU7cqWrBW5D
	 hUj3io88VYH6TAz2+3Bhdd5EvsmF1bbB6FBreANdOOFslrofG0zSrLCBWhso0pGV/G
	 QOcgDvo54pD/W/UnjWINbfgJB30b5RBB9C7OYbKovZjrXEq3yG3ThUiJInohAjBgec
	 7Hz18eQq0VBkDPGpX1JaulXKKaPz7fQt4F/HuP7kmWAXYeB3qUCC/TRZ4H+hAXRnSS
	 xWegXIfm70v/Q==
Message-ID: <3294d763-12eb-4648-9664-24049712e5fa@kernel.org>
Date: Wed, 2 Dec 2026 21:29:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/huge_memory: check VMA end bounds in insert_pmd()
 and insert_pud()
To: Elkin Cruz <elkin@google.com>, Zi Yan <ziy@nvidia.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
 irogers@google.com
References: <20261202200056.3555477-1-elkin@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261202200056.3555477-1-elkin@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: hrpxr743xiwdwqmyapsykwwwxj578uod
X-Rspamd-Queue-Id: F261480011
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796243356-161131
X-HE-Meta: U2FsdGVkX18Ax3tu4LdZN3s4rGrY/AxrwfeZgzZH1BNFxkdnY3ajQXtV+RYDSSN4fdtGXtck7wdHR2Xhmu+k5Zhd6lsz3slDrn6EzOzd88poGmSai2bU31pMcEf3zur+Bdwt40Lj7HNcn9owBTUwypodhr8BJBUzni97c9fz/HlP8OekBMRScNoFG1A6X3UDODrh6leiKax7xE3sW5zKOUe11SXSzZeLFce9jrDYxBbbn9Mozv6cwfRpGS7gC8UhcmVIUN/1ShuVfrCN/erCHD6CAthL4+ekVN4PBlsLJ0g4776qvHVsD64V3ulzii07k5UptWikY/+Q0DT4Wz+wOfwRWwuWKnucuJPPQqjhQNY+Ahy70TSVbBJx6XJH+3Phb8Apcqc4rOvUixbRg8mcg19zYSfsnGDNUhHcmyE//h9frxM6UtMcwK+iGQfBdbansiCZd9bQNS2uCtgY+t+7Q8goa86wDX12QL39mU3E4ezU+liwEaCbj/yrUTx+yFWMVugi2wAFhghPkdHH3DGDS+AIHcwV0UkTHha3VgM7/bWIP3dOxDjmUJ32VUhzRBqi/r/ohRlmYhnjIcw796PFZcbq8e425MYE7Q5wbY40eQoI+oqtiRnDytnoNtFVSru3tjPu3O5k2fD6BvZOeqVnGnMgaglaQRtQdSs9nZaJ3WJi3OKWHT9U/WScA3Dtlk9btIw7fzJdXH+VKtX4dY361IbzOn1H2I73qT+jmK1OkRSQL2c1NRoBsevEv0KboSf/G4haLqUX9A2j0p1unWieQjFuPGnDIF3vqJZ13DZVuPZOHq8WIWS6rR1Tp2KqD86BHuXglq7xabozmkIW/UE3U0ADgnkQtuY7dZ9q/OzdAQFIRt1wluFBe1X3hLcUa+A18D3zg2fYGEHiBOobPhXLjON+OWrrQOUhCxPatMvNJ9kPOW1opi0+kHQnj5N3cgw/gFrwxJDi2chJ4QkYTUF
 oWrm6gag
 qCRkoLVQfZQYnZjXuoYqd0SIlk1WVefPlIvlHlK5VPP6UY/59eu52z6lQH7y5aJ15CEm+xmm+0EYrCo+JmBTfEY2cBerSoeyLfXZaBSKBDdxP5OmCzqk0xmuSBbM2m8DL0uMOZAZraOStL4LcHyT00KV7MBpFLYevo7PayEEIGWr7Vi26KqCjEapJdMVOJBULBpQE51W68IkaPgVUs4MdenP3umCDGbdhYUneK2iOgX3APYPTSzgbeLXf/i+55YQhH/ZRFmPLPYKRQpO8WfnfEHoaKcGrFepJ+Q0ys/KWkTzGptJkF6kfeyRKVXO0L3RYsR8a7RxbaM8BSzVQGABsebVFxQHkq2B7b1wxo22lE2uBVtLaOTfkczpwUGnOzb17ioCg14FSucLyPyYwtsP82GMAL40lISDYLvwgBacC/5gUPRAClpRsh80+nJcLwgfxwO7VmcymLwYuF87UoAP/fd++nB9folfKN3gf/2IU/q5Qs10S0ktefLj2hjSRqkbk5y/HgydmS+9BBfkq8KT9ZI9iT1g5OA18IzTdccgd9pb6lPZKsG8L2yLEm+aweGV7532PDKBvbDfU5Zs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 21:00, Elkin Cruz wrote:
> insert_pmd() and insert_pud() currently check only that addr lies within
> [vma->vm_start, vma->vm_end), without verifying that the full PMD or PUD
> mapping fits below vma->vm_end.
> 
> All current in-tree callers already validate VMA end alignment/bounds,
> so no existing user triggers this. Harden both helpers defensively by
> requiring addr + HPAGE_PMD_SIZE <= vma->vm_end in insert_pmd() and
> addr + HPAGE_PUD_SIZE <= vma->vm_end in insert_pud().
> 
> Signed-off-by: Elkin Cruz <elkin@google.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

