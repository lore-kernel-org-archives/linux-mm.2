Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AE716606A324
	for <linux-mm@archiver.kernel.org>; Sun, 27 Dec 2026 17:46:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=surriel.com header.i=@surriel.com header.a=rsa-sha256 header.s=mail header.b=nkLy8nwF
Received: by kanga.kvack.org (Postfix)
	id 617AD6B05B3; Sun, 27 Dec 2026 12:46:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5D0EA6B05B4; Sun, 27 Dec 2026 12:46:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4B9756B05B5; Sun, 27 Dec 2026 12:46:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id D1A8A6B05B3
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 12:46:29 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 25FC680510
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 17:46:29 +0000 (UTC)
X-FDA: 85590492498.24.A3466AA
Received: from shelob.surriel.com (shelob.surriel.com [96.67.55.147])
	by imf24.hostedemail.com (Postfix) with ESMTP id 79C43180009
	for <linux-mm@kvack.org>; Sun, 27 Dec 2026 17:46:27 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="nkLy8n w";
	spf=pass (imf24.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798393587;
	b=05LwiGrrPKxbzbU3GLqzoPm/9HiANdiMrXfKqLR1TqloFOfdnTmFov9xV742nCOgrsPczI
	egZxnn5AVGwOTDw+i4RsbvWYCc2sjVUp8zLUzwBJYvkusrcUQS87kabiXSohmaQK7sWwIp
	JV1ccCvrlr/AZIsbsXAoTXaV3+Sv0e8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798393587;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FZhBvwxLj3GJKtoXQjKULJzsb7M5IaaLjkAPN4ebZck=;
	b=kCROrkC6II7xWxg4rsB35O/i3GqrJNHWF58PORf6nDyJKWdp9SMjgqUu8+cLUtW5NB0ADQ
	+G3ZZglFYZnzQRDD8upCk70gGFzWkeyjF0pzqJJcimCJhTiLGzc2JjFWc/Lri+ciLULkyj
	gSyLMZqdC0k0LKEoSPhTGvKS6oeC/14=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=surriel.com header.s=mail header.b="nkLy8n w";
	spf=pass (imf24.hostedemail.com: domain of riel@surriel.com designates 96.67.55.147 as permitted sender) smtp.mailfrom=riel@surriel.com;
	dmarc=pass (policy=quarantine) header.from=surriel.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=surriel.com
	; s=mail; h=MIME-Version:Content-Transfer-Encoding:Content-Type:References:
	In-Reply-To:Date:Cc:To:From:Subject:Message-ID:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=FZhBvwxLj3GJKtoXQjKULJzsb7M5IaaLjkAPN4ebZck=; b=nkLy8n
	wFLlviKloQLGF56D9Z7mH98Y3vARmCBg5NQDDsFE/ieeD9uVtOPP8cFitREuH0zM7CyBCH8G2u1PE
	0yBjukhY+dipPsnYvSA3HcHj7Jbm9NnUlosuSgMTAL8IuPttdLON+Bh2ABmMqjpoJ693DsKAnvDA0
	Z7SvyYr6oFlI4mqxqw4MP0SHEtOwgGsEtgKceZ7c2qleNbJBlHSUHps7/th/z/U/DQS4uvHI+V1cu
	R/L4D3j4sjpPVTaG+Y52zkfvLWd5sA5aq+GBWCKChhJ3yxmik1H/7bE9xvny/1Qdg/lNtvGkpLgCl
	kC6b3O9jDJ10cvR2XShfCudweaaw==;
Received: from [2601:18c:8100:a0e0:5a47:caff:fe78:8708]
	by shelob.surriel.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.1)
	(envelope-from <riel@surriel.com>)
	id 1xhsJg-00000009H0M-2561;
	Sun, 27 Dec 2026 17:45:56 +0000
