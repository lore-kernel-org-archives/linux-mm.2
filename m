Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 66224606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 08:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X8i8SjRX
Received: by kanga.kvack.org (Postfix)
	id 31BBD6B05B1; Sun,  6 Dec 2026 03:35:32 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2F2F86B05B2; Sun,  6 Dec 2026 03:35:32 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 209556B05B3; Sun,  6 Dec 2026 03:35:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 0191A6B05B1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 03:35:31 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 87A0DC034D
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:35:31 +0000 (UTC)
X-FDA: 85512899262.05.E32D95B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf07.hostedemail.com (Postfix) with ESMTP id E6EB340007
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 08:35:29 +0000 (UTC)
Authentication-Results: imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X8i8SjRX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796546130;
	b=VBvRJr7gMMgaqvEgkr/40RzUGDAbJdxrhvu8s9JDL+1Y5zIwojo8buschsqzoTsrNdrG5Z
	4q+X8Ab3QLXhJFAetJ7WAxIAZr+pnKeTHCl6Ybia3p/hdG7QvzrZvYbA2QsJa3/hCy/ER8
	53VoH5hJBVMDE0YSwBR/Icc0qky/vXc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796546130;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ks9Y2mviZ8vaBw5fqJ/3o7uW7HOv5YLv+lu9HLm2+4g=;
	b=JmSDY1G+E6yj5Tf2MbNYA27tWKBOzPLjGk1kpLULtNkGd2NmW46XYRNkSqk1XBZu53yUFU
	/xD4Z7C766V5xBpULldROUxt4BAH1LXaqS935Jma1CKABcwYm9RZ36DYAxSsfsitP1ADEy
	M7LRsohIEH5H3QHKYU8bwPxAXXzQUhI=
ARC-Authentication-Results: i=1;
	imf07.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=X8i8SjRX;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf07.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 1E99C416A6;
	Sun,  6 Dec 2026 08:35:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58A331F0092B;
	Sun,  6 Dec 2026 08:35:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796546129;
	bh=ks9Y2mviZ8vaBw5fqJ/3o7uW7HOv5YLv+lu9HLm2+4g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X8i8SjRXftg01MpComvcCFt79G1+WGyWG4FXkS7VAZoYfEBaatkS0mUu5+B324VSX
	 DqoPNQAQs8a0ZDww0+qpKtGImU9L8BguwCFSyYKaWj9S8kF6DrcXfRjFCOabfGwLTt
	 lnJHrsbHQz85nKLUXJKwN8eisWJFN3OHkRc/nSDLPS0Z0wdMuoVwKh9+OELNYUDmBD
	 DxWhC94nc6D7JLNxfb0Hc2se7AtJxUbU1V2bTLxnRZ0Xu65fSc/alpRq1SdsebLa5w
	 +jCNZz5cqSCTc0iazCmN1D9KBzqS6SQv+g04TU815JWe13MXalGLsyfritNBxMeob4
	 AwZZNUYOMoGbA==
Message-ID: <sashiko-outbox-252287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/3] mm/vmemmap-optimization: track optimization
 state in shared vmemmap pages
Reply-To: sashiko-reviews@lists.linux.dev
To: "Muchun Song" <songmuchun@bytedance.com>, "Oscar Salvador" <osalvador@suse.de>, "David
 Hildenbrand" <david@kernel.org>, "Mike Rapoport" <rppt@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: "Muchun Song" <muchun.song@linux.dev>, "Liam R . Howlett" <liam@infradead.org>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Miaohe Lin" <linmiaohe@huawei.com>, "Naoya
 Horiguchi" <nao.horiguchi@gmail.com>, "Lance Yang" <lance.yang@linux.dev>, "Qi
 Zheng" <qi.zheng@linux.dev>, linux-mm@kvack.org, "Huacai Chen" <chenhuacai@kernel.org>
