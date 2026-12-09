Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE7A2606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 04:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P6q5ycWb
Received: by kanga.kvack.org (Postfix)
	id 7363C6B05B0; Tue,  8 Dec 2026 23:06:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6E7236B05B1; Tue,  8 Dec 2026 23:06:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5D5256B05B2; Tue,  8 Dec 2026 23:06:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 325166B05B0
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 23:06:08 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B0959C02F1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:06:07 +0000 (UTC)
X-FDA: 85523106774.26.E2B63CB
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf23.hostedemail.com (Postfix) with ESMTP id 05709140008
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:06:05 +0000 (UTC)
Authentication-Results: imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P6q5ycWb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796789166;
	b=2ooSy3tj1j2Rfpj01+Ou7VE/15NedWYF0G9+sXHEZrC9+qDn0uXZ6lcjoXsBZ5q5h1u3+U
	NV4msFiOX057XtRPtl5HEaerDlMEk+qaPXvWCgJ1S/HhmHWiM9UN89L2/4v1go9bhOD7kO
	YC159sZ84JN1GiQzUHieb2Ylvw0KLSI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796789166;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=xFZAQa/eA58n3PRVUu8O20vOYu80Fcx4yie/uXS3QBQ=;
	b=oIJikNr7haDQys0sWtOa2APxL5Hv5qO6cVVvMDT+OPK2+Nk4cbSE7C4mv8k09JdqpM5ps5
	25aD38eT6FTtw6/fuMeSm1CcF6FUgO6IttXgcdHcCn+zLSed2M4lJu9jhadIQWPbAItpKp
	UkAtTuF0sCPRKMkJstRlFEQUcvFrXpU=
ARC-Authentication-Results: i=1;
	imf23.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=P6q5ycWb;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf23.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 18B2E45096;
	Wed,  9 Dec 2026 04:06:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E2151F0092B;
	Wed,  9 Dec 2026 04:06:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796789165;
	bh=xFZAQa/eA58n3PRVUu8O20vOYu80Fcx4yie/uXS3QBQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=P6q5ycWby6Q+yuGkTc/Y4dfAL9E9cZXIHx5J3xCfN7nr2CypwZBwxeSMnWtgZh3Qx
	 GeXUh6yf5Ud6c7sMudK50SerHbAJojo1tB2KQ5hrX3FF1SGYMOV7pCn+9Ac2VoDhyd
	 e8PQatfyMmLEv/1qZg0AFItzkCWVX9GBgCWEOKcjqFVKPx4KwAkQK7XHyEDgeBHbv+
	 rsBIG7rG9T4UGsITYYl/TySRo6+IFV0zF3LIxW1ocIjbg0+ExrmqqEm8n/9YJJtUtA
	 IMxB7EXkuS+674P2/4yJiAsZvai4OWQ4c0r8hfRGcrUHc58FSKhKSqVH8icofgfVf7
	 +xQxr6IGg2nOw==
Message-ID: <sashiko-outbox-258011@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/5] mm: take a folio off WB_DONTCACHE_DIRTY only if it
 was counted there
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mike Snitzer" <snitzer@kernel.org>, "Matthew Wilcox" <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, linux-mm@kvack.org, "Christian Brauner" <brauner@kernel.org>
Cc: "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Christoph
 Hellwig" <hch@lst.de>, "Anna Schumaker" <anna@kernel.org>
In-Reply-To: <20261208040551.94273-3-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
 <20261208040551.94273-3-snitzer@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 04:06:04 +0000
