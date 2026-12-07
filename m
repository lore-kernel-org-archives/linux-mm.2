Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 860D0606A31D
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 06:39:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ks87EZso
Received: by kanga.kvack.org (Postfix)
	id 877EE6B00EF; Mon,  7 Dec 2026 01:39:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 829326B05B2; Mon,  7 Dec 2026 01:39:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 765AB6B05B3; Mon,  7 Dec 2026 01:39:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 435D36B00EF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 01:39:47 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C124FC0410
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:39:46 +0000 (UTC)
X-FDA: 85516236372.25.BA97FD5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf29.hostedemail.com (Postfix) with ESMTP id 2129E120002
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 06:39:44 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ks87EZso;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796625585;
	b=UX0HQQYqA8CFF2vUesAV3xm/eJkMbPgJKY6vP0vnPTN8+Guks/tBg1pC9tkmYL0xC+/sXj
	kP0cz3XXc8BfZVgRHssTC0x8uAzFXok8J5OdWwwTDu6dARiDF/bX8MAHDDCCwMg1tUEJZI
	zaABELvKznL76SHRrVzECrD3VwTI3z0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796625585;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BuNa6hbtrg4PXs5WnmAlBPAxCQN3I0jcLyP8PTln8hg=;
	b=GQXm0ViCd0ojiNl9MDmesMDdLEvYNDJwb716Tybk5ayFu78BzHMEC4LpeS1D7RbR+KvRap
	LTwdPervygtyuvXk6R5fyQu80g4+0VuoQ5V8LLEI+l0KxxKNMT9dYmGibfelZbPMXa8CZl
	AM2ZGgSrjnS5F+vEwqpCt907Wn9zv1o=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ks87EZso;
	spf=pass (imf29.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 88AFA40594;
	Mon,  7 Dec 2026 06:39:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0BCE81F00936;
	Mon,  7 Dec 2026 06:39:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796625583;
	bh=BuNa6hbtrg4PXs5WnmAlBPAxCQN3I0jcLyP8PTln8hg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ks87EZsozFYPSLSgkGnnj91Qy3N1k+WHOxvsOomJ10SebCPttKJr0DOG6vASxwa9n
	 CIZyx9Ixp5fyrkjR/zXAGwe14OkX09XRiKY7yyxXw5SJsx4Q7uiXrVUxthjzwGSF6Z
	 FF3q8uWx37TKIpJfX2iILLvLSW6jE7KdCEfCvWX4d5IeIus/qom0E7pi/4RrcBXlTH
	 g8d3hsMuaADvx2Nrv2uI6Yxf34oJL9EiI2UUNwMZdET0K86LP2Pe8TrdmAtA/dnaEX
	 xeZ+cbsBHT1dBOjyFEIG9N/lGwzJSsYnFHPupy3rqJjV2R7KH1cICU6wD5Ipy9eiOn
	 9CtUnHoTAE8Jw==
Message-ID: <sashiko-outbox-253411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 2/3] mm/vmemmap-optimization: track optimization
 state in shared vmemmap pages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Lance Yang" <lance.yang@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>, linux-mm@kvack.org
In-Reply-To: <20261207060713.11094-3-songmuchun@bytedance.com>
References: <20261207060713.11094-1-songmuchun@bytedance.com>
 <20261207060713.11094-3-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 06:39:42 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 2129E120002
X-Rspam-User:
X-Stat-Signature: 8ppwhnkepstx1x91wem876o148w6m3qc
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796625584-628860
X-HE-Meta: U2FsdGVkX18H5zfF2hcms4rqr1WPiUj2asfb93N+3L+GYW5maAuL6rgKGCEE285eD7QF50xI6hoC+CmpMSpbRT0QC1s0jCwPUX0n8k/DTLr380PSY0LlnFOKBJuYla1rpKEHbLwK2cFOq21AfyQ6qZ5vF8D3oaUyLBqsCnLPjhHrF0Y32Kb2Roer14nSyQLKtqcU/lsTsmo7zF7tSKc9pUpC7r1hZ5EtF6kfY4rdb3LmevyF+lPqgtqNzvCV4BW1OaQAogY4QMgEL/AL0XOXG52hy9NZa7KXHEql3VekjbYPPpwMxNTelYDGus+ngdNmn9fi3Dy2sv4Fj1keeOv2uaTyCZhbf/P89teY11IbZL4yi6NF1+e7e1/YYcqAz5bJ2QQSEZXcnYVaSr5iCow6485fZWs8zGcytx7YggpbCdODFdGi8l5YRWK0WX0kbX4yomjhNiYT18pIVZHANnGoTw97+9A+IK1C4TUw7jhRI6199SJA7g9sEghHWkl3frVA4DrHWvTJSJnKtTouBdNxNn3H1th60WlWZecYm6yDAVN/59BLMKMMsf1PwVqYqAWGMKQx7mT5PgzZA6FXMh/mXo6EwxhPFC17uXV/LEH2rviiIP3hZSqttgZCsmGOmlXGoG4GiQ1l2QT7EE0QB3eMWO+BZvZmjMPqWwwPUPKSLJ8ZmqNw76hiZljA/wQ7qCGsazKxLUhB5/xsvIjEZpEKlf7QL1en4eemtVFW9eTJ633pb71k2g4LO8xWxQQDbUCM85ItLQelwGOjPEtjvJyRFnm9Ioa5o/xX0iXhpKxUnMlUhA8cP60U0gD/PbTlOPENj+owQ+OIIJ5hcR8LpY13UhLkhgMk83VQueH6V9k0ujJ2d7oum9o2Ca2gXy3IWuXCeUNfNva6e3XvsU91zl4fqauhl7BqBru2e84uB7LUkpE26OZiV+Wv5pezc2/+xuUa7uSMnG2V6Qkn6iT2Dhe
 5f/F1KUp
 iLYjBnddyxPVtlr+xwJdNY0cTXsBEQ6q/olkKVhWCgNN3VMTOZSS5t46sChtvcKyjDAML96Si99g8iWAox8cPSuuLFonSF1dioOY/RodgzMz+rzWjEg6OueFCQvsky0CDoY/c/9EJZrFgW86O8v8mPZOmuuDGBiENUp0wr5GLuI8V6V0pd10IJEy2VzipqDeyR0xmP2cP+097fuJ1R4k7fKwUYqYrK1rj/qDNrItXYU2Ao4wDM6SLAXyvNgiXLzM9dJ0Rhfs5/O02YBBwqmLSnGw7sisjWqeB0Gl4FMJ/P6VSFXJFpphNvrLd2ZGrRLrGKsntUZa9KiHexhksqyOZKHth9zmI4KouC+FZitKQJ1I9ylZxGjBihXj9NG0yAQ89QpHLSYrPRQWQS86hgwPGrCVDi36mGe27kOc5KaEcZDgSps1uMoWHcQRuiztRFpbHFiLWJZx5tRC6addL/XHaQz9qA5w5W4NSrzD5e+BaprpSnGuCNhQ9HT/thLDoX5KEa2QYyXSVNi96A9c9YAryP/hJT36AwGO+7g6TKgOJksRAW2XosG0S8iPF8mwAwfC29FtGULjRXYbMfUDI7Yg9gmcOU/rSeHM34RdS8+bkqJMo/ea6vnsUtwDmcHVIVapY5nhTZ2QNPwTME6Ld9XdE41f/9ldu6Z6Lcmn/umk4ybWyRg8MJqJFq6EaiVkaMy9TypKlEgk2SR53a+RC5vbdwi+AmhRvGny7BAiWxwvzKSxfaFym3yRsA+E4yKGjZQWeMCKhT+e0xUrNuVgmNA81C3eYxxyYxS6/TxfYr0MkhXZocBS70isWEq/lu5T2YIWlmFfH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mm: PG_vmemmap_optimized aliases PG_foreign on compound tail
  pages