Message-ID: <fd518f74155defa2723cb6f5e6d4ce4d9545353a.camel@surriel.com>
Subject: Re: [PATCH 2/3] mm/mglru: don't let a page held by another CPU pin
 its generation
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
Date: Sun, 27 Dec 2026 12:45:56 -0500
In-Reply-To: <20261227122107.169580-3-matthias.goergens@gmail.com>
References: <20261227122107.169580-1-matthias.goergens@gmail.com>
	 <20261227122107.169580-3-matthias.goergens@gmail.com>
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
X-Stat-Signature: fx5asrjz3geczggzu45uospi843qjsuu
X-Rspam-User:
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 79C43180009
X-Rspamd-Server: rspam01
X-HE-Tag: 1798393587-571750
X-HE-Meta: U2FsdGVkX18McxRADaQKyaznQxnKVqaUUh5zwFvdyMnSUPoglwccNs9lsmP335xLWY2j7vMST01Bn4DbnL5QYn2EaQcn/7iUKelu1EN9uJCeNwDhYX4AzM3ypCJWw3K55/dP0ztY+Xxw5hm6kh5bkotG/2Q37rrbugiEY0DwhCplXhd+AKkv3FEz1q55ddVE1ZVSltJDCmNAXp6IoCWD6/rL6iYo6qnx5St/LHk3CF5PPfZUBJcxgULeW5MoHoBuYbgTcuM8PS6lQ3a0mTILzAcz346vzG1sG1ZSkLb1vNqkzlsguQqgzQA8tzXDwvGHC+0L0cn30fLWUi02XV8Tk8qtUJJCJEWGg0b1jUyBHfPVbAf2hzF+/u6WgDzPsZzJp31W19ghYk/MpyfbfZYN58Fni0rUUFS0Rns8RLUmPMGsJ/c89EpU6yYh3tVAopgw6EWAPs1puXCMVtfhpzg3Js3/pCbxi0oLgpc8tnSUPhmnLJB7Uc2zkCAmt2pt3BCLB2DmhPNp6cu3Bgxek7AVAY2T4UzckWL7yu34eCSU454wXvM+htujUOp1dV32iOPN8LTfl9WJRyjR5QxgXnqfHBLqz2KtrrAwYAoKVmu1tAhSrPelipXHH6D2q+w0VOSRWaPp2uqMxugQ1e8Sg+CjIpFLH1YKuLFBQaW01TyDARcl/Qz0pEo0x/rHoWrE/7//VLd6BSQG5hrEQiQa5zsXtPLWLlaLRaodWKeQ0soZDG4TUDEfewM3i/MW0xliW9jTqvYWvUw3XZ9wJIolrP3RwhGe9imMsVDywztVi+WJJbYPBHGFeT9lIEIuw3BahoHznc9HgAUvqur4+whTqF5rRvx1PYuRHfUUeUyI502JhUoAzqaTsTbD1iZnLctz6UhCmPOgvxtFNxpw2JIRUXuy+65NPz6MK5T73c0m/piA7Ba0lJ3Vk5e3YlJXttV3fQFQwDEWYNPou23a0T9pBFF
 bLzoY+xk
 9Kawmcor41AV9rVgmkdLwT562iOJqFgN0kDGxaALr+lczRZ84GKPU5OziJyaXjpzgkNJjmowbvtp5TfHiwnBhlt7LLIlPUYDsooyUodUNPRjrqUuwFSFmP3lxkC3BValYDhI+bKp+qDWFiatkjGM3TLCgj9PfESadaTPSQzDcnt0BHHpBapgIVEEdhL+H01Pc+a8301/qUqQbsGe+U5qYv373eEC7CPCtHfFFP9b/MB23bWsdZ6XPtYjeL3VTpCGEQuVG2b2aXiAuSE2KSvSnEsOB0pubFKJhegTsRh5rMk4cHvvkrEmXpCgBSheKiBbyGEt+eBDJG9AfZm+Zsono4bAeTnQneF1FKWK5VKdT/AL0/GX3X8NMMCJxwEzi6DXZVGBe9YKoC/d8cxOiS5p2CKOnzl1Na30AjMpcaR+H+eZpPQESgdu63kWadXVo3DA9Sc5skHgMdm7popAZhheM8I/fAZkQD3DicafbdQp7ExxH/1kUZUR90NM8mH7y+71uE33Z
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
> @@ -5252,6 +5252,18 @@ static int scan_folios(unsigned long
> nr_to_scan, struct lruvec *lruvec,
> =C2=A0			else if (isolate_folio(lruvec, folio)) {
> =C2=A0				list_add(&folio->lru, list);
> =C2=A0				isolated +=3D delta;
> +			} else if (gen !=3D max_gen) {
> +				/*
> +				 * Raced with another CPU, which
> needs the
> +				 * lru_lock to take this folio off
> the list.
> +				 * Until it gets the lock, don't let
> the folio
> +				 * pin this generation and hide all
> the younger
> +				 * ones from reclaim.
> +				 */
> +				int new_gen =3D folio_inc_gen(lruvec,
> folio, gen);
> +
> +				list_move(&folio->lru, &lrugen-
> >folios[new_gen][type][zone_idx]);
> +				skipped +=3D delta;
> =C2=A0			} else {
> =C2=A0				list_move(&folio->lru, &moved);
> =C2=A0				skipped_zone +=3D delta;

Similar comment as on the first patch.

Your comment describes one specific failure mode,
which happens today, but in the future might be
slightly different.

That comment could be more generic, maybe
something like this?

/*
 * The found page is in the middle of being promoted.
 * Reclaim from the next higher generation.
 */


--=20
All Rights Reversed.

