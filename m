Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E834B606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 14:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=NEuLHbxn
Received: by kanga.kvack.org (Postfix)
	id 0F1D26B05B5; Sat, 28 Nov 2026 09:34:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0A1E86B05B6; Sat, 28 Nov 2026 09:34:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id EFA686B05B7; Sat, 28 Nov 2026 09:34:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id D11916B05B5
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 09:34:32 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id C01DAA06DC
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:34:31 +0000 (UTC)
X-FDA: 85484773542.12.7BEC8D0
Received: from mta0.migadu.com (out-143.mta0.migadu.com [91.218.175.143])
	by imf22.hostedemail.com (Postfix) with ESMTP id 37697C0007
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:34:28 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=NEuLHbxn;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.143 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795876470;
	b=V9SusFPlUjViaTbLfmh1kU0q1qpRM/meEtDAxc0mcRAzE2rSxd6Dtk/l94Z12qZ103gPaH
	dH55hFayxICyx+FlsDdHbT157kMRdKd2GqYztYh0W1TDPFzPtwHJwNQzizrcgbLtDkWh+i
	qTOumkZhhGQ70rcvutSy8gBDRNq6M+E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795876470;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+G1jLcr3134Eux+nXrQYFILdYqvnyXIGhQVTAS4PcRE=;
	b=D1t8pJJ4L/AzCKnMFwdTu1M4IljmBRvyOdFPAOActDcfH98OXR1lrJLX73KGSnYC567S2o
	Tp3yGSvKLfKhi8J+X6BOgPL7SB5uqyEpY+aMQ2Uvlmyb1UVPnSzjdAHYCOk7ZYIt4uSrKk
	q4iMP5WA8woeGONAgWyFsQDBAztUBcI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=NEuLHbxn;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf22.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.143 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=OGqZHTvCPGuSQx6d2HorrF/8zb/bM/HvqnkBfl7o0h4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795876466; v=1; x=1796481266;
 b=NEuLHbxnjRMdyxHYT4ExPEDcGGUmF4zp8boOnW9H/2pLWDMO38t5JKPiojgCYOLZn7wZU4Yt
 SveWHD4dejsmtvrXSEedjB5pGltRtjrfhYxcU6CBhME55thLYb9Q9IqorpWVEKI3Tw8Alm+U8hu
 tCZf78/UfSSHBML1keAPfCv0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 4f2e8987d2a0524c;
	Sat, 28 Nov 2026 14:34:26 +0000
X-Mizu-Trace-ID: 4f2e8987d2a0524c
X-Migadu-Flow: FLOW_OUT
Message-ID: <fd32ec26-d66e-4539-b653-2f0f11662638@linux.dev>
Date: Sat, 28 Nov 2026 22:34:19 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 18/27] Docs/admin-guide/mm/damon/usage: update for
 REPORT_MADE probe filter
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: Jonathan Corbet <corbet@lwn.net>, Randy Dunlap <rdunlap@infradead.org>,
 Shuah Khan <skhan@linuxfoundation.org>, damon@lists.linux.dev,
 linux-doc@vger.kernel.org, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>, Lian Wang <lianux.mm@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-19-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-19-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: cacjwma1a81sumox6wbus7sfo53apeob
X-Rspamd-Queue-Id: 37697C0007
X-Rspamd-Server: rspam06
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795876468-882030
X-HE-Meta: U2FsdGVkX19GFSvP2kvuIP86uDFm90/097ukQuD28M+zsMNUqI93JtgSkolNcDrt8TqYgQM32wc2/EkNaAersY4gGul5SQKdwR5XOswzGOGXxd3Z1BKngRvCc1p8cC1M16mnJh/qolAxwE5fjNjvKMwsOYOS5XHMsPhDHQa8+WE7u6/x0RkrqUl0r/zd4bLHJR66rQ2YX5FYDlwOEjGSDTeE2WQ+MSTpQNZjJLXXzG+HCw+2uT83k1tN6Kzl46i62d5MWNxE9edqMIcx/OntTc7fJpnDz4kn8G2TC/RZUGbXpsmWl9LDj/ZEoUsBNK8+rv4TbmQBC/t6kj/zAbV8PB6Rxv1uKuWFMaoMlIDCAEJM/JyVPyhbFBDbi4aqqEgajgMZQKpMlElw1FzTaxkQlmWObErKIGe/GMoRKVdzjVFwoENNvhgSD2rqv8Dpc32+B2Y60gJXXXgEUwuu7yR9e0O0m/6yOxN8iRxax0zS92NAL+V7S+VMpIx/FmfYjwMfdrVvWW7fUWNtacZ56wBVBAgy78t7haJEX75eR+wPUAA+4tELlQF58mDf+8ZX3lwwCOJuO+yW8GE4WRsC3yrAec9gxCFwLUek6wZ8csAEXnzMv30Hz/DmnvS611fYnKvRMtMOi5R6U82GJTnrNJVOOd4EvlgKqcLME5ocr07lBoxLAsQD+7nFBg/4Wrokkf2xKYqGziK4yd/4/DBAnECZgSEHB2zcwKv4iivwwo3voYNNhTaUNt3LhLsuYs4WCxm095XLuXRILS2JzUZ0nlpFBPIEz20j7QAhKL+SGggkv//vC8eMlgnj9xGsW0FN7sgIAIHQ7jIMTvS+IvrogSxgj/9kE+TyE6SVOOPwfeSHiErz6mognC1hlNa1dUl+qb2UsI+m94HF/l8513/gWeHVJTxCGyd+B6IBulkeLQNn74JyNUrGwA6xR8Y83pci+H4GT/Yj5KuKln5b6fFsuap
 rfPlyWNj
 wCRIt9p7dkmwPqE1xqT/yDzf6HNKwK4yM7DVburEe46iK/PPT2m/upcHO/AhhsINi79HgN5By47bhmAgoFXKUaZHyDr6MrbzGlm+51PCiTOfRw3FR2vpPcIXDUaWYmptkpd43y2gdbGF+plo6pq6iCs+CAk9IfnuHGbo+b1ZoMXcmhX5Llk7tvMUMJ2eKc5hHCBH5hUY9NMWUkPqt2tQeEVU/FUtPCpGn7ZrRmNtCMOwCYnOiMLIwY8z9oDP7j17XyUvAIG722HloexWAW+9Aga/vLd9hR1VwCGgvQaPM5xFEIejjvtzZw0B300/EEDe6yoI1Gp4350VDPqs2GrbkeUUzfW5iIYfP+Lp+wgAR9QgTZ5P6H1HjgJqAbNsTkXUZVMC1t7R7vlilc/vUfv6EPm9uYk+Fxh1YspxSLJuzMkM4TmC7KGFoBAjvvwweMHq7e5xwkMOJCERTLeBjpodVGR4lEdxQ3ADqEY/pTXHWo5YlAzziTmToVWRJym4PfccF/71PsRrVV6wKoW2hzcWdK7i/jwNYuEBYZPFHp6QZK6sj3X8Nl8P9BoaF98xdb6gL90ACQ75p6ns0WEC7PZJjjXnW3IaCHoyy3zaLH+SvbjbRb0ipJPAX9vdOdImYLwunOx2LEnbjlR/XYltZJYDUy9FBfn3GFjcZnXqN0sJpnRIZM4xLpBHUpBFtpM9MyMaoItXfkKsY+pVN3BDXk6UTRCMDCfy4vfePyiYB
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/24 23:36, SJ Park wrote:
> Update DAMON usage document for the newly added REPORT_MADE type probe
> filter support.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

