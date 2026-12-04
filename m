Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 96F8D606A322
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 01:26:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MjwpNix5
Received: by kanga.kvack.org (Postfix)
	id 89E7B6B05B3; Thu,  3 Dec 2026 20:26:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 828566B05B4; Thu,  3 Dec 2026 20:26:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 764C16B05B5; Thu,  3 Dec 2026 20:26:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 42F5C6B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 20:26:34 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 23F0C4022A
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:26:32 +0000 (UTC)
X-FDA: 85504560624.21.2469045
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 4FD9820005
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 01:26:30 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MjwpNix5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796347590;
	b=WLAkoF/UOEXPMKgnOsNP8av5o3p8kxicTVX05rFjpzG872Pciv2hvguVSamXMSzPIW1r88
	Wghpfc0ys/JDTTFakctibTwCy+w2iYUTI2PKa7b4eDZdU7j1SfxBmkHseMBRQmKQz5Itth
	N8hRhI2kV+V7tQoA+HUj8skcDx9mUNM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796347590;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=n10AEcRpDpSRZ2ucaKXL5DiL8rNDjrOHT8aNZh2efX4=;
	b=NYkq6cGrxYlZ/StaDa7RNazSck3HwZQjj1aVwbB/wnZYwRHw/e/HyCj90SFJgMw8LI/O7j
	RnE86H25Obs/uWUsYCfe9qJw32OH0bUJ4bSQKxx7Zmy/fz3MZfvbUCjCeDKEOM6/SopJiA
	5LSctaVUB/ay/6fxVnaTk+sowiR25EU=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=MjwpNix5;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf31.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id A9CD843B26;
	Fri,  4 Dec 2026 01:26:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EAE11F000C2;
	Fri,  4 Dec 2026 01:26:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796347588;
	bh=n10AEcRpDpSRZ2ucaKXL5DiL8rNDjrOHT8aNZh2efX4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MjwpNix5PpmZd16HnaHI9O/vnnTX8LguGYqsevQujbduBpz3k3MHNFVJ+j35cMGWB
	 WGxUROCKD5A+mwYjvjrX7myxdZqwhAG8Ewx9dihipiOmB5g2Hh+y8hTN8VWQOtQATj
	 0xG9WQJSJHaVv4xpaEZpcn0emqmhvpUTVKJI/uGzd0mFvY9C3GwsucfCG8HrHFVT3f
	 zZmlS3n3mS6F7ad87kmdB+FdsooU0oQNYq7MI97F+EApZpXF956raEApwtCcESKlGH
	 VQpXppBUwRABWqbcxFccjqUpxraD+D7tQZhMyIdCy9c0be7BsGBUgd5GMp4oyDj0qa
	 U66ahw5WkoHrw==
Message-ID: <sashiko-outbox-248890@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/3] xarray: fix index jumping backwards in
 xas_find_marked()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andrew Morton" <akpm@linux-foundation.org>, "Matthew Wilcox" <willy@infradead.org>
Cc: linux-mm@kvack.org, "Qian Xiao" <heyheyco@gmail.com>
In-Reply-To: <b0bf98a720f546f69ae25ce7a9ebf702.2@linux-foundation.org>
References: <b0bf98a720f546f69ae25ce7a9ebf702.0@linux-foundation.org>
 <b0bf98a720f546f69ae25ce7a9ebf702.2@linux-foundation.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 01:26:28 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ggawp9tre67ticwtyxuphw5ian1reyc5
