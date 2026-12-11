Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB67B606A327
	for <linux-mm@archiver.kernel.org>; Fri, 11 Dec 2026 16:19:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0C1Wj6D
Received: by kanga.kvack.org (Postfix)
	id C73476B05EB; Fri, 11 Dec 2026 11:19:46 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C256E6B05ED; Fri, 11 Dec 2026 11:19:46 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B3AAF6B05EE; Fri, 11 Dec 2026 11:19:46 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 8856F6B05EB
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 11:19:46 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 18DB01C4363
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:19:46 +0000 (UTC)
X-FDA: 85532213172.03.ACDF1E0
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 68E694000B
	for <linux-mm@kvack.org>; Fri, 11 Dec 2026 16:19:44 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I0C1Wj6D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797005984;
	b=79yc6zo4P/plpv0qYoquBNVuCGcVKcWv3qoxS06osrslurFvc/ah0fU6195OddAEVosmOF
	F5oPPm6iK9NKRqvd+SO9YMpFwrkiXPa9x7A/41CtU4lnRqfwUTunhxUNU5P2T8URQShgOq
	jn12IuHKGDiRoKgwtAzbo7Soj/qTzzk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797005984;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CBdhRUhxl/WmcBHOhByUNRFNeCWiByHIWaMxXy4PvOE=;
	b=NgQGKVdmFJ9G7boTfGPDvOhTZrDSA1MKNANRVXSZcsvesHcxvAgS8brTMKs+C30mBjdS0Y
	B4Gk8g/MkxWqNMdfHLqyNm5ax6FpYN+243ss3nXoJ+x5AyRcSqHb/zdvpAaWuFmHNKJVbc
	fLtenXoOO5xjqwCHAawGAtK9UqaYDnU=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=I0C1Wj6D;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of ljs@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 90E85410E6;
	Fri, 11 Dec 2026 16:19:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2458F1F0157D;
	Fri, 11 Dec 2026 16:19:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797005983;
	bh=CBdhRUhxl/WmcBHOhByUNRFNeCWiByHIWaMxXy4PvOE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=I0C1Wj6D84w3mS8T4lTithBYRlCHAySD/F898FlabqbwtD06kOzbfdrNwTZUGvATI
	 8DmPUbCqqtveQiIbDO5K0mfZXukdhZ/ZYpCYEKc/kykCHY/jrVmP1Shuv1pI00KpRR
	 nX1dVNo1f4Tv1qY/H0hOcf8Ilr7EftS7A5uo1ro4dqEnYBzwaIfHeXMERvQR5lZTYz
	 frgUVlYtppiVIf/dh++1qKirWVjgCYFuuxk7DHFtbu7V5DrtLLRPsIlS0kL6AFCq/+
	 Est7bM4zAQDK+YKuNRGHbS4TkAVGeTL5ISZmV8Cx1CTsbFLDOgvbYb8+9PwFTgkdCc
	 1zTpVsFmVoSsQ==
Date: Fri, 11 Dec 2026 16:19:37 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: "Gregory Price (Meta)" <gourry@gourry.net>
Cc: linux-mm@kvack.org, linux-kernel@vger.kernel.org, kernel-team@meta.com, 
	liam@infradead.org, surenb@google.com, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, david@kernel.org, jannh@google.com, akpm@linux-foundation.org
Subject: Re: [PATCH v3 04/10] mm/madvise: factor the cold and pageout folio
 split
Message-ID: <axwhkXy68Op_xdnw@gremlin>
References: <20261210031403.3567263-1-gourry@gourry.net>
 <20261210031403.3567263-5-gourry@gourry.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210031403.3567263-5-gourry@gourry.net>
