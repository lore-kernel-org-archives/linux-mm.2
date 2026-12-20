Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C6DA9606A68C
	for <linux-mm@archiver.kernel.org>; Sun, 20 Dec 2026 10:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vzkKy5E+
Received: by kanga.kvack.org (Postfix)
	id 8AD2A6B00EF; Sun, 20 Dec 2026 05:29:26 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 85ED06B05B0; Sun, 20 Dec 2026 05:29:26 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74D2E6B05B3; Sun, 20 Dec 2026 05:29:26 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 4C7C46B00EF
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 05:29:26 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C46291C4C41
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:29:25 +0000 (UTC)
X-FDA: 85563989490.08.66A1473
Received: from mta1.migadu.com (out-208.mta1.migadu.com [95.215.58.208])
	by imf06.hostedemail.com (Postfix) with ESMTP id B3816180005
	for <linux-mm@kvack.org>; Sun, 20 Dec 2026 10:29:23 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=vzkKy5E+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.208 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797762564;
	b=FHsnMNFJFnq4wL5ASPY/oPS/1ugx04N0pqi90usIbBthnKouU5/LH6aa4e5WCdE+Rt3FMy
	nrch2Fii2MAE8iXIsoAc1JJAE3v982RiYEBNxS+avN/ZU7DpFE2TQIqSZQvLGhveNvpzlX
	9pEubMxN1TKlnVSH4JATs5zNeOIzn94=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797762564;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Oc6AcrXQv9hhQcFjfq+8jpHWUTBIeHiMbp/V/H+X1qc=;
	b=WqdceKQAEK9AAV79fdVPpbcFGVb8v9AD4vidIhqMBq78s71ynSFU1wHhrxykid3ieobam0
	K2NtBz2fMFarSks5J6fixMUY8DhsljM3wBjjpgIJMd9faO/mw0VPP/PPdfCTFmr5AJSkCr
	dw83bKWo10kZjV1YC6W40qlruvBdrBU=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=vzkKy5E+;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf06.hostedemail.com: domain of ridong.chen@linux.dev designates 95.215.58.208 as permitted sender) smtp.mailfrom=ridong.chen@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=fJ9+mLvB5hkf7JscA5AgoBgplhajwvMqftin71Geu8w=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797762561; v=1; x=1798367361;
 b=vzkKy5E+VmA8xCOVVXuuoUo7C49NvyQGFakZ2coRjLaw4sgBWUDchkcg02vPu3rc3jC1QG5V
 doKYjBfCaPea5US7+4MGoi/puWd3r+cvnRkN5QU0o/uMQPJ4IF1bb9vUkmLszgZgeOsu1VhOE/I
 kA5EfP81iGw0xmKJEG2YxDNE=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id d2501ba63a2c3c7e;
	Sun, 20 Dec 2026 10:29:21 +0000
X-Mizu-Trace-ID: d2501ba63a2c3c7e
X-Migadu-Flow: FLOW_OUT
Message-ID: <2816793f-104f-4366-9fab-7cdc82941781@linux.dev>
Date: Sun, 20 Dec 2026 18:29:11 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/mglru: clear the idle flag on folio accesses
To: Aveline Noir <jm5905938@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Axel Rasmussen <axelrasmussen@google.com>, Barry Song
 <baohua@kernel.org>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Baoquan He <baoquan.he@linux.dev>, Brian Geffon <bgeffon@google.com>,
 damon@lists.linux.dev, David Hildenbrand <david@kernel.org>,
 Johannes Weiner <hannes@cmpxchg.org>,
 "Jan Alexander Steffens (heftig)" <heftig@archlinux.org>,
 Kairui Song <kasong@tencent.com>, "Liam R. Howlett" <liam@infradead.org>,
 Lian Wang <lianux.mm@gmail.com>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, Michal Hocko <mhocko@kernel.org>,
 Michal Hocko <mhocko@suse.com>,
 Oleksandr Natalenko <oleksandr@natalenko.name>, Qi Zheng
 <qi.zheng@linux.dev>, Mike Rapoport <rppt@kernel.org>,
 Kairui Song <ryncsn@gmail.com>, sashiko-bot@kernel.org,
 sashiko-reviews@lists.linux.dev, Shakeel Butt <shakeel.butt@linux.dev>,
 SJ Park <sj@kernel.org>, Steven Barrett <steven@liquorix.net>,
 Suleiman Souhlal <suleiman@google.com>, Vlastimil Babka <vbabka@kernel.org>,
 Wei Xu <weixugc@google.com>, Yuanchu Xie <yuanchu@google.com>,
 Yu Zhao <yuzhao@google.com>
