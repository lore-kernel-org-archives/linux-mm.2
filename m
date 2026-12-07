Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AF07606A681
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 20:30:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=P+O0Mrbw
Received: by kanga.kvack.org (Postfix)
	id C6E206B05B5; Mon,  7 Dec 2026 15:30:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C462B6B05B8; Mon,  7 Dec 2026 15:30:02 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B5BD26B05B9; Mon,  7 Dec 2026 15:30:02 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9765E6B05B5
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:30:02 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 2D2FC140875
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:30:02 +0000 (UTC)
X-FDA: 85518328644.20.BA5CF47
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	by imf25.hostedemail.com (Postfix) with ESMTP id 03EF0A000B
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 20:29:59 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=P+O0Mrbw;
	spf=pass (imf25.hostedemail.com: domain of willy@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=willy@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796675400;
	b=tlgjqdi4YzD3Q4460lWuRvDLMabJBK3NfaHqHz5dQtt4qKJo+0eEqVf8uv5LKc9ROk4XS2
	9yln4/AAS5iAHa+nt5sU6EAhfAnoDelWzDEpbRp19IEEUUW1TvSNAPhE5RIMjws8LO2wUQ
	gVreyEsuMZ/Qj1tbc3LlNQ84mpDXUrg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796675400;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kTC34fTsO0e0LTgcHW0smWeEl10RIGKo1/BRFfbgwbA=;
	b=a9YGrfs6ut1RWDE4awVfAyC/EwuJ7GEZoWiglySz7iCxi0p3PasuL+te4hV4tgTI4l6vmX
	lvE6A/wDIVG+kYIV2jEN6xy9RilfsNYKwp2X3IjkEkp5qDylHPVR8CnusDeVRVy/VXt84R
	oOU+zMVuVx0IzG98yuvd9H+uDbZCTL0=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=infradead.org header.s=casper.20170209 header.b=P+O0Mrbw;
	spf=pass (imf25.hostedemail.com: domain of willy@infradead.org designates 90.155.50.34 as permitted sender) smtp.mailfrom=willy@infradead.org;
	dmarc=pass (policy=none) header.from=infradead.org
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=kTC34fTsO0e0LTgcHW0smWeEl10RIGKo1/BRFfbgwbA=; b=P+O0MrbwDUhzU+QJxb1ORBR8dF
	/GJGFXndhES/azaGL6oBs1a6OqADYgoopiy4C85g1LjHzUIbc2cKWdNluwruSZnAADGwsA4CVpY97
	PaqKNf1kw5OyONXe9j44L5cSZcUVLENgdVW3KRf1isqyIJS0ad4927RD70BSS25UuXU4MMlABA6Xu
	o96qPV/ECcnP224C5GLcGjImz6UkP7Q60pDO5vbGKr8DU0vrMV/bC0At6S1WmSx+1wvdReSvmjhOL
	Jk0dzvoJg3uUW9KljyiZEMNTyVlez1YBtlltd+W8tEt5bgEYPkwKYIE0W+BgkeC/Lg3Owf0kCCz5V
	ljT+1GFA==;
Received: from willy by casper.infradead.org with local (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafLA-0000000AcAL-1ziq;
	Mon, 07 Dec 2026 20:29:40 +0000
Date: Mon, 7 Dec 2026 20:29:38 +0000
From: Matthew Wilcox <willy@infradead.org>
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, jack@suse.cz,
	david@kernel.org, axboe@kernel.dk, Christoph Hellwig <hch@lst.de>,
	hannes@cmpxchg.org, jlayton@kernel.org, brauner@kernel.org,
	tz2294@columbia.edu, ritesh.list@gmail.com,
	chentaotao@didiglobal.com, ziy@nvidia.com, bigeasy@linutronix.de,
	liam@infradead.org, vbabka@kernel.org, rppt@kernel.org,
	mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com,
	gourry@gourry.net, joshua.hahnjy@gmail.com, matthew.brost@intel.com,
	ying.huang@linux.alibaba.com, clrkwllms@kernel.org,
	rostedt@goodmis.org, linux-mm@kvack.org,
	linux-fsdevel@vger.kernel.org, linux-rt-devel@lists.linux.dev,
	kas@kernel.org, riel@surriel.com, shakeel.butt@linux.dev,
	kernel-team@meta.com, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/3] mm/filemap: clear PG_dropbehind only on clean
 folios
Message-ID: <axcXMjumrwrtxKOv@casper.infradead.org>
References: <20261207195856.2262491-1-usama.arif@linux.dev>
 <20261207195856.2262491-2-usama.arif@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207195856.2262491-2-usama.arif@linux.dev>
X-Rspam-User:
X-Rspamd-Queue-Id: 03EF0A000B
X-Rspamd-Server: rspam03
X-Stat-Signature: cpwa9pox3659syofj68cghrcaajx7d4z
X-Spam-Status: No, score=-3.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796675399-616645
X-HE-Meta: U2FsdGVkX18eBindPN3SZ0t/qzWfsvzpmbNxuBaoOdSUDLkyR28IxHGMl8DV95ubImsZAndGfGWIO4FL7/zRbkGURIPqFFDjSluiyNs6uZtF2Gbk0wnsfcR28VJeBG4sw1yukj/R+C2qdr4MoVIZtiky5+5f9/jutzUc8r7/COXaqJ5C5Wp00JsojTEwAue60dqosBO321Sh3qLLkIlLyKkpz6dRr43XnTwn7NF/XlMxmaSvqYsyvETnUY7dntuJ/qbVlw0K1ZCefBvTtwX/r+I3rL1hyO7hTAb71+tAWx/P0EDgjqhvAx8qnqHdiiTEtfBJ6NVHvmcckwOTW3vLD2vNI2JGqB9CAKsox91A10FfmBJxBvOOLEONIQ2SwAKXue1acjZvpfiRlhZDXdHB4pgUwPPWE+FzuSV3QQBmxklRjt77Qled5XHc5a1eZxoRUxHKg+yGwUBnr4L83qTDj8mq15eIslMAbOOhP13MkyJ8b7TZ9T8hXKRViFOaU52nB4+XodMQlgkrnFYYvvG89Nk4i9pm6khx5TlLo6K+R5/lhSMzK1l8yVhZyjY119XjO9Q6yzMWIwb01/YyFBVo0P0mjdjcB4m7EA5iU3gSYotAsi8ysCrH/n8OY8J2ARfneWc6ae+yZn1989f21LGIgKALC7Znt1c+8/53y0Bo5BaC2qb5p6cexIDxyuU830sIaHdwF8ZECsbkO76Tts+s4mOhqeudw6LARGjwyMRnlRQOljRzKknIXsM+m9AgOOyPEV90hHk38qYHMQgkWODiOXeTVissQlrRPXOs6Fa69oL+ajdb+TNYb8o3Tj4dbnD6Xd2MO99D9XAk+V0+rMdqVcQRu/IkcNjINS2Wv/OvGALJGH5tyoeMdfJXs7xVLEBf7WekA8QXstZNe3p5Y4NJMcCPNPs3IGNF0oqGTvt5TGQ+gJEftAQQ7wrrlnUWGVQcBE1PKvOzqBtIwFVxmX9
 /s2yKHfc
 yih26wTk4EEVLnfdU3AZXcKFqHc1tYurIq99Xnh+nDKZ++lv506YcH6ZTPM1UBxdZTpNnPpMOzdkYnAhXKna2yWyiSG/7CXGrFTmz2cvROK8XxEfO/J8S6piygj3tf/wcvkWJY5589vRt/vbyVe/N2iWkwXa6syzmUneKY1H782pO9T6B8qx/IHr6Xc7ilBRVLpE7J/mYq2Lyxcoq8u/2xH3lIOnUBVH2qHyyEFBlRNpvvfYZAB4HesjP9mwITch9x4GgbFMiUP71m1jioE4oqor2WXW+0I7v7x2Dg+N7ujeFcnhozn/ybhoZxRoByRnDjWbbGnTaX7xHxoMAOHZBZ54p1dquJmiVLbaxaXKzGKENSHDNRe3ddtpFS1ybmdV7hQki1GHNPaUMZFhniHiBtkEbW8I/6+RDZtjZWNhMVMpZrkoyPz+div6WG/TrI2UB/95ZF6spM4zVxbsbGse0fwMj5GQMHPtuI6OUQYFxIExwCHGM0J+0BxVTavmKW4kmzXJJDEyXo5Z5dGw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 11:58:05AM -0800, Usama Arif wrote:
> +/*
> + * PG_dropbehind may only change on a locked folio that is clean under the
> + * i_pages lock. Dirtiers set PG_dirty before taking that lock to count the
> + * folio in WB_DONTCACHE_DIRTY, so a dirty folio may not be counted yet.

Don't leak so much of the underlying implementation into comments.  It's
cnfusing bcause there's no mentin of PG_dropbehind in the function.
Say instead:

 * The dropbehind flag may only change on a locked folio that is clean
 * under the i_pages lock.  The dirty flag is set before taking that lock
 * to count the folio in WB_DONTCACHE_DIRTY, so a dirty folio may not be
 * counted yet.

Except this is miserably bad writing.  Instead:

 * Both the i_pages lock and the folio lock must be held to change the
 * dropbehind flag.

I'm confused why you mention WB_DONTCACHE_DIRTY here.  Maybe because you
used to adjust it in a previous version of this patch, but does it still
make sense to mention it now that this function doesn't adjust it?

> +static bool filemap_clear_dropbehind(struct address_space *mapping,
> +				     struct folio *folio)
> +{
> +	unsigned long flags;
> +	bool cleared = false;
> +
> +	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
> +
> +	xa_lock_irqsave(&mapping->i_pages, flags);
> +	if (!folio_test_dirty(folio))
> +		cleared = folio_test_clear_dropbehind(folio);
> +	xa_unlock_irqrestore(&mapping->i_pages, flags);
> +	return cleared;
> +}

The function itself is fine.

> +/* A lookup without FGP_DONTCACHE keeps a clean folio cached */
> +static void filemap_lookup_clear_dropbehind(struct address_space *mapping,
> +					    struct folio *folio, fgf_t fgp_flags)

Indenting to match the opening paren is a mistake.  It forces a
reindentation when function names or return types change which obscures
the mening of the change.  Just use two tabs.

