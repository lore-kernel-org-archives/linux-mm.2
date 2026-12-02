Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 41CAA606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 07:33:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IL8xGBGD
Received: by kanga.kvack.org (Postfix)
	id 0E1646B05FC; Wed,  2 Dec 2026 02:33:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0B9436B0601; Wed,  2 Dec 2026 02:33:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id F10666B0602; Wed,  2 Dec 2026 02:33:56 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id B79616B05FC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:33:56 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1A0C5401E6
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:33:56 +0000 (UTC)
X-FDA: 85498228872.24.92DFD67
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	by imf12.hostedemail.com (Postfix) with ESMTP id 7CD2B4000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:33:52 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=IL8xGBGD;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=none (imf12.hostedemail.com: domain of BATV+b417d6af75d176bc00c3+8501+infradead.org+hch@bombadil.srs.infradead.org has no SPF policy when checking 198.137.202.133) smtp.mailfrom=BATV+b417d6af75d176bc00c3+8501+infradead.org+hch@bombadil.srs.infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796196834;
	b=4tJB8hbX/Gob5YYPJszjXsVu8D/fLKIhSkRNQJMrL21YLqqsJb0qSDRIHB/CvSJImH1NXK
	poI8bekmfucwpf+mAHdSdj/xsKZpcnb+GvlwlJme7KgIPVyULyXFVcPg0Lp78RjTdcWsE0
	M5sY8/3px546NOPDp6rd0qaAcihUUB4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796196834;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=A6gaJPXhDzORx/bXn+Cb0oK8EfwnSqA8l5UXQgaL1So=;
	b=8dwA6wxp7wjS+6fjt/HlbnTTcPrhRdlC/Gxif0j/0fQejaM+Zr/qq3JlGSS9pq5pG04coK
	AHWJTjdwevZ8g1PYN1U7gURO3c7VeaTNf6a4VdYuDOfIMS4CLTqdMQMon4DU3IHnrxHNoM
	mdwuhWFZvXbBp+44eJL5fUfhwq9tJyc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=bombadil.20210309 header.b=IL8xGBGD;
	dmarc=pass (policy=none) header.from=infradead.org;
	spf=none (imf12.hostedemail.com: domain of BATV+b417d6af75d176bc00c3+8501+infradead.org+hch@bombadil.srs.infradead.org has no SPF policy when checking 198.137.202.133) smtp.mailfrom=BATV+b417d6af75d176bc00c3+8501+infradead.org+hch@bombadil.srs.infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=In-Reply-To:Content-Type:MIME-Version
	:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=A6gaJPXhDzORx/bXn+Cb0oK8EfwnSqA8l5UXQgaL1So=; b=IL8xGBGDYVkFeJzuEKtY0fw/3N
	peWURMyNN0yj4SJ6f2ZTd9mxib0+tSIgOlLK0mckEdpRucKVwgk0wH5DGY3DsBvtuMWj7UNgpQ+d2
	NmSrlgFvO3xFB+9lwrGMmIeNgvqe2Bad7DewqNf6tBPwZGojhAUXJcXZwfXh5c7oWv9mffwtrQwxK
	lLWLBsvuJOUODvZvwIFL6vTeghn9mncln3BdtEPqaYYMg43LFcr3soZYUfU0ZuX2p6bTEaPWHJJ9k
	dvkHAk1j5l1k7yJp4jSfz/XuTGmQcQjVEtTOwpBkh4DKpG8JQzfaDGIDe0RnSdxOl3aHiUBfhVmeX
	Vl6YSwaw==;
Received: from hch by bombadil.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeqc-0000000AWzS-31SE;
	Wed, 02 Dec 2026 07:33:50 +0000
Date: Tue, 1 Dec 2026 23:33:50 -0800
From: Christoph Hellwig <hch@infradead.org>
To: shao.mingyin@zte.com.cn
Cc: axboe@kernel.dk, linux-block@vger.kernel.org, willy@infradead.org,
	hare@suse.de, linux-mm@kvack.org
Subject: Re: [PATCH] block: avoid folio locking for anonymous direct read
 buffers
