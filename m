Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 15324606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 10:50:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jshhpzWb
Received: by kanga.kvack.org (Postfix)
	id 402506B05B4; Mon, 14 Dec 2026 05:50:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 3B3846B05B6; Mon, 14 Dec 2026 05:50:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2A24E6B05B7; Mon, 14 Dec 2026 05:50:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 01D9D6B05B4
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:50:15 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 947B71A02C3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:50:15 +0000 (UTC)
X-FDA: 85542269190.14.E7B5F38
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf26.hostedemail.com (Postfix) with ESMTP id E0303140003
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:50:13 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jshhpzWb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797245414;
	b=jyxlkAUzWnjcc3Jq98GMMk0YHG2oHG5iqLWisuXGhwcvuhlOTWIlb0q/MY+o4Vez4aE31H
	cCkvkkkJzcaFrwImQcPabOI57ds3lQss3CI3GFYwaCKLuuA98rxLaUmzQcH6anXX/DBtO7
	2IvN9CFVVYsCyab5LEtEx95Su/m3v6o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797245414;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=eWq/svmoACxv28CZ2SAgqhXeeOJN4z548YQIaAeE+Dg=;
	b=BRu1UKZMCv/ruKymZAVvPcIunMApC6rX90EyZ738tISS72VCVMi5B4ai7N/OwWnWzaujwM
	qTG0BLp/adefCPp3DtWrYaJl2nrY61IXvURrIO4n6U3IiF3LRWfGbfggR6CW6WVMx9nUse
	Uxcy1priVfog2kHmXvESkCx0+uBAPUk=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jshhpzWb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf26.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0775262045;
	Mon, 14 Dec 2026 10:50:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A90C1F00936;
	Mon, 14 Dec 2026 10:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797245412;
	bh=eWq/svmoACxv28CZ2SAgqhXeeOJN4z548YQIaAeE+Dg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jshhpzWb0/SZy/DievT4ZLVxlK54MU4Q4KAD1sKL+08/ghPyxuwPQ/PSSqBymPOjJ
	 XU53oaxfjefWsIF+dXONgEGkWsSPZbjpdb31BDPDB2EhCst6XgCafUVS1bny7ynru0
	 f7+XbRj8SMKOPTu3kQtDN+SzDbuezq8MCVBBHP1ddL1FUt19s78fwgBaZ9KcL/xx0R
	 0/Eh8jDeTJ7cuzSeBloMIN78UKJDCvHHAN6xL0+myAOtdTBjX0ftrH0LEvYKXdKujU
	 BGGrcUy9KA4z45Kw4PbUvlaybzLXXNO2qmBRjEO8QDphWPI9mSumv9/YTt/oeKG6lu
	 qYbIP0UeOzbFQ==
Message-ID: <21078f44-99c1-49ef-ab2d-2c74f1d98e5e@kernel.org>
Date: Mon, 14 Dec 2026 11:50:07 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/zsmalloc: pin the module once its movable_ops are
 registered
To: Andrew Morton <akpm@linux-foundation.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>,
 Minchan Kim <minchan@kernel.org>
