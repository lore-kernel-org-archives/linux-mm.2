Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7815F606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 07:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vbG2Ag0O
Received: by kanga.kvack.org (Postfix)
	id 7FF506B05B4; Fri,  4 Dec 2026 02:47:35 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7D7346B05C5; Fri,  4 Dec 2026 02:47:35 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 715166B05C6; Fri,  4 Dec 2026 02:47:35 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E959B6B05B4
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 02:47:34 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 7B2BE14026A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:47:34 +0000 (UTC)
X-FDA: 85505520828.01.3A61DEC
Received: from mta0.migadu.com (out-46.mta0.migadu.com [91.218.175.46])
	by imf22.hostedemail.com (Postfix) with ESMTP id 5DECEC0008
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 07:47:32 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=vbG2Ag0O;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.46 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796370452;
	b=kKio/oNSTCZ6Qd/2I7vThumLTOtGUU6XLzRC81SKETi2r813E84Pqwm0hy5d9H4Q/1RV5Z
	nl1Jl6fP3CulDGRcq4lDTFw9aw9omTmxEN1Q75d2fp38SRPc/8G9p+JM3Ra9eEQzwLPpqk
	hPqD12CJA0uX5IIZZ5Oz2bMbVO5E1xc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796370452;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=XXc7qwYnhyeBIke/86c7CqqA4sauniJkoCFOudtRq6M=;
	b=afYHmZI6+sK4C6/is1IBAiyKFLTAr3pUBu+Ay1drUAIcbJNexlrynv9gF59t+M6LjVKZlH
	A0nUkGp5zuaUpDplBWBHihfRidA0YQMtX2M9PY9cdjBqn8bXMIFyHC8ClD0wjHvEQAuMbO
	6+Gj3A4HR+BmVThfwFkeeyXdb5QFL4w=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=vbG2Ag0O;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of hao.ge@linux.dev designates 91.218.175.46 as permitted sender) smtp.mailfrom=hao.ge@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=fEUYEBTmD6IAPngtEc8FqAzwQP2UDKipYGqN8ObH+OQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796370450; v=1; x=1796975250;
 b=vbG2Ag0OTx2CFfioVj64pHGecJYEBfKOgrW6wWxRP497UpT5KtbhZJ96RFymQZXrzyG8mNDZ
 ODUCvPoAw/GZBQ+ISijSc2O6KiNe3obhqMLsNuOZZ+bdk6C2uclbOfEXQxJTUQcOImzuUjqiMps
 +gcMukhraXJOWuPG3eh6IhAo=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 37e7b34f30c68384;
	Fri, 04 Dec 2026 07:47:30 +0000
X-Mizu-Trace-ID: 37e7b34f30c68384
X-Migadu-Flow: FLOW_OUT
Message-ID: <b2e448be-b6c0-44b1-8e98-5fc10020a65a@linux.dev>
Date: Fri, 4 Dec 2026 15:47:20 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/3] alloc_tag: preserve the error when reserving a module
 tag area fails
To: Suren Baghdasaryan <surenb@google.com>
Cc: david@kernel.org, liam@infradead.org, vbabka@kernel.org,
 hannes@cmpxchg.org, brendan.jackman@linux.dev, ziy@nvidia.com,
 bigeasy@linutronix.de, clrkwllms@kernel.org, rostedt@goodmis.org,
 pasha.tatashin@soleen.com, pyyjason@gmail.com, usamaarif642@gmail.com,
 linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, akpm@linux-foundation.org
References: <20261204015630.4095988-1-surenb@google.com>
 <20261204015630.4095988-2-surenb@google.com>
