Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 69623606A327
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f1eY9SNn
Received: by kanga.kvack.org (Postfix)
	id 82ABF6B07F6; Thu, 10 Dec 2026 07:18:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 802BF6B07F7; Thu, 10 Dec 2026 07:18:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6F1F66B07F8; Thu, 10 Dec 2026 07:18:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4E4956B07F6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:18:34 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id D8C55806E3
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:18:33 +0000 (UTC)
X-FDA: 85527976506.23.9D9DF2B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 20A5E100012
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:18:31 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f1eY9SNn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796905112;
	b=Tp/rUyX3V6hBO5cN9W42IH55DnEAu2xSFzHCV2sKw7+UB25xbfsgvqX3MxeAZtk2ltRM6f
	fZCdPcXMjEeK0HR1l6PncOUgVWGrSuBErLWcXMpHDS3KvK5qMJr58qBwusirxe1UIQzREm
	ibz6AbuFA3xmU6b7g6dW4yiC/291g7c=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796905112;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=1z8Ta65W4wWElZpMxD/y96saesrqA6FYGkSveHP2cAc=;
	b=AotyjQpWt0/Z8Ctj/+yoQ6vJdFhKkHED757gU4d8h2vjRX0DXwIWzUoaPVOTOIBJ0i+d5E
	TvzLLjjxXOwUHlCOltArX4dmxHNnrui8nhuys+UZhUUHMYD344wkZkpkwiWIXiSezA8gdG
	9lOIlES61isyjkM0Kese8Pms4TWblTw=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f1eY9SNn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9496C60F48;
	Thu, 10 Dec 2026 12:18:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B24F1F0092B;
	Thu, 10 Dec 2026 12:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796905111;
	bh=1z8Ta65W4wWElZpMxD/y96saesrqA6FYGkSveHP2cAc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=f1eY9SNnWhjI1wwTX5XG11ojLwjEg2QQs1qIoLWaizFg/A+/jna/Zd+ZxHwmjYp8X
	 bxU0pnd/KVzeuuiXbCp8bwBrM6PRV53QQEZx6AllJ94xS3Auc3gOcCbhPmByIgD3fX
	 8zQL/lUpQd+Dimh0MFcsLhcU6/3n5fa/uKpQvlLYmW2NI8q7+OlVZOUWu2YmeqN7wW
	 vYTd9QILZ3Yyybw9axPuaz9FjnpBdNZW2v9/3GRNaJgyNxE0xo3Kcmkcf7L77UyEQm
	 wQzOCmRY1JY+uq/UTzlk2LOe2G4qU8z9blFFIy9YUTsxnR4fxjgXUkAN/rVg86tr1K
	 fUn1ZNaRIz57Q==
Message-ID: <80994f15-c522-4a98-b6bb-17d3c0959eda@kernel.org>
Date: Thu, 10 Dec 2026 13:18:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 4/7] mm/vmemmap-optimization: move folio vmemmap remapping
 helpers
To: Muchun Song <songmuchun@bytedance.com>, Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, Oscar Salvador <osalvador@suse.de>
Cc: Muchun Song <muchun.song@linux.dev>, Lance Yang <lance.yang@linux.dev>,
 Qi Zheng <qi.zheng@linux.dev>, linux-mm@kvack.org
References: <20261209113010.86993-1-songmuchun@bytedance.com>
 <20261209113010.86993-5-songmuchun@bytedance.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261209113010.86993-5-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: r9mdks1uc6oukoycoris3hgowjxp91ha
X-Rspamd-Queue-Id: 20A5E100012
X-HE-Tag: 1796905111-953943
X-HE-Meta: U2FsdGVkX1/r/HdFw9l/7TNgZ/gn/4JDyQS2vX357X8g6IxJLJRif0M0S/FrKdWKXR1gfjMYKpiwX6RqCCbXxLjgJiAR99Wc25Acsh0VS+f3L050gFi9YUoXzIbxb+3w3NeBPD9BBoTdjNCfLZOzwsRhz6sP72FOP3E6oP6yv8KtNUyY8vbqzM3PrhW3DAV6RIW26oniDcD09tq5lxf6fJhYe89biIB/voOpF6linJGBbzmvQtNYDi1VnKzbJ9jx3ap1+gvQUFnxvn2CQjxDOIjvcyC7pJOLxMUR9bNoUPTqEt3P25K9p6L5g8C/MFXWfLXUKfrWHOX9jScET1CYdpLO8H+IYuCH+PEdawXDbT3qlTOSALucgJNqyPVxwDzzsuGrfr8F4Zh+OHwhVmglulbemDIXXmlBCJumATIaq+BIY2B5gtcym5gqms/8naEl63c79ucO/IihL6CAlUquZzB9l4qjWfvHhw84IuItW8+c/Z4juxgSwxSk2neg0tr3pZebBb+JhIc0QnMNUskSn2mibO2B2GMzZISA0aEw4PIzRKkVfjNK35vmWiUq4iYqiEqkN2Zdq0DxlgWx7ZLbzeFLFYPIqScR3qpauKEC544MIcJoesu5Lu9y7Pe/ctwSjOXTJEzDBslAOjt7QqCHpkZNjI9goTWHj4o/FqEtztOWvtfc3CU7Fo58Ls/r1M40cKdcGtSzGU/E4Il/DFZZ+V4gmEzRl7bxEzBi1Z4eC0kZ+B4tc15P5OUJN/842qFHeH5tOJM7W5eNMGMKHPs965CPc/7aNBSG6w0D9InLq/XBTFSMGSpKTFX6SICZVYhtB3VrgDheJ2o1pCHSr5xA3/Zv7NVikk3AR4h0y/YqUSxeWkZWedQ73S2LpJmC7prFU5PeEU2LJjeVqL50X9WSmBWIciWYKBv54VKCzvgh9CTOkjVHD6zqW2LHfDlNXPIls9nU4BKrdGHML3ViKtj
 cp5OZGMJ
 vyPVaYhZHdHeJLBjflNkWAazwBE1tkd4lGpMkowIe0f6p9YON+2Yw0Y3YUcgJkqoWEcI2GXBEhgIOda+418IOphWBXGNQf31A9amEIH98WrCxQowGG824NjDz6Z7UMmRx9W2ASPBi8myMrWGAGx+eupTyxOo2X/LrDn47zcOmT9MYFUpH6F+Cuhb0+5gSb/yJZ0663H3Tdk09aVwo9R0+xJltGJo/dsC06kTLV5dTxeezyhoeenR+gE2Tv522lv/KF1f2W1+uav00Uy8+i67eIRcu+tq/0q08UXwEwSHrfDZPEAX5PoZmvIckfl9OPL9Q8MwzQDhvaR1pKNtRTosx7e9JcuPTiZO2QzZH9f7JPRjKfRi/LOJpTnSUgd2t46xfJRvrEakpHawzQR3/4sGsU6B7lr9lwsWj/QNaNtJyqZSCaP3QvxBf51Wx6hNwxVqcN4vLTBgONmKA3TUskhsGxQ3MNtlewTXVrIaUTRjV0IqtRwI5tA0M9KjXmgXR9hv/UnKWT944L1ii4HvB0SbYqsThzg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 12:30, Muchun Song wrote:
> The vmemmap remap, pteify, optimize and restore helpers operate on
> folio vmemmap ranges rather than HugeTLB policy. Keep these mechanics
> with the common vmemmap optimization code so HugeTLB-specific code only
> owns the enable policy, HugeTLB validation and entry points.
> 
> Move the implementation and its locking interface into the common
> vmemmap optimization source and header.
> 
> No functional change intended.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> ---

Acked-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

