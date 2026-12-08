Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7363F606A339
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 19:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xk+hEsbE
Received: by kanga.kvack.org (Postfix)
	id 828026B05B0; Tue,  8 Dec 2026 14:59:28 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B0B66B05B1; Tue,  8 Dec 2026 14:59:28 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5DEA06B05B3; Tue,  8 Dec 2026 14:59:28 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 236416B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 14:59:28 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 732381401EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:59:27 +0000 (UTC)
X-FDA: 85521880374.11.D414FC1
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id B8D2B1C0003
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 19:59:25 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xk+hEsbE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796759965;
	b=fm9rRcDwFtmHECCQtoU0w8PXDRJDD7j27Z4iIYCRNGvsyn0vT0E3M8wY5AvEg1jEOpV9LG
	GNnAmG/h2U2X4wyYWg/FKfqjq8fZwA7kmfLJMWMOeGIi0SLmoOTg75U7KAhP41cidnKQCt
	qPfIMNkoFMjFO4cfxazN/FMR48A1iJ4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796759965;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=mNqRB4MmDtQ1Cvzp7mSNF3Y0Va8nNO/1yBFftKxC28Y=;
	b=E+QVeY6OhCP7vOAG1h33xusBsv1daZGAiAZFVGcxasF19iFmqBQT008IMsJ+NhDUJlPa7U
	rwTRHU7cN4wxMPCA83xrRDJVOjJGZtKnPfgpbsBgiBUu5wTPDbLWJ1+ex/z2DLM8I1To8V
	PkZjdpysN/eVvej5rsKah/rpK1Ohssk=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Xk+hEsbE;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf21.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5AAC061DB5;
	Tue,  8 Dec 2026 19:59:25 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3FF1F0092B;
	Tue,  8 Dec 2026 19:59:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759965;
	bh=mNqRB4MmDtQ1Cvzp7mSNF3Y0Va8nNO/1yBFftKxC28Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Xk+hEsbEokzOtGRtj0lD3sfjLRqcNgphOv2cFUlksZjW+RH6QQhv6UW1Se9OILVjC
	 kbFAEav8OQG9j9Tzg2/l5o5SagnwqdRclW/5BIBmh7dTM+jA1fm9uv3kRDH/RtOspX
	 w0QcmA6YVDwiWXXl/KwoVU2ahBil8zmbY2zmMJ/w8SMZnvBNrD1B+jtxECACNFUqVW
	 V8KhRK7lB+DFj/LrDs5+fY4aWw1xWj9CzRuKUmxM9zqa1IrtE/EbbtUQmeecSbacKc
	 RdHdSPmb/68BWq7m5rw8u8KreX/c1WKHg/Xm21cRS3jEqQkBGFCMj7QMRJpJTeK9TN
	 RFHM3IakNIoeA==
Message-ID: <sashiko-outbox-257372@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] mm/fadvise: drop folios under writeback on
 POSIX_FADV_DONTNEED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Usama Arif" <usama.arif@linux.dev>, "Andrew Morton" <akpm@linux-foundation.org>, willy@infradead.org, jack@suse.cz, david@kernel.org, axboe@kernel.dk, "Christoph
 Hellwig" <hch@lst.de>, hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org, tz2294@columbia.edu, ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com, gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com, ying.huang@linux.alibaba.com, clrkwllms@kernel.org, rostedt@goodmis.org, linux-mm@kvack.org, linux-rt-devel@lists.linux.dev, kas@kernel.org, riel@surriel.com, shakeel.butt@linux.dev, kernel-team@meta.com
Cc: linux-kernel@vger.kernel.org
In-Reply-To: <20261207195856.2262491-4-usama.arif@linux.dev>
References: <20261207195856.2262491-1-usama.arif@linux.dev>
 <20261207195856.2262491-4-usama.arif@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 19:59:23 +0000