- [Low] mm: vmemmap_restore_folio() omits deferred TLB flush note in
  kernel-doc
--

commit f8c819f467bea29a91eb2001da26e5b122b8de1a
Author: Muchun Song <muchun.song@linux.dev>

mm/vmemmap-optimization: track optimization state in shared vmemmap pages

This commit records the vmemmap optimization state in PG_owner_priv_1 on
the first struct page of each shared tail vmemmap backing page, and adds
folio_test_vmemmap_optimized() to query it.

> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
> index 2b8582838a4e2..0da1f1ec2e230 100644
> --- a/include/linux/page-flags.h
> +++ b/include/linux/page-flags.h
> @@ -132,6 +132,9 @@ enum pageflags {
>  	/* Some filesystems */
>  	PG_checked =3D PG_owner_priv_1,
> =20
> +	/* Set on the first struct page in a shared vmemmap backing page. */
> +	PG_vmemmap_optimized =3D PG_owner_priv_1,
> +

[Severity: High]
Can aliasing PG_vmemmap_optimized to PG_owner_priv_1 cause xen-netback
to misclassify vmemmap-optimized tail pages as Xen foreign pages?

PG_foreign also aliases PG_owner_priv_1 via PF_NO_COMPOUND, and
PageForeign() passes enforce=3D0 so it tests the bit directly on compound
tail pages.  Since vmemmap_shared_tail_page() sets it on slot 0 with
page->private zero, those tail pages now test true for PageForeign().

When HugeTLB or DAX memory is sent over xenvif with MSG_ZEROCOPY,
xenvif_rx_copy_add() calls xen_page_foreign() on each fragment page.  At
those tail pages it returns &page->private (domid 0, gref 0), causing
netback to request GNTCOPY_source_gref instead of copying from DOMID_SELF.

On Dom0 netback, Xen rejects gref 0 and the guest drops the packet,
stalling the stream.  In a driver domain where Dom0 has granted gref 0,
Xen copies Dom0's granted page into the guest RX buffer instead.

Rejecting compound pages in xen_page_foreign(), or avoiding an alias with
a PF_NO_COMPOUND flag, would prevent this collision.

[ ... ]

> diff --git a/mm/hugetlb_vmemmap.c b/mm/hugetlb_vmemmap.c
> index 336b1405cd6a3..c8247a3d7bb8b 100644
> --- a/mm/hugetlb_vmemmap.c
> +++ b/mm/hugetlb_vmemmap.c

[ ... ]

> @@ -331,7 +337,8 @@ static int vmemmap_pteify_folio(const struct folio *f=
olio, unsigned long flags)
>   * Note: The caller must hold vmemmap_remap_rwsem. If TLB flushing is de=
ferred,
>   * the lock must remain held until the final TLB flush.
>   *
> - * Return: %0 on success, negative error code otherwise.
> + * Return: %0 on success, with folio_test_vmemmap_optimized(@folio) retu=
rning
> + * true once the TLB flush has completed, or a negative error code other=
wise.
>   */
>  static int vmemmap_optimize_folio(const struct folio *folio,
>  		struct list_head *vmemmap_pages, unsigned long flags)

[Severity: Low]
Should vmemmap_restore_folio() carry the symmetric note in its Return
kernel-doc?  It also accepts VMEMMAP_DEFER_TLB_FLUSH (used by
hugetlb_vmemmap_restore_folios()), so folio_test_vmemmap_optimized() is
not guaranteed to return false until the deferred TLB flush completes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207060713.1109=
4-1-songmuchun@bytedance.com?part=3D2