Message-ID: <aw_J3hvC3ImD65nJ@infradead.org>
References: <20261129204840905CnF5IJ-8V7Ee0ZNoXFVtm@zte.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261129204840905CnF5IJ-8V7Ee0ZNoXFVtm@zte.com.cn>
X-SRS-Rewrite: SMTP reverse-path rewritten from <hch@infradead.org> by bombadil.infradead.org. See http://www.infradead.org/rpr.html
X-Stat-Signature: s8dr5w6yxcocbia7jrrphoegqfa1rfnf
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 7CD2B4000C
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796196832-518329
X-HE-Meta: U2FsdGVkX19SXBiFtQhLm/GJGw/uNv3TP8M5SNWNQJxV0RwEJRmIhwzWKZMSt5SupOD/JrNySNichhqYD3gRAeQF0AnKi4rfAJN/upF3GkSU2gwlfIo3+dSBTYJgZSA7AYk8Tx1DQuAoNqhzP+BBpKYUTbYP2dJSYW9r7BACMk189K34WRCJ4s5KBv6H09+zNHq66CAZ4FmKOJPmgRFBcdX9VGOvTrtmjMAi8SzDxXUponlNQESzxorWcUiA+168Ys6nGNd25kAExTHkR5eSfN4Q8b0UdBeD/qPAvs0LXRlFdN5AcaN8L/3vOCfIG8g3t3vr+oUXGm6oL9hGpoApG9ZKN9QNEf7H5d3Gx7UUeO1do8gESdN5Hls2ypwfexRgf6vkjxyiQWRtvPPwuZuR/SyBzzanYq77EyHJIsKL46d8WiazngglOVXsay4giMtGMNIMqE3ELF42uAUQbk0XJuvob+CH00XP8+fgD7DqIEUSSE0Ww2Nrf94qFwNW83oIbI4iajRq0P53I0Mouy62KNEgXOBfThFvODMX1ZFbAGTQhgFMZZO214h+7cwTcUTHAjPdizxVmSQEmRM9Zah+zHFB0FHTCAxABJJfKtQiLchndUzm5bK8jOWrOBE1RYyceKeROHguE+huBvnANg9PzKcz8YtJysb9/B7/Slfdejsc5KLYSneub8WMUWna6Z3ILT+8TjcdzQBNLHe6vmi0heD6oaMyJU60dITnbYpaGtKjwQ6sK8yqRX5lO3+yOu97vntQEPEZUAZ1qQDzAR8wCkhuqAr89hcwgwR0hY+N3N1CcStrHzaj6PF+Foww4oyHYKkJQUpNyr5zrmlbnT7Wzu9EfjeGiDRyniabnnyrZRQ9t6ZoJrC42nare1O/G5cxYG1fRbtgTXjkFR6mHLOT6VuiBeJqYuUWhrXRvwoBMcey9xpSUlkeSPenF/K42bYMbS+Q6YkbxdoMFE9NaPz
 VFIS3hD2
 IoExehuyFCNIwECT2vVbyvG4JSL9vEcM/ZPa8tgXY2CE4NDy/YEJK5UlOv81MzXrWPLlfYNpuolURfHwKjaSbiig73IjHHpPN/aza/i2sgHkCsxr7XXCYnSbaBng0mguujwCz+BmK5QCiCRN9q5POImgNnRRAYlrgUrHBqepPTZ0/apjqWBilRgMuZ98U5GveTdWVAhIXd+/sMurqy7BmUVz9an7zu5D44V1SpZL1LWf0srl+MvsjQjp58rmQpo8keQaJdy/Afjbv/Q/UnKSq5/1vtdl6rZFrHMGLEm1sbcpqcbcQErPV0GjBU/pHy/qXDmrz3wBwgtrWgvWH5Y7P/NQm32NP+Wcsp6ggfvDOePfcSvXoGPtURK0bUAn5klytVyTrswB7H3U26T8DtdkCFRAu7J0SijV2bZQLHB7KcyIWl+VtYtcKEHGW+wkkzQ7e4P18uYl652t7PmH5dXV8hD7szYgsQTomlyxHbGH75AJggxU8NUB2CHmEvPT2gG5brnXLZJ3DV2JmKsbGZ542tX4ayVb/rprI/6HuXxi68i1oE6XlZSVuR682lbXLwOxEUn7WBUnDDbGHWo+YWCYEbpMOnmpINnJzzJCSbLPuthfeigSkh/xWfGWiZLLgOG4S68uSejYqdGV5s6K4PkE2PJ2jz+M2+3QutHTFsCRRJulBaWidJ1DLsTeGz8NdLbvNkRE/Cu8vntwaG5ZaWtIVsqrSd9Rc9giV1leUB4SItkwp3TyVaEaW0aHvCC1z+eeot78+hlAEw5aegzypC+7MnSNOF8v9c28e0LPAFSQFELflfVABGWIqIKMwJe74d7GLysnSy2vZPHc81wFx2hJajjupQNezfwoj3KdxxQug279elCT2NVCzgo+ywmpbaAyPeOpd+KTR4xb++PJZWa2ua1wj578aGC4SbAde
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Adding linux-mm for more expertise on mm locking rules.

