Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A896D606A31C
	for <linux-mm@archiver.kernel.org>; Sun, 29 Nov 2026 16:01:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TS2bk4TW
Received: by kanga.kvack.org (Postfix)
	id 8457C6B05B0; Sun, 29 Nov 2026 11:01:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7F6436B05B1; Sun, 29 Nov 2026 11:01:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 70C486B05B2; Sun, 29 Nov 2026 11:01:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 083A36B05B0
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 11:01:32 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 8A5541A080A
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:01:31 +0000 (UTC)
X-FDA: 85488621582.30.C31D12B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf15.hostedemail.com (Postfix) with ESMTP id 8F963A0027
	for <linux-mm@kvack.org>; Sun, 29 Nov 2026 16:01:29 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TS2bk4TW;
	spf=pass (imf15.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795968089;
	b=6OrmLkg4pUt1S/zQgkLGZ0SQXFc/xAFZrbqtAI7WTQ2G7jiINEeVKKBOqDBbyutm2qqigy
	+YeDhkg6e/iXsXac84PMqSeBiQFmRPa1ZiWczXOQguIrjw0UxZuvwlw7DcPJJSY3QzeUps
	KG4k/fq7mgv03BlBBYpQ2T1Vee3r9iY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795968089;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Z5E1p0flS/CzOycYL1FrYlvIQGhXkzurW4/0KGj9NL0=;
	b=zpdWk4CW7aMw73TS6FFaUj88O7wNig0Bt/mFSFmHgh8F6RO6hdRVrdgg2m1Ae/4a01GmaX
	cD69YRD6P6BebdfNqZ3aW/7meG1BXYbqI3w7N73b5r+2LEYF1sczOFoYNe7dTQRT9qeGyN
	ZcmttioIdVh/MT9bZ6g8lQU6spqYO4w=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TS2bk4TW;
	spf=pass (imf15.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 81191406EA;
	Sun, 29 Nov 2026 16:01:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13D3B1F00896;
	Sun, 29 Nov 2026 16:01:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795968088;
	bh=Z5E1p0flS/CzOycYL1FrYlvIQGhXkzurW4/0KGj9NL0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TS2bk4TWRcWRJypBLdBC1Dg117oirBl7eF9N+Q48GejpjfbNe3rVs63PY1GymJTpF
	 8ij7XmhvACbcRXmyOCyhQIDCKLCnK/dTjlgRYw46oV1vyFuRcD4Vt6wlC6vbSs+xlf
	 kbim1UX5K/3iu3V7LJHBqbycfMv1ED8ziKsjUhXuvnHWTdZjJn3rV55GGsZL/dRrGI
	 rhi1U6i9dT23z8cquVY6UOvT68f7QcVf6GEyB6dFUrDFWvCkHoJNWeE1eUyAkTsBTb
	 bHVzzE+LBiCS6M50d0/lIyMbZlm/ZmSDIQwG/WGypEqjFXNGoO4KXWhQ+Csg88lvGE
	 QPLTyaJ1yhuVw==
Date: Sun, 29 Nov 2026 18:01:22 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	James Bottomley <James.Bottomley@hansenpartnership.com>,
	Hagen Paul Pfeifer <hagen@jauu.net>, linux-mm@kvack.org,
	Chris Mason <mason@kernel.org>, stable@vger.kernel.org
Subject: Re: [PATCH] mm/hmm: refuse secretmem VMAs in hmm_range_fault()
Message-ID: <awxMUuZo3H-xOYV8@kernel.org>
References: <20261129-hmm_secretmem-v1-1-113c4f5e18a1@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129-hmm_secretmem-v1-1-113c4f5e18a1@kernel.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 8F963A0027
X-Stat-Signature: fiu8rdnucukd5gow1xkd1kmg6qwgedws
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1795968089-501725
X-HE-Meta: U2FsdGVkX19igHk3G6rQfLG6zanZwbnK7qz6JoojKwwHa5D/pshiwZc5kJWU13aiXWswvw16H/AOKOrP/IjEenmck+7/zrDtU3AfwgrFNZBkJRSb5aBvGXJESBE9kyUkPncfFN6KwGWsh5jonMT+BCyZrpXTBdqb44BCRBa2TC5HyYoJkA/lXfLMDwE07wAlJ0xZy6vyFrjO7oDuynZN7tWhlef1Ww9PtYW9WksjBDl0ekhUz9/ZEbo44Xj0FDTTCMQWcwWo6YqRzzeqyr73JyfeO6o/SgbJiBM7SyvCLTlE7wwQ6RhlHDloF8pnGDuUisk9ca4OBGidpA/+Lpz8PSz2dAVdcwa8Wfz6Ka9YMniHF2tIaq97fEtUQ2PhubwHW1uN1kmCLE47M6FheFsQZhkN/AGqYj2sF1Oty6WRDXcl+XcnfFqlhsUXj5Uus7rnTzPONTzj6WzreLRQJibLQgdYNabeCvWH6WO+EoEJJJqAo4w3SCXShbBbeGQbq7+sstxNPVaOPZKcu57bQPL2hsSWqHnU22toXKWZFqMqD78frYZmQrScCgCZ7Zv4ghdL0LHKH2OU4Io0fIoCEVBJ5BOtfs+OYw2YCqRmAyQ4QCZJ//33gv6ooLQ7KUwWcsCzj1LZYoypqtWW0ldP9ldnjFYF/dLZTvk0ncOwx/nnzcvsaUxoN1GfPL8WOxJF/Shk8vunhSPTjh2QjyGPy6sEjk8idNf6YMP9T40+5CltgulYicRqrP9CxI944SKxZGub7O6i6f4mOsIcnoUF1Zk2ZXFAq2MA1lmqebNZi2keahJNWCSOKJhpH5Rv/j/Tzka4TRCyVEethgH4N8e38qusdqpyxYJwoP9N3dloCLOxmqfr4LY7mUlSTpe/VHkpkKmbN5PM8gFM/n+DSliG4t6syI9+qBN9uLlZNi93JiBNoluqViFs6PBoP0Jib53Oh9R/yY8gahXi92hCKut6b+M
 MCf9McDB
 MG4pPNuE1Dgz7C4F8RX1+kg/cV38hVoNUwHxvpW4h5cHtnGeitOaDCxN2c7Y/2q7XB1uo5xquSY6ZmzFX5jLJmSRjciqFu9HmjgigWeGQGRyx6RqbN/a6fHxPq4qZaGF4IbqWDAL+/tgOYdjl7GvyteX3Sr3aegcK8tFKwXfwxhQC9tfvQirokw7lyJ/FZ90+bq5HSyTk+fJ6B4hbeXoarbZuPv9R+bKJE4pDxtWJg4nSN/8Enrv0EiACKRmL/7/947pn7ZTi4T5OQ2zd5XgIgNH4Pi8+m2D7pcT3gkGD7Angv0qdL2bGKrX4XI+Cy6MoT/Uzahx/P3BmcKjDugd8SVd+WOBrEXansjCiYoHW9zWdrTfu5Dj7LRZPNIMenSBXKS/rcLsA9ebj5RdGM+KsVDEOi34yBm7brVBqZlAqjm7qRH08G0fjUPoJ6Bvcb8WbzxeM9B5wAF40Nfra16M2y68ZH76ooaFPDcmvp3xMHmpBmHxRgXvk9e/hBY+JRzgL4JNEwcfUmPPMC+Gj2epLX+xQZFmOfGFa1PWr8U0bkSDDgCA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Nov 29, 2026 at 09:47:02AM +0100, David Hildenbrand (Arm) wrote:
> From: Chris Mason <mason@kernel.org>
> 
> secretmem folios are removed from the directmap. GUP refuses secretmem

Nit: usually direct map is two words :)

> VMAs for that reason, but hmm_range_fault() hands out secretmem folios
> to drivers.
> 
> Consequently, drivers that are not aware of this might access these
> folios through the directmap, resulting in a kernel page fault. For
> example, the rxe ODP code accesses the folios through kmap_local_page()
> when copying data or performing atomic operations on a memory region.
> 
> Let's fix it by refusing secretmem VMAs in hmm_range_fault(), just like
> GUP does.
> 
> This has low urgency, as it requires registering secretmem with a driver
> that uses hmm_range_fault(), such as rxe ODP.
> 
> Fixes: 1507f51255c9 ("mm: introduce memfd_secret system call to create "secret" memory areas")
> Cc: stable@vger.kernel.org
> Signed-off-by: Chris Mason <mason@kernel.org>
> [ david: adjust description and comment ]
> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> ---
> On top of akpm/mm-unstable.
>
> @@ -611,6 +612,9 @@ static int hmm_vma_walk_test(unsigned long start, unsigned long end,
>  	 *
>  	 * Devices must not gain ordinary write access to shadow stacks.
>  	 *
> +	 * secretmem folios have no directmap and drivers are not aware of

Ditto.

I believe Andrew can fix it up while applying.

Reviewed-by: Mike Rapoport (Microsoft) <rppt@kernel.org>

> +	 * that; refuse such mappings, just like GUP does.
> +	 *
>  	 * If a fault is requested for an unsupported range then it is a hard
>  	 * failure.
>  	 */

-- 
Sincerely yours,
Mike.

