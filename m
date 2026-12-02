Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1D53606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 15:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=esAJv77K
Received: by kanga.kvack.org (Postfix)
	id 857596B05E2; Wed,  2 Dec 2026 10:04:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 82F706B0624; Wed,  2 Dec 2026 10:04:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 71DC76B0630; Wed,  2 Dec 2026 10:04:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0B6DD6B05E2
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 10:04:21 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 924E4A0394
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:04:18 +0000 (UTC)
X-FDA: 85499363796.01.01E9555
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id A7A1440014
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 15:04:16 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=esAJv77K;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of jlayton@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jlayton@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796223856;
	b=Ygm18CF3S+44NB0hgC8S6d/zaAx4TmLtdl3aM6XqS4oc7qF2ohsge1cA9gaR5yP/gxZhZM
	7GaplT+yBEhhZ5a/ywSw326zlMsHUUxwwRl27WfTTAPOijChikXsBBacVbcVMPxbAlvo/D
	h29GFRrowg2hP+OQ6boFXM9tP/kiYkU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796223856;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wlMeAq7fM2P+EIjIFOKTJpcBy+fS6wvHJyYLi/eiknI=;
	b=HCHdWqnx47GRT9MEOht/NUzHj1Wa/Bv+LriFTJE710ZGeEY6ygLLPh7wFkimd6OvI/QjIk
	MwkhAdmPbHLK01ux0qqgEY3gHRX4aODBhu6tOr4KddMT46HChoaxRJCa6swJjpzal1+7M4
	BlVdhwGGeQK0aZy8HqJ3ixZAQay3HUM=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=esAJv77K;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of jlayton@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=jlayton@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B5B2641750;
	Wed,  2 Dec 2026 15:04:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1513E1F000C1;
	Wed,  2 Dec 2026 15:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223855;
	bh=wlMeAq7fM2P+EIjIFOKTJpcBy+fS6wvHJyYLi/eiknI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=esAJv77KvxDzMTq54hc3NJX60sTlev8PoO1VFHLObY5AUxwCN88rC9saR3r0kfih8
	 8S6ZuAiVsDl3P9NxaazBIrgHCAQIm1LH1zqCNKk8oavpC49QI47Hr4mqRqHSGv0+H1
	 Syv4Sj3eyazLOnoquPZEBPn+n5KBn4a5YDxebHSeIbFSFUtTHUNekoUSg53uCPRE3i
	 1ntixJEvAsG1WyBwmJ6EVtwpQ0FFATrKL3eyxsAMtTYMG3s8Xy73OxIAQq/bZuyls5
	 PTSTmaeOAD8wlYfIZhlpEialdbYyVZIJtqznbEWcuNx9rpfWXzN1XsFyQ4yTZwr5sC
	 VhWHxt45A9oqA==
Message-ID: <fe8668149949506da73da5fbf9eba32883c0339a.camel@kernel.org>
Subject: Re: [PATCH 2/4] mm/filemap: clear PG_dropbehind on lookup under the
 folio lock
From: Jeff Layton <jlayton@kernel.org>
To: Usama Arif <usama.arif@linux.dev>, Andrew Morton
 <akpm@linux-foundation.org>, 	willy@infradead.org, jack@suse.cz,
 david@kernel.org, axboe@kernel.dk, Christoph Hellwig <hch@lst.de>,
 hannes@cmpxchg.org, brauner@kernel.org, tz2294@columbia.edu, 
	ritesh.list@gmail.com, chentaotao@didiglobal.com, ziy@nvidia.com, 
	bigeasy@linutronix.de, liam@infradead.org, vbabka@kernel.org,
 rppt@kernel.org, 	mhocko@suse.com, apopple@nvidia.com, byungchul@sk.com,
 gourry@gourry.net, 	joshua.hahnjy@gmail.com, matthew.brost@intel.com,
 ying.huang@linux.alibaba.com, 	clrkwllms@kernel.org, rostedt@goodmis.org,
 linux-mm@kvack.org, 	linux-fsdevel@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, kas@kernel.org, 	riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com
Cc: stable@vger.kernel.org
Date: Wed, 02 Dec 2026 10:04:10 -0500
In-Reply-To: <20261202142513.2951661-3-usama.arif@linux.dev>
References: <20261202142513.2951661-1-usama.arif@linux.dev>
	 <20261202142513.2951661-3-usama.arif@linux.dev>