On Sun, Nov 29, 2026 at 08:48:40PM +0800, shao.mingyin@zte.com.cn wrote:
> BIO preparation and re-dirtying before unpin can lock each
> destination folio. Preparing a 128 KiB read into 4 KiB anonymous
> pages can take 32 lock/unlock pairs even when the buffer is dirty.
> 
> Set PG_dirty directly for referenced anonymous folios outside swap
> cache, where folio_mark_dirty() reduces to setting the same bit.
> Keep the locked helper for other folios. Reclaim checks for DMA
> pins before allocating swap and again before writeback. If swap-cache
> insertion races with the test, swap's dirty callback also sets
> PG_dirty. The unlocked path can leave the PG_reclaim hint set.
> 
> On a WD Blue SN580, 128 KiB QD32 io_uring reads into ordinary
> anonymous buffers reduced median issuing-thread CPU time from
> 12.73 to 10.86 us per I/O across five boot pairs. Throughput rose
> 2.2%. Registered buffers bypass per-I/O dirtying and their
> throughput moved by 0.03%.
> 
> OpenAI reported this optimization opportunity and helped implement it.
> 
> Link: https://lore.kernel.org/linux-block/20250124225104.326613-1-willy@infradead.org/
> Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
> ---
> The read-only NVMe test alternated ordinary and registered buffers.
> QEMU checked anonymous data after swap-out and reload and shared
> ext4/tmpfs mappings after fsync and eviction. The specific race with
> swap-cache insertion remains untested.
> 
>  block/bio.c | 26 ++++++++++++++++----------
>  1 file changed, 16 insertions(+), 10 deletions(-)
> 
> diff --git a/block/bio.c b/block/bio.c
> index b0fcc69de653..e90169ca97f5 100644
> --- a/block/bio.c
> +++ b/block/bio.c
> @@ -1187,6 +1187,18 @@ bool bio_add_vmalloc(struct bio *bio, void *vaddr, unsigned int len)
>  }
>  EXPORT_SYMBOL_GPL(bio_add_vmalloc);
>  
> +static inline void bio_mark_folio_dirty(struct folio *folio)
> +{
> +	/* Anonymous folios outside swap cache have no writeback mapping. */
> +	if (folio_test_anon(folio) && !folio_test_swapcache(folio)) {
> +		if (!folio_test_dirty(folio))
> +			folio_set_dirty(folio);
> +		return;
> +	}
> +
> +	folio_mark_dirty_lock(folio);
> +}

If this ends up being ok, it should be in mm code, and havea very
detailed comment explaoining the use cases and why the checks are safe.

> +
>  void __bio_release_pages(struct bio *bio, bool mark_dirty)
>  {
>  	struct folio_iter fi;
> @@ -1194,11 +1206,8 @@ void __bio_release_pages(struct bio *bio, bool mark_dirty)
>  	bio_for_each_folio_all(fi, bio) {
>  		size_t nr_pages;
>  
> -		if (mark_dirty) {
> -			folio_lock(fi.folio);
> -			folio_mark_dirty(fi.folio);
> -			folio_unlock(fi.folio);
> -		}
> +		if (mark_dirty)
> +			bio_mark_folio_dirty(fi.folio);
>  		nr_pages = (fi.offset + fi.length - 1) / PAGE_SIZE -
>  			   fi.offset / PAGE_SIZE + 1;
>  		unpin_user_folio(fi.folio, nr_pages);
> @@ -1708,11 +1717,8 @@ void bio_set_pages_dirty(struct bio *bio)
>  {
>  	struct folio_iter fi;
>  
> -	bio_for_each_folio_all(fi, bio) {
> -		folio_lock(fi.folio);
> -		folio_mark_dirty(fi.folio);
> -		folio_unlock(fi.folio);
> -	}
> +	bio_for_each_folio_all(fi, bio)
> +		bio_mark_folio_dirty(fi.folio);
>  }
>  
>  /*
> 
> base-commit: 9437046953b2fb3bf55b36582450ea0267df82a7
> -- 
> 2.27.0
> 
---end quoted text---

