Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 37F40606A31C
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 22:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJ8YmWNV
Received: by kanga.kvack.org (Postfix)
	id 0F5F66B05B0; Sat, 28 Nov 2026 17:21:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0CEAE6B05B7; Sat, 28 Nov 2026 17:21:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 00A056B05B8; Sat, 28 Nov 2026 17:21:32 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 77B5C6B05B0
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 17:21:32 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E2629A8421
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:21:31 +0000 (UTC)
X-FDA: 85485950382.14.0F06966
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf27.hostedemail.com (Postfix) with ESMTP id 4FC5A40006
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 22:21:30 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kJ8YmWNV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795904490;
	b=zUYdSjeFIGMBdJMf6EZdJQoBHANRnKh7qsUJ5mGdiJzWEbqjUJy4r4UuZR551avnQWXn1C
	4S847FYFCww6f0y0sF3z2W1hg6Nu6QuQ6IHgfqM8rbw4ePDTeEqg/w4AGV6NdGu/0GY4xJ
	3IaAVjsD5VLkBJQc4Q3qtrkLeRLmJbI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795904490;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sYc6i1bCMp8GKR1W8eCuglaO2Rx+mcaJwJG03GprxWE=;
	b=ZaplywQz1vYp/tGJqLh++quWXjD5rEaUl33wCGZIoFlrqWclYeimd2S6+8F6RMwaLSC/av
	Z5+CNj9eXcNAMhbyGqDFcd/kaxMqoPCApFXDTfg8lHdaPwItHYhYKFQa4BQ6j21ML6pvro
	BUNKcCV3h4ihalojYtJqM4eLz7qhYqU=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kJ8YmWNV;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B232260E6A;
	Sat, 28 Nov 2026 22:21:29 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 326A81F000C1;
	Sat, 28 Nov 2026 22:21:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904489;
	bh=sYc6i1bCMp8GKR1W8eCuglaO2Rx+mcaJwJG03GprxWE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kJ8YmWNVnu5R2LUN7s8d3gEvyt///jZsclM7pJA9qt7tCN2fV25vGW0kQa8KNQ4Jx
	 MuMNwl4avJLObPCDJrgnTypezvM6+HZ9/rp6IkyOPyyG1xjOvM7+es+vIS5x0AKBxB
	 oEr29chGK64NsBzpJcYeALiTovMbWXFJYJa8oCNg1VSbfpckFLAvzYSZrgbeQPkpxD
	 r3sUEZyiYAdDHwfAk3bXNBggDwyPv2iLzgEOdn70njTvmU64dDHlwRYLVNDl5BgKIx
	 LFRHPbz+4qQPmzZJVC0PfJZxYY4blDato3J1NJNyus6uU4K1vZXj6nUg3m2JhCvLiX
	 LH+d1RhvUIAfw==
Message-ID: <sashiko-outbox-239089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] xarray: fix index jumping backwards in
 xas_find_marked()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Qian Xiao" <heyheyco@gmail.com>, "Matthew Wilcox" <willy@infradead.org>, "Andrew
 Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Krystian Kaniewski" <krystianmkaniewski@gmail.com>
