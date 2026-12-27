Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 189C4606A31A
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 16:23:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=a1GqWWUf
Received: by kanga.kvack.org (Postfix)
	id ADCFC6B05B2; Sun, 27 Dec 2026 11:23:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A8E306B05B4; Sun, 27 Dec 2026 11:23:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 97BA36B05B5; Sun, 27 Dec 2026 11:23:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 6BEFF6B05B2
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 11:23:50 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 61D761604C9
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 16:23:48 +0000 (UTC)
X-FDA: 85590284136.05.0832FC7
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf14.hostedemail.com (Postfix) with ESMTP id 67FDC100018
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 16:23:46 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="a1GqWW U";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf14.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798388626;
	b=vMsL8vTld6qc2CpAu4iHYlKVFKL7hlDgndF9njn0DkSQqn94ltv0ueecwMlMU4V0E8mcXc
	WQegLFXf5MAVeYK943jx12L5yfaRi1H/3CeFRcHC13wfKHICbyFJfhYumOFbW1B+jrenbY
	B1UGslUjAxI7Wxi2k+kZN/DmZ3TYoM4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798388626;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oCq0Jc1N57fQiN+/UC7uMhY7f64g4LAlJ0kAvLEF10A=;
	b=ISbeD2IjfVSBB01cbNhiqm40RZTdcBXTrYbg2wKOZyF+nvdW9z5DWWidFglhNOxsyM4OSd
	NX711EkDZlVov4PpinxDfXLq+JP6etKqrEg9OT/UQmnytRIF2MHmwEJsRGGyEyvdW6LC+Z
	B6Ko5Qyks5ycDT3JRQJ2gZ+D5v4ALe0=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="a1GqWW U";
	dmarc=pass (policy=quarantine) header.from=surriel.com;
	spf=pass (imf14.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=oCq0Jc1N57fQiN+/UC7uMhY7f64g4LAlJ0kAvLEF10A=; b=a1GqWW
	UfBJaBEW9FrD3b7XfHXyQeM51QGRH3P+0+ZN/tIRQFjb6DV5SOlPvrXRblmzANaQz331rEJ7hYv6a
	w4nNOBKUZtA4kZUQK4NfV0XLiRxlSem4sAxS4Gp4Iduiy305jVCG7xh4+UHbHweH/0catrqAOpK8o
	5FLNbeBZURyLlBKGhJreJcI4cMiDmP+r3pcTaPXXNhPIWuFJqvFwc/zdwt2i9dmp8kw6e8xrN5m3T
	IzOrTlnuBa3QX5wq+A2SBbp4j+G8Z9dTbsY699j0z5/fe6bgYE9EwgBiFRAJA79UknQycnzi0nTJp
	99GgZNd465zf/3ZAhd0rmheFds6A==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.1)
	(envelope-from <riel@surriel.com>)
	id 1xhr1c-00000009Geu-0gnL;
	Sun, 27 Dec 2026 16:23:12 +0000
Message-ID: <9e716ce19d42018a90b4812cc8cf22becf120b0c.camel@surriel.com>
Subject: Re: [PATCH 1/3] mm/vmscan: wait for a contended rmap lock before
 giving up on reclaim
From: Rik van Riel <riel@surriel.com>
To: Matthias Goergens <matthias.goergens@gmail.com>, 
	akpm@linux-foundation.org, linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>, 
 Lorenzo Stoakes	 <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka	 <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>, Lance
 Yang	 <lance.yang@linux.dev>, Johannes Weiner <hannes@cmpxchg.org>, Michal
 Hocko	 <mhocko@kernel.org>, Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt	
 <shakeel.butt@linux.dev>, Kairui Song <kasong@tencent.com>, Barry Song	
 <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>, Baoquan He	
 <baoquan.he@linux.dev>, Baolin Wang <baolin.wang@linux.alibaba.com>,
 Minchan Kim <minchan@kernel.org>, Oleksandr Natalenko
 <oleksandr@natalenko.name>, Brian Geffon	 <bgeffon@google.com>, Steven
 Barrett <steven@liquorix.net>, Suleiman Souhlal	 <suleiman@google.com>, Yu
 Zhao <yuzhao@google.com>
Date: Sun, 27 Dec 2026 11:23:11 -0500
In-Reply-To: <20261227122107.169580-2-matthias.goergens@gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
	 <20261227122107.169580-2-matthias.goergens@gmail.com>