X-Rspamd-Queue-Id: 4FD9820005
X-HE-Tag: 1796347590-55968
X-HE-Meta: U2FsdGVkX1+RS/H1CGRMcXXm8ZRyD60n06x23j372qsVX1UXHH/di1BlHlIdZg0Dcc6L/VM4foEm+75w7LBMrDtvKs7V9JgMMGCkxuteCG54dmJG9XUHE3F0CDphQG+TTZUperJLOuEzoPAqiv9LfSfZW4YnS08Xeo4n+c2gs98QZbf8COP1w+xXsbCX0ydFOaDlKhhL7mxHYnCmAQSVYD3aEO4yqxHqW54D2lqmwQYGB8tfEVCg46zfjShzQnfcziVvcEqjYMnMO9lZBQ2ltEOFZ88wer3xViOZevNyoqwtKjyV3L0jxlz5L6la6693xSWp9jb9ehKFJQ94FCgV3c/H7/R4nIz129VvuOMb0jgzlZsMja6sNIGtbN24RgrjMBBBrjF0HfG/G85BwXkQU/WiINoWzVKj+SipbvvPJfvU1Pt8HfskYSH9vgYyMZDA8qgSQaWF9S/orwoBN9kCXvCL/HOXFn/EB04VJWrTHWBGuLqp8fn+jggwZYwrkUYIHUctQaoAaEbJM4/hJsAX9p2wHwauWR1Cc57RZ1xxaDPGOHGV/Gz7yJvmWjpxxOMfh4BaTqXup9OLka5bRERyUYn9q3C6ecWzwA4ljQtO3QBgZ77hoqs7P7ZTpC7V6C4AaZnb4/+8fZHGf9hOLiay+ltHXaOAUavVguJWgU1WDNLWvWagSDUuxNfCdPIeg6BNKwklsEtpe8rFwq5RRQWD0IqviheLbP3LMTb3H+J0e7mGWDLdiiADk2vdxKpLUcIk4UjkAFba8nt3jnxOJrMxTFkN2QCNz7G1VPuzIlPxTvLnjnxbXhu1Y8kNrda0cQA0kKg2oldZKJBfSY5VIyAAyP6yTZFmlGrBtHCxFqzNESZOsvIBaGMjipJAiW5E6v0Pme7RNu3+vK8en70ey0J1bWmACejxlVijgOr3ETnYOjnxniPTxg6y5VJB0ohQkzSkXRjU6vltuDzTbqayt/t
 bTb3sgXj
 Qrb8dNSKsOooaZrNXS2ICZfORIG0majF47xyENxYmRjGvlUdWgtcqYosmBZjgKZoLlP6XnTBlh5Ahhu4CGeTDFTelQDZxEp7viuyFNxJp+CcdPrq76yoGFckwNnfhzmJPkCVLR3pjrcwnR5aG1dMDj99hzjWylc/bBcLooD0g9XRV+1OovJrX0AwWPRggR65MEo+ygQ6JuijWdFz9MlHNCYEirrYDj0uWVNctnibTKdHnontvF8OjkAoPBzfAhLxCkU1bBlBDtsBSiaKgyUpvBW7ig/LHfIcgFfJ0n0gtD0bLmiIoG61xyP4OD2U2TSkDQIZeMx2g/TX0yIf15FMZ0jsJ2vfatQPSRjr4qHQUEZz+CD9IDsbE9xZ6f4Z+baEnygqGjcBSqo9EYrkDpwLAxDxzbHzwOje8K4zl8knOFR9MYTm1BOV154UiV21gRCZ2Aky4A6BsAHSOTMfk+iCvsvdZFPVVGgBsZNiw5MC9r6jO6AxbfqX9CudmYEf5Q06Bc/PDdYkb9Qx2RJQ0BGM7ErMcYW929+PAy0Z6buRURsXWkujTo8hW7aqQ8RuV5l5FIrWPdprQ76Tlc9/0W0ZVeNtaX6zs6enDa6fh5xVD0rCT0ZsbZKdp+DzULYLZYHpJqSFgb82xMWOyhbO7SGB3+h55sl37rIuvfquf+4/5hc1E7d7o1J8wT3lunxQ7SJeJ5NMtQsSZsCrMAbx2FrwAsm9irW+Eu7rjRM9RhUehzVP4HPw0LaFAfdpKe3KKsXnLKGBl1YCsdwTj0txjxYnMW0mXwJOIVOpzlPquc2iHZv9qZTIVt4f7GUw6bZ8qsDlYx/WxjIk3LTr+f1hvLsqud0oYlroQ5MHPFvQ0Wg3ZE4fWcdx4u1Nl4wXcnUkEW7CEh9EZMWbMMWZj6jHXJpJTD9rAHMYSyEu8yhtKv7WQ5ZOMOCiH0DClse3CG6o0w0aCsArYNZQPyHIDfRY/VFL7rjSrYW72
 5mSJX4E/
 1KcT9dLXT/L14IONZb4juA==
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
- [Medium] xarray: missing retry check for in-place split in
  xas_find_marked()
--

commit 0b16d0644fcf9d5b7e4eae2d0ccfab3c8c7a45b3
Author: Qian Xiao <heyheyco@gmail.com>

xarray: fix index jumping backwards in xas_find_marked()

This commit keeps xa_index unchanged when resolving a sibling slot in
xas_find_marked(), realigns xa_offset with xa_index before advancing or
pausing, and returns XA_RETRY_ENTRY if a concurrent tree change would move
the search backwards or descend into the wrong node.

Link: https://patch.msgid.link/20261127222110.3755894-1-heyheyco@gmail.com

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
Can xas_find_marked() still return a split entry from a lower slot or skip
the entry at xas->xa_index when a marked multi-index entry is split in
place?

Suppose a marked multi-index entry covers slots 0..3 of a node and a search
starts at index 3 with advance set to false:

CPU0                                  CPU1
xas_find_marked()
  entry =3D xa_entry(..., 3) (sibling 0)
  xas->xa_offset =3D 0
                                      xas_split() / xas_try_split()
                                        splits slots 0..3 in place;
                                        slot 0 keeps mark and holds E0
  offset =3D xas_find_chunk(..., false, mark)
    returns 0 (not > xas->xa_offset)
  entry =3D xa_entry(..., 0) (E0)
  if (!xa_is_node(entry))
    return E0;  <-- returns slot 0 with xa_index =3D=3D 3, xa_offset =3D=3D=
 0

Because offset equals xas->xa_offset, the first XA_RETRY_ENTRY check inside
if (offset > xas->xa_offset) is bypassed, and because E0 is not a node,
xas_find_marked() returns E0 before reaching the second XA_RETRY_ENTRY
check.

In xas_for_each_marked(), the caller receives E0 from slot 0 (below the
starting index 3), and the next iteration realigns xas->xa_offset to
xas->xa_index (3) with advance set to true, advancing to slot 4 and
skipping the marked entry at slot 3.  In xa_find_after(), xas_sibling()
sees xas->xa_offset < get_offset(xas->xa_index, xas->xa_node), treats E0 as
a sibling covering index 3, and loops again, also skipping slot 3.

Similarly, if slot 0 is concurrently erased after xas_find_chunk() sees the
mark, xa_entry() reads NULL and hits continue with advance still false and
xas->xa_offset at 0.  Follow-up commit "xarray: keep advancing after a
concurrent sibling store" sets advance =3D true on the xa_is_sibling(entry)
branch, but does not cover the non-node return or the NULL continue branch
when xas->xa_offset !=3D get_offset(xas->xa_index, xas->xa_node).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/b0bf98a720f546f69ae=
25ce7a9ebf702.0@linux-foundation.org?part=3D2