In-Reply-To: <20261206081324.8274-3-songmuchun@bytedance.com>
References: <20261206081324.8274-1-songmuchun@bytedance.com>
 <20261206081324.8274-3-songmuchun@bytedance.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sun, 06 Dec 2026 08:35:27 +0000
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: un5q1g3suysb8pdtpsd53dtt1aqriszc
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: E6EB340007
X-HE-Tag: 1796546129-338000
X-HE-Meta: U2FsdGVkX18yZ+Nra2CrZn0gtiFFoZr0s409xjON9d+dfoTLJLGTQydmisBgMjW/PyooEghD8KvAWAapfXb1VilcN6Oy7jK8H+T4zUw/hepm7vnkrnMG+V/OPbzt7Mhm9Dk0dXA5fVAYmxl/la9WsgXFuCnM92fMTqmdmkhwI58s43n6CFcBpikMvHsWW8iq3FBnjLePOL1HffuV10E9JN0Hi8zt+HWyKM+7FjJ1sCmWN15T40Ogd4eOCDrR4jxti4z4hmoldt2myvyXu+OwWZKCtb3mIfAFQ12hc7vrpOTfGC1yKZvqGQSKw7j4UrSBpwNCZgUPBbX34AJWG5bPp+RuyCnPVQ8gcwn9VGIcy09RoDE8tQxMiCwarOj7nG3nmYSavaSWzaQxCgsTQBiJo2lWjh8YIzoy9+aQHBsT5fI3NzNF+KS5fsh1UDPTsbamnYwG26GsmgjNHgV0ohJcqmsYMA563pl25hmlJNB4MVgS/BpHbvp9WcmgZzhF2LQkoWdSyO8VVowj0mPd/ISYQWEOpMj8J1z1PTun6SoRmdbEum977Z7PTIsmlKShDwblFl6mfucLl69f+Z3AQwqsSmViykdx3lNUDDhVMYG0pGA8TszlcliRrQphanPn4IFMC5CSxbuKgLB1eTsN1NL9oo4psbT0C9LfUI6LTgJyDPTDdKSmeoRT2rrfWj2vaS7L8IwPEjlKjjlnHCV1Q8KQUgA3SUiwmnyxRl3kdt1nzlQCu12UsEEkJQix9rIIi7lpQ4Cl1kFqYFG2zpQF1kTu6Kmnn/IzvKgmnzRfOMvXtPG+Qn8hYmK6ekWG3Bk/iSIbzdAnrLepQSYWqTLmLP4XozRIvVv2p2gkZ+4dbj3EHaNSM7j58Rqxh6jgaOfVxGOZ3vUDljC0EOTcOPcl0OcVTiDAZ/VFHrxnVXwFX/tOlUhWA4zrfEEwMBtVsG8bT7eblet7EF+mRMoYBMbPgQb
 Q7ppiFSs
 gTmi1vN/oQMYZT7/3As6VyPPemvL+VxSaokqvLlAkhlEUiBbdCR3/MHAMiHkoH/mrkNZEEaAXjL7SKHYwWlQcHafhS5iTzFJCr6Ko/Dckv6+sjBMfZ71s8F7hrug/1FImqTD5vWvYo4hF7EywjgR0hNyvPpXe3J3C2p8bHIIsY8TjW99MY1tLE7VEOeAUbRGiLYnwJymh+hY9DNJ6V5hlGMJOy/nLM6RcmigBoH6/HlMZVOxOf5oDKHhw3xPYvZbWLbMb/PnLmdUPzZrKaAYtDGvtV5tBTxh8CV/G9rrUHv3oRl5EJ+9iAr3zDxKU9Xd47hX36lUVBwJG0B2OiUGbKklSg0xqPaFtjjIvw+GaQBhB7Z6fCZ8T5ICkQ22rfh+OUGZaBEGMfvq2beojUu7Hgo0n9uhA5RcusFAKuGSrxEhpPmgTHiK5OkmBmYW0vf6omNczkx8lv2Yzg9t3Ju/iWvQ41/H4EX1HSvedLiwg+8x3k838yVdWrLym9OQXup412xsCh8cAxNsEKQtY/zRXmCPVweYDOCYfGzBYQ858mXfpzpQy0QqVMCNIdderG1BOMB73IPPnphNC/EJv0wZ84RHFe7PgwJeF89+utXJd1+m7pwQdg408bLR5n+fEFtsqcolec9TWTHqXgqGggUHweHlrMwFLehY5UwU3dsTxtmfFRcwpNhD0ALWAyns43Dp7swx9zwXkZUhipvXRdPPrV3LLLO5h9BtYnGFQLzpNp8Np9ZQB9sN7uK45p1ewAPkkv4ozJCQmSqegF9Z9dsM2AKs6C9KKJh42jUfZLBesV7xoFrXAW3KYO5SvVYUWdZzcnsj/ZX5A1XzXDRETxru1ZJS0TcI+rM7ULogEm0ykhu+tzw9/5fEnabtltXwFdadqJ1Z20J8F34Xrb3E=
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
- [Low] mm: PAGEFLAG(VmemmapOptimized) exposes broken
  folio_*_vmemmap_optimized()
--

commit c7681d6be3397bd678ceb2f8b16aa0dc4585ed33
Author: Muchun Song <muchun.song@linux.dev>

mm/vmemmap-optimization: track optimization state in shared vmemmap pages

This commit records vmemmap optimization state in PG_owner_priv_1 on the
first struct page of each shared tail vmemmap backing page and adds
folio_vmemmap_optimized() to query it.

> diff --git a/include/linux/page-flags.h b/include/linux/page-flags.h
> index 2b8582838a4e2..377329a85151f 100644
> --- a/include/linux/page-flags.h
> +++ b/include/linux/page-flags.h

[ ... ]

> @@ -692,6 +695,9 @@ PAGEFLAG(VmemmapSelfHosted, vmemmap_self_hosted, PF_A=
NY)
>  PAGEFLAG_FALSE(VmemmapSelfHosted, vmemmap_self_hosted)
>  #endif
> =20
> +/* Only test this flag through folio_vmemmap_optimized(). */
> +PAGEFLAG(VmemmapOptimized, vmemmap_optimized, PF_ANY)

[Severity: Low]
Should PAGEFLAG() be avoided here so folio_test_vmemmap_optimized(),
folio_set_vmemmap_optimized(), and folio_clear_vmemmap_optimized() are not
exposed?

PAGEFLAG() with PF_ANY generates those folio_* helpers targeting page index=
 0
(the head page), where PG_vmemmap_optimized aliases PG_owner_priv_1 and is
never set for vmemmap optimization.

Any caller using folio_test_vmemmap_optimized() will silently get wrong
results (false on optimized folios and true on swapcache or checked folios),
and the set/clear helpers will corrupt PG_owner_priv_1 on the head page.

Defining page-only inline helpers (like PageAnonExclusive()) or keeping the
bit manipulation internal to the vmemmap-optimization helpers would avoid
exposing these broken folio_* helpers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261206081324.8274=
-1-songmuchun@bytedance.com?part=3D2

