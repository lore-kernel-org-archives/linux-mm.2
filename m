Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD5F1606F64C
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 18:23:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NEkl1DwW
Received: by kanga.kvack.org (Postfix)
	id A69476B05B6; Mon, 21 Dec 2026 13:23:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A1A1F6B05B7; Mon, 21 Dec 2026 13:23:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8E2166B05B8; Mon, 21 Dec 2026 13:23:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 564856B05B6
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 13:23:19 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 09B8CC16E3
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:23:18 +0000 (UTC)
X-FDA: 85568812476.09.567A555
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 269744000E
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 18:23:14 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NEkl1DwW;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797877395;
	b=oXKQ4R68GkzLHRDsPxGUQNy8ofFr+SYuiK22DsDOrB4nJBqzi58kR6A8VdPnj5o+g1owzw
	f8Sz8iQ/PE7v9Lr7qh4ah3uoJ3y/eHqweO9oLD/znMf8q559HAzTzMzrsgpCbpbHJ8ON1U
	K7g8rc5HMUTEs484Vp7cOCKX+fBbZdY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797877395;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wT8mIOiypH8NhUlC9DkuYgqtVYUU0Vf+vszm7LtrdXQ=;
	b=fAgt7ZwCM7VMXfIp4JfpSJPgVXobEU9FAAeCcCiv3ZaZ7s55VNkZYSync7olXrbocIomaQ
	5QSj4RPgHq5l5gDSFvWONxMkM9eYQWsANyW+xwoyIY3/EiB80Dtqv29+JcBmfN0DhUABcA
	scDcaAN46NQlQAgMAiSok+ZmaTx/aew=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NEkl1DwW;
	spf=pass (imf12.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 894C062243;
	Mon, 21 Dec 2026 18:23:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69A2C1F000D9;
	Mon, 21 Dec 2026 18:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797877394;
	bh=wT8mIOiypH8NhUlC9DkuYgqtVYUU0Vf+vszm7LtrdXQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NEkl1DwWT4zZdbBlWfk+Egy86Mx/muuWnX3EBwbonYIk1L7l9r6uF0WsYBbG2hGDv
	 BFhp0Rvs1xgKDoT1OIyJ53+RdsHiZQZLsgpHLA8SkCQpm+b1hyZdqYjbSCZuxcJiep
	 ciqjX9nznxFqTI6irQHETsZpvghfb+2tZZIspS8wCw9Zh1qyPE1EJIufnCEwtmiEuB
	 nF3/OpAnBSPX/e40wzmPFUdJB3WFbe6GuSVVT7CE/dY2q4Pu2wbjrXLMh3T5RpIKyd
	 yp8ESqK+RUttNj9OBureUwzK/MHmGxNtQEuVYPJ3ZOWGRhfLWDdYBLUCOtZboFV6xW
	 EoqixqVMN5MDQ==
Message-ID: <c72a2803-6123-4a31-a46b-5476dd557073@kernel.org>
Date: Mon, 21 Dec 2026 19:23:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3] mm/mglru: clear the idle flag on folio accesses
To: Aveline Noir <jm5905938@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>, Barry Song
 <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>,
 damon@lists.linux.dev, Johannes Weiner <hannes@cmpxchg.org>,
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>,
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng
 <qi.zheng@linux.dev>, Ridong Chen <ridong.chen@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Kairui Song <ryncsn@gmail.com>,
 sashiko-bot@kernel.org, sashiko-reviews@lists.linux.dev,
 Shakeel Butt <shakeel.butt@linux.dev>, SJ Park <sj@kernel.org>,
 Steven Barrett <steven@liquorix.net>, Suleiman Souhlal
 <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Yu Zhao <yuzhao@google.com>
