Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C8D86606A322
	for <linux-mm@archiver.kernel.org>; Sat,  5 Dec 2026 07:40:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SsWhY6LO
Received: by kanga.kvack.org (Postfix)
	id 21F0B6B00EF; Sat,  5 Dec 2026 02:39:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1CFA96B05B2; Sat,  5 Dec 2026 02:39:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 097956B05B4; Sat,  5 Dec 2026 02:39:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 8932A6B00EF
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 02:39:56 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 8271C80323
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:39:54 +0000 (UTC)
X-FDA: 85509130308.08.E91BB01
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf01.hostedemail.com (Postfix) with ESMTP id E574840003
	for <linux-mm@kvack.org>; Sat,  5 Dec 2026 07:39:52 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SsWhY6LO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796456393;
	b=jD5LrRgy//ces5mquwiI4R8AvkqJpIJQLnBHFZiPsKZ++iAE8Z+fmcLwCVlgoPj2cQUpPY
	DYaqNsrPvGBauCZHDAL43guVRnbZU4/bxZeSX5V4/7TOS9hIaVHTkKmaY9xKk4+bmyUxKL
	UyAKUe4BndYiUAu6UN8kSMFnBc+TerA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796456393;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=VE+NJGvoOvV79hjM9TqAn+0ubmPjRV+S/kcHzWx4B/Y=;
	b=qgvwsoe3L6uewQC6mVKVpeHNroONloWVTc5kPEad69h235J2T49m1tvNVINNo4kO0NSiny
	QX5mqxUQC8l+o3jY10pl4YXyVOAQ0Nca/Y1ZFFhWUoLmi8vIJ0Hp2G93AP5DmxbxGY0Zn6
	zTVtIbE0EbrvUAK41XiqHW9Zxi+D3ZY=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=SsWhY6LO;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf01.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 024AA6133C;
	Sat,  5 Dec 2026 07:39:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79A7A1F0092B;
	Sat,  5 Dec 2026 07:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796456391;
	bh=VE+NJGvoOvV79hjM9TqAn+0ubmPjRV+S/kcHzWx4B/Y=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SsWhY6LO+ggyVb/5ymukJQVnjWfwk6USH7V0M8lKaxTO5aNItyQiGDfAvY47WtshB
	 Ba+rWWq4O476hl2ieBoISSri6i8W5xnt5jPlDw3z3QD0KB25cadlMRjc0WyN4n8ml2
	 WhxE6P7JTR/SR0UwARkaziuu+npcQGzEaG177hWxTrFVLzFYr3A6qjeWoOifoArP0Y
	 SCwyOy0mBh+bez6P66jchYWTzQh3pMBXQaRj3sHbfOLwUbtSE9pXpZSnH+jEQU/yad
	 IOtkTXd5LAhKTM7gvFiIv0vuNVcffCw/uo0jX8h2NgY5OZpotLky50OVmIiTrqez8d
	 /MVv4bTliiwDA==
Message-ID: <sashiko-outbox-251236@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v13 2/7] mm: take a folio off WB_DONTCACHE_DIRTY only if
 it was counted there
