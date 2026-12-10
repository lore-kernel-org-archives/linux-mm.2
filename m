Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E031F606A334
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 09:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=bJaBx7pA
Received: by kanga.kvack.org (Postfix)
	id 136A36B076C; Thu, 10 Dec 2026 04:46:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0E7546B076D; Thu, 10 Dec 2026 04:46:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F3F366B076E; Thu, 10 Dec 2026 04:46:10 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id DC86F6B076C
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 04:46:10 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 724321A0631
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:46:10 +0000 (UTC)
X-FDA: 85527592500.14.7E906A3
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	by imf14.hostedemail.com (Postfix) with ESMTP id 98BC1100010
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 09:46:08 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=bJaBx7pA;
	spf=pass (imf14.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.179 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796895968;
	b=W1Jg3dNMGoapV73vCQfQIw8WO/ON/54I0Fn1Z4x2gxtFVmhRO4xtVV9IWLG+I3+wBtiCSE
	92fTWZpLyDpj7EU54DlFYJX8IEUT603JXOwpkOoAscCby9RmNqr0GzSPniYGLC+VzUktUz
	14WWnCFmaBRPh6w743CjTQDMbYKROVY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796895968;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AS+QcutcraLirWp/eeZP2OXWrCQFlGtz/Tg+95Y9MsA=;
	b=vhawUdshePSGVesIGC6XWWLYVQHoJl1edc/xMCfyQD7fV80TQOoUFIzknSQyqHkBlKojjG
	3/C8IPVvIch0RHuuzAmBugg0l6oqdc2sMbMihkG5gt1S6gqSkd2RrIet9db7Jnxe9zOPM3
	RenSWH5H2pI+43ZIQngJwCsL3GSiquk=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=bJaBx7pA;
	spf=pass (imf14.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.215.179 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce18a820a28so89001a12.3
        for <linux-mm@kvack.org>; Thu, 10 Dec 2026 01:46:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796895967; x=1797500767; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AS+QcutcraLirWp/eeZP2OXWrCQFlGtz/Tg+95Y9MsA=;
        b=bJaBx7pAR+CjQwzfalphE6A8MveMssXUpFYU03rZ2ITv4JDJjUk5wBeDyIAgDmeZXI
         Mv6jKhNmXK10QNflky4FIHDCRjVlK4pBgTjK1hwTCIqHjVfOdBecI6azwWKpaUqmK806
         VGE/+HpKAzEAhhIJPaQEuJENrytcRf6MpRPvg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796895967; x=1797500767;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AS+QcutcraLirWp/eeZP2OXWrCQFlGtz/Tg+95Y9MsA=;
        b=YGkVhH8i+qANAYGLlxWc22kOxG8eju2oedfgzxGHny3Ss7bf2sMYi1sGJ2safNu9g5
         vemLa35Ji48BRRtpRF99YrOa+BgKfS/1QLUNBIISr9IpyOxhmez1MBenaYIbL2ORqkBH
         Jn5M0DUwfbs83LOFP3MLacNj8bZoMk9p0j17sgd1qQaSKsSV3gXuYpgvXNAjvEin0g31
         6dcnWDwTXceUmX6hy+qpJ41MeM1DEaty4l6Xp93q40tt0Lq9MTOok+Dy5zXipi/zApJv
         cU9sVQtquN+97c6+tvRt16D7/JEo8iltpGWIEcezu0INmNDTCRkSngmbct4586YUIdgH
         Yewg==
X-Forwarded-Encrypted: i=1; AL+hErHJcY8P4m4BQfDK59hPeqMXWWnm4EAw3k8BrBh01+XLyU0nxVfpO/pRZ5b/ksCzmPo+Sg/j2Xx36Q==@kvack.org
X-Gm-Message-State: APuU4Z99v7hiwjRvJCfKDJHegsVAXfAA7l4+hL3s7BkbMLPiqqfVYwX7
	KTWn9ubPLqPc5Hj+xkRg9QBFaVuFItrsLulUaWJO+sFCZ7pnmEXsDhnHaa3qECxYFQ==
X-Gm-Gg: AZFdTZeYEwZNnlcr7xWTkyJk8sQ8Mr3Lna9rNy3/bjGJHmlY/hoYLNX44ybIFSyO/kw
	E4MV16N4FAnClTfMIJ4c8AIV74wIbDcJdRhv6RMV++7ebIfCHcYZa3iSivZEG43KT2lSSZ50L9U
	E4ySUP5mlW0gTOoJowuVkaifhpXK2TIHkts9kk8WMtkieVVnpfpA0dRzgruLOSWhUjK78j6nJRd
	RL7a6U+TbgChvL2NNh8NiX+0LneOWbwsU4A//h8Hb2iFvqju2fmbF1CTIoe3etxjvXVWobdcLxC
	SKyhVNGEOV16XYsV5lKtw+5SDknNcr3oIJzgbKBC4U7y+W2aplXghQ13TCdW5Gw37BHUxhgm7Nk
	EisboUe+nhsLDStLtjhuV9mBcaHB6xexYSTS9WA5E15DgB9bidxioxEb7VbYwY4JwMZQPfNi/sF
	j72E5Jm2RH0CZUQC35bXMr5uayQDIr4AU1phokcyYVOYBgZ4Hta4KtYE2w1MW1pXhHmOQXSzF9B
	yz8TNpw/phZ3EdV+J4f8hxYf/RqWf2f7FMdAEOIIhM+mHPoy/J0CBiGUVWe4GHnyh6gALdsEThV
	sGBAwllFQg1MaYlGiUoxD3khFK6RSA6t9iDRF8Y/E6gzpACsMzleNiziCw3p3vkTVhn//Q==
X-Received: by 2002:a05:6a20:a8b0:b0:41d:ebe3:fe68 with SMTP id adf61e73a8af0-41debe402bemr1383287637.32.1796895967287;
        Thu, 10 Dec 2026 01:46:07 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:663e:40c4:ebf5:bc47])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474f4casm3161911a12.25.2026.12.10.01.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 01:46:06 -0800 (PST)