In-Reply-To: <20261127222110.3755894-1-heyheyco@gmail.com>
References: <20261126190847.3064508-1-heyheyco@gmail.com>
 <20261127222110.3755894-1-heyheyco@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 28 Nov 2026 22:21:28 +0000
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: 4FC5A40006
X-Stat-Signature: 4tfpwzhaas3fnbomoxnjxeaq5h8nkug1
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1795904490-198935
X-HE-Meta: U2FsdGVkX19XHL9Omt1B6Zx2fboUin6xXmwEICCt1Cqa05tA3FwKnzCpqD8a0D4dsYw0YbPFD5PfDAMkXSfcOt8epZBaO/aHu++D4bFWJ58V9px/2/CxPsE4/3an/GxV77HfHjDf5aYGMuVuYAmSYyu0YUiA8HCLG+zjs32LsGrAQRDXS9dE2a7Gm+UV9i5Yvnv7n0mFVUCkIrbkG8M3KpgDu8eXwKVac9RUyXyEKKuY7+bmlbOB3zRdodOeDOfJ63HsR18P12SH4+DLoDnD9sfqpfszq/5Sjy4m69ESrMctFn44gL/tJWpb5AaWExHrDuorNGiau3V0HnsCmWEfhuailJHcyqUjnz4gbyUMa2sGLpoBvKdeZzeVbgfB99c7MKMBl9IHsODCRWmpMSQSpSsK9agLRPCBlTSvtfn/gfdNTVDFNERcChGqZ35YtJf4qOzQavmJBwmKoZgmHwSPkeZNnZVFMdcR6SGjgCpdZI38gIE7RIi0rThk58LT89lX0TSECLL3UbxL7qt2ySzrWwQAfcA53E2vxglr8ap5VHzcG72uXrA+HwLQAEdtPni9JEKQTTx0F3Cjql6L0cR40Js0rz7npec6R2ZBzGs5XgNTBmxevhTu+Rts38VNCjNna6WKu/as+AauoNrj8PDROl+CWfxC4DRipDRwq3VLFJl2OrXZgVCCHEwsINnUiSncfbQ+X0dZhWytsTTtMy8NAfyUZ9FXJcLg+z75UwxwSP9NOO7PzCBmFUhPc0vSrGzjaKS4kqm4W4suHc7Br5m2rAssyz5nkV2dfOrOn9oqigms7GQXn/u0dXSO72d8oNQeBLmZqtK46xCd7o9BVVSmhazuD/cn3Udo1WtE0gJwiSCaURVuTpwABCun/heT69pmWCzqwrMS+ogLM64OHKuR8Gs9O8e6qEG7EUDQ3vdqenDaoU55G/KbprOKryqwMqef2BIKCTiG9Ma6aD7SAPO
 jS2PH341
 7aTdi8k3NUY9kuMbTuK5KHzVAWsOfmZiLXM6Y1RiO4braDCKNmY3Mn0SxDTXQqzRKNRtJwPwbamfwEt40GqE09LUAgVtizQKKHTvNZVgXZA4p843W+gKG1nshHpwaNvTwr2LbOR9z+sjn2EKj1Yb7ujt7EjMuMaOTWxRNKhVevCJGVrbjtSb6c1Wea85F2NLTLUf8Y16mIilqOnJGbQHgsu+JV5JWVRU7CHkTx8BK4TEE1t9z+Gw65aPXJz+UIYh3SykW1AujIgvacMrRrLK4OIIhhF9KQpB5QfWkU84Rkfo9+32tCL3Cm1GuUbzqZHHRVHGLMkWwIUZyBxA0lRij2VDmQJtSr6JHh5lMY4t2ZIUo+UjTnpV4GDvilzJq7cy69Fpk6Qqc/6BE5YBty6IIMf6y4wQ7mYdDfiKOJ65fRIMaUiw4CDMnwNOpj/ZUcFIs9MZ5Xrn8rlG12uTCzC5qa84xDLIJEYdnwJu59Cv/yvsd3v65Dbs7d2YZNi98CTTkVYT/ZOWHVgalk/vvDH61N6fJdTTVDaTpXTlWZ3WnnpIDhnFJvd0eDGuYlaEr33mhs6P8BAkrw7MOTkV3quRPQv6Pp/ejRZqOEG9I25OYCZinnGAj0yyHrV4O0jbwnTNwejYCllNWVP5JefZswK2/a/7lhSMUkzTB4SCobbshajx9LvHe6FitWlOmjvAAZaecuK/HZmHk+7uwkmW5WmZl7aPCkXtL0u3RlfPuBeuxVWZNQYc0RGRVVx2hNVu7bM5hyRjNG7TYA56JNzzHSGkVgPTN/4IvWdAUos3ZK7ElsRzRAkIX3afGGQkzYM5fcU0MkNeGoLlZHj2JOf56WtzJI+CnY4jvsKeuinBTJ0we3gNyO0U=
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
- [Medium] xarray: cursor index desync in xas_find_marked() on
  concurrent sibling store