Autocrypt: addr=jlayton@kernel.org; prefer-encrypt=mutual;
 keydata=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
 QZIQXVeAA+smfTT0tDrisj1U5x6ZB9b3nBg65kc=
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Stat-Signature: gg87sqp5zf1us1u39tyu37amtyi96bdw
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: A7A1440014
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796223856-409911
X-HE-Meta: U2FsdGVkX1+D92voHbRMOGmhxu7LPX9sM+SRNJyhEv0EDYu6Tmjd+xG0ZqSdNoMHhdgOce0A1KvBZhU4iLnNDK3r6VaGBbJW892G4jlVK3sD0XuNB/Rs5OixDUHYDpOOXGkped2jFqj9RXjt6gz6HocDRYcxg6ze7jVWBdiNpG6Xnbrv3JlKUdElyzasoHOTjRzLxKBUFoFC6RtbZlfJrl/L2Rf67WiKVaOKqAQS/avzh2a8+B5ry3wbP/PYtnC9UFI/TpjwXN3VoQMG+hr8aifS/yZlklt47QreBnIs8M6aJmjTqEscwTxMHv/hlJAfE0C8EutJ4Z9/TNbLJfenmDr9yZORJbxdZcObXPAxoZ+hEj3MyAgfkr+pszzHi9K1VPkqDlKUsQGGmQXagNgg1ZG853i2UOIUm1i0t5cnqEK9YmupAe0t2Qx2tk41Fsa9qDqEpbMO1N1JgadsgEU36+NwjPeRAFr7/teH4CqhP+lQEOz1EROuPGgtE6TDU/WgbB5nlrOISV83E5OHBuS6PfWk5YfmF3mS8xqG9AB3FPeTMvayd1mBrMGjgKHW32oHZbTHN8oF/eyDpwg7i2QiMVIUMrj7s0SnFd3aoKo9tMhYc/If3gLjrgJhL+fVBGqOmuXJCEQ7r5YfpRhPYThrP8OZapVyMt1FyMd+Ury9MGs6czfs67Dgvjpx4tqrae8iVUTWlhVULS3/Y6Z8NKjlgaDJI28xB0IFNYs+aLCc6M7pJq9VAATX4iuusfjQ21zFPMTx3JUN1xkoGrey96v4MRoyUKxiqL1foIJmAmtIkOvk/nryfpbH/1l03pYTznPO0xr4s7ZKxwyA8a8c0ClYe/sybRFoIUwTXOxQyBjxWn186XCQGIi9KCTAZxKGGvcl9t3LZaEFUTs8lNO1mdl0I0kGdjTJk+lYa2SnuiMbgiyTucN1CKt8qtTST5MVolkqjKUgJjbzWeVN9U/S2RJ
 KhXmt7Jw
 CFM5rrMy8dX05s5bPCqrKaQmxOFsPd/z9uG3O2HQN+VHzTrXHg4kSEN0Ca5CZhh8rrVKeh9bZ0QN2AgXwBRnxZhg6DIBKsCdKCTjiQ0HiA1G0LLbEdjdejKwyZwXibyxHINvMlxTEPqfOWDUSVR1CE7boo5OaDoFeP+te0fOuVBGjZAfHGVVZijKCDlm+vlaaJGeUOz+b4QTPUvUMc9mrJCh4n+qYvbrDcPgH50R+TGlza3oR45Hc60reuoGLvTrftk7xklOuGJSqHMS9udT/62aX/Y0ImaoMr+bAoAKvT+NmT/jM6rC6jd37mMdBiWFAW3tBtG83sz0MPGTGj0BW96cHimGQLU4D6yfsrSdGiYkQornF9vG1pHmSmrqEgGJ1giLitgOATXrGdOkFlzJTW4jnRTJ/LR/jgz8EQ+FAYRKXI4F4CHwc5DQsD5j98yaViGYOmSuZhNDCD6WdMNTd2Ft026Ii0LQi45kp5crMnSAV7sE6NNdFkwKBej4rhsBVL8J/pUsJW60q2nEPn3Q15h9e78AuKuXvM0TCKSENb9E5vhw3xUQXylI5glpDquI2dNw6pVbn/8HOz3DrVwBd4pBHUw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2026-12-02 at 06:24 -0800, Usama Arif wrote:
> Lookups without FGP_LOCK clear PG_dropbehind and then test PG_dirty to
> adjust WB_DONTCACHE_DIRTY without holding the folio lock, so they race
> with dirtying and cleaning and the counter drifts. Do it under the folio
> lock and inside the wb transaction, and leave the flag set if the lock
> is contended.
>=20
> With a 50us delay widening the race, the counter was left at 25 to 522
> pages after sync in three five-minute runs; with this it was 0.
>=20
> Fixes: 88d6f128d06d ("mm: track DONTCACHE dirty pages per bdi_writeback")
> Cc: stable@vger.kernel.org
> Signed-off-by: Usama Arif <usama.arif@linux.dev>
> ---
>  mm/filemap.c | 25 +++++++++++++++++++------
>  1 file changed, 19 insertions(+), 6 deletions(-)
>=20
> diff --git a/mm/filemap.c b/mm/filemap.c
> index 64eefcdb24b393..a49cca600f8c3e 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -2104,19 +2104,32 @@ struct folio *__filemap_get_folio_mpol(struct add=
ress_space *mapping,
> =20
>  	if (!folio)
>  		return ERR_PTR(-ENOENT);
> -	/* not an uncached lookup, clear uncached if set */
> -	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_clear_dropbehind(folio))=
 {
> -		if (folio_test_dirty(folio) &&
> -		    mapping_can_writeback(mapping)) {
> +	/*
> +	 * Not an uncached lookup, clear uncached if set. Dirtying and cleaning
> +	 * normally hold the folio lock; take it to keep WB_DONTCACHE_DIRTY in
> +	 * sync.
> +	 */
> +	if (!(fgp_flags & FGP_DONTCACHE) && folio_test_dropbehind(folio)) {
> +		bool locked =3D fgp_flags & FGP_LOCK;
> +
> +		if (!locked && !folio_trylock(folio))
> +			return folio;
> +		if (mapping_can_writeback(mapping)) {
>  			struct inode *inode =3D mapping->host;
>  			struct bdi_writeback *wb;
>  			struct wb_lock_cookie cookie =3D {};
> -			long nr =3D folio_nr_pages(folio);
> =20
>  			wb =3D unlocked_inode_to_wb_begin(inode, &cookie);
> -			wb_stat_mod(wb, WB_DONTCACHE_DIRTY, -nr);
> +			if (folio_test_clear_dropbehind(folio) &&
> +			    folio_test_dirty(folio))
> +				wb_stat_mod(wb, WB_DONTCACHE_DIRTY,
> +					    -folio_nr_pages(folio));
>  			unlocked_inode_to_wb_end(inode, &cookie);
> +		} else {
> +			folio_clear_dropbehind(folio);
>  		}
> +		if (!locked)
> +			folio_unlock(folio);
>  	}
>  	return folio;
>  }

Reviewed-by: Jeff Layton <jlayton@kernel.org>

