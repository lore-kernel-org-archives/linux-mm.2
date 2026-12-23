Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9E78B606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 16:13:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OcJGugi5
Received: by kanga.kvack.org (Postfix)
	id A789A6B00EF; Wed, 23 Dec 2026 11:13:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A29C76B05B0; Wed, 23 Dec 2026 11:13:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 966776B05B2; Wed, 23 Dec 2026 11:13:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 727126B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 11:13:45 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 34F37140850
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:13:40 +0000 (UTC)
X-FDA: 85575743400.17.F92AFB3
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id 8EF8040138
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 16:11:55 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OcJGugi5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798042316;
	b=UoU0jBtCpGdVOsdkHLRuc2MsCojnM55VHdxIiumr33ZTKLUqS4iEmJi7pagh6mWWw0OOy3
	uo79H/xrudr3tIJ6MiPhL3wOe2FwFhR/CurOTNX6dErZ7mCbQ5Md5bp84BBIpPk9L5EGig
	JvzSYzYO2akox3R0pFbRhUGwxiTtnzs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798042316;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tnaOAwQchrZ5nS2e/nHHA1k3RDudff11LiBmT2N2jEA=;
	b=VnDvhpgX7gFeRkKCoi9+B1vnnYzxtBUDDl1hTnSjsdEnr1f4wQF1K3mCo8Hmys6YRWjDgH
	GPRLiz17kqxq0n79Dv6NW+zSozMJslP3hlqBBtGgDDt8/9hs6ZlGGt+A42CKgDzWM4Hurt
	6WDOLdh13Mws7RtPaLFTU/BWRysTixI=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=OcJGugi5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 29B0D429DE;
	Wed, 23 Dec 2026 16:11:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B895C1F000D9;
	Wed, 23 Dec 2026 16:11:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798042313;
	bh=tnaOAwQchrZ5nS2e/nHHA1k3RDudff11LiBmT2N2jEA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OcJGugi5bzq7vn1syvgPzgn3NtZ9lqt+41i27ImFbXDeZCVb4rZk2TfazzkwpWjOz
	 lUTWf0B+8b7se/G8FpH7+QM3/rc1PaVRtK5vMdlDiQDq0UcHLf9wdMNOzmXtAgVBkv
	 Pt5MVtEatmPJXzSFLfaH9gKyW26EBZO7FUIZNFoXL8HOCZjEJXaowkudbOshKlMEp6
	 sxZiY/79t83DKFIiG+O/ediWHJeYzOwgfHaoEmxUcQSrn1loTapBY1PYS5UJlxK/zS
	 0H412K49TuDuuxy40Pqcwj/vuhQ6nPtvKbFkoTtiY8hsRqCWtZHLgUDX+oaLpHlGkr
	 5kKE/LI1VfxuA==
Message-ID: <sashiko-outbox-286365@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] mm: kmemleak: track partial frees until the
 scanning has stopped
Reply-To: sashiko-reviews@lists.linux.dev
To: "Catalin Marinas" <catalin.marinas@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: "Weilin Tong" <tongweilin@linux.alibaba.com>, "Keqin Zhang" <2024302183046@whu.edu.cn>, "Breno
 Leitao" <leitao@debian.org>, "David Hildenbrand" <david@kernel.org>, linux-mm@kvack.org
In-Reply-To: <20261222161059.2390225-6-catalin.marinas@arm.com>
References: <20261222161059.2390225-1-catalin.marinas@arm.com>
 <20261222161059.2390225-6-catalin.marinas@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 16:11:52 +0000
