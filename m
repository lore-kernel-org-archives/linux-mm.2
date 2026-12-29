Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB7B2606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 14:34:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=czTcGS49
Received: by kanga.kvack.org (Postfix)
	id 8E08F6B05B3; Tue, 29 Dec 2026 09:34:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 826266B05B4; Tue, 29 Dec 2026 09:34:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6C90D6B05B5; Tue, 29 Dec 2026 09:34:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 41E276B05B3
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:34:55 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id ACA77120986
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:34:54 +0000 (UTC)
X-FDA: 85597267308.01.70D60F5
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id 0962A80008
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:34:52 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=czTcGS49;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798554893;
	b=rbtegT+a90hJMhjzFkk9R91dG3bWoMN9aDhzWj+BMxF1LhsI1mBXnUoqMZbmMObQr/86p1
	mpnkekZc/03qjM4vHd60x3Yw1m1Uw9+w7m5gOMbS+bjTp6Ejaz7isMORoOxK+RjffzFrul
	QapdCQxC/4blbbTODSiOfXoYlVv7Pco=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798554893;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=BTHExhiYK/lzMxAzccy3TJob8z2c2JsEx3sjVQxD6DU=;
	b=Rwfh+ZvDOr+klpeOjMdAzP4fw3K592EDeWk4lP4osG3JwSTgJtGZ8kEu/tg2FhWq3qjyHP
	glwi6u8nFznu7UEjFtFHdptgBB16wqZF7blfhEZCCB0c5N1vbY47y8JsmGGdaXhst5+zbW
	I18vUyY9qMMfzqnUapU6R0iPPIJqixc=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=czTcGS49;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8F90060D45;
	Tue, 29 Dec 2026 14:34:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1311E1F000DA;
	Tue, 29 Dec 2026 14:34:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554892;
	bh=BTHExhiYK/lzMxAzccy3TJob8z2c2JsEx3sjVQxD6DU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=czTcGS49PZP/mwjNQQZ3cK6iLFY0xJx9xGq+yLl6m2Y7XeWuGnYwP01FOraGZHhys
	 6KlQCGHFk8QdHfo4k9frSLW0DK4Vl4B38i13qvV20RmrzGYVROfOM9nn+tHFiKHLOb
	 l8LOj8V7Pez1q1YhewiTRGcqa5S5rFyxsJURApPEC5Zvs11aG05JFIZUp89V8Yw+dk
	 fnOu0hU4PrWIkbcGYW2gYqFVQMX4lQ1qQiuMtBOtV/a49UbFWpHYUY9T3yKDWQ5Ln+
	 DN8x5k94FNmKBz86+n/IbjbFgMXGtM/2syEPx7GNh7B/MAyA+uY+FTkUFdzeZw3PR2
	 py5lwzUcsLA2g==
Message-ID: <sashiko-outbox-291657@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/filemap: skip already mapped pages during
 fault-around
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bunyod Suvonov" <b.suvonov@sjtu.edu.cn>, "Matthew Wilcox" <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
In-Reply-To: <20261228143431.2193743-1-b.suvonov@sjtu.edu.cn>
References: <20261228143431.2193743-1-b.suvonov@sjtu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 14:34:51 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 0962A80008
X-Stat-Signature: gsak1pz6jd7e6qdpeba67suiach7wgr5
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798554892-143342
X-HE-Meta: U2FsdGVkX1/rWYlPKS1FLj5w25LG3L7RBchfuKHIyXPrNuWATeQi3dhM7FxpYAd8+YVDQG9XRXrIlRcJWEfOinelFqQSor7rRzO1/IQduSPYw3wf2L7MKxd5MrIcda8KmWlSX1uJfi47q68mMNA7dyK+5m/Wxinuf7dWe5ntZ29oo87lLdwuVtmC+MLSOHsei/MdEUHaVltJeQ6u3z2xVRInhkXM347J5jUCTPXLcM6QVLBApDEwEjbbsQz8UvVic2I08i7brFLYKjwtsaPNJypshWo4A6cDmz0/DsBl1WsEfeGx2NFVjsw4fSTFS58PZFV96AtFB85oJhruGL6B7pu5pGBCG5/O5hIq7BgVQ7FRJ966KVfRJ1XS8VaT7uj6EIidPagKsaqzew3b4KPubQG2ctsMv/yHMndH/DD6y3hr7K99aMBmTComHyc2DVRcv1AJjup2O4Zn/wMRVxv92BYKdnaycy4kQSiJxxyrVbVWCz6aBhXYrsfq6CaSBmRAMNauBn3tu89Yv3mWtmh/duquyWfjfLtQgnXfbQmRwTXpmci0yADb0Cg1q1+AqKqFbYbJHhYG7g0l+o9mVQ9mL5q/PaAvOL6dzE0gbFHC7MdR6w8UOMJz0xBpJpXzbaH9Sv6JPJq2n9AgJVsgoz341+Sn2aZqpxH5+1XXt6JGJmE8SgW0AryCWWg4w63KPGTElck9o9LlVBZokJFEskK0g/LZCZvxi7gp1GEf8nVKrTJ+vKHc9q4AYHdJ2ZTbr5rk/TH1f5M4kzAYM2bmi/E87M9j+yI3l8iOiBZNu4XfsUbNhV2sF4DvJgSgiEqQkutYSit523uTVlT02tFEq2/l7hhjztZN3Z/BRlcU5kwZx9aE05VXEYEKpzVIxcgZE+uMQM+byUIq3phC5z+LzaKYqDZOXjUnBHnkv2wgw9zV3gJahcDDrgFNWYqnV0DmHRhnilGhEfrEeeMhp9ExReB
 mo7AxHZN
 ZuGjKehPCCHiB8eb/5TT0j5cBVtdFcjpWTkhPFsXUEEFk9MymcgVj0ja+8wuwluUIvTVdXVR9INqdnvPa/BLipz61LgLcLaIj3cSTaRNL68gOgR+u3JEIg3o7x15F0gFkuX8w5UNXTPZgE4XVfkUHs02jDzhOJWVxPOl7CfX2zFOf8/Xc0+bi2OaR/b8tRdTUJi7Z+4rw8uxDLJ+3qGJ61n1co9QSjMqdFep2CmAL0KloXgEltqNk70AFroBydA822jOSjFE0MQrOV+tpBg/KnDGmweotYG7lhL7e0gVJngmM1CZ0q7bykjBMjKOn4WKmvLnFBN8ON7x9A855qKjr/ENXPWZgOKTS6FKCcoiGc4NNVcZ8sbCro5civB1k2mw6Svh8wvuX1jTyGMEa9lugrLgXzSfa+OR0ulhqnb7g+XsIkamsndhG3rVsyx0chIaEnDmzvLbqfNxq27WoDbkmuI7Wu6Fs4WI6B/kX0vwlrgfNYveQ/PxY91wX1UGyi6OWD0Pd1we6F9pOtOvGC/At1pzvZhsVM6s5nyotudYQInHz2oF/lKVvO8NmNlVbPKhHJcJ97vfAg5X/ZIAosVFHAfbfJPKGQWRuElSHKB1LDOuW2A51txjcEWUqvLS/YuNF2Foc8cFBB9tv7X/6uRSeW6AhsR2yPKBiBdj74ei4bQm2IpKMRg5BA8zqeZs/sGHobpcPzrOuAe8UC7pcThpjWFpOTsAtzwReh+QaaJYg2GjZSdY=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm: unconditional xas_set() restarts XArray walk under
  vmf->ptl on skip