References: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261221-mm-mglru-clear-idle-v3-1-536e215b2909@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ce8r6ih1gpcsq8x6oto3dom35ddgkrrn
X-Rspam-User:
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 269744000E
X-Rspamd-Server: rspam01
X-HE-Tag: 1797877394-633894
X-HE-Meta: U2FsdGVkX1/JH/101+CH9onZklePOsprIEkckv978y18NVO9A5RJUvdf8e+TJib137kHOPcPEq2p2E451tJlSv2JWSpKQ6uaw+j1qi3QAwg/nmC9Cd5pbzm3d1U9s83STw+QOjM1TK4T/Fc3yZ70He+5XWSlTr3OhE8eRYPs31zX83NvV+ilV1CaaMZk1eLwRCRCp3hodpgEfVRCDFv/fNAP4xY/8cU6ZBsQAO+9LjGaoyEu8+o0AjmjkW//5DYT/qog0iPCP4GWdV/8TB0B/hyr6otYwS3/1PXKb36ci9tscbrRSKQeN1jZMK92bmpPZRTmA3eeK3siI23FxN9ZeBK51oNEFjYfDvOn6wWO2p8vF5OkqdEnwgCgTV/vhE2KgSlwZTHBaXiFzcVBLJZNcpJAZpMhl5gSg7adoYGo1Wq11RxVDghNzrICEHbAeab5yq+3LCNrUz9uPT/o+9SVih74y8yxb9f73Q6oAayCFG2E7uAfGTk9IJzlnn/hbFkc2jr4/xAlGzokGYYOHqV9lZQZUIGkrl5rnKT0I1zdrdD6pow5jNUxaCa8hlzkmA6A7YR1TUjfaNeKMMbheQpICOZyg9fjVlLVRSTUcrl4pC7+uXXErPPeBtcHNFIdX11Z4y2UZZ8sfDqdTsRP4zf63RMXzmzzc8Ouak3vW6Non4hR3VzM1fSCQBY8stjq8BHzNdV1HweVGogQ32GaVZpmJtdxt0n6ju6B3ldL7wU3ra8CG7vdNPACBfOyWUJIwlNXTsqSzqiXIFtqGeCAxzSCl/W75+i49hldeNmKsI+bm3eAY2bgim5+pPt5WWfmsIOCtwuj/9Y8cfo1JD0PsWUJY4aUs4vgUze8Tnk1cR4GGHyjKLFUq4ldzH7HIoEoIJqyQ1bo9D0F8sPE+pjvwM+ifStao8Giut+hWTOJlI3D3M4yb/dCIQsn/CBEPacQrXwMdyheoak+7fBGdt2EwhB
 b6JpQWD6
 H32Z9v7c6EGwIpXBEmk8ScH5nP2JuffP4mt45QElrvO4CImifcV3La5nA6hulycHCKOFhVu1Vpqixg4AWlJvfbr2e/yQHr50q543GsWjwUEjc91cLLawvjUn4xOr5aUEWU0D4Ji0jIUE1lm31+FVFk9DeQ6+Cl0M7tS1C1Kip6tS+sLELT7vTghayNaBb0B/gl8Ss1no2NRzowPSyf+9D6MsYMb1QQS35WpwNXSwIOj+42tugdqd36XoU88L+M+MDFi5FZzZxuR5t+2Lm86b2J09kQDhmFa1JqLFKHN6we7uth1No1l0CqpZJJ/VdB3uyr1sJHuxrR6f7hlAbCY54M4s71WeGzciFI2xetzIsRJzKG2FvJtYKFa/TLofg3O8nizNpB5yZssO8sYchHjELF+ZzpU4exriDH7O5NcermZxnA7/Cf7BqGNhCVCecVTq9SOnJnkoX8wkeuPe0EcMSOTeNKsVAbjQO5rEo91YGVuuxc2z8O91OK5xTaEj6EdwDYE7dBXY2p0T9Jiqb8x1TcwaQ2TldXme6WzPVKbv30flHUpg1zkNrtNMBm00mSORhPKb5nB3IHJpYzFr+ObOGmExniFTiCZy0Ye3A
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/21/26 00:58, Aveline Noir wrote:
> With MGLRU, folio_mark_accessed() returns right after updating the LRU
> refs and never clears the idle flag. A buffered read of an unmapped
> file folio leaves no young PTE either, so page idle tracking and DAMON
> paddr monitoring miss the access.
> 
> The page table walker and look-around also clear the young bit in PTEs
> without clearing the idle flag. Clear it in folio_inc_lru_refs() and
> folio_inc_lru_refs_walk() to cover them all, and in
> folio_mark_accessed() for unevictable folios, which skip the refs update.
> 
> Fixes: ac35a4902374 ("mm: multi-gen LRU: minimal implementation")
> Fixes: 018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap")
> Fixes: bd74fdaea146 ("mm: multi-gen LRU: support page table walks")
> Suggested-by: Kairui Song <ryncsn@gmail.com>
> Suggested-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: Aveline Noir <jm5905938@gmail.com>

Is this urgent? If not, it shall be ignored [1].

[1] https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org


-- 
Cheers,

David