Content-Language: en-US
From: Hao Ge <hao.ge@linux.dev>
In-Reply-To: <20261204015630.4095988-2-surenb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: xjz1ywn9esj1x7f8ww6r3q6d4idi55oy
X-Rspamd-Queue-Id: 5DECEC0008
X-HE-Tag: 1796370452-591585
X-HE-Meta: U2FsdGVkX19iTDygjSVYPK5NMo7VtnRV2ONY711XT1AE6UOYypedNaQylSol6g2pEE+XPscfUEv8mrJ/zFuoFCBwTorJ1SfaKKTufPCxaYkmiswcI8T38QluIcRWQU+U9bnFTh7D6FvrBeCGgc398/bE7kG2amtIvoJExmLeTDoC0l341IMckZqGNKNj4oIG29bPY73VOGk0f/NTaNGAx+y1MQQxNUGRUypc2vFr5aNASs070BbvWjMFTYuBddFEKig3rF6Q6kwy23V538ZOhIRf8HE3OUmUAr5ZSXKj0Y/SXWNseFb8rHhxPO/TKA2yiB6HxJ/Jz4N7SUuzyyvnZyldOxc7d9cJhdZMBW7LloLSwwYLkcxrqFzBw652QFOJ0p6gmhZ29xMbdWaLaFmTPxwkvcPNjP3VxnlveesZjNnQVhhqWoJQMGp6d3+GnFS4BeeB3RbAIVXTrCcz2yFTUaIaLNgAWhNcxc9xzxNDCpwNlN4T5lkqjiEiPekEhOSjuo2zIGo7JbLhzAwG/jMF9WyzCB+ZRww0oQTTALmU4NF74OEYZHUEi7LldH5L3PAB3ydUM9R68udOc5OPSCvICEXGCftK8a2X2Lw6s2WdvW6rHBpcLkJSNvC5RWR1mEB4tyh2+iYl2Nz67nTGLHxaZ2qUJRGGd/CZe1WmnhUayRnh1AjjDPmLB01R2KcKiaeAV2C5i5ZVhASN2fzIcUQ4qW5vnQdrNgy13OZkQyELyXD5PJw5vgr6exrq+Q/E/J15TIcpZEH9Kt6Go/0sGG10UFlS5R+QHooDjXbG0+UP9fWEXvKmN4d8rcGaULoAtoYau6Cxf0YQHmA3eAt7wGsteTpZfUg65Vu/9uuI3/Z1nUKpLBHD0Do39qysDWJzHTY710qOSYcRi36bedawvFbOT+q3bCi0x6o7BTP/RKAgcGV89bQYyZTuS8YpBxHj5znV7ch9wYIcB+Sf+RC369p
 Y4jHpaoB
 G2rMiW4SN6bqlpPz3hlrZBRxkCdShuflw1gmYQzTJbO4SdgjDEa1LhVXt+APuprF7aTxX6EerloK9B6BjiTPNc4sPZ72AdjSXqafzGLpjyXUnie6xGlCLgCrUovZaCfjpQYwUl1rB6OWvDjtEDZIOJBXYNi4Sp0+llYlIFCHNtyBsacJpQxzD4egt1mutAy+y5fgQbBdQy4jMxh9A1WffnwRvtfFHDXE28N5XiAI5I1BYtsSoivq861igdWWnjo6xaycVUUF/LveauOFkFiAF4D2ddkSGByZlJcbHqyun/OW+zZhyu3Pr7EqTYLLLrCgQhpOpKAOp2Njacb/hKKDq6G46Dcr4ZMmCtQjhqgMNrMhVXnYOooLsd66YdvzzFScclPzpp+q/9gwnjh4qXeTKqLh4i986gpbgH6XZF2g2KBHyDYxt+rrPWo3rsVDIZgpD7ojZEhl2JzzL7rWHnhadRWIidX9zzxR7TUzBLL6cNOKZoOIJBAw+WQsdyGzR3RFFVd1mWWE1aMVL2mx6VSscrKgfaPnY3sO/MOWrxehV4NxeINfmdWcEqR1OLn8ZP30HbhBZOcY4vDkLhb5n2SiBeiU2uqblLLyqjcPIJZIdZrQFSbggi4nGR8vNWw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 2026/12/4 09:56, Suren Baghdasaryan wrote:
> When storing the module area fails after the padding in front of it was
> stored, reserve_module_tags() removes the padding with mas_erase() and
> only then reads the error from the maple state. mas_erase() walks the
> tree and overrides the error stored in mas.node, therefore the correct
> error code gets cleared and later treated as area reservation success.
> This leaves the same memory area available for allocation to subsequent
> modules, causing silent memory corruption of allocation tags.
> 
> Store the error before removing the padding.
> 
> Fixes: 0db6f8d7820a ("alloc_tag: load module tags into separate contiguous memory")
> Closes: https://sashiko.dev/#/bug/linux-64e7eab3-9791-43b6-a55e-fc05f931983c
> Signed-off-by: Suren Baghdasaryan <surenb@google.com>

Reviewed-by: Hao Ge <hao.ge@linux.dev>

> ---
>  mm/alloc_tag.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/alloc_tag.c b/mm/alloc_tag.c
> index 18bec85b6220..b4e55bbf57f6 100644
> --- a/mm/alloc_tag.c
> +++ b/mm/alloc_tag.c
> @@ -1010,9 +1010,10 @@ static void *reserve_module_tags(struct module *mod, unsigned long size,
>  		mas.last = offset + size - 1;
>  		mas_store(&mas, mod);
>  		if (mas_is_err(&mas)) {
> +			/* mas_erase() resets the error in the maple state */
> +			ret = ERR_PTR(xa_err(mas.node));
>  			mas.index = pad_start;
>  			mas_erase(&mas);
> -			ret = ERR_PTR(xa_err(mas.node));
>  		}
>  	} else {
>  		mas.last = offset + size - 1;

