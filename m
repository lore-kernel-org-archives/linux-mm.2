Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E12FD606A329
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 13:17:08 +0000 (UTC)
Received: by kanga.kvack.org (Postfix)
	id 0DDE06B05B5; Mon, 30 Nov 2026 08:17:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B5A76B05BA; Mon, 30 Nov 2026 08:17:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F0D356B05BF; Mon, 30 Nov 2026 08:17:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id D37526B05B5
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 08:17:07 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 788C5160A37
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:17:07 +0000 (UTC)
X-FDA: 85491836094.14.B926E96
Received: from verein.lst.de (verein.lst.de [213.95.11.211])
	by imf22.hostedemail.com (Postfix) with ESMTP id A314FC0012
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 13:17:05 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf22.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796044626;
	b=iqznbNpSqRsi1j5EKVMRxpXxccM7n6ez/TVpcwwjU8yZKRSSWgU6Q1BYhfC8rKDP8Fcx0q
	QE1Q6e0j8nO81k9bFRLysRGEYCngsBLS+KFiS3auaUwZHvbzl2Yk7IXSDPRkVfxFWQaOwo
	Qn+RY9fhYFNugalKCS9fHbeCRfgHwQk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796044626;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BwZbjDZn+JkIJF5fTMjbGubNvlFI/mztikVBS/JINBY=;
	b=YeooQDWZzy10oNpd5NUfeI9of+uTPhJEyd7R5RYzB7TiASOeYiBjmKmkJUOYYOgjmzgyvE
	KfC8MD5kS5/UgCDOauQcto65gCaeN9+fsDDGFijwROK6cNdfvB+phsdSW2Apulc8hUmDU4
	cXyTvsojW3BB6OkTyDH2Nu8Nka/9mY8=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=none;
	dmarc=pass (policy=none) header.from=lst.de;
	spf=pass (imf22.hostedemail.com: domain of hch@lst.de designates 213.95.11.211 as permitted sender) smtp.mailfrom=hch@lst.de
Received: by verein.lst.de (Postfix, from userid 2407)
	id EDBFD68BFE; Mon, 30 Nov 2026 14:16:58 +0100 (CET)
Date: Mon, 30 Nov 2026 14:16:58 +0100
From: Christoph Hellwig <hch@lst.de>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Naman Jain <namjain@linux.microsoft.com>,
	Christoph Hellwig <hch@lst.de>, Jens Axboe <axboe@kernel.dk>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Oscar Salvador <osalvador@suse.de>,
	Logan Gunthorpe <logang@deltatee.com>,
	Leon Romanovsky <leon@kernel.org>, Keith Busch <kbusch@kernel.org>,
	linux-block@vger.kernel.org, linux-mm@kvack.org,
	linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] iov_iter: Fix direct I/O across compatible device
 pgmaps
Message-ID: <20261130131657.GC29203@lst.de>
References: <20261126053433.88531-1-namjain@linux.microsoft.com> <5cc60faa-002c-4c96-97e3-46d3002718c9@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <5cc60faa-002c-4c96-97e3-46d3002718c9@kernel.org>
User-Agent: Mutt/1.5.17 (2007-11-01)
X-Rspam-User:
X-Stat-Signature: 1zb9uhefm1f9rerkmc5rwjdp5z5trepz
X-Rspamd-Queue-Id: A314FC0012
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-5.3 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796044625-612764
X-HE-Meta: U2FsdGVkX1+Jj8iAT4elDHpxP65P7fyhDxIq/MeH2BjCRNHtI6duy8VoFggGx008fhq3Lm5wU9eb5kgXYZ1XsDWRbagp9cITAWEg10RjtwUJGGn0UUXMt4dET19poTuo3Pr2pFpRkXRMetSwbg/RSLNSlq8dK8kvXzBRU4hT8aBA83vBOQw9AzEp8BbwlrC1RvUDAnFb/7ntU1YDcfCnURmZUZR/vHSc8y9f2AAZv2vFMGNI1CeXf545ogQj9v6tHWJ8lfBC5Ih0n737cWYrf4EI7KMs4gy3NLIfuhZ7/adL2tmd/Q/uKREqar/JJ8PQNi4T+rqDDb5RxgGHE3n/ZtX46Ozovf9yKc86QN8CqIdUELJXeZNYUaFPLifMfuxMd4b7Yhf8GDQgX1u+mWoE1Sz44MYkXGLRqVC318WQcLsdXK7xx2tUJUpzYmsnRoVv7UTcp17NCYf90jCiBk+XGY/gAU6tmRa91ny21C6Fs19LFMe5skQn4ZA/0Kz1z8gARZpcRaaeh0ulPV8OCtKKvmMnLOksBqsbBjj4ltSGHBCA/5bQ2tL9ioU0VIN/S9ZwQrbfWAU5CDFqwYUd+/AuccyFMpZ4Tgw9TnAa7q2EHBQFr5oujynFyGBgtbm24x4WskvEtYcp9OhcAUSj8X+ZGE6QwZm7Wmb/eEJZ39xqN4QefpLLUZUr8Pef85nE6V9anrygAC7xVTP6JxOfZCLpqcUMgUdI5BxRzylZcuMrPiOq7/IjNv7a+1KR/+B2oqtKU52xCXJGiX5owX+A7r78Bq17GZGYwibFSNHC3LY/O3t5F8IIu2dRxl/zgDp5foQaOafqB3FJ5hHYlBePWeFcPOsVf/7P/lkOzI+L7BDCIBdOxokbqyNtW2Xje2xf3bk/qpJ9ae6P2weg7kHUU+75pBkVzEUUCU6NvDSViAjmKHEhMuR8X/1dUDZSTDvZRdVDGzcZ/GdQ9cgBwZh0dmK
 /eax1bj+
 IguzRysxOTkFEnP3EhMkCJ1Xp0MuyaRgdgAUtHCKL3jGmLnEDIlS7BisPqF5b2U9gCxfUq9whJN6EDiG6KJIWFdX6kA6QVgPCmRjHhmwFgK9gyyJFOZMki9dADuvp+jM+wVqpw5NDTEbV7Rk8/ENeP9EX7708TvbTiZJ371U/4H9CUkA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 02:12:29PM +0100, David Hildenbrand (Arm) wrote:
> Can you convert this to proper kernel doc while at it?
> 
> Also this should all be working on folios instead of pages. But that will need a
> zone_device_folios_have_same_pgmap() so we can defer it, not suitable for this fix.

I don't think the magic fake pages for ZONE_DEVICE mappings are folios
by any reasonable interpretation.   In the long run the bio_vec needs
to store physical addresses instead, but that's a lot of work, and
so far no one has volunteered to actually do this.


