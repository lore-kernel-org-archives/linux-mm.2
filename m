Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14F8F606A683
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 14:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvArd9VE
Received: by kanga.kvack.org (Postfix)
	id 033366B05B2; Tue, 29 Dec 2026 09:32:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 00AD16B05B3; Tue, 29 Dec 2026 09:32:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E637D6B05B4; Tue, 29 Dec 2026 09:32:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7C4466B05B2
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 09:32:36 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id E047E140931
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:32:35 +0000 (UTC)
X-FDA: 85597261470.09.9EC1EA0
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id 3A08A180013
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 14:32:34 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YvArd9VE;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798554754;
	b=16M7V2nmEMoTWfJw7DjL8Y5xV7ugMpb1A4SQYXdqf10LPtsq4T6LsecWahuDMGL8OhsXEY
	wdH3p5oS5h70KPkgOoNY1TSsAX41we1x+ro7tTUeyQ/YmpegslDMHvLHKwNx2gUbumoDKM
	hsp6OvuRBNRWZTqj/9nP89eJkxHFnbQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798554754;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ofhIPOHmmYl2TteBo+8n5yj36NXlE1qZww++L7mlipU=;
	b=TKsaBXKUdF/yyJsYQnrqQduvYwyANbTFeFJtjxumv/YWyYdx6T5iGjGZF1UgWsqu3+vwa5
	z65uKpHWiOveqVC5ndl0rKhUVoXJ86vEIKSMiPxFoKjdhKI4ymGg43QrFgoYCROPAIwy+g
	1xWLISzR8fFgV6aiXUeQkqjXg0GiMNI=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=YvArd9VE;
	spf=pass (imf24.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8CFD160D45;
	Tue, 29 Dec 2026 14:32:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 10EF91F000DA;
	Tue, 29 Dec 2026 14:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798554753;
	bh=ofhIPOHmmYl2TteBo+8n5yj36NXlE1qZww++L7mlipU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YvArd9VEg9RSytHmCDoPx7SIFjfcFLMkyqse3S50c6NFTP4Fypa5yqyQRDcGIvL88
	 uAIaDDeVyecggYtVct6DG/IzZ10xia+D1hX2vbT1V3yMot8BCE/e9Sh67NiHcooh+m
	 +JQ/soWu981ZKjYi9/x3xT/dEl/Po+2lCO3H9A3Ued7x89LG8kyFFJGX4GJ4i0j6HA
	 aQYHcQwP/XuAnzAiODzBlBChiUwPOA5eJOG/atAa6Mv+JXd22WF6qOcrhztSpwzJjh
	 l35IEYtapBu1WRUdqlcjNAHaPzvx9AZ2m/NvPgST1qnKf8M/SMzvGuNfDwmFRgNlRZ
	 UQGG5zVVZCLQg==
Message-ID: <sashiko-outbox-291646@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/filemap: skip already mapped pages during
 fault-around
Reply-To: sashiko-reviews@lists.linux.dev
To: "Bunyod Suvonov" <b.suvonov@sjtu.edu.cn>, "Matthew Wilcox" <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
In-Reply-To: <20261228143213.2181508-1-b.suvonov@sjtu.edu.cn>
References: <20261228143213.2181508-1-b.suvonov@sjtu.edu.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 14:32:32 +0000
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3A08A180013
X-Rspam-User:
X-Stat-Signature: n7den44ziu3ukmzn7p98qxws8ory6e6k
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1798554754-726440
X-HE-Meta: U2FsdGVkX18oFZoQyO0UBwzeNf01gm6fU03VigZIGCmvGWKpcLvRAcvxBD2c0pNII7muAOYiVrNsA967VOcp3Jeg4PXFbajr2/iwS/H2+4iwh3PP7IVTlh4MvKDMxmFm0E8vF/Wt+N6fXaBpuWb3LKBkm7tIRyGTpyqcbXoefTr3AYYCkbGb4Yma0L5+DZvDn5msIpadG561s2fAMdDo/hcbczt0dVlJmSi1mqozGnHApQ6FY+/iphKN7fvJIGkSaI81Eti5TQgPCekIOzxnaABQBmic+4bdYjn0x6EjhfLGCOe3Jn5j+/JFquH5LAVmkpNWD/+mAb38rM0xnArmHR6fg9rJYu8PTQZ7AQ5KH8/TCxno0YD8Y34ryS8PfY1jecG/o/t0+ge6EhF99zdqAyYs5QiIb3LQkex9DjmFPOzVdsi/p1XpvKKQndXj0mm6OsIuTChrUMRLm5YXbpBPFxzomklfJFQt5QTRwyK9rimCdWt5mwBaH9t1+7oI1wE2t6y20QnwNbt/m6Kkx8mB27ZE1at+Mgjarwz+s4fwfIx5uB1By4VsrGpCK7I7sMMJaR+D9bASifHA5F9ZXSJ9v5RWyf3DC5ZB0TZUlYxxIgUrId7YpXEQxP74+BLIaY4KNtXdo6b+Hc4Lkqk2iP5rRJA9acGMWgDZsYtjdmItIesNDv+7BwvLIZyUsAUGXoYTlg4ICdZHXZ5+Ir7ytSKZ8zTHPkIbsuFHKCIaT2xFAuklsDoYbmlVEDpY4G3+VFRGqogZTGxu+BLdGX0kxNIqv4yYUFuhNf8+kIoPYOeJYEFfsOceS7XP70kTPrUJ3gyMmK3VHF3rj7HyF9ZOm4xPYauLgRXmB2d/c5G8g7TcQn8H6DPT1fUEq+QB+IQDFHlVfwLSoqlXxSA5uu4bKG/ZAS9NeHq77Pzn+eVVVq4Q1IISITH37drUBknDlUNbDYgyzbSLURDoAUrUPjHV7rj
 of5Ws98U
 EEVQMEJb12HFIVed3DHDioXYXlkqcTKT2ItAhE9jIq38g5+NSc7bsHr5OJ/i75fZt7mGE1ubCKbRBiyyVqqEWbxHZe9ugXdvfy3UTADLH5HkRrVixDl8e1EXQB8xkX0ll27UUY8Ai+vwdyF+O/IyjY/FSTc76uX9sUUIDQX4XiyE5riX0RrG6fRG8dBdqyfBDN6HrgQE8J+XlZch5O176cs6OYD7ekli77vjuWoqKSDtoPKapsoCc/Fob5CF+WvldD/xSNbKOUc7AHm35113fDcmDc66EX3NtRa4uFqJ0zlrrElY5YKnbXuCtYbn84OtqKrnFges0sbtag6W1+ifBxN7BIBr4VAX6yJDANPl4zRfGBvsbGHsEnNH6GPDWEWYF3CFEY2qfRekYkfLQBXFJK8cyK/P6MKfv4ECplkjLTezaoTG4sBFms+67LzRk6F5+SH+//f0WdT3RTWzMCIhfF2l1GWHSvFaCrCFzgeyZQ7P4GpwD2lotfcCH9aS3gpVyhntXNls3NNgt1EWf5RnRB3gvSroNBzbxIRsE0UHZ0jjBT0XIaT2iUSvdLkiLyrxxhnK90dyw2pYGJneHQNpxn5mjh74mNHmCjSJhduD/aVtqR1SrBnkTBV0oIMNh60Dgs4qg0ZZ/W3A1A9AHI+i8zXhjlDN/MjvKAkd2wdXBVvmgiviZoJ3e8bREGsb/RYTiADupLAVfja9G9WihGZihzyLI5n5Dhf1Vo14w8BKrOa3eE6A=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mm/filemap: xas_set() forces XArray re-walk under ptl in
  filemap_skip_mapped()
- [Low] mm/filemap: no-op filemap_skip_mapped() calls at window and
  fault boundaries
--

commit 26d654decf4cc76621b148a04b674bef3201924c
Author: Bunyod Suvonov <b.suvonov@sjtu.edu.cn>

mm/filemap: skip already mapped pages during fault-around

This commit inlines order-0 folio mapping into filemap_map_pages() and
adds filemap_skip_mapped() to advance the XArray cursor past runs of
present PTEs whenever a folio installs no mappings.

> diff --git a/mm/filemap.c b/mm/filemap.c
> index 5895c9a7bd4ca..6b854639a6239 100644
> --- a/mm/filemap.c
> +++ b/mm/filemap.c
> @@ -3891,35 +3891,26 @@ static vm_fault_t filemap_map_folio_range(struct =
vm_fault *vmf,
[ ... ]
> +	pos =3D last + 1;
> +	while (pos < limit && pte_present(ptep_get(vmf->pte + (pos - index))))
> +		pos++;
> +	if (pos !=3D last + 1)
> +		xas_set(xas, pos);
>  }

[Severity: Medium]
Does calling xas_set() here force a full XArray tree re-walk on the next
iteration while vmf->ptl is held?

xas_set() resets xas->xa_node to XAS_RESTART, discarding the cached leaf
node.  On the next next_uptodate_folio() call, xas_next_entry() then falls
off its inline leaf fast path into out-of-line xas_find() -> xas_load()
and walks down from the root again.

With a 16-page fault-around window and 64-slot leaf nodes, almost every
skip stays in the same leaf node.  The extra tree descent under vmf->ptl
can offset or regress the optimization on short skips and larger files, as
seen in the 16 MiB order-2 benchmark.

When xas is already on a leaf node, pos stays in the same chunk, and the
target slot is not a sibling entry, advancing with xas_advance(xas, pos - 1)
would keep xas_next_entry() on the inline fast path and reserve xas_set()
for chunk crossings and sibling entries.

[ ... ]

> @@ -4025,6 +4034,12 @@ vm_fault_t filemap_map_pages(struct vm_fault *vmf,
>  		}
> =20
>  		folio_unlock(folio);
> +		continue;
> +
> +skip_mapped:
> +		folio_unlock(folio);
> +		if (end < end_pgoff)
> +			filemap_skip_mapped(vmf, &xas, end, end_pgoff);
>  	} while ((folio =3D next_uptodate_folio(&xas, mapping, end_pgoff)) !=3D=
 NULL);

[Severity: Low]
Can this guard still invoke noinline filemap_skip_mapped() when its loop
is guaranteed to run zero iterations?

filemap_skip_mapped() clamps limit to vmf->pgoff when vmf->pgoff > last
and loops while pos < limit starting from last + 1.  When end + 1 equals
end_pgoff or vmf->pgoff, the caller still pays for an out-of-line call
under vmf->ptl that returns without modifying xas.

Tightening the check to skip end + 1 =3D=3D end_pgoff and end + 1 =3D=3D vm=
f->pgoff
avoids those no-op calls.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228143213.2181=
508-1-b.suvonov@sjtu.edu.cn?part=3D1