--

commit 57aa975de70fddb8babaa9a1b191b30f80289953
Author: Qian Xiao <heyheyco@gmail.com>

xarray: fix index jumping backwards in xas_find_marked()

This commit preserves xas->xa_index when resolving sibling slots in
xas_find_marked(), aligns xas->xa_offset before advancing or pausing, and
returns XA_RETRY_ENTRY when a concurrent tree modification would move the
cursor backwards or descend into the wrong node.

> diff --git a/lib/xarray.c b/lib/xarray.c
> index 8c09f6c6cd8f7..5b68f41480610 100644
> --- a/lib/xarray.c
> +++ b/lib/xarray.c

[ ... ]

> @@ -1512,14 +1523,14 @@ void *xas_find_marked(struct xa_state *xas, unsig=
ned long max, xa_mark_t mark)
> =20
>  		if (!advance) {
>  			entry =3D xa_entry(xas->xa, xas->xa_node, xas->xa_offset);
> -			if (xa_is_sibling(entry)) {
> +			if (xa_is_sibling(entry))
>  				xas->xa_offset =3D xa_to_sibling(entry);
> -				xas_move_index(xas, xas->xa_offset);
> -			}
>  		}
> =20
>  		offset =3D xas_find_chunk(xas, advance, mark);
>  		if (offset > xas->xa_offset) {
> +			if (offset <=3D get_offset(xas->xa_index, xas->xa_node))
> +				return XA_RETRY_ENTRY;
>  			advance =3D false;
>  			xas_move_index(xas, offset);
>  			/* Mind the wrap */
> @@ -1537,6 +1548,8 @@ void *xas_find_marked(struct xa_state *xas, unsigne=
d long max, xa_mark_t mark)
>  			continue;
>  		if (!xa_is_node(entry))
>  			return entry;
> +		if (xas->xa_offset !=3D get_offset(xas->xa_index, xas->xa_node))
> +			return XA_RETRY_ENTRY;
>  		xas->xa_node =3D xa_to_node(entry);
>  		xas_set_offset(xas);
>  	}

[Severity: Medium]
Can a concurrent multi-index store after xas_move_index() desynchronize
xas->xa_offset and xas->xa_index?

CPU0                                    CPU1
xas_find_marked()
  offset =3D xas_find_chunk(...)
  /* offset > xas->xa_offset */
  advance =3D false
  xas_move_index(xas, offset)
  xas->xa_offset =3D offset
                                        xas_store()
                                          /* multi-index store [canon..end]
                                           * with canon < offset <=3D end;
                                           * squashes mark to canon
                                           */
  entry =3D xa_entry(..., offset)
  /* xa_is_sibling(entry) */
  continue

  /* next iteration: !advance */
  xas->xa_offset =3D canon
  offset =3D xas_find_chunk(..., false, mark)
  /* offset =3D=3D canon =3D=3D xas->xa_offset */
  return entry                          <-- xa_offset =3D canon,
                                            xa_index =3D offset << shift

Because offset =3D=3D xas->xa_offset on the second iteration, the
if (offset > xas->xa_offset) block is skipped and xas_find_marked()
returns the entry at canon with xas->xa_offset =3D=3D canon while
xas->xa_index remains at offset << shift.

When the search started at or below canon << shift, xa_find_after() sees
xas_sibling(&xas) as true and skips an unvisited entry after *indexp,
while xa_find() reports offset << shift instead of canon << shift.  If
the cursor had already visited an entry at or above canon and entered
with advance =3D=3D true, rewinding xas->xa_offset to canon also lets
xas_find_marked() return an already-visited entry again, or if a retry is
triggered after xas_move_index() has mutated xas->xa_index, xas_retry()
restarts from offset << shift and skips marked entries below it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261127222110.3755=
894-1-heyheyco@gmail.com?part=3D1