Cc: linux-mm@kvack.org, Huacai Chen <chenhuacai@kernel.org>
References: <43b2b2de2be74de98e7759cc2ab0ed8a.1@linux-foundation.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <43b2b2de2be74de98e7759cc2ab0ed8a.1@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E0303140003
X-Stat-Signature: wbkonfb837befyjof7747ie6tg1dkomp
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797245413-413810
X-HE-Meta: U2FsdGVkX196dvqyq9dmEC2Ss1J9aJVzthRdC8M03ZPKFLuE3OrDtbwJTM1qYpe66Jf43T82vGffwHlne2aIMjarnM+Fc/vGDe85XI5Jje1Ui7cXBKY3U+Kc1AxTUSxC/h9cmJ1a91SRujaM5dRmQmmX0Rx57FxHsZ8kLraAAyANky0ZD1xLGFE/zS/MZrzQCvYCA8W9Ql80Yj4fwHZ3ZZPtC7/IlXPVSCcKUdV+Yjtvjf83vDFLSdRNSiE1O22ECHI2R/ZSZYxU/0Z2GK92JzI5Wyaj18X8yCWljaD/9SBCImKpkA5hJAl/0123dDH3NwmIhqlbvWu9HYTsfGERsTU3YEBzqE0jtcll8r4Y78+wJrwzqzMFFwucIH4lW8F+ueJlgpthq7UmnBQcFJq8H+tlMbJTtuAlth4dLlP4idxqT/Hg44UlIVMmm7sl06qP4Z5gVQlYegd9qJD/RRlTY7qOB6gbm/VaE+CkQ00+Os1FY0PKhqxYONCZmznkmzM0G1T7i/zSbeAAa6aXzApmF+Jia1IbhMeUSTQ+o0ZvunY+aKdBA/sybugUEr5pf49LDyTDlV+zyuxLCFAg9e3FckQsS0vof+Tc9xD36rWX+rO/bUwfDeE410RLqyghAhvIlFF6TFiVoo2JZ1IqC8AKGW/KGtpt3117X/kxmcVsai7MCTBcbP6jF9ITfZMMtyA2I/4bedQbgs9UBuRP8LYhm4gV6YXwSM9D6X18yrkeajJ36gam3grAlLFiKBQVKJ5cIsQPNn62MRvwzLhRmmZ+an4xKfWLQCmgP0kD4FM9ttjciJSVMeMsgxwBZmuaRuEuqaQ+gAFCHmn63z5kB4mgYvgBuEOJey2e1AEjxVMmacSKX0epxGFP9nlcV9r8z7SRYwczkJ9HTUpWFHbW2DvUIGThLaxGxM67gcVehczjjxJ6LusIfqZC98KH8dsGaoqD0wb3nue8zdYXOebM2is
 +tcpW3sV
 UAffGRkReRJpsSxEF1PvRDIb7r/e6PI0OEPrHRHqx9q7bBbR3SpEwPXlTdqwqe+jumR3HCbqHS5i8DBzoAr7/44AwqQ0QSu/K/2AbYw8jXBRKHtYA/qZDg9/kfJuN7WtFHbG1Qcf+3A1zrqdk+Ckl1TjrZQqWzJRVui023K7MM0cfDUON47dktjm2LSP7EY1srbzJ4d9nFAZxV5ATqm98DTpH2x+ysTbFYrr3AVwBzTtzgxtpfdwAwPVFONGDUuut3MT4b8dqRvoF8wT4vyG778b5FNgSP2YscRWqcCV+GoWHFN302SskNnThPMPQ+Zz4EGY+H4tNudKh4VbcSXMfEwstO5f7gA12Fq3AQ5TnK0JVX0ay5X40/Ni1E8CaQfHfgIiGJrXD2HJq5iw6liEK43yz4/I7/EUO8Cs8rUvjJRuaZMVEkS3O12AMOpLU5sBM4jn1uOleVj3tJoyO0yE01WdVfl0PH7sw9CYjerbq4Uc+Igfavs0J03HfffUrUxXQVYj1b71JM1bKo+tEBAiGVoDq2A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/14/26 06:07, Andrew Morton wrote:
> Unloading zsmalloc while compaction holds an isolated zsmalloc page can
> crash the kernel.  zs_exit() unregisters zsmalloc's movable_ops, and then
> putback_movable_ops_page() and migrate_movable_ops_page() call through a
> NULL zsmalloc_movable_ops.  An isolated page can outlive its zspage and
> its pool (zs_page_migrate() has a TODO about that), so unloading zram
> first is no protection.

Dear lord. What is supposed to happen when we putback that page?

Really, this needs a proper fix, what you propose here is just a bandaid.

It's not that high-priority that we need to rush something in.

-- 
Cheers,

David

