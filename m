Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6701B606A33E
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 02:42:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=HLTKRyAQ
Received: by kanga.kvack.org (Postfix)
	id 7AA3D6B05B0; Sun, 29 Nov 2026 21:41:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 75B206B05B5; Sun, 29 Nov 2026 21:41:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 64A7E6B05B6; Sun, 29 Nov 2026 21:41:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 3EBEE6B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 21:41:59 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id C9202A8676
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:41:58 +0000 (UTC)
X-FDA: 85490235516.09.1257C5A
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf16.hostedemail.com (Postfix) with ESMTP id 2943418000C
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 02:41:56 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="HLTKRy A";
	spf=pass (imf16.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796006516;
	b=t7EUWysckbl4/gZq9QqVOBYQFZxMzM6PT/zoa1Hcl2IYT103i/HGnLXcLUHUKlJYiu0GNp
	l/WNtiwsqo9Ng6PO8SyfwGXbSE9Jq31ISWiRDlSNssuca+srTnl20AQlJQlS5d4JhDZIij
	V5ooBRTw8vMk+hd259TIDh73SYI/4Ew=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796006516;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Sau6lH6iCzVK97Ty1zKzpprjf8/1cnxu4vysvwkNyU0=;
	b=0RURmHb4ERqMqJlZJTfgniD/C84NZ76qZUb/ueZwYiNJeufIQ5auS4Yz50wBhuPdlrQsdn
	JdoTpJ6eN8HikDCZYquJ1kDe/JEIYWIpZls9RhPvJqmMDAQNT19mUE3f+4xGa/O3x69NZg
	n+8/U++FGYWpCGAoA54Oi0CLT7VpnWY=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="HLTKRy A";
	spf=pass (imf16.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=Sau6lH6iCzVK97Ty1zKzpprjf8/1cnxu4vysvwkNyU0=; b=HLTKRy
	AQx5wNFnUwHUcfLA36ZOQ2/Euv5aizroDOVyf93BOHOgbtjqUZuxianLppSdtj/aYOm5C7yDl9Iz3
	pfsn23Nx8s5IsnrKDTPxYM5BYEeIb5lT+l7NxFGs3i4p1Adj5ovB2Tn/E77hP2dCTZ1eLxxb0A4P7
	abvpO+KgGXjIZ7PouEdnrEKNBQHnVLDuBs1G3qPVm6e1HZvqdWBygMO81shNmyO3xOjUgoucWTR//
	2YsMZeKDV8+HxV2cV2/mHSbb/QTISQN4+Qg83hOJyciJAD6kA2OsN7rtAreIJkW+MmZvkujP1jWEe
	v1WQ3hunXHIPHLG//4TS10dpq5mg==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.99.5)
	(envelope-from <riel@surriel.com>)
	id 1xXrJn-000000015th-0vY5;
	Mon, 30 Nov 2026 02:40:39 +0000
Message-ID: <ae9a0f9000a729df9fb82544cd606002ca6ede60.camel@surriel.com>
Subject: Re: Virtual Swap Sync
From: Rik van Riel <riel@surriel.com>
To: Kairui Song <ryncsn@gmail.com>, Nhat Pham <nphamcs@gmail.com>
Cc: "David Hildenbrand (Arm)" <david@kernel.org>, Johannes Weiner	
 <hannes@cmpxchg.org>, Chris Li <chrisl@kernel.org>, Baoquan He	
 <baoquan.he@linux.dev>, Michal Hocko <mhocko@kernel.org>, Roman Gushchin	
 <roman.gushchin@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>, Muchun
 Song	 <muchun.song@linux.dev>, Kemeng Shi <shikemeng@huaweicloud.com>,
 Barry Song	 <baohua@kernel.org>, YoungJun Park <youngjun.park@lge.com>,
 Chengming Zhou	 <chengming.zhou@linux.dev>, "Lorenzo Stoakes (Oracle)"
 <ljs@kernel.org>,  "Liam R. Howlett"	 <liam@infradead.org>, "Vlastimil
 Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, Suren
 =?UTF-8?Q?Baghdasaryan=EF=BF=BC?= <surenb@google.com>, Qi Zheng	
 <qi.zheng@linux.dev>, Axel Rasmussen <axelrasmussen@google.com>, Yuanchu
 Xie	 <yuanchu@google.com>, Gregory Price <gourry@gourry.net>, Wenchao Hao	
 <haowenchao22@gmail.com>, Jonathan Corbet <corbet@lwn.net>, Hugh Dickins	
 <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, Tejun Heo	
 <tj@kernel.org>, Michal =?ISO-8859-1?Q?Koutn=FD?= <mkoutny@suse.com>, Shuah
 Khan <skhan@linuxfoundation.org>, Kunwu Chan <kunwu.chan@linux.dev>, Meta
 kernel team	 <kernel-team@meta.com>, Linux Memory Management List
 <linux-mm@kvack.org>,  Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>, "open list:CONTROL GROUP - MEMORY RESOURCE
 CONTROLLER (MEMCG)"	 <cgroups@vger.kernel.org>, Andrew Morton
 <akpm@linux-foundation.org>, Joshua Hahn <joshua.hahnjy@gmail.com>, Wei Xu
 <weixugc@google.com>, Yosry Ahmed <yosry@kernel.org>
Date: Sun, 29 Nov 2026 21:40:38 -0500
In-Reply-To: <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
References: 
	<CAKEwX=NXSwSiuY65EV5nqFocMLd6-afsiJfgy_ahB2v_MDmcng@mail.gmail.com>
	 <CAKEwX=O2McF-gyqJT2a8R5q79+QABCPjULrcjC2CC0v8TnXxJw@mail.gmail.com>
	 <CAMgjq7DE4EbeUOrqys1kCjqc8Cte4x+7=T3p0RW_AonRn3_hBA@mail.gmail.com>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspam-User:
X-Rspamd-Queue-Id: 2943418000C
X-Stat-Signature: zcbz38d6yrsh5d9d1r9y9oqa39abiyip
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-3.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796006516-622395
X-HE-Meta: U2FsdGVkX1+n8z93YvBhRzDP7GiXEjwHMNi6mBYLjB/AksoJHQIPRmSHgFZhAPI2747s+rPe5KBJfeWDCcZApklRiCkClQyrw06c+Amhs90bljA869n6Ii4eCwXMpFeixt7J1LTW0vrnUdb6lWPg30Gx7YK0CNhn25damsW8Co1JFRJeLX8sHWS/KXsJanjA4sojjBxQGq/rawkF3LDz0rUUCYnYYE5YFSCqWRqGB7+6YwAeO656eK34KUc925EjpFrUeTdECAYpj6hGdc333kIqb1tAAUiysVgrNtDPcZviHntRy+LqhvhmrxrxXpsCC4I6OHYS7JAfiM5kvTzSuiBpppJ7gP3dYVA8F2JcKS1RnQjCXOOFe4JRuNpwufDjRnXWpf27GmZyh+489OG23JB9qD8E7ei8fWCDvZwdHMwtQEeeYNBb1bV9le5iApnYo4pakwDNtLGOsvIUM73yGAWcWKs0ADS7gNgv89gsGL/ra6Qus+jxJzGT4eOn+P98kLcgPcyd/j3Duoh0CCjhzFA6TbKPE4cJ4HMrkzeHGb7TTI+onx+iUnCcxOaTQuhbbWzvXmXV30sMbaJEqoLyOnyDuzsuZzYOaMzRTIlQmlDM6q5/rqnfnQKmmWy3rJN5qKI6zXja3qvVcLWUPaAfCSJBcOMYVA2ephMgSF7lTepRq7mVXF7s3gadFBIQ38ZwBkxXF4Ja1d0BClwveKWUzGdqLwKVgIIeFUxLdtO2q2RAV2+ZpkxMXyUH3SGbKqEr2vDorj+2NXty1Qi2MgBbqKkrALi8Fq+7mSsFQOdPMHMO4OkSDlYwRMwc3BV5OQ4A5YwP4mFCH16/3IsM22y7lUNqD2SuyZpsnqY1C4E9cvwhpJWecpDnKt3oAANe8NJT499ndjcIn5eJyPsm8/tVw3syeAuy6YVT/z/OLWOpjyUJmjq7cOZryRX3k8UhjRre3zhNrJeIe1nIL76yODV
 0ff5q7mq
 vbExlFioyfP3eycczovgHOT2AVqh2b5B+xTOAckxHaeeVSaHVK2HXAyJYZnwLeGSHCsjrn6L0VgUtPh633lNvcyaxtSFicOYcdC10Kksyr3HkFYOquJBkqNvVB7eVTPdN7DGbPG2dKPtARDI7xO6ZolHOdhZ2gFLGp9n7fyl3whQAg/+p35IqaUqgUqw4qQvfkk9HtGGWKlVKTfz493/0XSQROgdduzldLbYB3VF3KLaVyj3DVjxCTRgbKj9IKNyQncEAIorQ/rNB96XLaltIdnSRCOIjN2513YDrJ4tm1s5VCmlDrST6sv8RbfCBAGLILpMsYqk2WN+L97Z7ilcHveghqcRxVrfepXiGl2vYn/ciSLzv9KRYyUTWebBhHYsJbijkzFxjrga1kahoYIP35BqpMJo23scmQIBL238ga45YhPYvtGfHLRjsDuT/Ko9J36x6Weykoxw8iljYu3Xwk7UQ9nUnSX/0PUKOZxKZWoNmJUqVqJsfE1WPBYwDq6w5RYem
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-11-30 at 00:40 +0800, Kairui Song wrote:
>=20
> For this part, it's a bit tricky, it's the logical / virtual part,
> basically like memsw but without cgroups. We need one host-global
> size
> for the logical footprint, enforced by the OOM killer,=20

Wait, how is a host size limit ...

> In one of our use cases, we give the workload a fixed logical
> footprint, e.g. on a 2G VM with 2G zram, so memset(region, 0xff, 4G)
> will work, memset(region, 0xff, 4G + 2M) will OOM (NOTE, it's not
>=20

... supposed to solve a use case of multiple
lightweight VMs, that should each have their
own limit?

I don't really understand how those two fit
together.

I'm all for making your use case work, but it
feels like this policy should be a different=C2=A0
layer of the system than the swap subsystem.

What am I missing?

--=20
All Rights Reversed.

