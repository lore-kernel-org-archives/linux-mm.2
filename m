Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3500C606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 03:24:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gbHQg/E+
Received: by kanga.kvack.org (Postfix)
	id 710836B05CA; Tue, 22 Dec 2026 22:22:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 699766B05CF; Tue, 22 Dec 2026 22:22:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5885F6B05D0; Tue, 22 Dec 2026 22:22:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5689E6B05CA
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 22:22:14 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id C53BD14059B
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:12 +0000 (UTC)
X-FDA: 85573799304.12.43B8B69
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf31.hostedemail.com (Postfix) with ESMTP id 262C520005
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 03:22:10 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="gbHQg/E+";
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797996131;
	b=RBjkEg+xFtLk6L7BVccHuFey8OmIWlWt1oDXU45Y3/SePPhi2isgrA3gHjzYmfXFlpsnoy
	BloRpcDYyb5iggRtr48O0f4CB5rUVTP/MvDNci5f3/rtVzWeY+RxAj8nR3wG0j9Tge6nAG
	JV4vWipC+pY8dkQglUJDBwvOth9fgI4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797996131;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=X/FfBpBDNcm64ZuWGtSlFN1shjfrmMFzMycRBYTTz0E=;
	b=3EoXO0PjbAMoLgGg5cjyD+iszPPxYIW8KM5Rih2EH09KchIOFw5UTOH1uo+Vclx77FYPDE
	qeUq8JrwU7o+bOM8Jox5RPiGxCfQeLqPnxUWMAIND/Oyxgl2YF8tEmHEEZ4Ql1dJ87LWgf
	olIfKTv195XxFzRG3NNnCO0V/35HzwA=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="gbHQg/E+";
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B564C6133D;
	Wed, 23 Dec 2026 03:22:10 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 097391F000DA;
	Wed, 23 Dec 2026 03:22:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797996130;
	bh=X/FfBpBDNcm64ZuWGtSlFN1shjfrmMFzMycRBYTTz0E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gbHQg/E+IMOKcchfq5qmNRxbH94ArgLXTpU2SGg0CARzyKGopKHuTybgtjb9hbCTR
	 S7DDaGIdZZu1PVgydbgTkda29EepApFTL4I4idtD0QhEcS5JfSE3p/m5uRcMjsx6nc
	 StR3t7malI66tvYcRbWrRVT1Ou3T/U6IWuSX++istbFREmCOu/eImhRekseHHclz4w
	 P3setPC0vLNzHf6EnE07ilhZYbPncR2oZb8E/Lf6AV8+a/FPZXowesSqagjXzjqWeC
	 dDdnLSGgWUOI2378Zqxs8/jRQnOollCXIF2QiS84qjGtqsbosfhiV406ELrFRxb6ew
	 fU0yRP4DsNrfw==
Message-ID: <sashiko-outbox-285380@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 42/45] mm: use mas_replace_entry() in
 vma_iter_bulk_store()
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TGlhbSBSLiBIb3dsZXR0IChHb29nbGUp?= <liam@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "David Hildenbrand" <david@kernel.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Lorenzo Stoakes" <ljs@kernel.org>, "Suren
 Baghdasaryan" <surenb@google.com>, "Pedro Falcato" <pfalcato@suse.de>
In-Reply-To: <20261222031645.121343-43-liam@infradead.org>
References: <20261222031645.121343-1-liam@infradead.org>
 <20261222031645.121343-43-liam@infradead.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 03:22:09 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 262C520005
