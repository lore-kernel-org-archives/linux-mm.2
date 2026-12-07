Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3ADDD606A685
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 19:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IPS3p2Z3
Received: by kanga.kvack.org (Postfix)
	id 46CA46B05B0; Mon,  7 Dec 2026 14:47:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 447176B05B2; Mon,  7 Dec 2026 14:47:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 334BD6B05B3; Mon,  7 Dec 2026 14:47:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id BB4786B05B0
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 14:47:25 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 49C9580874
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:47:25 +0000 (UTC)
X-FDA: 85518221250.10.C5B0247
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6C95CA0007
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 19:47:23 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IPS3p2Z3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796672843;
	b=iKJV/qxJV32AEQ3qKhVJn7OvG28XHrDLj4D8kZ13bmEwBEvLTvQYzvTZmCj++Iw/GVYGvr
	TtfyyR0CXpmdsxgF02fJfkwn2YC7d/Cj4vEyq4eoP2euVRlAurZmITqJx/gV/D5evyhDBH
	McM5wZVIpBE6MqrZjnxrer3emHq59XY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796672843;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LkNeDrU6Mnhy4Lr6tOjqQ6oHiCTWjiEQp0UlePVtbLg=;
	b=NQvMbkI8yzQyE1IFUsUBW8LF1QoD4vcmyfqV1wsEYlkFLC346l5Y3ETrH0WNnDJHAYEg1q
	4aHWUjYAhBFBWrHH0v4fwUzmG5aV6iTBKLIHF4bjVuhCKRp8fe/PqEeRY+etrFZXaOKjAn
	PmGAzp282RJCfoa3RPrxKxDd03yBzcE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IPS3p2Z3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 0572D6053E;
	Mon,  7 Dec 2026 19:47:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B39291F00936;
	Mon,  7 Dec 2026 19:47:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672842;
	bh=LkNeDrU6Mnhy4Lr6tOjqQ6oHiCTWjiEQp0UlePVtbLg=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=IPS3p2Z3WAhPzt2SBrgSV/vC5T9yHtQSvo3pIii7Am1XlhZFsJJN2TpsTCMw7vVX5
	 si4iNL6NolBmJIpDHLcCOh1ktaj4CiNhGJTqVJSWq1p67WIzxfTFy9pmmr2YFBaFt1
	 wqaDSHCbR/f9BXROhZMxPEjdstWOpV1X3C4xRbXV1Sr/cgyNDQIzF6HUCTXd9s/DAB
	 DU4szAFf4LBsOfBGvU+stJd7TvBShgQz+OhayKDZ8YSwjN5TpfV9GbwA6Ab2sseBY9
	 gVipZo0Zm16qVnwaFbPNx7RHM5aQ6HlOiI6I96+uLPNVOT69IwCppN0iL0Wb6q84jT
	 9ueFtdqtWzO/Q==
Message-ID: <c3ae9226-ce52-4477-a69a-42ce87da5d71@kernel.org>
Date: Mon, 7 Dec 2026 20:47:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/35] mm/hugetlb: free surplus folios of other nodes
 on free
To: Chris Mason <mason@kernel.org>
Cc: sashiko-reviews@lists.linux.dev, Muchun Song <muchun.song@linux.dev>,
 Oscar Salvador <osalvador@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Hongfu Li <lihongfu@kylinos.cn>,
 Naoya Horiguchi <nao.horiguchi@gmail.com>, linux-mm@kvack.org