--

commit 80fe68485518bd82baf1d17c10dbf4a400a1360a
Author: Bunyod Suvonov <b.suvonov@sjtu.edu.cn>

mm/filemap: skip already mapped pages during fault-around

This commit adds filemap_skip_mapped() to scan past runs of present PTEs
under vmf->ptl when a folio installs no mappings in filemap_map_pages().

> diff --git a/mm/filemap.c b/mm/filemap.c
> index 5895c9a7bd4ca..6b854639a6239 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -3891,35 +3891,26 @@ static vm_fault_t filemap_map_folio_range(struct =
vm_fault *vmf,
>  	return ret;
>  }
> =20
> -static vm_fault_t filemap_map_order0_folio(struct vm_fault *vmf,
> -		struct folio *folio, unsigned long addr,
> -		unsigned long *rss)
> +/*
> + * The caller holds the existing PTE lock and has finished processing
> + * the current folio. Never skip the faulting entry, or the last entry
> + * in the window: a large folio there might map pages beyond the window.
> + * Keep all the ordinary folio and PTE checks at the next candidate.
> + */
> +static noinline void filemap_skip_mapped(struct vm_fault *vmf,
> +					 struct xa_state *xas, pgoff_t last, pgoff_t limit)
>  {
> -	vm_fault_t ret =3D 0;
> -	struct page *page =3D &folio->page;
> +	pgoff_t index =3D xas->xa_index;
> +	pgoff_t pos;
> =20
> -	if (PageHWPoison(page))
> -		goto out;
> +	if (vmf->pgoff > last)
> +		limit =3D min(limit, vmf->pgoff);
> =20
> -	/*
> -	 * NOTE: If there're PTE markers, we'll leave them to be
> -	 * handled in the specific fault path, and it'll prohibit
> -	 * the fault-around logic.
> -	 */
> -	if (!pte_none(ptep_get(vmf->pte)))
> -		goto out;
> -
> -	if (vmf->address =3D=3D addr)
> -		ret =3D VM_FAULT_NOPAGE;
> -
> -	set_pte_range(vmf, folio, page, 1, addr);
> -	(*rss)++;
> -	return ret;
> -
> -out:
> -	/* Locked folios cannot get truncated. */
> -	folio_ref_dec(folio);
> -	return ret;
> +	pos =3D last + 1;
> +	while (pos < limit && pte_present(ptep_get(vmf->pte + (pos - index))))
> +		pos++;
> +	if (pos !=3D last + 1)
> +		xas_set(xas, pos);
>  }

[Severity: Medium]
Can calling xas_set() unconditionally here hurt performance under vmf->ptl?

xas_set() resets xas->xa_node to XAS_RESTART, discarding the cached 64-entry
leaf node.  On the next iteration, next_uptodate_folio() -> xas_next_entry()
falls back to xas_find() -> xas_load() -> xas_start(), walking down from
xa_head while vmf->ptl is held even when pos stays in the same leaf node.

Because xa_head shares a cacheline with xa_lock in struct xarray, reloading
it under vmf->ptl also exposes the PTE lock to cacheline contention from
concurrent page-cache updates.  On short skips or partially mapped large
folios, this can pay a full tree walk while saving few or no acquisitions.

When pos remains in the current leaf xa_node (same chunk, node->shift =3D=
=3D 0,
and not an internal or sibling entry), updating xas in place and falling
back to xas_set() only otherwise would avoid restarting the walk.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228143431.2193=
743-1-b.suvonov@sjtu.edu.cn?part=3D1