X-Rspam-User:
X-Stat-Signature: knkg5w7iyjo6o9rieitrdgxxrs76ropb
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797996130-997285
X-HE-Meta: U2FsdGVkX18JPlcmaRW5UlLwLc0k+YObUgSPQc2sZXRCIRzd7UWQT0RRyN7s4zY9QmCOHM1lxVlFpCbcesJVudyIoDroxjS2jrA4hlCnlyf5k07an1X6upGaoNXC48Q6AUkJPmIb0ZzJHGpMClIIw/PjG3+QqzmI4PqJiUYA0HInUT5KHuBvv66yH+na289VBoliFN22DY6bkVkyDnDq5Uyq5O4fY0s0uLYTAP0Fr9CZGobtBL51tJNgq4rGAkkY7JmgARyP5EFSRQqLdqHvnBR8snjaBLloDWEnnB394GZPofUI9oZq6zhndO7m8PH69gmpwivhyk+7w9FuBUuHcIkbgDPAg0PXH5JbQPY5aIIKMJWG0XvoBXUoMPCJTTWrZp6J78dgZQ0d9Tpe/fu9JlUQ6q6tpGaDXO1r1DBAKhWxjFBy5rbvaocANsxIRAeNGyPeijTScmUgHVA1ce+j61EHCCLWURT45MdtSoyOR8VVvw9G4RiGqBo+An0uqmrMR9sKB2qa62WBhcFQE0UYcD12OAGt3Dgov4t2F/zy3d+1X0DBRCFS/zW7fpGHOUnFcrYvrcfH7CmYVqImeuNB3XgdET+60Dp4NhStyFtr80YTUScABqfFhic00XvNxvqlSAkGoC7eYM9QcoUlWlPudpufoZ/bx6fYaSZHmFbRWNRvIcnLZOyN/Mx2uKiicGD6YpGMngOzc1a5K5k39CpoRBOeRpKpzEqBByeeJpvM3bGTMCGZ+jOFJfsq1T6myduf4yPYN2jC4Fqx8QIsrSvKmJLa3xNRyIQxPnzubxs/2ytY8WFif8W4P8Gytla5R01aMnO2EzWEGAa2JNTcfTPUGoVkTm0UI9GtlkGIbjUtQxixDjqfPsaz8+C2Av34TWmEIcgR0vlnIX6/1+U10qkgMTxOl++piURyNMBI0yGs5NscpccIX50t2hzw0KSX61BgDJMq+JWx3GryREp9/QO
 C7UMO3c/
 XiWe34cIN1jGv21rnfW3LR/c6a+TLJOTKsovbK02+gu549HahoDrQTLDNTLJK2Sd/SXxK9xrUZ6i7/9o/asHFtkWgPGmhbJljTzy7bMPPIUiK2oqTLWpK4ynVWPPJn8kOe1VLFSPslVVdMTagGDq+ciSbygxJPf1YEk3ZSIAXkkcYAND8LTv7mrCWy41TETT/RHTDF88e2C7ymQ6XntYiXy7D89LMTzNPyvpqkhZM5ULKcpvjZkx3GvoTNqmOtegmmYRjov6UPBMkjODDjR5fIKBsM0BR+67X20UbFrBn2ILTKaQFzZklu0noEsd4XW3VLyIn+wf2ecjA4juHaSicAP7Xs11XNXRxqGcPFXEA6OpcgKiFZ7tRtmnRUTDf3zrS4hn5cu9HvuD6w44KTMWKjXublbl8BQnOO66/DtOM4RS6LU7mvZUtcmO7EV8SEK7gLw69jl5yGwQy8hnhD+1cLXGht7gUqh13ZMOXxdcYQsx6CFhihI6Uz70ER3AsI6Q2iLLRZu5B6+IazNcS0DlYOB3GvqC3QkBMXrznMTHfaVzCU/6Ibv5+fs+30QlGlDkJ2nBAcSEOucoAA6lGcQI1WNswy/CDTItnZCKUZeycxi5zd+UjxtALOt+ZuYQDANr2RHwIfcrNif3wHxIc8BT0OKvbk2M7f/Ae4IN/84G2OX23OCiUoueJdaEh/ea9n3RAWXjGRXl5K1uETO3qfvolGwr9clrH6bl7F7xlqoEDu90nzlMTi5sPDsahbisGCSB/9rrSICec1i2sEpY2ZEQcZa0G2XLVfwhRGkKAO+8FdO19vd9kEf9HNpyXdtSFCVjZAysbBu0faV7eJ5kqLi8HNAguSRwIHVv2VITLEblTdaTqdVYsyOuL4On3cZE04DJ3vCAhzhRM+O9+xdc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: unnecessary vma_iter_invalidate() in dup_mmap() forces
  tree rewalks
--

commit 60052232391b22e5105d9720f56670ef52af9f01
Author: Liam R. Howlett (Google) <liam@infradead.org>

mm: use mas_replace_entry() in vma_iter_bulk_store()

This commit changes vma_iter_bulk_store() to use mas_replace_entry()
instead of mas_store() and adds a vma_iter_invalidate() call in
dup_mmap() after erasing a VM_DONTCOPY VMA.

> diff --git a/mm/mmap.c b/mm/mmap.c
> index 43e2a1ede9b84..c0c2ebc99cd81 100644
> --- a/mm/mmap.c
> +++ b/mm/mmap.c
> @@ -1749,6 +1749,7 @@ __latent_entropy int dup_mmap(struct mm_struct *mm,=
 struct mm_struct *oldmm)
>  			if (retval)
>  				goto loop_out;
> =20
> +			vma_iter_invalidate(&vmi);
>  			vm_stat_account(mm, mpnt->vm_flags, -vma_pages(mpnt));
>  			continue;
>  		}

[Severity: Medium]
Is vma_iter_invalidate(&vmi) needed here, or does it force unnecessary
root-to-leaf tree walks for every VM_DONTCOPY VMA?

vma_iter_invalidate() calls mas_pause(), which drops mas->node and sets
mas->status to ma_pause.  On the next for_each_vma() iteration,
vma_next() -> mas_find_setup() leaves the O(1) in-leaf mas_next_slot()
path and falls back to mas_walk() from the root.

Because dup_mmap() clears RCU mode via mt_clear_in_rcu(), every
vma_iter_clear_gfp() store path already leaves vmi.mas valid: in-leaf
erasures update mas->end in place while keeping mas active, and
rebalance or spanning stores already rewalk via mas_wmb_replace().

In workloads with many MADV_DONTFORK mappings, this turns O(1) in-leaf
advances into O(log N) descents per VM_DONTCOPY VMA while
oldmm->mmap_lock is held for write, increasing fork() latency and
write-lock hold time.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031645.1213=
43-1-liam@infradead.org?part=3D42

