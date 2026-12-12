Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D0302606A31A
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 15:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IQirQyxD
Received: by kanga.kvack.org (Postfix)
	id D2B146B05B3; Sat, 12 Dec 2026 10:57:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CDB536B05B4; Sat, 12 Dec 2026 10:57:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BCA776B05B5; Sat, 12 Dec 2026 10:57:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 56D7D6B05B3
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:57:28 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id C83B9120C42
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:57:27 +0000 (UTC)
X-FDA: 85535785734.24.6C48690
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf21.hostedemail.com (Postfix) with ESMTP id 0DC351C0003
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:57:25 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IQirQyxD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797091046;
	b=7dOE9T6GhocCRJYfcuQRujonW7Z+DKQP3djAiIGmmn9zuvt1mDsdXJVfPXDgKfXtgf++xl
	DO88oXx/u67vhcY132d9ZGl/oyfKKxnKKXFMySIddqZxBIHCniVVa7JE8TX0xHGvA1NmKe
	c6TaxaFVJ2haq6rTv7zG6+923CH8Nfs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797091046;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=T4ATd/5syhq/pfoQm4Ej58yQDjeWalx93YweEZWPuLE=;
	b=P5nW0EIk5m20nmxGns51TmxQYa10P2gLQEWvKYzXnbg4jm1zVdf7bHLggEUn7Zlh/WttJF
	QbhxdqcfosM/Mg38gtYIJPlqj7fuC1u/k2bXasY4QHYYf3Q/7A9Xaq6q7EViFalg1ADfIA
	t3mY1PPlPrxB5mbUSFZvtcLz3EjGvDE=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=IQirQyxD;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E0B843590;
	Sat, 12 Dec 2026 15:57:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E70E51F00936;
	Sat, 12 Dec 2026 15:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797091045;
	bh=T4ATd/5syhq/pfoQm4Ej58yQDjeWalx93YweEZWPuLE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=IQirQyxD5gDMWqxIPbHXLEp4VlEPWval4Nf600o8zqx0rWsVk+ezYuoMHuHnD0YLu
	 6q55jskGB7jGsPGbdkbURzy+zZyzHmLbX8ZcCRbRtl+zMtW7gj1BiHLw7QmIQ4DKlO
	 uWw8hLOCOs3IyyDzC9ZstE1iGLvLbUD11BLKjNsckuwb/jrvUL5qrQ8IdSfhNQ3Tcp
	 F0Vbje9mIC4t3Kle6VlgKkhRSuWQYhpafDSZ4BckMy6D7KVAEgAz7Rozt/c0m9ujYe
	 KZ5Wj1r1BHRmTMjoJcUNlMkcnzbSF73pLq22TKz7XZb1FMbSGnZdPmh5NuZhlk9xi/
	 wGjCLaJdPiSaA==
Message-ID: <aed95796-af99-4691-b93d-3998ef04f8f4@kernel.org>
Date: Sat, 12 Dec 2026 16:57:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] mm: Zero anon THP tags together with data on fault
To: =?UTF-8?Q?Pierre-Cl=C3=A9ment_Tosi?= <ptosi@google.com>,
 Zi Yan <ziy@nvidia.com>, Hugh Dickins <hughd@google.com>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Ryan Roberts <ryan.roberts@arm.com>
Cc: Will Deacon <will@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Nico Pache <nico.pache@linux.dev>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Mark Rutland <mark.rutland@arm.com>, Lorenzo Stoakes <ljs@kernel.org>,
 Matthew Wilcox <willy@infradead.org>, "Michael S. Tsirkin" <mst@redhat.com>,
 Samridh <samridh@modal.com>, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261211-mm-zero-thp-tags-with-data-v1-0-7503207c0d31@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 0DC351C0003