Autocrypt: addr=riel@surriel.com; prefer-encrypt=mutual;
 keydata=mQENBFIt3aUBCADCK0LicyCYyMa0E1lodCDUBf6G+6C5UXKG1jEYwQu49cc/gUBTTk33A
 eo2hjn4JinVaPF3zfZprnKMEGGv4dHvEOCPWiNhlz5RtqH3SKJllq2dpeMS9RqbMvDA36rlJIIo47
 Z/nl6IA8MDhSqyqdnTY8z7LnQHqq16jAqwo7Ll9qALXz4yG1ZdSCmo80VPetBZZPw7WMjo+1hByv/
 lvdFnLfiQ52tayuuC1r9x2qZ/SYWd2M4p/f5CLmvG9UcnkbYFsKWz8bwOBWKg1PQcaYHLx06sHGdY
 dIDaeVvkIfMFwAprSo5EFU+aes2VB2ZjugOTbkkW2aPSWTRsBhPHhV6dABEBAAG0HlJpayB2YW4gU
 mllbCA8cmllbEByZWRoYXQuY29tPokBHwQwAQIACQUCW5LcVgIdIAAKCRDOed6ShMTeg05SB/986o
 gEgdq4byrtaBQKFg5LWfd8e+h+QzLOg/T8mSS3dJzFXe5JBOfvYg7Bj47xXi9I5sM+I9Lu9+1XVb/
 r2rGJrU1DwA09TnmyFtK76bgMF0sBEh1ECILYNQTEIemzNFwOWLZZlEhZFRJsZyX+mtEp/WQIygHV
 WjwuP69VJw+fPQvLOGn4j8W9QXuvhha7u1QJ7mYx4dLGHrZlHdwDsqpvWsW+3rsIqs1BBe5/Itz9o
 6y9gLNtQzwmSDioV8KhF85VmYInslhv5tUtMEppfdTLyX4SUKh8ftNIVmH9mXyRCZclSoa6IMd635
 Jq1Pj2/Lp64tOzSvN5Y9zaiCc5FucXtB9SaWsgdmFuIFJpZWwgPHJpZWxAc3VycmllbC5jb20+iQE
 +BBMBAgAoBQJSLd2lAhsjBQkSzAMABgsJCAcDAgYVCAIJCgsEFgIDAQIeAQIXgAAKCRDOed6ShMTe
 g4PpB/0ZivKYFt0LaB22ssWUrBoeNWCP1NY/lkq2QbPhR3agLB7ZXI97PF2z/5QD9Fuy/FD/jddPx
 KRTvFCtHcEzTOcFjBmf52uqgt3U40H9GM++0IM0yHusd9EzlaWsbp09vsAV2DwdqS69x9RPbvE/Ne
 fO5subhocH76okcF/aQiQ+oj2j6LJZGBJBVigOHg+4zyzdDgKM+jp0bvDI51KQ4XfxV593OhvkS3z
 3FPx0CE7l62WhWrieHyBblqvkTYgJ6dq4bsYpqxxGJOkQ47WpEUx6onH+rImWmPJbSYGhwBzTo0Mm
 G1Nb1qGPG+mTrSmJjDRxrwf1zjmYqQreWVSFEt26tBpSaWsgdmFuIFJpZWwgPHJpZWxAZmIuY29tP
 okBPgQTAQIAKAUCW5LbiAIbIwUJEswDAAYLCQgHAwIGFQgCCQoLBBYCAwECHgECF4AACgkQznneko
 TE3oOUEQgAsrGxjTC1bGtZyuvyQPcXclap11Ogib6rQywGYu6/Mnkbd6hbyY3wpdyQii/cas2S44N
 cQj8HkGv91JLVE24/Wt0gITPCH3rLVJJDGQxprHTVDs1t1RAbsbp0XTksZPCNWDGYIBo2aHDwErhI
 omYQ0Xluo1WBtH/UmHgirHvclsou1Ks9jyTxiPyUKRfae7GNOFiX99+ZlB27P3t8CjtSO831Ij0Ip
 QrfooZ21YVlUKw0Wy6Ll8EyefyrEYSh8KTm8dQj4O7xxvdg865TLeLpho5PwDRF+/mR3qi8CdGbkE
 c4pYZQO8UDXUN4S+pe0aTeTqlYw8rRHWF9TnvtpcNzZw==
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Rspamd-Queue-Id: 67FDC100018
X-Stat-Signature: 1eyramktmn1jbj7msus9yhh5xrtpmg7z
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798388626-537854
X-HE-Meta: U2FsdGVkX18ICODqAcqE35lTpqknzu3IEHX49dGbXRzXIgp5VNuvkaRxP/vriaP8zYANF4OWLwkbjmJqnLuxqeB3fkOYPcWPPXwnnREqr6CWxkc/UR8tDkayETYRHkvpEOOZOJgf2HiDnHd+cJdqzv9TZU1Mx+h/VdL10LR4Xdd3RkqXv/rp9Ly7Dfl9DZE/6ne3qbubsC0zxTF2+G3htu/bfsWrthRlehgFvV0O0pkRmc95KsYLlZbbpdrlnoqVGkAoTyHwmRRfWks65Xk0qHlu9g479Om/x575IPrD4k84w5qsduE6E5RccXb6YK5fxqHikmPqGqqwMmVArL/2ry2JAoBWnUE2NJX8sn9FqpHXCvzEstXtEHUwRl8LrGyoYqUyNfqdLizFnc1dzXv1q+Cf/Kus/xd4dyNsDDafwUcs8LhQGQpamlQAcvtdDjwTXVdVNir5l7S0EU7B5p1Maa1bnOaw2hE4N0TdqDS+TnvY91PqqEp3BpC50UjMdI3F0nYcx3cSuSOChy8XUEUJfnf9RfL/IkcroZDhRkJBZ+HVseiwuWZE5T2qyYR5fCe/ue34z1nVhUOwx8MfLSXzDxN0ayWKRHvld4feQGsV3LDX7RQBo5sqZE1lEh0MMi0yt49gShxsgkCrfDhPZh5wv7kHdAaizt3eVDbGSRI8NXLUHzoPF0UKPjNXKr3i/JqXlLyinEd8iE2lX+fxvBCXXa3/OtaSY/5BF1e0f4umgaIOesUKYQz71/ezS6dYh5wF2aDvdCK1y08FNjdboJ0y+tlEIwDN1v3RBDIb+V6uN2/9M3HUIM9zm8aPHCEsizVWzCzXAHOxFar5DIDcHkxctxMxwX1ANyKOBHnmE5bHElM9ouO/829pAkjIL0Nm7z4gMQi30O07FfzyF9FUoVnwgbXy28jMpkmW4TPWV+jTXrUqH/mvUTLm9sj/XPfIghrrbatKW40zPGR1EYgaVVu
 oVJEVPcL
 SWugFQSMmeVHPDx0dNTFVo+KJzFggmUHb8AAUxoOU964IVv6wn6llHiEwMQEQPeRywSnNH6nr1DIjOPkX9CIMGLr0FfX80Mu41yVe2qg9x3jaKimIGFIeiJ5F/wQjuV2nGf95DT/RCNQw2UvkXJnKXUsOgpr0n7JNnjpNQIaPrBoEkHWf/9sIANyxX393KfmuEwn9QHH7Oofkno7dnR8dk//sPZC/kGSrpcfV0KN7rtYOAePaMGBtHL8K+JOgZcPrDJvZ6xgKnhCVdxI6N6J1Z1tVW4CaZ48i9IzlEjFqmgaBz8V8RFiJdSiSC3PaPol7hLHey+93cFueHyZ8TrtkcANN5fXRG+elECi5alc8fSXXyLivFj0CqhlkOg9ZjzfFeIqpKd5LJGbPgzOyWcoKm+QmDya3NdeqQIMdWc6oloeJySJ45vU0R5MqkqAM2qdwrHHPOJoJTV7PbaIXLn+PdqktE449VGJ6AY2y6KHfu73Lj4/5LYUYA3OGZx+/C9aw9kxn
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 2026-12-27 at 20:21 +0800, Matthias Goergens wrote:
>=20
> +++ b/mm/vmscan.c
> @@ -1118,8 +1118,13 @@ static enum folio_references
> folio_check_references(struct folio *folio,
> =C2=A0	int referenced_ptes, referenced_folio;
> =C2=A0	vma_flags_t vma_flags;
> =C2=A0
> -	referenced_ptes =3D folio_referenced(folio, 1, sc-
> >target_mem_cgroup,
> -					=C2=A0=C2=A0 &vma_flags);
> +	/*
> +	 * Don't wait for a contended rmap lock, to keep the latency
> down. But
> +	 * a CPU that splits a huge page may hold the lock of most
> of the memory
> +	 * there is to reclaim. When about to give up, wait for it.
> +	 */
> +	referenced_ptes =3D folio_referenced(folio, 1, sc->priority >
> 2,
> +					=C2=A0=C2=A0 sc->target_mem_cgroup,
> &vma_flags);
> =C2=A0
>=20

I wonder if that sc->priority > 2 thing should just move
into a reclaim_can_trylock() helper function?

Then the big comment can live above the helper function,
rather than inside folio_check_references().

Also, this comment seems oddly specific to the one corner
case you have observed. Maybe this comment could be a little
less specific, because this bug might not be huge page
specific, either.

What if we're looking at filesystem pages that are behind
a contended mapping->i_mmap_sem?

The code in __rmap_walk_file() shows that flipping
the try_lock behavior ends up modifying the behavior
of that code, too.

Maybe the comment could be something like this?

/*
 * In order to reduce reclaim latency, skip contended locks.
 * Only wait for locks when the system gets close to OOM.
 */
static bool reclaim_can_trylock(struct scan_control *sc)
{
	return sc->priority > 2;
}

If we want to go one step further, we could also
rename rwc->try_lock to rwc->skip_contended, and
the function above to reclaim_skip_contended()

--=20
All Rights Reversed.

