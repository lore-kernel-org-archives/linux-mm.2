Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3C5B606A33B
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 09:53:28 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 9E8146B05B5; Thu,  3 Dec 2026 04:53:27 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 997E46B05B6; Thu,  3 Dec 2026 04:53:27 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 887136B05BA; Thu,  3 Dec 2026 04:53:27 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 660156B05B5
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 04:53:27 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5D261160528
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:53:26 +0000 (UTC)
X-FDA: 85502209212.19.C4881FA
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf27.hostedemail.com (Postfix) with ESMTP id 8BE7A4000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 09:53:24 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=none;
	spf=pass (imf27.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796291604;
	b=3p7t4fbP+SAaY6F6aPtXUkb4zWJJS+t0r4se2rZi9n2gRVtHt03TDOb+rWbi8MVdBt3CIR
	GU6UTHSXlF3kiHWTBas+ByxD2qa7EW+hM9XUdZkNKh6bZRrJjjwyLlbxS/xwTxy20C4nn+
	Bh2ZdSj7sQmh4c9lUW9lusnMRqK1x7g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796291604;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=M7NmYC/Iylm9myghHwqILim55SAUt9QrM+UZYk0eJlw=;
	b=VFGwHiswrCu7jz+Mc+Hn4LIAMqNtKCL0jsBCBT1QckSMDMwk6Ziv0mLSJSBoN+HZdRLs47
	LeZLQUgYGtQlHPfFTTpyw+ftMiiPwBSjN8EnS70f5qaMVQ0iHVVHTs9uDq/Q75LEa52bwB
	jeYkcBEEidFx0nlM3iqcvZsz7Wu/T6o=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=none;
	spf=pass (imf27.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de;
	dmarc=pass (policy=none) header.from=lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id B391B68C7B; Thu,  3 Dec 2026 10:53:19 +0100 (CET)
Date: Thu, 3 Dec 2026 10:53:19 +0100
From: Christoph Hellwig <hch@lst.de>
To: Naman Jain <namjain@linux.microsoft.com>
Cc: david@kernel.org, axboe@kernel.dk, akpm@linux-foundation.org,
	viro@zeniv.linux.org.uk, osalvador@suse.de, logang@deltatee.com,
	leon@kernel.org, kbusch@kernel.org, ssengar@linux.microsoft.com,
	linux-block@vger.kernel.org, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] iov_iter: Allow DMA-compatible device pages in bvec
 extraction
Message-ID: <20261203095319.GB5091@lst.de>
References: <20261203084315.3776182-1-namjain@linux.microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203084315.3776182-1-namjain@linux.microsoft.com>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspamd-Server: rspam08
X-Rspam-User:
X-Spam-Status: No, score=-10.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: emzccrnphnzncs6zsfxi7e1bd6uwgcp9
X-Rspamd-Queue-Id: 8BE7A4000E
X-HE-Tag: 1796291604-994914
X-HE-Meta: U2FsdGVkX1/w6gtoq/Xw8POw3b8rhv6YHlbnhImyFYlQ9hKWfX2NxhSPg1g4BHfdy3pXCmF+rwwBm2XW0rCp9WM+T6fNOWnrdjC6ZBqFIMZECd2rr+nQRjJCCJ5STqhaQts0TJQfXxGA/fxdzfESf2X5rVqZJefgZnn3qVSHoJnzcbKrr2lu63lj2YeGh9v/trvZUwn5BMMFEx1qBd5mb1Ocjaf6iNi6QXhvSNpQ4z1lCQR9DgWkLaydicJ4F6D8PLXx2c0Izus4lNv3i7bZAH1Ob6NTsdlXmm+/n5ibs16T8QcaouvjObDqPzt9XPgq4i5D1OI4EOijN1eQsNiHY6YsxfUHpk3kI3Vw2lEYedLfqPH4vzhxzyhXFqZtE1gFEEQD2artqRZul2jyLPB1dAhe5TNbmOHHNJFJ5TrZsByM38WVI92W3VFVBYblAmE3cODBLqQDB3LvU38dq2JY7m3paqZGPgxbXio4PVF0rqA7dAxgNBUE6fSr9Cz6xk6FsRWLvUNhpzN3M+nU35uxlCBl+3CqatLoS+BlASAQttJ+KwuPSlSpreE4YuurWLdqheYpLfeE84800JzEvXXT5K1FMk6GrQ1kArD33VMzaKB5C7NgAE8LbkVmI44Qt53zgToTNBtLbrHEwUn8KFyC3T6yEDphCtIfdTc0y/TEj06H8Oe1M3Kw5OaXikr0nXJqRNPcuw8gDkMtjSFfr24Mw7c1fnrDgrxldAHP6kMiS6V/bt6NRArEuU5R4b1UArwNT44AgXdU39QEDu5ib2DudSZSCbH7oypmXgO1v2D1u1kEGkfx5pEtGO9I6mY9qvQ8NWyjptTXC5dzoRwAhvrTfMt5WGVd0ldW8QA9YSz4wsQUp66EWzF0u2ymJC0xAYJihmipzjKsNUu59NC/WZJosDOsE2Ugr/mVms7e06etVVBfrso4GBecoVCnfgJCQeFx9MErx3JbCixEEfztHae
 OC2ufZqN
 /o0tPLCTsQl0XfhKJbRmOSGIYKgmyrrNXzFYBhXmu+XSNJy6Tyb4yOXNrKb/ztLWGOwztELFTyWp8AfAeVyUUU/DszEd6y5BCGPx3hOjZ7i8PBwkjv4jYl9c+iaofjGrCl3bqpHr0fDHfCEP7G9p9zk46ErTeYPAP/Qe82sR5Lpiq5M6zF2wonVhiNrirNzzPKEX5pPCBocb0svadu1BC0pcwXY0HWDuyYqBttHUYFlb84BQBvzW4x8c9aZWn5OPsugSwUQ1Gl4tpOoCyEiSnfcf8O1zoCon2nXv6/d1fa2j5rwHx39IWOpkWJgq81O79P/Q8fj0ib+Bl9Xi+FdjzitP7B5JkZqGrx8waSoMZEcSDjDPRurm/VPIhRJF32zARbXgmS8pmJ6j11ioatUqJkRrViA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Looks good:

Reviewed-by: Christoph Hellwig <hch@lst.de>


