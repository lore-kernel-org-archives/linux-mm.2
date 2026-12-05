Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 874CF606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 07:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nILLMa40
Received: by kanga.kvack.org (Postfix)
	id 3A5D06B05B3; Sat,  5 Dec 2026 02:39:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 37D6A6B05B4; Sat,  5 Dec 2026 02:39:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 2BA1C6B05B5; Sat,  5 Dec 2026 02:39:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D8F616B05B3
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:39:57 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id AA105A71BB
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:39:55 +0000 (UTC)
X-FDA: 85509130350.28.CA23E6E
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 0130120009
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:39:53 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nILLMa40;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796456394;
	b=05Yq667mA9kHYsfr3z3lrGR/ASygVR3mCnh8boIQG+RxKFVvmhfG6jlIUGa//4+nZCK8zr
	xnAx1fFI24XVYTvLBbLuZiMd5e8q5oFhmaDjEsKVYAuii2DRLCimVSj1WYwCWgJthm7B0r
	smZfwrC7qOqt1FWB/Me7/t6i4db7NsM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796456394;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9nQ78c76LQi2NQHdb2PZMMXGVu8sY5mo5zgNEVQviA8=;
	b=yoPruE1VThA37zSmxY9n6ST8dQywzZVWqK2EXqbi01rmFNC6f0mQG4GZaAhDPVJCkBp1it
	wtpo95vvL6BUF++aBYdggT7WWG5tktaWFhfNf2f/vawPU3JKDRu+p7jJ7KlEB0LObz+ZLO
	T+jZS+By6385CJXO8V/+Ot7/GcNvBM4=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=nILLMa40;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E72C416F4;
	Sat,  5 Dec 2026 07:39:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2B141F0092B;
	Sat,  5 Dec 2026 07:39:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796456393;
	bh=9nQ78c76LQi2NQHdb2PZMMXGVu8sY5mo5zgNEVQviA8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=nILLMa40ALSBdRVUg/mSSY3qN/H0ILCjRvdduAmOi1KrkhkBPCcRvpwuRmDLzgze3
	 euScDg5ARWdpfCx0iuPXmxhfUI0ZVRyIihW+AbaJEl4zYbPwnfdDK0L92D2xc4syOi
	 svRyZg1n6Uf9k2i+Aw2bl0S13OLcyx6ok8tPJYNq2uNSqrjrT7dIctXXvc+fnrSaRU
	 MwDWI/Ud8YX8TyUyIytt8mtoReVrKgakK9snEQZ9x0qZk/nB/BOxpgOs9TwtmVUQh7
	 /BGYYWB8QvAE5evjr6aXUyBcvHVMtRstdZAJdfNEG55bgmeJolmGv1ryta26lWenOW
	 WOIj4zrnIqcYg==
Message-ID: <sashiko-outbox-251238@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 4/7] mm: add folio_mark_dropbehind() to mark a folio
 dropbehind and account it
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mike Snitzer" <snitzer@kernel.org>, "Matthew Wilcox" <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, linux-mm@kvack.org, "Christian Brauner" <brauner@kernel.org>
In-Reply-To: <ec92db9f65c5f8a1be9a71ad300e94c25cfa57cc.1796367526.git.snitzer@kernel.org>
References: <cover.1796367526.git.snitzer@kernel.org>
 <ec92db9f65c5f8a1be9a71ad300e94c25cfa57cc.1796367526.git.snitzer@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 07:39:52 +0000
