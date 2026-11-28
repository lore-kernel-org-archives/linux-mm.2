Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E3585606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 14:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=GSalBFN8
Received: by kanga.kvack.org (Postfix)
	id A48F66B05B0; Sat, 28 Nov 2026 09:19:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 9D2BB6B05B1; Sat, 28 Nov 2026 09:19:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 89CCB6B05B2; Sat, 28 Nov 2026 09:19:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 67F9F6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 09:19:53 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id EEDA7A06A7
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:19:52 +0000 (UTC)
X-FDA: 85484736624.28.525206E
Received: from mta0.migadu.com (out-2.mta0.migadu.com [91.218.175.2])
	by imf16.hostedemail.com (Postfix) with ESMTP id C5CBE18000C
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 14:19:50 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GSalBFN8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.2 as permitted sender) smtp.mailfrom=enze.li@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795875591;
	b=dS7RSbnVjm7i/cpYDRQv5ubqJ3TFOJxYNwpIrjrNldpLu9XmDscNI4fO0UrqL/9KRPztHc
	dEbCFGAwAvsV6FYx8maRUn1xVhnODsNPnJUzaCpDEOkJQY5aBSnt3ipVNvOwJ7enYnvjEn
	Mc/fKoSkjtrga1BFIzrWyFdvzZReqyI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795875591;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dbZu9LhtAY9fAB4M/fShiLFpFkzD+AOHvT8BfiKRcMk=;
	b=8TDVY10zldgVdqqZUO4YSfsRbyvCvxCGboy7kYYPNbA5Fb+jzJ1Vz61K86O8RU+rij42Ay
	hI7EFdaqek6zad+v2CYI1zwnuuCAeMGfiMrQyoZnpCImftwkkLTVUKLVO/gktql4FfsdLa
	yc3Cu+OX2zKndEoQhKMak6xlBqlqMxM=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=GSalBFN8;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf16.hostedemail.com: domain of enze.li@linux.dev designates 91.218.175.2 as permitted sender) smtp.mailfrom=enze.li@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=r3WIVml6i03PpVxPUqPo6XvC72P/NOx2GbY9IUuQQPo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1795875589; v=1; x=1796480389;
 b=GSalBFN8yCpldYRQ0fjOVUqFILKRC4w9Qye8owds2C9oYpOXSB5sK8oBtCFrH4NOOcoc/27L
 KGHs8way/vi9yBhrbTqrfl6djxu8NgVXnqzYUQNP2s/U8CzQt4I88GwvnzZh2B8vnogLLbWTyDj
 8W8Jnvj68QgtLF410f64AG3w=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id 492dc661d09d12a0;
	Sat, 28 Nov 2026 14:19:48 +0000
X-Mizu-Trace-ID: 492dc661d09d12a0
X-Migadu-Flow: FLOW_OUT
Message-ID: <c1722b36-3adf-46ea-9ae9-b72de998f9b1@linux.dev>
Date: Sat, 28 Nov 2026 22:19:40 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 15/27] mm/damon/sysfs: add filter_report_type file
 under probe filter directory
To: SJ Park <sj@kernel.org>, Andrew Morton <akpm@linux-foundation.org>
Cc: damon@lists.linux.dev, linux-mm@kvack.org,
 Aveline Noir <jm5905938@gmail.com>, Lian Wang <lianux.mm@gmail.com>
References: <20261124153636.91854-1-sj@kernel.org>
 <20261124153636.91854-16-sj@kernel.org>
