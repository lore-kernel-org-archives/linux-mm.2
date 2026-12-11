Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 429C9606A33A
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 15:55:15 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 5D1546B05CD; Fri, 11 Dec 2026 10:55:14 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 582236B05CF; Fri, 11 Dec 2026 10:55:14 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 497C56B05D0; Fri, 11 Dec 2026 10:55:14 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 24D506B05CD
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 10:55:14 -0500 (EST)
Received: from smtpin15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A1DDF40A8F
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:55:13 +0000 (UTC)
X-FDA: 85532151306.15.78FF1B6
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf29.hostedemail.com (Postfix) with ESMTP id AD52012000E
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 15:55:11 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=none;
	spf=pass (imf29.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797004512;
	b=TI2NFMiX4B78tgwzxjCM8jqRDPi4tUArlm3nkbsbLXVhZxk7q+2OL5NbFtkL7IyfyGHAM1
	0Po3zylAlabiUPX5HSELqKB+9xJeU36H93skTt378DsnkjqUY+/f78nsOfWxZLkILeA/Ho
	cXtK2/JptyIWXII7JArvkFnv69fwqV4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797004512;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3ekHMPhW7ZmP8ATM9lZfLXVB2hcs9DZe6GLsjH5h8fg=;
	b=1lC9d57dBbfWkxT8ivRITfxtAlqrxystDPMyKQUq/+XugslqnJjUF9RE9vWg5/6aV527jq
	j5fUgis6KrgTnR+nqF9qq07T7EE5Mykd7BkZfvDsTjfY92oOJepkfJA6DD2SBs1Jon6iRJ
	Hk9+V6bN/nnlNdF2PMUch4yWswl0Wdw=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=none;
	spf=pass (imf29.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id 2C5DF68C7B; Fri, 11 Dec 2026 16:55:07 +0100 (CET)
Date: Fri, 11 Dec 2026 16:55:06 +0100
From: Christoph Hellwig <hch@lst.de>
To: willy@infradead.org, jack@suse.cz
Cc: linux-fsdevel@vger.kernel.org, linux-mm@kvack.org
Subject: Re: what is the correct hugepage dependency for large pagecache
 folios
Message-ID: <20261211155506.GA25169@lst.de>
References: <20261125084300.GA23551@lst.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261125084300.GA23551@lst.de>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: AD52012000E
X-Rspam-User:
X-Stat-Signature: oxxyin78fftcidoid5cn4xoh1q5y1hkw
X-Spam-Status: No, score=-5.5 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797004511-583272
X-HE-Meta: U2FsdGVkX1/Rw+cyNf2shysok92beAs2WFEOE2/8MXkmYcsKEwxtknPWwgnwuGPAYW7A9yT2RRPabYTWzgddP4zCSJu5tNsR2g0PvWZ25Tya6p5DPCZGXP89AFNgWZ/EjafUbcqn9G2rI57Q1wAd8YoD8ofdLChK2/csWmfuBnfMiDICR09zshLV8+JaK0AQS/k8TDZ9bC6T0ByUSJBQ5RiLdGAd8Irfa1wODwaaz0Y3X+eU2jWsTOpQgVrNMYpZW9mkLHaClMOfSxzuRri9ja8ZTEExNJBYxrKwYgvQeaKHdaNNBMSl0Yvo1lGAF07+sptU75AZINhIrEAKi8qJPbxfDfbRJUYEnqugqsMMJilSkrkhVAdGHu1PV2eqLlMGas8C+H99cNoi+m/jxyL7nqqq5CRw1Jeay4NSfbcxzLYO0iulRz2IHWuKytcTGlvMPAlO1UE9uZkvLJye3rEYfD3ecl1q4vmIAsxxuYMknGhbUg6qbk886n4jze1uJBFRqwKInnduBZauqSRZgPd6HYxCCjAlKKTpt5+6CRc5MANAGtjvhlOSh5A+zqLlFsuFbbmjc3xWB/WAzEVzO0H9EcvuyOWZlEIMY+u7X/8uvtT9+c2DmK9KM7OfUGY2awGNZRncwHQEuvGv+weG6yEr+FvzHHjIvb2KhQMUkR+drkQDMc60UZc1CVve0KxhojtTyZJtGH0F8TRxKMH4Dg2UOJr/oSd5enysOevD9YCB1T151hIPcArMNfaFt8q/jgk/xtKjMo0zNZM0lQOir7BCOTHd4OBHmWadGJONP6pIiQVUA01pdvBl5lzLT9bGrUS5jlBB5Q107PTNgpztNKdAiHhj5DcIMiyxjYROmgkKDTItIYPTcYVTxu4Dmr6G4rniNJz79Vxn9Fa+ci4bHhIzzuXmLLYfqYXsUySEkOS7tEf9GwxBZZrIckUdCGy8ivMU/Nlu+wbL/BNltrughCQ
 5k1w5LtR
 lnClVcTJdKD8+IEHsVhjdznWsUZPeyNaVeB/E/kIARE6btdVZ8uHEwJwnpBQKBEwaG+Fnnp5/GtoinvsZqV/DnCWWKJkkQ/M5YTV3RFSGZjlwMtcMMSGwtN3Reg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Any comments?

On Wed, Nov 25, 2026 at 09:43:00AM +0100, Christoph Hellwig wrote:
> Hi all,
> 
> we ran into an interesting cluster of issues with an LLM review for
> the (not upstream submitted yet but public) xraid code.
> 
> The LLM complained that largest_zero_folio might only return a
> PAGE_SIZE zero folio, and this can happen because either:
> 
>  - CONFIG_TRANSPARENT_HUGEPAGE is enabled by has_transparent_hugepage
>    returns false
>  - huge_zero_init can fail to allocate a PMD-sized huge folio even
>    when transparent huge pages are supported and
>    CONFIG_PERSISTENT_HUGE_ZERO_FOLIO is selected
> 
> This boils down to three interesting questions:
> 
>  1) should mapping_max_folio_size_supported check has_transparent_hugepage
>     instead of CONFIG_TRANSPARENT_HUGEPAGE, or do all the required bits
>     for large folios in the page work fine even if there is no hardware
>     support for PMD-level or other mappings?
>  2) should huge_zero_init aim to allocate a large zero folio even
>     when has_transparent_hugepage returns true so that file systems
>     can assume to have a file system-block sized zero folio?
>  3) should we fail to boot if the allocation in huge_zero_init
>     fails?
> 
> Note that only 1) really applies to the current upstream kernel as both
> current users of largest_zero_folio can fall back to building bios
> with multiple segments of zero_page, but for some of my pending code
> that won't be as easy, so if we can't actually reliably get a common
> zero folio of mapping_max_folio_size_supported we might have to allocate
> a duplicate one in fs code.
---end quoted text---

