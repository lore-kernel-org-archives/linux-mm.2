Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CA03E606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:10:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DbDA/Tbc
Received: by kanga.kvack.org (Postfix)
	id DCB586B05B4; Tue,  8 Dec 2026 07:10:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D7C396B05B5; Tue,  8 Dec 2026 07:10:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C455B6B05B7; Tue,  8 Dec 2026 07:10:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 952596B05B4
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:10:31 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id A87D21C46CF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:10:30 +0000 (UTC)
X-FDA: 85520698620.25.7DBA3CD
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id E330B180006
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:10:28 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="DbDA/Tbc";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of jlayton@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jlayton@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796731829;
	b=wSet6j+1TYfiOo95oZMK2NT5xK2To9emJ/2o35lIP3/Cey7tasq+MM4G9mtzwX02TxaXGf
	mVPERXlyVouaRzi2B8fcDzmeLSA9CUPtfe3eyasbEs6qdISSYwNFDQ7hbUpvKRbrBscyk3
	KKzeBXVrclmEwIpn4CLJwtuqyUMJWcQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796731829;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=58pLEJUwv5WgPn0akALfzMw49RDk/G/e/ZZFSCTlPv4=;
	b=49YreK81pYNYoW5wBd8Hfwl3ihWwfgQPugvPnzl/o9LxDMe3nh0wwAxZ8bAo2/MesNi9NS
	AqQI7Mg3swlnx6xPQFf9nejtjrZm1rYu47TgYFCLpvVEfW8IURPBH+c8/mlBoJQKTjWmpl
	CWi3cyOBNT5JrfcRfB7mBKXhYmc6Bis=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="DbDA/Tbc";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of jlayton@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=jlayton@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6EDF66190D;
	Tue,  8 Dec 2026 12:10:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A03B1F00A04;
	Tue,  8 Dec 2026 12:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796731828;
	bh=58pLEJUwv5WgPn0akALfzMw49RDk/G/e/ZZFSCTlPv4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=DbDA/TbcMpKesIg5KJDolsvCPn/gk4uD66n2CI+lH3wfkLd8CXYPaDj8NjbxOAO5S
	 xlrospkEOczZXqNU+l1uDG2p35qxClO48GV/0WzaEo6oaFU0mK7sy4iDbvZNtt7XQL
	 KAKZotu/1rOr5S5S6SulRBXrJ81wndBVKPcn5PsGA1Svjc8NasJG8j7yKswfYUSR6N
	 RpWIAS9+NyCwdtngReuf8hgR/eskl9PhBiJuL9X8m1z6sQ6AzyR5z5N/elFJI8tAGv
	 SC3AkUopQD+olngV0OiLzJlCOZvDLkamhlqaOCqp5pwhpnJFzmnCBPXOgK7g/pp+dF
	 259cKWMRu8ISg==
Message-ID: <19699fa19978dc2525850345aaaf7df16e4e9516.camel@kernel.org>
Subject: Re: [PATCH 1/5] mm: move clearing the dropbehind flag of a found
 folio into a helper
From: Jeff Layton <jlayton@kernel.org>
To: Mike Snitzer <snitzer@kernel.org>, Matthew Wilcox <willy@infradead.org>,
  Jan Kara <jack@suse.cz>, linux-mm@kvack.org, Christian Brauner
 <brauner@kernel.org>, 	linux-fsdevel@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>, Christoph Hellwig <hch@lst.de>, 
	linux-nfs@vger.kernel.org