X-Stat-Signature: qry5wbnjdkyeo8ursja17kron7d5htkz
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 05709140008
X-HE-Tag: 1796789165-107990
X-HE-Meta: U2FsdGVkX1+CexjHk/gP4eYqj99bm1ntYc/f3dyOMu10mjprXcuT0mDUBDhbXDY0uRKgBBe0+i03yLtiWXVFiqUbsjIeyznqR8ugroGnwfRTpOYR89tquUg1u/BO1Z156a+CDX4/A59SLEcMac5a1TRmo1a23DuDtVuxlzLSwXjolDTagXwclu0Pcems074+aisuihwldzmefgYaG73Uc3LgtjCneRhhvII7vqrwKodWYgur8pY1IFr/7S7SFxPUuQjhr0ZnVM22FwPVFDEDJouRWfuxuZL0q7RG8d1dODAGIwYi+fLhdLpDApbPVTplbJqY6czvzyRZoxRdYXWQW7DJ9/T2NYo+OnRwCEq449u5WIhQtXv/jTcYiMCxGurmtTx62EQyBeRbXjAIXPVTmjFw9zZiJeC/LeDqSfZ1kwWF8OBl290QQOss48j54SY4vzzOxtCg4XQbjDqE9pVtqPKpUH78e5WanGzSWU0HXTNTMgVhOo7hougjVzvY/yTokkiBCGfWZk6YdWNHuXGtK2hiqDwfoTjxw+GmHfB+TU8TmCWgHTd+75wwYuFeUN1ZVueVT76wjWAXkRhBrzCi/4rspMCY3Re44AwuG9p4nqZWiKNWxpgW94NivADxY1t+xcD4C9vx0D1GVq1doO0Ige8k4/h73WS1XYARuvhVLvN8UWawouU3SDAsJjSQ7iAb7Xp93Usf+zLmkaawahcCX6tY+ezAa1sL5eFfcaV8ovbJ82orntAuYCTRLq9+ILt8zRWNypNjW9xNY9IYiqbqO5jqYGLKs6BBGruwWIqT42civFSHnfqW+/4TS3zoazsJkf9mdYe9Cclsr3Li4PdTkLPcaWjBB+B3xYV5McWYekN3FFhv2n5utPnQNgrhGxs/T8zGbJdcbLB96PBKXYCYbFz+McVro7sZ2WPD1TVaJXz0xWHLSudGJWMuLuAhsJ+Cjdm8Rq9qQgE5Pbr4mz7
 h/CY3dIt
 e9emkh9OQ3yOeXt6UcnyZ19Cx3PqR5JmRAM55Wc9WNkb2O5aj2K3ZKhXvVV4mO5IiWQj4yeI/8qHnmn8AjX64Fvl3Blp8phbnw8ELxfJTTyj9D7gVTjsLaiX7Ymmv8jzz+jHuCVgC79ReI7bttJvTvM9ASC8Ogv89Kdd71Ow7qqHlSUq+dfag5DRzCMqcs/t5dQRBLPDBRXheevGa6YE4KsjDE7FZ4hAbYEilVAoqA/f1EC+iGjK76arDRyFScKJ2hc0gt5sOih+PuKXrChv7p1sR5oXhxguqOhGqYrEOoMY+xnB7JltGzU6B2ALZjebHLGqzywzNQ8Tww/jtTwOh0AMyujHHYRrq+sc02gOrIsRhakQi+FfuaHZLFplmRC0i/b3UDrSs4yHdnalPxybEdkvCWqc09L8O/Lii+PwRvvRXqaLYEQ+DSpx3Vfo8XC8HWvbF2QG8o9B9m9ejPQbO/tGPgdwdlO7802kkD7sPcZnpbkkEOxdad9tpf7lduvACJT27FbFkWW2BgJhdSEmr9Le4l4z3A4AMh1Q1re2NIasLTXksa/tpYUnznRRlNeQ4dLbJIGNcKp4oEyJxhEIf370Wxb3aT8Kg7QjZCKu+yj/9Tz3JIzdOrTrsqPZEP2jLL8pTaNxVIeAZ9zAPmJe1v5nKErus24sDaWdmWuiueYJPU8qf6vkx1ZdZ1j6Q9J0UHvTc7U+1Oqx3fSU++ODD3fXHI4iotH0kdVhBifYDCd2hBO9GJutGxZBtwFlnXLAnsmQD3vO1Xlc38RcyRrPTs4i20KJliO1fApxGMA0foOAH6wCHZqY3IVXkojEw+TkGwPz3TimLjPWXX3Utbew72dbfnpj+fQmEWdxT
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: filemap_clear_dropbehind() can still underflow
  WB_DONTCACHE_DIRTY
--

commit dc77744424e5ef7a095dd87c50a0873ea718c701
Author: Mike Snitzer <snitzer@kernel.org>

mm: take a folio off WB_DONTCACHE_DIRTY only if it was counted there

This commit updates filemap_clear_dropbehind() to lock the folio and
mapping->i_pages and only subtract from WB_DONTCACHE_DIRTY when both
PG_dirty and PAGECACHE_TAG_DIRTY are set.

