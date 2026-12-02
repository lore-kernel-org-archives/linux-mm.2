Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C3977606A322
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 14:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AJhHGW5U
Received: by kanga.kvack.org (Postfix)
	id E39866B05F8; Wed,  2 Dec 2026 09:56:06 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DEADC6B05FE; Wed,  2 Dec 2026 09:56:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CB2556B0602; Wed,  2 Dec 2026 09:56:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A0FB86B05F8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:56:06 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 3B846140330
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:56:06 +0000 (UTC)
X-FDA: 85499343132.04.22B8F10
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 753E58000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 14:56:04 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AJhHGW5U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of jlayton@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jlayton@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796223364;
	b=wXkehdoLQGlJ5Z4dsyPFXR45lM4Cnny7sREoI/7Sg5SrumjyZVJYohRFtIdveyCkqrXEIm
	PCRvee132oc3xJmwre8krAM5LhCCn7/fJwWrLwz5dr8ikFcW6zA8aYwJqxC21R2D31R3YI
	mte9IYzz0HCMMsHTyE1bBGjwpWdcuc8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796223364;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=inaT5qVxLeRibjq88yw97CeBuYUMAQmb/Adkle16/Jw=;
	b=j/GCeKmoKKSbH5WLjpYV3Jkd55HnDQcPMU068ft0Qto9hYCg3qUqQSyJguoADau8ppLywb
	jTsTXJ0oN6AQWC+bcSkBJwgO/ReQP36vt3UW+150/1pplYW+eG11xVPjWLU9Pqze4cKCsA
	pBDOUgDihd/6oGxUz0Nxcg5fLSKL8Nw=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=AJhHGW5U;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of jlayton@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jlayton@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id AA91745812;
	Wed,  2 Dec 2026 14:56:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4283A1F0089F;
	Wed,  2 Dec 2026 14:56:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223363;
	bh=inaT5qVxLeRibjq88yw97CeBuYUMAQmb/Adkle16/Jw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=AJhHGW5UMhB9Ztg2tkWJ22U1bTVtLxCl2a4S4p3vAfq8zQGJgiv8fWlacx0DN6LS9
	 UIseJPR8VToomDIB7M6uI9SjoMZsoGrzEZ1rkblam6Z0c0P5OsBXJ/Ne1kmDwluOYj
	 K8/qneDBScObgWuT7HVXhJcF1Ps7SBPIf9AjU4m2RPbQ3i5hWQBmxYmH5DomTyWXE8
	 rCJ0yOh5xD1wMUKX2Hybj9hENqfWBnoRLthkYoAUCSjdsNOKkk6q1zIZeFC4ksOpnb
	 U0ntSqgWgOX+K8jKEO9RAmA77vuSkYNfyoZmll0Myqy0zIfdO41H8HHniZAVSL93QX
	 bg1u6bMrQFbSA==
Message-ID: <1a1b5f8f6798071b002c317fbb7d93d5d548c850.camel@kernel.org>
Subject: Re: [PATCH 1/4] mm/migrate: preserve PG_dropbehind across folio
 migration
From: Jeff Layton <jlayton@kernel.org>
To: Usama Arif <usama.arif@linux.dev>, Andrew Morton
 <akpm@linux-foundation.org>, 	willy@infradead.org, jack@suse.cz,
 david@kernel.org, axboe@kernel.dk, Christoph Hellwig <hch@lst.de>,
 hannes@cmpxchg.org, brauner@kernel.org, tz2294@columbia.edu, 
	ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com, 
	bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
 rppt@kernel.org, 	mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com,
 gourry@gourry.net, 	joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, 	clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, 	linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, 	riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com
Cc: stable@vger.kernel.org
Date: Wed, 02 Dec 2026 09:56:00 -0500
In-Reply-To: <20261202142513.2951661-2-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
	 <20261202142513.2951661-2-usama.arif@linux.dev>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: n9cfakr8tf4ffd6s4ti1f4oryuymxzog