Date: Thu, 10 Dec 2026 18:46:02 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: sashiko-reviews@lists.linux.dev
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Yosry Ahmed <yosry@kernel.org>, Nhat Pham <nphamcs@gmail.com>, 
	Barry Song <baohua@kernel.org>, Brian Geffon <bgeffon@google.com>, 
	Minchan Kim <minchan@kernel.org>, Richard Chang <richardycc@google.com>, 
	Johannes Weiner <hannes@cmpxchg.org>, Chengming Zhou <chengming.zhou@linux.dev>, 
	Xueyuan Chen <xueyuan.chen21@gmail.com>, Xueyuan Chen <xueyuan.chen@vivo.com>, 
	Nanzhe Zhao <nzzhao@126.com>, Chris Wiseman <chriswiseman@google.com>, linux-mm@kvack.org
Subject: Re: [RFC PATCH v4 1/5] mm/zsmalloc: remove shrinker
Message-ID: <axp0qmwDT1f3E3vt@google.com>
References: <20261209064551.1637354-1-senozhatsky@chromium.org>
 <20261209064551.1637354-2-senozhatsky@chromium.org>
 <sashiko-outbox-260335@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-260335@kernel.org>
X-Stat-Signature: 164gywx6hz1d4jcmy6bxxafxmeasftdm
X-Rspam-User:
X-Rspamd-Queue-Id: 98BC1100010
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-8.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796895968-496747
X-HE-Meta: U2FsdGVkX1/FX3lVxfOGXmX3qMOK2mFnUHCBqSrJp0kELzidbcrlC6zMeeAPfNIvM2HzTMuM6F0NkFHR15eX+JBGjnurQxLpnS5If15RAorq9D9D5hr2mFSvzO2pVNQeCRQTXETb1a9fSbBqveQ647ujm6G0iHe0gNcgzGuFu/UEYN8XAUS0HoZxxPBmTteBtHeCC5+0UF6pji1nichBsZpO2XiiRj2WEyoLSmKXnL0xJZ912LVF+OjMW85NXq81+8vXqzSy1HUxreWdUft+R0Kq5yoIXCVqpvHk+TjtbSG6KKz1vfOs7uULlYyoLXBc96oNOX+IqakaJ/ZrTcZgGNbIwunx0lmhKJJ82Re7YORsvpNt3WHE3N3zrZgM4kCCutLUFZ8GlM6UeaU00I2ST5AngamIrvqmIwGFOcrM8UUPIDLYTEYeZTmAmkagP72S2LbWIvBbzlapjkbZ2jGP3Vcd6qICEXwyLMNDNbkxH6D4Xkz2wcxd9hZZIetn9DnUqaJXRUzBhnx1v7UUls0bQFOg0tAsoViEL2B68q4hV53kDlRNr3Vzp6j6jIAmJ62t8LglCfcTNb49VYxi1f/MzwjQ27Ve27rnV0sLy6uXdLJ9mcqnYod8bCre9o4KHWrSfZK5OqhT6MOfEyCSpeh/uFkvhvD8ZmixUcpY4I325kAX/ddS/rkq/403/NdXw8hUOLxRXCIhNGHYpFWsTIzHoOY9LenpWTS5ZUWqwTZF2T2/5Z7p6zfU8qWH4o5LrwDMm1Ke4uQi8oI1CcZ17fpso1GocSEJ/LFLjdoABbFukRIVDej7o4DsMwaWRJd1hWUl/aVc4/Xyu0a8SuZC9saPfFQn97iuQRH8Sy7rDX1r4GxzqjylaRkHEKaGcMwC36K8hj+4OU5CPbBk7e1PiIGFBdtn0HDoRzPfqA4+kMbYDmtFrbk8Nzre4x8C0NpOwWAcqFtNNoWvGkkkq65cKM8
 C1h1Nrft
 Fv+jtalzLgyO4GPvmMosIJLTb7s31H34lvQHWxpslsb3uw8evnVh+2BWHcsqW9MRT5cbcaJB6IappBE8odStd+OjV5LNV4vQFc/io1JMumMxt1R27NuBsGKgvH0jh8qxSZD8gwZwoEZViF0tsPqK++BGBsWb8mlUIEL/dakAOimDXr64ifXJP+AKaIRzUOZjBp4NWlacAlk+wKb3rEEXyVWIman3uYcU57tPKuRJeaMi+yXw1gUZWWZPSlhtDOyo+TDxpuWReeATQwakM28WfgWEuFVf8ilZGi6WfaxbmqLpKKXh9W316KO6lvyfdbKzQFtkmlIhY5MWeCcPc0YrebEP5mATdWqUXOGrfhwb21irW21Olfbk4KiVNVLRhX+eUndE+V1APOT6c4BnOWTQfnwkcUySmvFtJmU64Ni1dp+A1k/+3HEolHmLGrDb6cMwlDPPqzvbQC+etDWOyUF2PknMBSaVvJVUATYUpx4vEuZZsGHrkCDSq34QeGmpmi86N1RtmyTgQDGgi2tE5DlHiXFVrD+fZBWsa3q0nrLsub27UDDOKpdNoM8FLcgX+gOC9qvtN3YVlmvlw9ABJQ20D82lwl35jeX+WspjLBvgnGKN8xSiNtUdRQi7kNoAfFE67m4jGL2jlwzGaX8G1BuQVCbkuIhE5h9g3NLDDuWSdM4vX5vktnWY2dpqtfw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/10 06:46), sashiko-bot@kernel.org wrote:
> > diff --git a/mm/zsmalloc.c b/mm/zsmalloc.c
> > index f263bd2b8d468..17ef924f748bd 100644
> > --- a/mm/zsmalloc.c
> > +++ b/mm/zsmalloc.c
> 
> [ ... ]
> 
> > @@ -270,17 +269,12 @@ struct link_free {
> >  static struct kmem_cache *zspage_cachep;
> >  
> >  struct zs_pool {
> > -	const char *name;
> > -
> >  	struct size_class *size_class[ZS_SIZE_CLASSES];
> >  
> >  	atomic_long_t pages_allocated;
> 
> [Severity: Medium]
> Does removing pool->name introduce cacheline false sharing between
> pages_allocated and size_class[]?

Brah stahp...