> diff --git a/mm/filemap.c b/mm/filemap.c
> index 26f776e679ab5..fd79ca97cc750 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -1956,22 +1956,36 @@ void *filemap_get_entry(struct address_space *map=
ping, pgoff_t index)
>  	return folio;
>  }
> =20
> -/* Clear the dropbehind flag of a folio that a cached lookup found. */
> +/*
> + * Clear the dropbehind flag of a folio that a cached lookup found, and =
take
> + * the folio off WB_DONTCACHE_DIRTY if it is counted there.  With the fo=
lio
> + * locked and the i_pages lock held, the folio is counted if both PG_dir=
ty and
> + * the dirty tag are set.  A folio that another task has locked keeps th=
e flag.
> + */
>  static void filemap_clear_dropbehind(struct address_space *mapping,
> -				     struct folio *folio)
> +				     struct folio *folio, bool locked)
>  {
> -	if (!folio_test_clear_dropbehind(folio))
> -		return;
> -	if (folio_test_dirty(folio) && mapping_can_writeback(mapping)) {
> -		struct inode *inode =3D mapping->host;
> -		struct bdi_writeback *wb;
> -		struct wb_lock_cookie cookie =3D {};
> -		long nr =3D folio_nr_pages(folio);
> +	unsigned long flags;
> =20
> -		wb =3D unlocked_inode_to_wb_begin(inode, &cookie);
> -		wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
> -		unlocked_inode_to_wb_end(inode, &cookie);
> +	if (!locked) {
> +		if (!folio_trylock(folio))
> +			return;
> +		if (unlikely(folio->mapping !=3D mapping))
> +			goto out;
> +	}
> +	if (!mapping_can_writeback(mapping)) {
> +		folio_clear_dropbehind(folio);
> +		goto out;
>  	}
> +	xa_lock_irqsave(&mapping->i_pages, flags);
> +	if (folio_test_clear_dropbehind(folio) && folio_test_dirty(folio) &&
> +	    xa_get_mark(&mapping->i_pages, folio->index, PAGECACHE_TAG_DIRTY))
> +		wb_stat_mod(inode_to_wb(mapping->host), WB_DONTCACHE_DIRTY,
> +			    -(long)folio_nr_pages(folio));
> +	xa_unlock_irqrestore(&mapping->i_pages, flags);
> +out:
> +	if (!locked)
> +		folio_unlock(folio);
>  }

[Severity: Medium]
Can filemap_clear_dropbehind() still underflow WB_DONTCACHE_DIRTY when an
unlocked dirtying path races with writeback?

Checking PG_dirty and PAGECACHE_TAG_DIRTY under the folio and i_pages locks
does not guarantee the folio is counted in WB_DONTCACHE_DIRTY.  Paths such
as mark_buffer_dirty() set PG_dirty without holding the folio lock, before
__folio_mark_dirty() acquires i_pages to account the folio.

Meanwhile, folio_clear_dirty_for_io() decrements WB_DONTCACHE_DIRTY while
leaving PAGECACHE_TAG_DIRTY set until __folio_start_writeback():

CPU0                    CPU1                    CPU2
folio_clear_dirty_for_io()
  PG_dirty =3D 0
  WB_DONTCACHE_DIRTY -=3D nr
  (TAG_DIRTY stays set)
                        mark_buffer_dirty()
                          folio_test_set_dirty()
__folio_start_writeback()
  PG_dirty set, keep
  PAGECACHE_TAG_DIRTY
folio_unlock()
                                                filemap_clear_dropbehind()
                                                  folio_trylock()
                                                  xa_lock_irqsave()
                                                  clear PG_dropbehind
                                                  WB_DONTCACHE_DIRTY -=3D nr
                                                  <-- double decrement
                        __folio_mark_dirty()
                          folio_account_dirtied()
                            PG_dropbehind clear,
                            skip +nr

A similar race happens on a clean dropbehind folio: if mark_buffer_dirty()
sets PG_dirty and folio_clear_dirty_for_io() (or __folio_cancel_dirty())
decrements WB_DONTCACHE_DIRTY before filemap_clear_dropbehind() clears
PG_dropbehind, folio_account_dirtied() later skips the balancing increment.

Once WB_DONTCACHE_DIRTY drifts negative, wb_check_start_dontcache() sees 0
from wb_stat_sum() and DONTCACHE writeback kicks write nothing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208040551.9427=
3-1-snitzer@kernel.org?part=3D2