X-Rspamd-Queue-Id: B8D2B1C0003
X-Stat-Signature: 34ycz6hb1xu9danz6qtfo5gea1pb5rzy
X-Rspam-User:
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1796759965-482350
X-HE-Meta: U2FsdGVkX1/jBZK31SZL/3KD+sJIsxw2HZoc6ztNW037oDHhPMmDtADyY4Lv5IbUbj/JYlNUnEItBhIbhR209+lxosPAIMkojM97cCufRLcJSPBozvVfZutAJGoNrOBbMdVsYqf4hnfj8VsrrPZ4EFWmykNYK+q5HYlLYkF7NI7znbCj6kLcWne9fcW2vZI+3SrnhTQXF3oxzovypuuPH3apOWajZbOGAvWjs6+rxQcK6FSN4Q2i1tdI1XhWm8tVsWEHDs16N6lEBC+pCO65Xms56AGPscmyIhEvt/kK3amrWpI5NaDRdRQxRspWJ7DVu1MkzW+cwlRiUJQESKRDjQFTIP6HDo4NIh5/0dOyolpBQFYKQf303tQEDFyz/MF1zV9zD2KuXcmTzM2olojlUS4f0ywMeWRaOAJigrw0x/7qzh6txAasVT9sdFEp7Kaeln8pDdZD1RqY/ft/4liE3EnatOVt9TGkjdChSkC7Bpg+qlApypAVdrutun7OOAGxfXjL47k+jteQSn4b2UIz1hsJbhZy4m71vCf++FHBnf/5klcwohpX7kCktixSBjwR9ich1ug8/Uwlb4nOXBhsrUoIFPu7DZ6DrwG6sapcLRPfHFGxPE8y0fUnPNtvavzkp3zpB7El1SpOlW69R25BhsY10X2eefK55O5uRVnGLpxZrsQZmVKaZG2V/EsEod0Zky4OxXv4O/WPe+yzxVpYYd5CxlHNdrnpkX2re0t6BDfZj4Sct2ONh4qVuE+d7rn4McNon/ksFt+CvwGj6zBkWN8+f3mrSxkUX0pZl90iMX6HcxtLwsNs368f5cM4bszXjSm8nz9GvBAFrI10BfqErUZdtcplWq3qY2kZxzC8Fkc6wdrcelqwVxTkQBuv5i8Pdebo4W9BJp7Xc67PFCX/8gJIvtzmEo7oTysrpLc4RKo9aqf4umUo6O9aPJydqbKuyWSPo09Kq7PZxr9djSe
 iQPJJ0tb
 zs7Vwgla4j/dmVdJjCcy87xLf6Gc6UaZD/Y3AZAwUqrFPxfoh1UpZUP0jdkG8MyxNl8geS1xhCDnZn15xSTxdyodnHGsZFDjl4xf8XwtXBOW7G3XDQqBKqOd2nKmBAxrdxNkaR/4u/hSO+AWBi9KseIiTrUBw6ItMJrpHe4Iz26ND7ir1Ns8sSS5FkrzgQHt6Y4p5+k593ctI1yryZzvINIrcVQ/xkWg/nRQMTg+aSlrKjv34GSR9eE/FhHINhbPdxbRPm156GMzfcytZIfuPzelgbekoQ2cmFSZwNUKvnFLjAgVLOyVFS+l3rZ/Atxo4K3rabOnFVesoGnQo+yx05ANkQogph3zsM1b2spCdz+Rl72L+9jpRVJs2jzSQxwA6kg3pgAhG+IJ7jjXVZBphZcQVos7kaIuvUFFEsVSO3bDW75Dx9cphIcDnLAywHeWT/TBiKmPVQ7ksskmWUHeMm2C9EgCaBXvvfCKJ66pwbCRD3td6rrGWu8s4Gq7TxCGpXn2Y/avbqNCsPpTIr1JSmJdbu3pDjoxnVatLGJ7JfWgxFsd53VzmBz91V5nHwzqIfum+DlaVBXSG9d1yE00eQ5eRM+S0Kv79LWbHflNlQyRjvbz8Fz2TlrPBZS3xLi/y3gVUYh7yXww95SWmt9wWiRSBw3EzPNGz0+AQijOTtix5rgQAJDl0NYDJDsjPcG5RC6ZQk7sGfxXzcGdnKCORlC6X10K8Gp1QkVddq4mGYKvW38OC8Spo5cVjbkzQEkf7HpIPGxiX/lpTjt65dF5exb0iWPJO/zxUajZHkkKnfY3U8X05FYQpdHeN3sieaa/O66QQ+zeIsx2kR//lorua2uToTw7dMUv1pqEMXKi7zDNbdqE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] mm/fadvise: dropbehind invalidation can evict unmapped
  DMA-pinned folios
- [Medium] mm/fadvise: stranded PG_dropbehind demotes later mmap
  overwrite bios
- [Medium] mm: 32-bit index wraparound busy-loop in
  fadvise_mark_dropbehind()
- [Low] mm/fadvise: signed shift overflow in folio_next_pos() EOF check
--

commit e817ec20bfed3410084e19d2c892f7c1f5f4ee92
Author: Usama Arif <usama.arif@linux.dev>

mm/fadvise: drop folios under writeback on POSIX_FADV_DONTNEED

This commit marks clean, unmapped regular-file folios under writeback as
PG_dropbehind during POSIX_FADV_DONTNEED on FOP_DONTCACHE filesystems so
that writeback completion drops them from the page cache.

> diff --git a/mm/fadvise.c b/mm/fadvise.c
> index b63fe21416ff2..3cc85731233d1 100644
> --- a/mm/fadvise.c
> +++ b/mm/fadvise.c

[ ... ]