Date: Tue, 08 Dec 2026 07:10:25 -0500
In-Reply-To: <20261208040551.94273-2-snitzer@kernel.org>
References: <20261208040551.94273-1-snitzer@kernel.org>
	 <20261208040551.94273-2-snitzer@kernel.org>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: kwiti7wyia861bi17k5ioydfei9yduyu
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E330B180006
X-HE-Tag: 1796731828-580250
X-HE-Meta: U2FsdGVkX18NrUedBjpQesqc67GayLFpYM9unStQfRBKJlw1q8+SQ62RlK3iOAGK5DQermdPACdFU28yi8lyqz+kUECjWhulriA+OwEY82o1aElXpwkkEwxyhROVh2s5RTmt8iOe/IFDRrxiU3N1HVXBIvRXUYC0ZfstMiyMwp1tDY9vXE+PnuaXsHTVo9E1I7sXTSjoYVMuTRy8DRgm1WYVmCo5eqQ2eVOw9f/vBZEBaU6JN0y1vjfwNfkdtKotzt4fC1Fs6SH2Wx+n1DDhUlQltrfAIhXW1oFuadlflkpSVC/zt1ukOByTaVr7nFnn95pXjRjU6WvO+pPkuhhd8uBU2b3kviRreL9qg1P0drJv2+lSMmASgngEd/gOhh/kbgD9vh+p/Pf4VT581pb2t67zHlRFer4PFs6ZHBsUDlprLBgCBwVYdrG90XQLXECG0IyPkxVJuXT0CE7+XchSaIuoiLGOfJTafOq6tt57TYXQ5aZoan97bOHEgLcKxov0NVnWlHC2x7NFqQKsCtL0ykHW+cW2IDks7WtVuuNj/VuXK6MYKkRr64NHd5pSWl+Xgm7NNjrNUTC02AcgpmHE88jexnXYeleliyi52jRD3RO6uqzXcz/M/q33vwbWR6NgMyyTDIK/jBsaE0PRyJNdjr6fnSlauHcckJ/Fpfh8P3efMWZI+mNoO585vpaOeYYrrpID9dpaRQhLzIP468X05WKof2XhJn871S3RJDwn2jNyO/IWLLWikowBPKR0z3zMQsyWF76cCLdJTRj0I3eJcDOolKWn9PytPhuMGkjqYdPA29JwPogfh2jWOvhJpPEq6Q5k2FwOc+7FxbT67XQmC7Mav2MsYR/t+MD7XHmCoXZAEuf6VitXopeZU3jLSbWCDNdtUUl/Y29AtdO2T2Sy4arULsYa97RIo1IuYfEXPgOU99g3uKiBVa4+DEu5RHSwmdY3OiUn4u7yyLxorU2
 VDb48eb7
 u0tNS4tfwncxNP23GB94KajL9KwUfbiYE9uxtNEeLDPQM2+13zIpaAsA2wQi9hvsDrID2oF7WWRJZmtTifKirPDy8qS23pEyHDd48jDgjND8gPihJ/59DD4B3Fy9Ov3oPjGi38yCO0bRNRxVMD+hGFnBwl6TNXkterafznjqECoNxVYXeZ30mlAxzJ/3Idvkexfef1PGr+G04MWuk6H5L/Hi0izjdPATqyKQr8K812doB2thAyNMR+Y+r5ikeo5mdO/eGdlP19EOZcXjM0JNRFdR4baQLthhxf+qtOtjBBoIJH8VAKcfg5ONyUl/0a7qFHVM2xQr2EmQg46dkUZlwArSNcBOymgjLJvap+g0GtbrOcZhtdG5i849QA/9qePGI4Q4fWQWlqM/keuo0RtggiVitT/9/lI79J/BmI+deiUpgQH1TivimDuJTKqYgXUQfWqRuvIo7mwqKFI1ucGNyzd2707lo4j9RbB6WcuOXdeqOejtN16bL3eSr/A==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 2026-12-07 at 23:05 -0500, Mike Snitzer wrote:
> Move the code in __filemap_get_folio_mpol() that clears PG_dropbehind
> on a folio found by a cached lookup, and takes the folio off
> WB_DONTCACHE_DIRTY, into filemap_clear_dropbehind().  No functional
> change.  The next patch changes the helper.
>=20
> Reviewed-by: Christoph Hellwig <hch@lst.de>
> Reviewed-by: Jan Kara <jack@suse.cz>
> Signed-off-by: Mike Snitzer <snitzer@kernel.org>
> ---
>  mm/filemap.c | 33 ++++++++++++++++++++-------------
>  1 file changed, 20 insertions(+), 13 deletions(-)
>=20
> diff --git a/mm/filemap.c b/mm/filemap.c
> index 5895c9a7bd4ca..26f776e679ab5 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -1956,6 +1956,24 @@ void *filemap_get_entry(struct address_space *mapp=
ing, pgoff_t index)
>  	return folio;
>  }
> =20
> +/* Clear the dropbehind flag of a folio that a cached lookup found. */
> +static void filemap_clear_dropbehind(struct address_space *mapping,
> +				     struct folio *folio)
> +{
> +	if (!folio_test_clear_dropbehind(folio))
> +		return;
> +	if (folio_test_dirty(folio) && mapping_can_writeback(mapping)) {
> +		struct inode *inode =3D mapping->host;
> +		struct bdi_writeback *wb;
> +		struct wb_lock_cookie cookie =3D {};
> +		long nr =3D folio_nr_pages(folio);
> +
> +		wb =3D unlocked_inode_to_wb_begin(inode, &cookie);
> +		wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
> +		unlocked_inode_to_wb_end(inode, &cookie);
> +	}
> +}
> +
>  /**
>   * __filemap_get_folio_mpol - Find and get a reference to a folio.
>   * @mapping: The address_space to search.
> @@ -2087,19 +2105,8 @@ struct folio *__filemap_get_folio_mpol(struct addr=
ess_space *mapping,
>  	if (!folio)
>  		return ERR_PTR(-ENOENT);
>  	/* not an uncached lookup, clear uncached if set */
> -	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_clear_dropbehind(folio))=
 {
> -		if (folio_test_dirty(folio) &&
> -		    mapping_can_writeback(mapping)) {
> -			struct inode *inode =3D mapping->host;
> -			struct bdi_writeback *wb;
> -			struct wb_lock_cookie cookie =3D {};
> -			long nr =3D folio_nr_pages(folio);
> -
> -			wb =3D unlocked_inode_to_wb_begin(inode, &cookie);
> -			wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
> -			unlocked_inode_to_wb_end(inode, &cookie);
> -		}
> -	}
> +	if (!(fgp_flags & FGP_DONTCACHE))
> +		filemap_clear_dropbehind(mapping, folio);
>  	return folio;
>  }
>  EXPORT_SYMBOL(__filemap_get_folio_mpol);

Reviewed-by: Jeff Layton <jlayton@kernel.org>