X-Stat-Signature: pd7n9ta1fpj8397kpau78grh5actuxbe
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 68E694000B
X-HE-Tag: 1797005984-266521
X-HE-Meta: U2FsdGVkX19H4nov7gr2WuWkfP5uUSRBFZ6Yi2kDZzjwUKSEfT+VfqCq5cHYDU7VddJyAuG340vxYN+WhjZCFlujCNshAJ2gdLtyf42OpYhmpF+/pMjrFarF5yWbZkT+Yu8XWeUsrQtRUu/J7T6dvtBqTENBta4O2NFIyQkbv7f0OOyZAw+dpi4+/K/0EMVM512WEmi81vK6fm9XmPLCKApv2uu0wSEtBDXtMTSgPQLQLWrToj/l5dKa8kHYKiBZwOTsuBBWtdnywsJnoL8wMZQuaUtSsFHGEgjRBeGRqEPTI2zBctibnU5V29SNQF+Kxh/TTU8W0nXvPRlmFFhqZ2tRoIiVF58VjN7KJ2f3TE5QZYdJCvRNsq/MoJ6FLjf7TdOp3BTq8+G7UBQhajbHbMUVxaDhOmW59CFRcuy+bcE6WuhfL+fqYg4FzIuaS8KQ+9blF+fNLT2i42r7TiTwlKg4Ig9i+QPUfuzkVMWwNBodJJTqZ6T5ntIe4r9iDOkA3CEZ/cIdqmM+Iao8OnowpAWbVexbKAuUaoDtqRGFu5SMwqfiyf8UFuFBJREvp/rXRst/Pt594WTWOD8v3VeXvTPb9ovX4YJUL9GgMl78spqMzzUXs64hbgeabchDxL6xhCceSEN05MN0USggyUpTD6pdDDy/Sor2L8sSKc611LhkyaH6vr3gXNpZivGRBlVs7fHDcm0VAT/TVbXPD39UEbZYqUvpUBz3FfcGwnAdty8yi6PuQbA11r0hsFXOr1o9XvHA1kOL//j/UJc7bTNi3BVMQqssH685pZgA4POArBae6pRg0+Zeujta81OZCfukReQrDv9a5Fc9brDDw/TxaoZXbjeyj4o8EJXVPf7nr4fOnawmjxClFpIhPoq70Ohln5+clekY3A1g7Z+bKaq2XOkVV75P4+Xqp83SW4OuHaRwkuK1IgaE3BgGnKvblmBBrrzmDA7aUzyJ9PRlvvP
 E7uAV7Cb
 Ye7LlL8tgS5amyLIc5L2OWdRR6tKaew4B5rW6dA54QYJVh/BFsVkeITftASdZGI7V6A00fvua5wDBC+5ZZm3cQZc6Wq97Eg4AdURYM96+6lCU+J6RmV6X5pbOOPNA1WIjWGIpVcf9xB1yJ/jh9jNZe7HZ/mN+rkHoZ94P5o9PCygrmA31tR8W7LhLPJiTk5T0AK/puoFFT0u8NjKYfI5GL+LBM/StMpp3pUrCgox4DPEO1jMzJUXdD0o4QeFwDmR3BE12Nsp9kXpSm79ajK6usNJJ4hF3CcOSuZcfllNFiB+0UyviZ/M65v+K2j65ihdehiGzQ2/K88LXrlWp9lw8qzoCMUQiFE83v6vIT6s5DeeQ123MMinwbxsqlTJruKIQZHhqkatqO81tWZGahGn7TREyAX0o6YSDlwKnRfLRGQrbrcqa6amhmdBIBY5nPgeaNg0oNW9IOmF8GvL1/H8l7kQFYYoqpktAZCF2s/xIMQYQlPPcUP6R8ifExNMV04LTqkJSyG+8S+v5yE/1qaRSoTmZbGDgv1JaZ2rM6q/dIW16zPS2BlwpieNeKg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 10:13:57PM -0500, Gregory Price (Meta) wrote:
> Both the huge-PMD and PTE paths of madvise_lru_pmd_entry() split a folio
> they hold locked and referenced, then drop the lock and the reference,
> with the same three calls open-coded at each site.
>
> Move that sequence into madvise_lru_split_folio(), which returns the
> result of split_folio().
>
> No functional change intended.
>
> Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>

Couple comments below, more so explorative, LGTM so:

Reviewed-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>

> ---
>  mm/madvise.c | 21 ++++++++++++---------
>  1 file changed, 12 insertions(+), 9 deletions(-)
>
> diff --git a/mm/madvise.c b/mm/madvise.c
> index e15d241f646f..bc3ff71c9f5e 100644
> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -430,6 +430,16 @@ static bool madvise_lru_folio_is_filtered(struct folio *folio,
>  	       (pageout_anon_only && !folio_test_anon(folio));
>  }
>
> +/* Split a locked and referenced folio, then drop the lock and reference. */

Being nitty, maybe say 'try to split...' and describe the return value?

> +static int madvise_lru_split_folio(struct folio *folio)
> +{
> +	int err = split_folio(folio);
> +
> +	folio_unlock(folio);
> +	folio_put(folio);
> +	return err;
> +}
> +
>  static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
>  		unsigned long end, struct mm_walk *walk)
>  {
> @@ -478,16 +488,11 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
>  			goto huge_unlock;
>
>  		if (next - addr != HPAGE_PMD_SIZE) {
> -			int err;
> -
>  			if (!folio_trylock(folio))
>  				goto huge_unlock;
>  			folio_get(folio);
>  			spin_unlock(ptl);
> -			err = split_folio(folio);
> -			folio_unlock(folio);
> -			folio_put(folio);
> -			if (!err)
> +			if (!madvise_lru_split_folio(folio))
>  				goto regular_folio;
>  			return 0;

Kinda weird semantics (already existing, not your fault) of error = return 0 :)
but I guess this is best-effort?

>  		}
> @@ -559,9 +564,7 @@ static int madvise_lru_pmd_entry(pmd_t *pmd, unsigned long addr,
>  				lazy_mmu_mode_disable();
>  				pte_unmap_unlock(start_pte, ptl);
>  				start_pte = NULL;
> -				err = split_folio(folio);
> -				folio_unlock(folio);
> -				folio_put(folio);
> +				err = madvise_lru_split_folio(folio);
>  				start_pte = pte =
>  					pte_offset_map_lock(mm, pmd, addr, &ptl);
>  				if (!start_pte)
> --
> 2.56.1
>

--
Cheers, Lorenzo

