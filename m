Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D1180606A339
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 13:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6gyxcjU
Received: by kanga.kvack.org (Postfix)
	id F38C46B05B2; Fri,  4 Dec 2026 08:57:19 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F11236B05B3; Fri,  4 Dec 2026 08:57:19 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E27676B05B4; Fri,  4 Dec 2026 08:57:19 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id C74B76B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:57:19 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 4EA12120416
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:57:19 +0000 (UTC)
X-FDA: 85506452598.01.4847F74
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id B5F6F180004
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 13:57:17 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M6gyxcjU;
	spf=pass (imf24.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796392637;
	b=1CB95MLAb01gd0hATmeABPCoW5gDTbH3rSdNUsX3lHMheW17SDW4cT10Rq+aFeITvXwa+4
	nc6O7BvinZC5Nj+GrhvPxQae2vL2a6Pv7q3atdeIitVVe1fTI23Gw7MU8L1pvqzgtnvA2l
	qKwZgPiNICv8GT48hkEHvNw6ieuhtJQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796392637;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Hjz0bHc9Jo6nADWbfZ4WJTL9wuxTdDPZwe0zsxKJUgE=;
	b=wIyOBVWd/6rD4PS/Pvk+d9pK32KHkuSxQCN4bBwby26IfVsRBw/SNX6/MYIZNARjUl2Ia/
	0RQxT1DWcKqB0etu+VwP6LYuWu82mwqxPRvkJS39kDC3V7P9RzmFioRpqY3LF7Ju5/tkgt
	kveWFi9Riok9J9EVlwibd6j6H89uXAk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M6gyxcjU;
	spf=pass (imf24.hostedemail.com: domain of a.hindborg@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=a.hindborg@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4821D6183C;
	Fri,  4 Dec 2026 13:57:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B225E1F000CE;
	Fri,  4 Dec 2026 13:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796392637;
	bh=Hjz0bHc9Jo6nADWbfZ4WJTL9wuxTdDPZwe0zsxKJUgE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=M6gyxcjUd3mdv6ziiTfUe0qEC9hqwBVqu6ClRbEy9y0m5yL61JH+H86b+psFG3BgD
	 piVJ6Mu06ZxKjsqFG2PB1DumsbO+3ris4k45R3lAlVn4RiLnwta1qzmhbLwNHbaqRi
	 j9fcnVpR9Y4Cfy4MTyQ2lST6OCvYhcJxNaV6TDhxS0E0DdRi/jz3kppqlxnMYHWoha
	 enQaEClXeWesleQOGlesdDgDc4uCNvlGBVWC6IFf1GO7IpaRxVCxAy46zikeIg/UQ/
	 sWcD/Y7CHExykR6EPYi9PrY74cc1rVVEMppqY4r2Dn8+d+sUkIuH3O6Wkm1XC/rc/n
	 ztxiYczxyH54g==
From: Andreas Hindborg <a.hindborg@kernel.org>
To: Vitaly Wool <vitaly.wool@konsulko.se>, Jens Axboe <axboe@kernel.dk>
Cc: Boqun Feng <boqun@kernel.org>, Miguel Ojeda <ojeda@kernel.org>, Gary Guo
 <gary@garyguo.net>, =?utf-8?Q?Bj=C3=B6rn?= Roy Baron
 <bjorn3_gh@protonmail.com>, Benno
 Lossin <lossin@kernel.org>, Alice
 Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, Danilo
 Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>,
 Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot
 <acourbot@nvidia.com>, Onur =?utf-8?Q?=C3=96zkan?= <work@onurozkan.dev>,
 Lorenzo Stoakes
 <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 linux-block@vger.kernel.org, rust-for-linux@vger.kernel.org,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, Igor Belousov
 <igor.b@beldev.am>, Vitaly
 Wool <vitaly.wool@konsulko.se>
Subject: Re: [PATCH v3 2/3] block: rust: add `discard_granularity` option to
 `GenDiskBuilder`
In-Reply-To: <20261204114322.243697-1-vitaly.wool@konsulko.se>
References: <FHA1L3XkvQpys1jd3WBYnIx90PNsNAh2SZg5MiiQpj31c5Agu7964PMowq_wrj8ztMcjmpv5E2VYjsx_RK-XVA==@protonmail.internalid>
 <20261204114322.243697-1-vitaly.wool@konsulko.se>
Date: Fri, 04 Dec 2026 14:57:07 +0100
Message-ID: <87tskt5eto.fsf@t14s.mail-host-address-is-not-set>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: 3tqb797qk3zt8jfr8xmyr6txez3w6o3x
X-Rspam-User:
X-Rspamd-Queue-Id: B5F6F180004
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796392637-81676
X-HE-Meta: U2FsdGVkX1/1KefjS2wnwjZT/MQMoIDBs/eqLPRBRciEWpW4JKzBbYAlO7RIUmFSFjecNElK+DsJQNluGFR0SFbEJOjYdT/QM6XGrlZ5xX9XdSLCs0Wxmw6Vy/1R3s2ScQRMqjw0sqZdJw0a3ao6vNepzvxkXWuYEDILOoQBzffKoywXIjZLvNTBF22gZh6BQeiDBuMjPRNm1KgEVzBvbtEzeWui1iXuC4JAJM6OWSkVr20f1sz0OL6pzWycI8NZIM1NKgTvCl37CF3oB+F/437aAzgHVS0AtvKtoYh9SFxgy3TGRENB/BaPt7hY01QavCMPplRQ/FR6qVmkFf6wJWaJA6EH9N2/QI8eUO0tAsOTk9FNG14TxMOfRWj7zyeqLiIVv/A2Z50/6g8LrCf6o4845reRRE8C6zVRj0t8YSKjd47vkfcO5hGSIQRAQBABh/fzeI7EOqzVjhsJnX4ltPQeqSWCzv7gs8FkPs3prpSZvdaq54N/x+4kA6tY3RVcMOCwrTO5q5nViHMo9es6yclNoyd/1QWOq12ci2y+sxbBvG5HkGim+QU5vn+b/t6gF+GDPP952TgNd5Vx35O7+3BpQW81WUzXMf4/YY/YhlhtDYvn4ajA97s/FTDn+dsI1xASzsDGvAVBR4aiSspWXBrgO38KvWJDCoMtiCqo/VQo8D2gz38+w6NkA61w+TEhsUqe/IQUxm4Qf7m4/eOHIeSF2JVYQlMQfqL9lUvPFtmJDCOFR0S7CcEXd+A8T8Jux50iWPnZtkowOi39/taEhQWQO7MePNe3wJfXy+nZ1nEJnCqigHiTr5sYpftUCS84+qU1sgG7gRU597p86Fk8cjB94+QZF8eZwSmLSK6kt+rTROKQsR+r1hIz+0indCcEtoFbzofjsoFPjP3ujoyyCAFQI6zFf+1M6z205YSOFMLmkMyH/Qlp6tdc1eBpOIlFBFpFUKP1FO25Rom3OQg
 DXj91Zi2
 QFhc0hcLYyZhaCopadz3Fl3TP9byPnm6BR5EgFOlGsmcxl1Gpz19LtZN2zoZmQNHBEixEWsUw0CMuSruRAzzWcnyy8cWKxPIKhXUWrVHyhn8JuGjBb1/H3PEN84VBSZHF0YT4SW/2pZT4xpxXk2S3qGJsXhAhWhcNzo2qhEcgWwY6FbfgJ14/GTUTGaJ4lUyJgk+b4WTofxXCq4LLescWYdYY4rQnUkjMV4kcMdBULspW6gpl/3jn3f54TmuQXtu4iMuUDQA4NZiRXM3H04JoCNszEnuEIO8di/wmQNSXZqaeIUXPmW311Ro9IAn9TZKx9N8vu6zZjVw/UOoYIgmsiPtGV+bPzFrOmzt0x1VzlRVcbnbTYgW9cOxN+4in74N6Wu9MMSieJLngIYwr17K6krLMGM2FNYNl6jYueQedtpZk6W1/cFNkEDS35nAUjuRiWgwDIAXrpS8iaagEW2aefHekIRvAK9YtWn1x
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

"Vitaly Wool" <vitaly.wool@konsulko.se> writes:

> From: Igor Belousov <igor.b@beldev.am>
>
> Allow Rust block drivers to set the discard granularity of their disks.
> It defaults to the physical block size, which is too small for drivers
> that can only deallocate larger units: the block layer splits discards
> larger than the maximum discard size at multiples of the granularity,
> so with a granularity smaller than the driver's unit, a split can fall
> in the middle of a unit that neither part then covers in full.
>
> Signed-off-by: Igor Belousov <igor.b@beldev.am>
> Signed-off-by: Vitaly Wool <vitaly.wool@konsulko.se>

Seems I got it anyway, it is just missing the In-reply-to header or something.