Content-Language: en-US
From: Enze Li <enze.li@linux.dev>
In-Reply-To: <20261124153636.91854-16-sj@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C5CBE18000C
X-Rspam-User:
X-Stat-Signature: cdcxgtakb5c4brk4w3e3err35ycmpfwk
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795875590-904679
X-HE-Meta: U2FsdGVkX18ePcyG7tLIyZjfkKtI1D6njrimr+j8iqWBab5e/V+WdkY+VqHJHN3/oRCSVxNE8VYkueuPeErGYDEXjI2ZIRBIb+fm9cov3xl8+WjVGln8PpiAgKhX4d4J5/bVLz/XlPbxhPXJJQ7/xDfSQoqA1R0+Zs8D9kbYQb4phFv7zvsE8A+Jx83dvqwzfWBVmqI9XI8gCgbudfbtIXobBqBESDNaLW/pVBr7SHTgRD7TGLDJ6x4xx+2ZlKCbnmMlTMf4myNXjx0Au0O39AXE8z4ZeBBD3oJOUbIW26LEKq7C5OaPMKo9s0Gv8gMYeBJ7dZaTwsXSvmealoZyxLGxTqhDYwDqtN10byndcLxRyiWjWsau1/y6qfPVlc7x0GCOLudbxTUv1kt8U1RRVXsWh5lP8juiDOAIWceKld3brovEGyiJwPOnHL4v93YlDNXjRuzbS/B3NeetPLTr0r9B11U9AyNdyQCiYmuGYjxr/oodUYXAtNNyejmAllBgXeb+YDbdp5HupOlnAloeWIWXsdusTWyVAYw+cm6dapgEpvWp7E4eNS1ae1lL1KUv2CiuQSs8VK+19GWbdR96proHXMuTR7XgHcx15YK0j2DbSBeK/n46P5pKlwqFpKSpPefEwTiXaPhfwgF2RuAQJNVBsRJ5FwIO34huqWbK+uwd2EBWHyZunT4KXrRT5ZKqv7Bor4jyAztj2HuivnxUB9ur0ChXYTGgbDxYDg+YMKPscxm4MH/7unVI9IHgpgkmS1Fm/f/7C6Yjz/7l54TBMYLQbEY75XRHiR8Z0CrJjVsQ3hJ4TU83KijuU/k7R2KBtp5EdYg9ZyXZbjYTiH0CuP4/Rc/e9CK/CZMSKuzvsA9Q4UW+8WXuqJeMVJigUXC7uU+5yWSiejfOrM+ysMG9AvuH1wuzJ9B7HjCjUTXHBKxgIv5EZ9lJNw8/xrMg7RoyDlH8/1xOZ5OMEkeC3id
 iAJ3X2Un
 52hOgNhE+1nU/2pnRO65xzTVdIsCgO+6XPWL7GnJX1mbiMjy9aOkj/3RAYVV5TbA7YX4eS0M3KIIwdaVQ92gUUeoznKZKUl5aVJ2f5o8/9I0IUQT/Wr7SvRtZVX/CGpjFCdL9GGgbupOJnxdJjkQuIPc5yhoHmVX25P7HksXDgwRK5NP7SNn3/asvJsn0/4cPxShxHcfTu9WksbEwCUI8dU9HBdnjaODkEcwhbg1MgoW5al0bF120CLpDb8lxaH7HHEyqdRzgM5XXdMdW/4aFodCwtKBjYhx+T5qRPwtCE3ocfr0KHVspdDq4hsN0n1zEaxKXvbA5EQ02BRrob/EaKzLoVDZkn3mHp7y+akL6+VmoR5IrQznuQzSYzyD/1kxUob4/L0p4C7/wpzie6qSDOPEcxK99LSKV4gOucSbJgE0WIRSP8nWGre4BlA1zFO+v0i43VFIYvpcguzOGrsVsPz7iGLu5ZkPvQzNRQdtgqNzhQ0yWgApxF7GiM8VZH+ySQ0UQzC4Oij6PdiiOoP7zEiH7/vtd9g7ayoZZB7NcJZOuoqNEmOBO5zxeJsMEsgwvrSbQv4cLDf+Y9qW3jIOmO2PVFSZLWiFFFHiVTyAL274zb10MpMBDpaJb4B95ySYOEp5vFCS4oeSQZnF+fjOgSZAL8A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026/11/24 23:36, SJ Park wrote:
> Add a sysfs file, filter_report_type, under probe filter directory.  It
> receives damon_report_type from the user.  Reuse
> damon_sysfs_report_type_name struct for user keyword matching.  Move the
> definition instead of forward declaration, as the code change is small
> enough at this stage.
> 
> Reviewed-by: Aveline Noir <jm5905938@gmail.com>
> Reviewed-by: Lian Wang <lianux.mm@gmail.com>
> Signed-off-by: SJ Park <sj@kernel.org>

Reviewed-by: Enze Li <lienze@kylinos.cn>

Thanks,
Enze