> @@ -28,6 +29,42 @@
>   * deactivate the pages and clear PG_Referenced.
>   */
> =20
> +/*
> + * Folios under writeback cannot be invalidated. Mark the unmapped ones
> + * dropbehind so that writeback completion drops them, as for RWF_DONTCA=
CHE.
> + */
> +static void fadvise_mark_dropbehind(struct address_space *mapping,
> +				    pgoff_t start, pgoff_t end)
> +{
> +	loff_t isize =3D i_size_read(mapping->host);
> +	struct folio_batch fbatch;
> +	pgoff_t index =3D start;
> +	unsigned int i;
> +
> +	folio_batch_init(&fbatch);
> +	while (filemap_get_folios_tag(mapping, &index, end,
> +				      PAGECACHE_TAG_WRITEBACK, &fbatch)) {
> +		for (i =3D 0; i < folio_batch_count(&fbatch); i++) {
> +			struct folio *folio =3D fbatch.folios[i];

[Severity: Medium]
Can this loop busy-spin on 32-bit kernels until writeback completes?

On 32-bit kernels with CONFIG_TRANSPARENT_HUGEPAGE and a large-block-size
XFS or ext4 mount, a multi-page folio near MAX_LFS_FILESIZE can span
ULONG_MAX.  With end =3D=3D (pgoff_t)-1, filemap_get_folios_tag() returns it
and clamps index to (pgoff_t)-1 (or wraps to 0 if fbatch fills on it).

On the next iteration, xas_find_marked() resolves the sibling entry at
(pgoff_t)-1 back to the folio head, which still has
PAGECACHE_TAG_WRITEBACK set.  Since this loop never clears that tag, it
spins until writeback finishes.

For that folio, folio_next_pos() also wraps to 0 on 32-bit, bypassing the
EOF guard below.  Stopping once index wraps or the last folio covers end
would avoid the spin.

> +
> +			/* Don't mark the EOF folio, appenders write it again */
> +			if (folio->index < start ||
> +			    folio_next_index(folio) - 1 > end ||
> +			    folio_next_pos(folio) > isize)
> +				continue;

[Severity: Low]
Does folio_next_pos(folio) overflow signed loff_t for a folio at the end
of a 64-bit file?

On 64-bit XFS and NFS (s_maxbytes =3D=3D LLONG_MAX), a folio in the final
page before 2^63 has folio_next_index(folio) =3D=3D 1UL << (63 - PAGE_SHIFT=
).
folio_next_pos() shifts that left into signed loff_t, triggering a UBSAN
shift overflow and wrapping to LLONG_MIN.

LLONG_MIN > isize then evaluates false, bypassing the EOF guard and
marking the EOF folio PG_dropbehind.  Comparing
(u64)folio_next_index(folio) << PAGE_SHIFT > (u64)isize avoids the signed
overflow.

> +			if (folio_test_dropbehind(folio) ||
> +			    !folio_trylock(folio))
> +				continue;
> +			if (folio->mapping =3D=3D mapping && !folio_mapped(folio) &&
> +			    folio_test_writeback(folio))
> +				filemap_mark_dropbehind(mapping, folio);

[Severity: High]
Can setting PG_dropbehind here evict an unmapped DMA-pinned folio and
silently lose DMA writes?

A folio pinned with FOLL_PIN | FOLL_WRITE (such as an io_uring registered
buffer on a MAP_SHARED file) can be munmap()ed while pinned and under
writeback.  Unlike mapping_evict_folio(), this path does not check
folio_maybe_dma_pinned() or folio_ref_count().

When writeback completes in task context, filemap_end_dropbehind() calls
folio_unmap_invalidate(), which ignores pincount, drops private metadata,
and removes the folio from the page cache.

When DMA finishes, unpin_user_pages_dirty_lock() -> folio_mark_dirty()
then sees folio_mapping(folio) =3D=3D NULL, falls through to
noop_dirty_folio(), and silently loses the DMA-written data.

[ ... ]

> @@ -143,6 +180,11 @@ int generic_fadvise(struct file *file, loff_t offset=
, loff_t len, int advice)
>  		if (end_index >=3D start_index) {
>  			unsigned long nr_failed =3D 0;
> =20
> +			if (S_ISREG(inode->i_mode) &&
> +			    (file->f_op->fop_flags & FOP_DONTCACHE))
> +				fadvise_mark_dropbehind(mapping, start_index,
> +							end_index);

[Severity: Medium]
Does calling fadvise_mark_dropbehind() after filemap_flush_range() leave
PG_dropbehind stranded on cached folios after overwrite writeback?

For overwrites of allocated blocks on XFS and ext4, filemap_flush_range()
submits bios before PG_dropbehind is set, so BIO_COMPLETE_IN_TASK is not
set and completion runs in interrupt context.  folio_end_dropbehind()
then skips both invalidation and clearing PG_dropbehind.

When a later MAP_SHARED fault maps that folio via filemap_map_pages(),
PG_dropbehind is never cleared.  Subsequent normal mapped writes are
misaccounted in WB_DONTCACHE_DIRTY, demoted to BIO_COMPLETE_IN_TASK
workqueue completion, and dropped on completion if unmapped.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207195856.2262=
491-1-usama.arif@linux.dev?part=3D3