References: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
From: Ridong Chen <ridong.chen@linux.dev>
In-Reply-To: <20261219-mm-mglru-clear-idle-v2-1-a582530ed932@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: dw9mo3fdrro1g479uhxpyj1joefjwftu
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: B3816180005
X-Rspamd-Server: rspam07
X-HE-Tag: 1797762563-159839
X-HE-Meta: U2FsdGVkX18RZnr5UTEE6RAMcnHuoPqVKH8GLYSj18E05EA2/UKYurBNFipKn+Ug/n0OoMJf+uXtz2ZQJwm0YozvYR9WSk701AHb2PIUQ7UewK1l9txlhK3UI0ct2KMbO4LPVgxMNZAymJthTI71LeJQE+v3Vl3J9BJYP53SMi/30JTz4Scm/tztAa8yMUg/3mRZVocKhcL1dkyLzCsbT/IJt+PjaPn4664DBXURc+Otakq6vVQRKZLmyvnuUkYI1GTbgkTXJS5MLGBui2ehREdHBoBYFd464s5RHwx0znvDB3RGnBXIsKfBG1Aq5gBl5aTmpxZcHzB6nG8ogNqIY12hFgXj4jOj+wI2kajK6ePeICZWJ0TRuDFGfHEM5jNJj++pZE+m7eUj0IGD0VRmhxyK1xdCFovWFDJG/d0eePIGUqu7qaAobKdt49ZjjSdTQcLK7JJWL59ClJblq9p+9m/06Wp+wuZG5Td/bMCgLYrDugDT3a83NDI+yCarXpMPl87jsJTcXhlaAlkwHCD8n+KmH2fnhNVw+X4Z4NekDvnph30oqJmcYe4annquuBbzJQNiuKi9keo/5vTmhTNlODp7hYmBhV1PMGNwzF/otoavSyIjJrLFXk0ptWDCa+ffAA/Q0MzAAb6cNVno8w6jQvIdh/duISb4GtA5F4INFBFYgHUbK/hme5KYC8ZDVJ3CU93EI1sKQWjg88UpWEnZ5Fjnvb624X8o0LhP2YOsNufjoiu8P29WeEDC08nNUhxLw9zjPbR7VyrXSbi1+yT8sqOjHUC6P6s05Qfy8v/paD6c4SQ4tnNYYczpe91FlWIml692DmprJt8TjivX4qYQthtWwj1xnOWzr3BAdqez+CnBuB74UW7NaO7mGIHI3Jez8ZFaljYCQS4Xt7JG9o4BwyzFcaKgSbxUDeZsb2dANRZ7Qk0JgJlJue5tC17P6DcV8AMLJPWXYgMDp4MwXC6
 QxFVxVgx
 Av49olrQ/A6dD5PNGTkI87ZfeNZvyxIdn8g7myqZ0DolO0P4pEszDDjbknfUKnkOxCjaYDauTCJnKk1i7BkMD1XhvkNnDPjC9PJs85Go+pL5v4IsqelEPZmcV7HO7Nm0SPGXZY4xSwm6mfdbjlNH96Ulc/pRcxyX0aXRMs5Z0FsnTSki0LfqhqGTzpXOEQF2qD5vJ8n5F4n8kcjxath0lS42UNjVVi2oiz6u0B4BBVpiqT4CJrIQ1GbLqvnNKTB3WKPr3rJ/fHmICdqVEo3uQ7jz/Ztio4iqoPcZQQXsF7Z1GyZ3YdYJX+2GY9UqD2tu54AcPGZrbqP6DyaEwbxFXuF5G8VWZ1H4vO+YpxMuJ6ghRVwy44hMIhHW2/8eM3Cgbz1FbtIngV4oZ9dYpNfmq3Oa1NVfO3pLmxRMKscCbsfa/6YVYq39CuHFAmsZmy1d1PMgDqSqFtTvDpdGd8Oeb9HQKew/PkE7nr8030O2F58ct1/hnPVGBMTg49mqB5a9qrMumt/KWrNasT1pQCaBUVXliY1SXWxcSWKGDtjcqcZhR30VP5ziiyg0YlcYwKmeaWEM8Ra0oSzOzMCRum29S5NJVUA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/19/2026 6:10 PM, Aveline Noir wrote:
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

Nit: ac35a4902374 only covers the folio_mark_accessed() part. The
look-around and the page table walker were added later by
018ee47f1489 ("mm: multi-gen LRU: exploit locality in rmap") and
bd74fdaea146 ("mm: multi-gen LRU: support page table walks"). Maybe
add Fixes tags for them as well?
-- 
Best regards
Ridong