X-Stat-Signature: a15nyhbtrx7c38crhhni1njpd9t4h59k
X-Rspam-User:
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0130120009
X-Rspamd-Server: rspam01
X-HE-Tag: 1796456393-53908
X-HE-Meta: U2FsdGVkX18Bn+YT7PM//JRBYdX1aPhpSSAf34vkP5NBa/BKK8ieDXJeBXknKTp7SGIR+catXxjyqTpFLkMkZHEB06UFlDGw5CXYdAsBbrwvQqSqFyTe0DgJW2oBJo0uQ5NbMPTd4R2BldPoyjS2GOqc9RIBwHQVnLfNxSQg2V2fiOGPXhT9xg6BrWK9xnUXH95gxp/tdVn/PUc4YgY+rNr+FedYjz2+WE6hdhalxuMHgDOfzMd6pn3Ey31p6elGkrvrEFK6OWO7h6FB2lEyvrb3uLgvc2FNGPH8PstPFaZ0QqxutHRgOxZKcs8LNZZ5WCCGSeo9Fci61Utf6hLlh5yN9h2Ca29SWJouWKucwXU3hj+lUs7N8fYgCOVtkvk/SGF2UhVv5CLzz1Q2fxzOnzvyQ8+5gVtUyamQo0MrryZQr2zCy4QNBhuHqZQQcBCcfuJNsccmSkFdol6fdjZt/TD0P8JzFJ+pN2vMrNlKumXD5NwxInXL14JivIyAtaWxB74prk//g434Gy3UoOyKHhojuH0Qb76GZpyWpJO5Dd716OcoCUhUt4OlM/WrfpyhV3jlJmNotdCDvQ2Axp7Ts77q8XhYhEAz7pzJPBfL7kz2j34Jh7fFJfQ2Y7/3mBaAGEepa5BdzF6FxCeCPvlILOD+G2woadH3GUJZArxv/aeBBIw+ctbyNk3fUYuc6KP78L3sKJkQSqiWg+YNEaRiIrrxum5nmojfM3G0S4Is4TkcWcPQxHjHHCKqq6vkugH+Yf6LbwBQrtYs0n674mJ7ygQDjsdz1hE+TZVCFUnsuig7XQlzgvDBryj8NayBvzpfw74QSp6dlmN/I+mt0nLrRWuuFzZ5foMihNGe6H0pnfeE3XK6l3i6FfiY2dt4o3KXP7fu3AHiHxu7u9+qfKiaIk289vHQ6h/Y7JPdDfRKkSzhYw8KJS7H5Db4vUMNzp+7Ch1SgoBWAHK2U/TA8iT
 zgrIn8pg
 W4tqJnFQslvGcDANFKRzxcOlv3kmYQcRZzfj1yn4X7307+GwcNFrbyuxc7lcTBW/B5nWdPKIfH74Y3k4sysjqoBVSump2ovU3hpR3lZD3Iw5Iwjnevpo0uAOx963NlAEC+s+XtCkSe6Fch2bQNKZNDoch2FE2Ryeck8ddT7eML8/+eIUBJeRSae5voDfPTkiuTa74h2VyFhBAU+6ElQNs2ebrjCXy+hl4ppnudotbWQUDuCg+x+fnR8+ZrtyFMxwEioYMLwW+r41YoTLPS/U+n+82OiY1J5Jb7B5oQTaGysudp1P2fAwNBHIlxx5pnAd+I+u9rIm+xeznK2+XyoJDk9FVkUdD6VUkOzOht1gthWESKdI7NZkJQ2X9EmitbT0I5MO07pEbs0f15LbV22esBM0DxcEZpeoPmWTzRRJOVezIPahuK/SLLj44hlm79hVP+5Bx2GOu7DSN2AMCWEMYSzRIQeblQob1DeYIrUXGOWLJ3SGqKy/7Q10ge9M6DE5tSqeOpl4LWO1og53BfODY5mTpDXyUC6xaHbNisITwUnX5N5FnoWSPfyafTNd20C5lJcXNGl6Q9T41vbHMsC08IaibGaS+lC0Ogdkm8a06/CD+qod5EpvlakRYr48iaPeyOfUhw3tll2SJn7abqIt0KZUXP4yExWvAzO2ewfFxzmGz7HZTcteVsgfaJrQzhTj8socZ0xultJoolvEq+ak7GO8vyYvc/OCzY0L9rEgAiL8HPhWsGf29gn52kAl6PBUQU51+6i28QZLNlZegoRsCf/6bRu7JtZFlmeeRUGQ/goiZWVqe5RqhMgon5X2hFBDPyiqywv+DUJv9hZt9uYPHZNnVxA8eijqlAPaIJMInRRH7q5Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: folio_mark_dropbehind() misses unlocked non-pte dirtier
  race