X-Stat-Signature: jtw4j85ydk1sean4y44bztnwhp4aniwr
X-Rspam-User:
X-Spam-Status: No, score=-8.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797091045-817787
X-HE-Meta: U2FsdGVkX1/YtGAXi0lmYVQHUS/bHibRiEjpFbUoX2elX3ytpe74pElAEcWxdLnDpxQAbverqC2AVYK8gf21GHBoUDrRQPCeoeD51hTWUTqQLhbZAnrJ7w3pmmM9fX5GkIWWNo66zZDc7DF/iyGM9i7UPqSslmrPvdlGHmCT0FSeuZs9Hz4n0F27P5WyVbVYCDmMAiAhiUcOx/21BpHye90AdlK+3Ko2sRcJ+Zc8xbmJH1fWdYlHRJtDJj+a+qOGRlYlCqo67/MQVgWICTpLvMkNbQzFi5ukFK1MOH+L7Y4AKcwpOGiZUm7CxXxXtZkvzk7oKSL+bbPc5nEFSyT5KOgysk//EgSqjyzI7CSjsgLHvEHfZRqcHqulqIuKgEJg1j3hqA3a0BXz8caLo++LyIqm5j4RvDzGEFxLXbEZlC6BZ2we9e1orDGVAg1YDo7W7YjzdHVpK5hiqlZDmaF7q3FYq8hW+MtlEGamqMr7oZ0g3j48A+x9BO2jZ+rFfSrDnc4AlYmM888ZKPuqVrindcA+Kl7tgJEWRe7ejyKv9uidxdfARTFmlS6QsmciMUmczRyZoUh7MhjXNWkSiFjOL/FwigugBWpREEVkP6PugVH1GPZpfgjqNbwItI8Cf3Zt0LOLN5yC8AC/U98HgDKiT+jClc8Ip/z6/uUaLfuRfZ8OpyCyqRhjasrGjPIJ9pPjkgurRWehQBKFOx8qctfGj2Yls+3PIwBFD6X+5icfiYF/m9PsNPZ9SPbrmJEl0vihGxI2Hn8hd+Ns5Pn4TzGvPFcs9K7jzE1ay2q3TkbHxNz28sa5QlLBOZMrrGDIOTkTsVxm4lbpibZXQe1HpUy4YXlYZepZ4Z3pmJEveyEZGHYLh0FbJw5u+/pz8UUvJJcsyUprtMHRVSHmFkcZEjYFKWY21QE23KLvDK8l1HtNa3iS/8yfFR1F8BzD05o2n49+1kcuNfoCb+JEcoRGmyJ
 Mp0j8+Df
 VB7fx4vwFvBP6FZWTkoMO77QHsjiSkbobIOU9B+8bMQ0804Idog5xcDD2VPI61km3uWxNnzb4nNj3JzP+VgrrA8vQSKfeRQ8qoL224shfXvOrDl4XR2wCeig2D/9Wmiy3WTBSkPE0apbfI37imoqbKp74C5wdYAH5la8asFOdZFALRp12LowSXmuGjv7FlV9weedMMhWMgE6JhIA4xQ61RGqBOL7mie2wshKK0/ITbWMbOlco6yAglPix2bcg+3+m0gjk33oWk9C2pglpqUo8VYdW8ZsRYqyHCIwmojBRgolh9kS5OBwCelCI29CaTcFA0D7GrU/Tn141vkKSCep/FO15fsZBQRmevIzFgqdmzVoaEdPIJm9ZpzQtsBgItIw85YNiprzwUd9KXcuVpPf1r2m1l4oOTmuCUnlzzfyhHbsF0CJRGaoZznwEwRc8nwOI195XPmUN0BTQT19pNKzSRN3wx+3EAVs46zB4nUX3yVmNamnKxRShGit7IEGAM9SeH82c2Sit6GVvE3O8NkgYmYsZuOaLWeQU8rBW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/26 20:45, Pierre-Clément Tosi wrote:
> (Based on my series skipping user folio zeroing with init_on_free=1 [1])
> 

Sorry, way to many core-mm changes to optimize an arch feature. We have plenty
of that already, no thanks.

-- 
Cheers,

David