X-Stat-Signature: ubguee4ztmju15reakes7o86acx7n6n4
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 8EF8040138
X-Rspamd-Server: rspam07
X-HE-Tag: 1798042315-638810
X-HE-Meta: U2FsdGVkX19VjnOnUC9w8lAzsmlWLlxwzSA8L7UEkWIuvTBiWmW0QCejz4xmBV94WgbYbwqvhO9D4a5cshF6BdgJB4MRNBi0mEolZ9Pe6IZcgF00GTHdp7uV5d3hgMTmkXCByYVPXqtf2qATu+X29zwPH5T+CnjiaGc3HYY4HHlC0cynWJ+iSOLKYWn5mLn8Epc6bgQxmiadS5gZ8uFFCzIYbDmMPXvpUtNQqcg+pnUIKPrF1Z11vX+LvSYVSm6GjS7BLavfoM6qe24BLbgdKH8A2zxBtnX09vi719br6sWxjdkwu+eV/coztpp78+GF/uHraFDHwSEtTcE9U585NPBzcKpyJx9T3hYWd1/XJKE6zhxlzhVVQ+EU3mrJvZObx6KeyjRCJUPlTm53/AleE0PMhsEHeW1Xukv0SeYPMsEFwXZay6bITenIKvy5xSG1MlbPbushGZcA7n1Cpzs2VRODTAc4bBHronNf85v+sXQy8zaUqgLwBPUkFMdaFDkDmd8ZcocQumWmLmeMPsNLIlJ7tYWKFMG79sgCC6mGSpddBLRNfvZcfl1x7uijuqTkwMm3ZRbbVoIjfPa2RR2/YlqwVLTuh8lJ6D4FjvXKMiZMUl32Hy7c5vRyQ+bYMFcm3LvM2QS+UBzfjuASj1qQJHvSe3cMBWVYleqtkzHgeXBXrHhIFItcPb75hhMfYlsoTB04WqKDEB8bYlsS+zCjg65RO6O8lD4W5BmnwZP7FQzzhhHE1Go2ZvUdiDPhcUYNDm5rXuQPRjRjzmbyVpwiF8geUZD0kB0UalVC8lrxrE99oEiG4zDX5IBUwRhZKsPQPVDvr6fzp2mEjBEqRdRGoPMqU0qOlf9QLNc2ZB99O6ND7/eaxs+ccPxNwRRlGuvZqwQOq5LcUnCWeC3+VyqYnvj3ZpyYDLk3MLrwPytGUiUZhP61NHMPz5F7xXiS8qGGkzqU5JH9sJWtuvPzBQY
 I6NfMNkU
 DXayiA+E6x3RYTxoU0j73djuvQNmD0PQscMFWkiC8Tf0h9DIBoEX4+ONip2sqYGxn2q/mzSe3F+QUHW5ZCn9Wb6xZNsVegXR2ZjL/d3r+r3NG+zRFu+hoi9Bv2nJD08VdQLw1Nr9BJFdb+7G4O2JmVCDKK8+Qp5yguQJTvd26zcP3A1FqPO/sySGrMxXvT5Fun7mwh1+3gllra1ETh+c+CxYO8zHnc5izap+y5zRi6QG0YHYM9YZD109vuDO1SZnJSYFsw7nN5/d57C0vn1dmBST+SPrOCByLz7wTlaqE0gXqv6LXA0g7rHdW3u64+iDPOaNEZq4QpVwcSz0oI2hyI8gkXh2iZJUhzlX4CkAZA18q2VmUKD3gWX8dbU84NBxOAPw8UB1k7Qt68bA0392dGbnBmmDhE0A/h9XlzcjaDADNW1vzt5grLcsvgYGz4EqViz61Kkoe1IjcZJDyCiU5Sqdz7ImBJvRsOa67nPOi7//RPlWaSKhBDid8JCCPpTcbiOFxj/n+YEq6ygP4RpQggjKABojdJMs15CxqEm2iOgctKpjT5TnpUqAj2+eqT7j4HZx/eIPuCpf3mB/Cw55LweyInE9//rm1zjmOCWkXQeVTm4hDjzpNsvf9HiiGbSf3ZdsxRTCz3L/C3RwaUJ6nxxusJcqp5pCfnNP6Tl7E4w896Ptrft7UtmDOPK0FBW9mwmEaoIw5BR+h3bDQqJOPLggAYw7cB0JQQ7Vo0JbZgMyqGHeKkTGaIb0HO6i0qvL5T6ydsDRvZdfGT4A6it+uP5zrDmlBNgzKVz3W6/ByzlFn8LjaGNBZRWIXrA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm: kmemleak: delete_object_part() allocates split objects when
  disabled
--

commit 57e5fd06d321efe190e1f60061aaafccad5bd3e1
Author: Catalin Marinas <catalin.marinas@arm.com>

mm: kmemleak: track partial frees until the scanning has stopped

This commit switches kmemleak_free_part() and kmemleak_free_part_phys()
to check kmemleak_free_enabled and updates delete_object_part() to
remove the original object even if allocating metadata for the remaining
parts fails.

> diff --git a/mm/kmemleak.c b/mm/kmemleak.c
> index d04372931f3a1..a85c8697de871 100644
> --- a/mm/kmemleak.c
> +++ b/mm/kmemleak.c
> @@ -922,13 +922,12 @@ static void delete_object_part(kmemleak_addr_t ptr,=
 size_t size,
>  	kmemleak_addr_t start, end;
>  	unsigned long flags;
> =20
> +	/*
> +	 * Kmemleak is disabled if these fail but the original object must still
> +	 * be removed as a scan in progress may access the memory being freed.
> +	 */
>  	object_l =3D __alloc_object(GFP_KERNEL);
> -	if (!object_l)
> -		return;
> -
>  	object_r =3D __alloc_object(GFP_KERNEL);
> -	if (!object_r)
> -		goto out;
> =20
>  	raw_spin_lock_irqsave(&kmemleak_lock, flags);
>  	object =3D __find_and_remove_object(ptr, 1, objflags);
> @@ -942,11 +941,11 @@ static void delete_object_part(kmemleak_addr_t ptr,=
 size_t size,
>  	ptr =3D object_tree_addr(ptr, objflags);
>  	start =3D object_tree_addr(object->pointer, objflags);
>  	end =3D start + object->size;
> -	if ((ptr > start) &&
> +	if (object_l && ptr > start &&
>  	    !__link_object(object_l, object->pointer, ptr - start,
>  			   object->min_count, objflags))
>  		object_l =3D NULL;
> -	if ((ptr + size < end) &&
> +	if (object_r && ptr + size < end &&
>  	    !__link_object(object_r, ptr + size, end - ptr - size,
>  			   object->min_count, objflags))
>  		object_r =3D NULL;

[Severity: Low]
Should delete_object_part() skip allocating and linking split objects once
kmemleak_enabled is cleared?

Now that kmemleak_free_part() and kmemleak_free_part_phys() check
kmemleak_free_enabled, partial frees like vrealloc() shrink enter
delete_object_part() while kmemleak_enabled is 0 and a scan is stopping.
The same happens when object_l fails to allocate and disables kmemleak.

Each redundant __alloc_object(GFP_KERNEL) call can trigger direct reclaim
and duplicate pr_warn() messages under OOM, or save stack traces and link
new split objects that stay retained when kmemleak_found_leaks is set.

Once kmemleak_enabled is 0, only deleting the original object is needed,
so allocating object_l only while READ_ONCE(kmemleak_enabled) is set and
skipping object_r and __link_object() if either fails would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222161059.2390=
225-1-catalin.marinas@arm.com?part=3D5