References: <20261203-hugetlb_fixes_2-v2-0-9bbeabb555d2@kernel.org>
 <20261203-hugetlb_fixes_2-v2-9-9bbeabb555d2@kernel.org>
 <sashiko-outbox-247732@kernel.org> <1796337278.1.9.35@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <1796337278.1.9.35@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: punjujsay8fm8matirwsofhg86u58fux
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 6C95CA0007
X-HE-Tag: 1796672843-743848
X-HE-Meta: U2FsdGVkX1/TTJ2MmLEHJNYBle6PGe7xYQIyvAXpqwsC4GW/ltb1ESs/W4F8L+60VZBzCimWuygyk+/fjkp2PXrVPGMEW0gsm1qcK+070mB/La5NXxeC7Emb1uOWq/G1pFeiTI6iFz5VZphKoRLs9035xxygvi/oYafuBtqyJJ8fmP7nc5yOA44NvcQkrH1s6eqvAjcNSFhw/TQRY68TqXECfuRAYbLJX55aKt2vj258yqnwyRLktDNc0ckLfFnXgK7ZZpjLAyLZ6y7KWSnT9M9Esbz1kssP+282kK11LlJg6hSotsMyZpWFaoQBY6XS7Y75Ui0+xg7jqHv4q+DXcFGvC5XPHep/ukuZRmHcPVS7SEGhMnUqcaw9SRT+OazBq7SLVnRXvlTv34jf2cIfqabvFEKHA8dqQDgh6e0zoeGBViT/UAv8cbQ6ABaX8CiBUYJlfvk2uLPThHXewgepwov7D9XFD0QB3uGKVoTHpHUnzlLAJqNS+JajSFWl1aZ6pZug9j/VpgMEN7RrKzIzykLWQgZ9KVFdn5TdLBYa8sHuByGFFeMYgPffasj5ul+otTFf3NIo/ytEb+X3SpbGYDuOINPAZVTSTiwNoehUt4v9PMLGC8CcZcIfxeinHEZw5JsBM15oBsRtWhz+CgNug7ZSiRXniqOM7CqSW4RyLsb1nS7XfKC/eorNgJApqxEt1zxyV/HlCxDa5thWQrWsgThcCwm6iEUTUAT/PwRbPYuF8Alz69EtoCHAJqikH3pccg5HC6rzOrLBUFHcn6+riE7zf/tZAUl7jQQgEPlwrj5TqkSZSFC88vk5INoTxcAphuYhdtRHCF2XHDcL9paqDD7+dbnAZdG3QIzhs6neB/JI60k94jnesvlcTT2GNJFRqMPbnVCJHQ50QqHeCnnHUKk/QAC4KW4VynBhgI9hbhCBwKRam9dY8dbF3jAGnV3wXXZ+NjEGQzTrrgjVNBN
 SlU6u7eD
 xfpXCrAiljOK1r9CYhaRb+r+W2nZ3LtQPtkl/jVjeDum8xJutE9SnrLsBWYpW/YMbfHeW2x6ceWIXky1PR211eMNY/PK1WHTDt3xPim5zXJQs0XGi++a+RRqHtruCC9EYYkH/wpttNfH4+YXY13ny6sCithpnFBDPWqwOa+wI12xVHGzXXxtINurVasGNS4QvUkpO3UwifF7r5XK1BGmsByfk+DzP8O0SF6V6c8VmSiCc5pvWn57GmtTNp1gdAZJ3kralxnIiTrqrOI0wdRzfh0+hZ6GvRvjwV+yn8CuJLpEj6rZFNNm/0oPz1bRXe21poclAOnOFtz9nWtzJuJOmhsRKaBUtqeprhAY3DDtGn/rLb59ROWjwKiEOGkMWAdS7XjkN3oHcRXRifHdQXDbg4h50Q7KPE60ReSrPrmlDkNj8THvb4H7Lsih9sl1jQILsjcFIrvd2Te80ijXbpl490H3ECpaW6yIA7sgTNnQe52sk0Y9h32qS5bR1efj98A1LZJ4OQFfJpwqRvKiUcW2myI4AjmwGG/HBAEppBb0Vn4AVnWZoSTayEtieS6G1BNhlb26sz73gExrBJ9Q=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 01:22, Chris Mason wrote:
> On Thu, 03 Dec 2026 12:29:20 +0000, sashiko-bot@kernel.org wrote:
>> Can this free a healthy surplus folio on another node when folio is
>> hwpoisoned?
> 
> With this patch, memory_failure() no longer recovers from the error in
> the program below.  One more check fixes that:
> 
> -	if (h->surplus_huge_pages &&
> +	if (h->surplus_huge_pages && !folio_test_hwpoison(folio) &&
>  	    h->free_huge_pages > h->resv_huge_pages)

Thanks, let me take a look tomorrow at the Sashiko findings and see what I can do.

-- 
Cheers,

David