--

commit 58745295037799f6e54ed4a50a7c62fe9301b14c
Author: Mike Snitzer <snitzer@kernel.org>

mm: add folio_mark_dropbehind() to mark a folio dropbehind and account it

This commit adds folio_mark_dropbehind() to mark an existing locked,
unmapped folio with PG_dropbehind and account it in WB_DONTCACHE_DIRTY if
it is already dirty.

> diff --git a/mm/filemap.c b/mm/filemap.c
> index 9ecd5060ea4c9..dc270b668258b 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -1654,6 +1654,41 @@ void folio_end_dropbehind(struct folio *folio)

[ ... ]

> +void folio_mark_dropbehind(struct folio *folio)
> +{
> +	struct address_space *mapping =3D folio->mapping;
> +	unsigned long flags;
> +
> +	VM_WARN_ON_ONCE_FOLIO(!folio_test_locked(folio), folio);
> +
> +	if (folio_test_dropbehind(folio))
> +		return;
> +	if (folio_mapped(folio))
> +		return;
> +	if (!mapping || !mapping_can_writeback(mapping)) {
> +		folio_set_dropbehind(folio);
> +		return;
> +	}
> +	xa_lock_irqsave(&mapping->i_pages, flags);
> +	folio_set_dropbehind(folio);
> +	if (folio_test_dirty(folio) &&
> +	    xa_get_mark(&mapping->i_pages, folio->index, PAGECACHE_TAG_DIRTY))
> +		wb_stat_mod(inode_to_wb(mapping->host), WB_DONTCACHE_DIRTY,
> +			    folio_nr_pages(folio));
> +	xa_unlock_irqrestore(&mapping->i_pages, flags);
> +}

[Severity: Medium]
Can WB_DONTCACHE_DIRTY still be double-counted when an unlocked dirtier
races on an unmapped folio?

Checking folio_mapped(folio) does not exclude unlocked non-page-table
dirtiers.  For example, a GUP-pinned page from an O_DIRECT read (such as
nfs_direct_read_completion() calling set_page_dirty()) can be dirtied
without folio_lock() after userspace has called munmap() on the VMA:

CPU0 (unlocked dirtier)              CPU1 (writeback / RWF_DONTCACHE)
                                     folio_clear_dirty_for_io()
                                       /* clears PG_dirty, keeps tag */
nfs_direct_read_completion()
  set_page_dirty()
    folio_test_set_dirty() /* 0->1 */
    /* pauses before i_pages lock */
                                     __folio_start_writeback()
                                       /* sees PG_dirty, keeps tag */
                                     folio_unlock()
                                     ...
                                     folio_lock()
                                     folio_mark_dropbehind()
                                       xa_lock_irqsave(&mapping->i_pages)
                                       folio_set_dropbehind()
                                       wb_stat_mod(..., WB_DONTCACHE_DIRTY)
                                       xa_unlock_irqrestore(...)
    __folio_mark_dirty()
      xa_lock_irqsave(&mapping->i_pages)
      folio_account_dirtied()
        wb_stat_mod(..., WB_DONTCACHE_DIRTY)  <-- double-counted

Because folio_mark_dropbehind() sees both PG_dirty and PAGECACHE_TAG_DIRTY
set, it adds folio_nr_pages(folio) to WB_DONTCACHE_DIRTY, and the paused
__folio_mark_dirty() then sees PG_dropbehind and adds it a second time.

Cleaning the folio later subtracts it only once, leaving permanent upward
drift in WB_DONTCACHE_DIRTY and causing subsequent wb_check_start_dontcache=
()
kicks to pass an inflated target to wb_writeback() and flush unrelated
cached dirty pages on the same bdi_writeback.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796367526.gi=
t.snitzer@kernel.org?part=3D4