Reply-To: sashiko-reviews@lists.linux.dev
To: "Mike Snitzer" <snitzer@kernel.org>, "Matthew Wilcox" <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, linux-mm@kvack.org, "Christian Brauner" <brauner@kernel.org>
In-Reply-To: <2a621c714b77f50436cbbd0edddbce0ec591b5bc.1796367526.git.snitzer@kernel.org>
References: <cover.1796367526.git.snitzer@kernel.org>
 <2a621c714b77f50436cbbd0edddbce0ec591b5bc.1796367526.git.snitzer@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 07:39:51 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: gqaw1mgm9d1zjdcm9tds3psrp13ndkkq
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E574840003
X-HE-Tag: 1796456392-857979
X-HE-Meta: U2FsdGVkX1/Rc5NKAlImM3nhuL7951v1bWLs2u/di4+uX+58ZaBuV/jjulJFCb5W8OM1leYehdkfRG9CJkqi2UMZ2egNEySmK1kzhBInHjt5oLZCb0os2ehoXrmVV3/70bh1VrcR2ebbyg3v1I7Bg9N16+SndX8kBCEbADqLNx7GY+8+JJm0RODv+/bysBXd3LqGAVKO+yL2i/uqmz877Nbbq3f4me5vs/f4nSGzsFsya2WsLvXifTDl7l4iqfd48kZbNyR8mycfvwb8VX6niIJBmAwqP9zNZoQg+br68cPZDwQVDFqF4yAGuH3VrMEUawj6WmnN+/dCJin8wRNR7P93IoZ5F6iXd8dTbBiOQ34Fvn0lmZlMhj/IaLLDeXSjR3KORH1XScBAtuGcrNlly1m3G8D8GzDrds3ihnV9OQ7vAmOTx+ck0iiitHSHRFbg4Vz7oo6TDAuKcKcy2NAek1cF2YBgJ1sYk6Fs2chUYMjEFHejfzrEcXRg13pIIteZ4fehjNlzLMBZUFahhq5E2667y1fFyUmIPlx2TBiVyW0j+5/uaW5ikyITApqJCbp3pg7Dt3eoajyAWAs2ID8b90ig6Zpq451PAYxU6XpeLe7phthtZ4992FrU9cyrVp4vUAPrXj9OfvxIzR4W3maN1wKP+T+xxH1SgeC+nZraSgjbJVu6oSLZ5zAsvSC/2CAcs012MQmBc6bnytKRbtMwOFPZCS7U5tONXt7RuH+O7yANZp1Px9DOQLQieNA03ox2lBc8xINRgVaOGRYcpsHfFdVmUuRF5+ukDkPStXBIiRG1Zvy6KM0gclDKWft0cA9UF3iJb7PqkGySdv9BOAhQvmLhh2ekinvKpnDYpqBdg2qVPjR4Jm4CfGyB+CNYjmM5gCkNK7maJOLmLMWWpIV3zBjQ3w1Mx2MoHOpNbUDd2td4UbDXA+8PxT9AmzFcyNs/yo/s0ZsbYyEmugw+ZIs
 iunmdbUB
 Nc48czz8lgm9a+pwXx8L6Nfadj7WrDWF3dbYe//EjMGNon4kW8AGf+kBhWiFz6wZC/4TKBuJqXlV0PGUXnwmFqlNwEUxUtwE68iwLJwE7OT8tLt21LMBARSaMftexc1siZNSgIUXa5/Qxxaa0nW6kplCwepwhpPJIwFv8FlrWLS1k6WVRDkeLDOyhhbhO3+h9HBEw/FoImoMuWHBHLQ30kRrlgteLBzSWJC24xfJOgFjPV+q6PnrWbFzXAK7blR2NQbtU8JzsCGmwy2gwxOolCYPPFjfx4wriWgyIFc8zau8C5AZvJW1OGqzQVa+X9xZczip5d6AN/bV8P4sTAEdbJm3QnOdFrmtuTp3jkmUYz711R0bgSXTfVfwyLJDJZfIC5pIRViv6WFHqE+uINXKYqTr/6UmBkAeZACKoNFJUnwA/lQlcrbqtWDPrVaK5gs77nseUk+OAQRRNYEble3uk3v1x3vZyQFgJt7NdoC/3t8EDa4+FZuVXpLrpODlbZdXxDpfswCcWzrj/bEPGYg0aGzsaSJVXQrgix07uUvLvcyW3y1FU9VZR7uZTeImGfs1A+JvUno0HQXuSGS1qASJyD7ZyKKbxvuTvD9ru5XwlVtynzRsm5z/p5Zmh4Y95HbLV8X8T7g0emM+DSioYNI39E+5FC2KPD9KgBEiCb3gTs8dVotCXRT+5G/NGBnKaL7ZB0TpuZnCzdaqTxFTzHpGgVFRpGv/LIEvJJX7lm+MBUywMMii5EdDoafjHMC6XkpIVQXqn2fGAFQVrWQSjtGL1j/vVkePCQZU8i41cusgO/w8Nh9X57y6zWTFgG9EtgU0wQ7G28xfxM5s7Jy3n29f0xSEA+4iEvcmVhP3kZvAJuT1yeBAyXQQ/tjXE0s/EcgRIeT9F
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
- [Medium] mm: WB_DONTCACHE_DIRTY underflow race remains in
  filemap_clear_dropbehind()
--

commit 55f58463d6e9cc1fc8f21319f7b3162db9c5be66
Author: Mike Snitzer <snitzer@kernel.org>

mm: take a folio off WB_DONTCACHE_DIRTY only if it was counted there

This commit updates filemap_clear_dropbehind() to take the folio lock and
the i_pages lock before clearing PG_dropbehind, and to subtract the folio
from WB_DONTCACHE_DIRTY only when both PG_dirty and PAGECACHE_TAG_DIRTY
are set.

> diff --git a/mm/filemap.c b/mm/filemap.c
> index 0e7b02d5abb60..9ecd5060ea4c9 100644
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
Can WB_DONTCACHE_DIRTY still underflow here when a dirtying path runs
without the folio lock?

Paths such as mark_buffer_dirty() and zap_present_folio_ptes() ->
folio_mark_dirty() set PG_dirty via folio_test_set_dirty() without holding
the folio lock, before acquiring i_pages in __folio_mark_dirty().  Starting
from a dirty dropbehind folio (WB_DONTCACHE_DIRTY =3D=3D nr):

CPU0 (writeback)         CPU1 (dirtyer)           CPU2 (lookup)
folio_lock()
folio_clear_dirty_for_io()
  PG_dirty=3D0, stat -=3D nr
                         folio_test_set_dirty()
                           PG_dirty=3D1
__folio_start_writeback()
  keeps TAG_DIRTY
folio_unlock()
                                                  filemap_clear_dropbehind()
                                                    folio_trylock()
                                                    xa_lock_irqsave()
                                                    clears PG_dropbehind
                                                    stat -=3D nr  <-- under=
flow
                         __folio_mark_dirty()
                           folio_account_dirtied()
                             dropbehind=3D0, no +=3D nr

__folio_start_writeback() skips clearing PAGECACHE_TAG_DIRTY because it
sees PG_dirty set, leaving a stale tag for filemap_clear_dropbehind() to
observe alongside the uncounted PG_dirty.

The same underflow also happens without a stale tag if a cleaner such as
folio_clear_dirty_for_io() clears the lockless dirtyer's PG_dirty and
subtracts from WB_DONTCACHE_DIRTY before filemap_clear_dropbehind() clears
PG_dropbehind and before folio_account_dirtied() runs.

Once WB_DONTCACHE_DIRTY drifts negative, wb_stat_sum() clamps it to 0 and
wb_check_start_dontcache() writes nothing, stalling expedited RWF_DONTCACHE
writeback on that bdi_writeback until enough new dropbehind dirty pages
accumulate to offset the underflow.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796367526.gi=
t.snitzer@kernel.org?part=3D2