X-Rspam-User:
X-Rspamd-Queue-Id: 753E58000C
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796223364-661749
X-HE-Meta: U2FsdGVkX19qfVWqQIf+clTl8XozhW25wWJ64dSW13VbgwHPqMrKyjmxywf7HAAKMnSR1FR1VxgGaue297logIo+IDQz2YNhAcj5va1jT8ukixgY3Ib4mRlGaefZvt9GnGg2omhXpQ0Ddz8X5OMGp9AEFdTzQQ/h/SKGtXR3DSb0T2DB20Ivc8Qk+iR+o9KLhZsJL1w22AJxPpnXPOlWdooKB5FL2oBfLGZC21xGp+v06cpWO1ifIlA04TCwbNdKmHmN0dPKrOevzekbi34vx7UsASe1DNFmDDGCZfFLZGEMVbYfQzfJG+UwNFcagGAGaudIMMzY85AetwUFW5oeYYrIRTlxsph+AkewOR/ZpvTyWKw0YQJrr7fL0DbSjG9L/Yy9GXp6OeQVB32U1okZa/lk1hEPBaLa9Gx5cSsgFLyNfG3ukb1Hf0IIRGycYqYhP6kP7TcO9wKyoJBwYDIIM5dvDnd3cfv75k3ngMrH6KjH0170O+ACiKn8jzZOv/LLozPS7JWxRzAk0nwjiIA1pJtWSc1RA1238gK0uk84WjCH8dWyVpFXqgMJCnhPiyEGWdD67VlCMSF8B9yUQRPuQI0O9xoqWnp3XaTxgSJy3pQz02N3jlpSsZk+0o+PAQLWNu9U9rEnSW/vjvCmgN/1Epb5pvmVSUurMWSxVamAn7w3RX7V6rYG9uYkh0d2jT3VTc5c/Ng+aAia35YdydGYO63MIEdqcJwmzWrPY+OgOdyefNYQXrrCLJvJ1d3c4XyNsfyVW66yieJLCm3g50xI++VkX3303vkTOcKJSB5kJXRm8KnY6n1Fyy78Jz9BtGhoyXuzK+cdorpr9BB+33vqniY4Mgim6aiQT3gfEr9nJFGtA8RtVInQQEwMWMr95/c7J+JRkeHhRNGI/CrbGLH/T+f74/Z3FfGz6gE9ENAtKWM6T4DXBxfFJUwvcXmvFUrnGI0ZEfrnT4DUSAHLKfL
 GRPUHhEx
 Pvtgwce8z0b9bV4yDvfKk3W4xjJ+mGc0yzF6aarocxG5q5F/TL8Xv38IUQdrHOM0jD2h+OLMnRcj0yg90RbgkNsBPHzn79mhEDQlRKqtRtRVTqhMPMrYstl1qdzKpkSJY16q6368M110umC6yHZqm8/JQztVgFOGZ4GZZT+55vpd4c4f5jnub2/GZh66dkd2gCe2GACAS8YdCzvoAfVw8yiV0/9+SKgffh+t8CZFKJZsHAgf7/FNvuF90UO4OJ6uMq19eJWtsLyipUStAaYkOBWsObQR3kq3N5j0SULNmbHEi6JT2WrbYrU6AHk7iPqoRoS8eAZyM3LfIUVWapmtrWBfyVZzH218L/xWZJsgn8QbRiRszaN+Vdjnn7nvYZLEKhRdvjArUI9grdUlr5YXsSCsCUmDddYDbz/lD8hW/RFZz2jW621coSa+k4O4PnnLe5LjRsNdEmrit0YZc9NiAcaA+CSUKmtUxApW4gGTH2zXGby6Tv9Hw+xxWpIiw4KZ/5mQiwF6NSqk+pep6sWFganeQ5xHyuAS2G26hpcKnMSeZwcvIB1jWqtBH28wr/jaZNaEC2ConX/d6yaWrwrvvf7DVsQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-02 at 06:24 -0800, Usama Arif wrote:
> Migration moves PG_dirty to the new folio but not PG_dropbehind, so a
> migrated dirty dropbehind folio is cleaned without decrementing
> WB_DONTCACHE_DIRTY. The counter leaks, and every later RWF_DONTCACHE
> kick asks the flusher for that many more pages. Copy the flag along with
> PG_dirty, before the new folio becomes visible.
>=20
> With RWF_DONTCACHE writes and compaction running for five minutes, 1313
> to 1709 pages leaked, all of them migrated.
>=20
> Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  mm/migrate.c | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/mm/migrate.c b/mm/migrate.c
> index 96b66a272379f9..81a8e46778610f 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -663,6 +663,9 @@ static int __folio_migrate_mapping(struct address_spa=
ce *mapping,
>  		folio_clear_dirty(folio);
>  		folio_set_dirty(newfolio);
>  	}
> +	/* WB_DONTCACHE_DIRTY counts pages that are both dirty and dropbehind *=
/
> +	if (folio_test_dropbehind(folio))
> +		folio_set_dropbehind(newfolio);
> =20
>  	if (folio_test_swapcache(folio))
>  		__swap_cache_replace_folio(ci, folio, newfolio);

Reviewed-by: Jeff Layton <jlayton@kernel.org>

