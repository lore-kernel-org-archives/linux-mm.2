Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 14D34606A69F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 08:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=my3bbns5
Received: by kanga.kvack.org (Postfix)
	id 328656B05B2; Fri,  4 Dec 2026 03:43:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2D91D6B05B8; Fri,  4 Dec 2026 03:43:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1EF7C6B05B9; Fri,  4 Dec 2026 03:43:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DA8C06B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 03:43:41 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 50DBC1202B5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:43:41 +0000 (UTC)
X-FDA: 85505662242.04.132AFCA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id A49F3C000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 08:43:39 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=my3bbns5;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796373819;
	b=MYwunFBfXh4kYI7Pum91KNbSbBLdgXI1CFJk50FCTKR/9wlgG2Ld/W5hMRrH9ENLrP2cUm
	d7rz9vgH9djH4Twr18dJhm8RjMLqXAzqu4fys+lO6YdNR68Bfu3+B2DrOTTJN7s+tNQIq9
	qjteRW5C42sti3y8zYYfN5yy8cVgd2g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796373819;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+8bNnHBOWcWE0+qNHpXZEWVzsCfbPxSIoBBdEEBeFW4=;
	b=WkJYMJaLSezJbZtN9ulgxLujjXLb+meyBu1nlpp6Vz/xyAaSOlV/906waXt5diARvjBvls
	zAJgcCH2KrA3UUW+pPs+pANMdVxINNDghvZIcJsEQSo7rRmWqhCMoLwCFHp3ycwuBnWFZT
	iSSt72++yE6B99rYfNGyo0cokfP3VI8=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=my3bbns5;
	spf=pass (imf28.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 86F0341663;
	Fri,  4 Dec 2026 08:43:38 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE7DB1F000C2;
	Fri,  4 Dec 2026 08:43:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796373818;
	bh=+8bNnHBOWcWE0+qNHpXZEWVzsCfbPxSIoBBdEEBeFW4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=my3bbns5UC0vjNfugL/Y9aUc7LCj0C11mwcvrKv47WKC0nS3A9/TSAZ0mP9V9Nsl3
	 hT4kEU/HOcqYShimskK16dI1+E2gXWGeBipGO2nJwboyhJ2Yod5+kaQC7ifp4zOnOc
	 3OR3sCnIgPj6UpFxlwJau3AkbqYdHCwfxaxFm0AYciWYTUyZ59yf2h6H6C13aUc33y
	 Nw/OaTdGX5BflIuQDfAiozvcOMj00MeHqSsxzCNNqBWmGwLUVxJf6cVI5FzshrQYyg
	 D8BaseGmfbodD3bUzazznxHztwF8P6Mp8ThIPtCR5sXKcpYfQZAWmjiBncYV3ZH1pJ
	 RtxjfinWPShtg==
Message-ID: <sashiko-outbox-249422@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] iov_iter: Allow DMA-compatible device pages in bvec
 extraction
Reply-To: sashiko-reviews@lists.linux.dev
To: "Naman Jain" <namjain@linux.microsoft.com>, hch@lst.de, david@kernel.org, axboe@kernel.dk, akpm@linux-foundation.org, viro@zeniv.linux.org.uk
Cc: osalvador@suse.de, logang@deltatee.com, leon@kernel.org, kbusch@kernel.org, ssengar@linux.microsoft.com, linux-mm@kvack.org, linux-cxl@vger.kernel.org
In-Reply-To: <20261203084315.3776182-1-namjain@linux.microsoft.com>
References: <20261203084315.3776182-1-namjain@linux.microsoft.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 08:43:37 +0000
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: A49F3C000C
X-Rspam-User:
X-Stat-Signature: zat3w8hsniz1fku84mhpmcxmbehcpfiz
X-Spam-Status: No, score=-11.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796373819-51842
X-HE-Meta: U2FsdGVkX1/5bU1K73kt6raOMs7MPfGMaodHT5/FHIlPCeXGf9TNbLnbiRgcvWBF1XVHIqLKktcOcgRYkxpyQCjP72g6JR93KHjbxXXbK6wHHFDM8CB7mPUY8M+KLA4ZRT3xSIbWPN+l7TZhS4gLezY9KjTibKFURfvlUOKjoCPS+Fc9/iHNrGiUioysHPF5gWJxBpeRDLRu0c9xAtoRw5cxc2a2gZJyIgiZs8ievM6BVOol1dcaJOjqjDmromOApIYvEtSoKuDqiJqi5hAzJFfDV64WuVe+M9hiVnJ1yNa6GeRkDsLzMJFfy7frKYs5b+DxVprvW2eHARqilldrR5ATq2WdftWD5pDIpZkbux2Ka4skDcjwXCi+o2T+kUpejJVls/kCV5MDrZaEnrgF51K0/nRNh4wPRn5blz61WV6nCVVhsG8CBp97+V2Ki5xpQtPQbIMPNM6hbOsDzEiKdMj/d8SkacuUaA2SrcgYC9Dv3SmWl3zRIggYyCsA09SoDDjOPj1q4a2pkFPB4H0H0bMeZ/KYPzAFWu4OgAekgkyOorJXaU8/tuzXCQBSaRYED0ljW13oNkgK2u9OBCvOgoivQIXscdRDsiVnUuZT9ReW3wvj4vp7SVKMGUPHUhXU9OIlXl11n4pFJRHdl6t/EH28P7uBdghMt41hKKyxaS9B4Y5woulB//yO0GGxS/p7+3u4OVAcvC1wzLyVIIpd4kJLHGH8J3BA0sVnR1NagGRqla5sCebtv0Ws2F/OQl/og7Us1/apQw/aCm+CIuJsSlMxghh7Y/ajftNa0Bx5Z/QFPqmKlWBsvKMsMPSfjzT6qkiaAMFmkvpyetgvR/mhz6Ztxsw2Li42SjtQDkZuSKKHJlvTY+uZeVdmiUIDnP9bSediv0va/77JvCKA0JoCUcFVUbZoIYqjzF32nE2qfkS7XkGQfG7wJnfGHgrs/fmzZpoiGPpknlkAJvf0D0b
 94+DtIar
 c/bRngyBYCJgrsrVZLi6mXgefIflKuB4+FNv8QLy4AJGDvEJNGopjsJqKI2Oc7n7t4C8M9xaMnw4w3SG4R0+UdDccl4sDF1P288vGb00KRgWAKRJESGLp0hcI323HD7ZHugZXxf0diLKKsFr0VKh0WVSYuglEWDYXuczSGvqoNy/hJkKxUaV9wtdPmpu8KOALXn0b6QExaW0bMMeCNWhrV0lYU+DpZw9eg23DgsQIselFfWJjbdmDs0vla5dIIbvO6/nNbKC9M6hut8uyXMjzkN5pUif9JWLe4NZ1kZ9orlOAITWFyaczRtkcoZp96j5sTI/AatSTuaytQO7RwvYEINmXvPYjJBp4U3hnft/iFDrjxkrEXk9HD5AP4hfDPtfY+1Vps8yJ6Pshqn0AAAXNp3dPDOUabpyWPNApqrgHcedd/EvNhzrqh490boIT+z11Eljo0/61r1h/4KXyZWprA8kFLwPHSTCFe3Rkxmdn4d0/TMiVKLdrOkuLQBmo2UvzWhcfjGDyhw5WzddotECFrw5ToBHduypVH6w4hZfrFPJlVaTgqKRzMUM3nqsOejBc2jG1YrW/2BeDk9kMNMKNS9qSPmgNd+6IC8r5N8R6yWmOCOMf/SQVLum32HM/lquFrtSjDlr6Lyaai936bX7limoRux20vv4gcI/0uxz+aOfDclz7PhAEcVUYCz6HlYWmyL7z6wdj6sAxhv7LMAS+vIE4jg/E0tlETCf2Y8XXQKsN7p4cKLvTZEqs0CMG5EJ56rModlk7tb1hd9VL0ZMgRW1TaThSB7/cUkM/wYqLiixVjka+4FTmZgVdcpS5n4Vxq5sJTOJlsW8nmGUVzdZa9jKsbjVVbGpQ8OpPsb8ch5W79drb8Aew/v4Qg3NEwR1mEJJk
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
- [Low] iov_iter: inaccurate Fixes trailer cites 38446014648c instead of
  12da89e8844a
--

commit 41e8c0f2dd22c3f923973ea161eb22f302ba5525
Author: Naman Jain <namjain@linux.microsoft.com>

> iov_iter: Allow DMA-compatible device pages in bvec extraction
>
> Commit 38446014648c ("block: don't merge different kinds of P2P transfers
> in a single bio") made bio_add_page() reject pages from different
> dev_pagemaps. This was needed for PCI P2PDMA, but also rejected pages
> with compatible DMA mapping requirements.
>
> Commit 41c665aae2b5 ("block: relax pgmap check in bio_add_page for
> compatible zone device pages") allows these pages in separate bvecs.
> Commit 13920e4b7b784 ("block: add pgmap check to biovec_phys_mergeable")
> prevents physically contiguous bvecs from different pgmaps from being
> merged into one segment.
>
> But iov_iter_extract_bvecs() still rejects pages from different pgmaps
> without checking their DMA compatibility. Direct I/O uses this helper,
> so a non-atomic request submitted as a single bio transfers only the
> data before the pgmap boundary and returns fewer bytes than requested.
>
> Fix this by moving zone_device_pages_compatible() from blk.h to
> memremap.h and using it in iov_iter_extract_bvecs(). Rename the helper to
> zone_device_pages_dma_compatible() to make its purpose clear.
>
> Fixes: 38446014648c ("block: don't merge different kinds of P2P transfers=
 in a single bio")
> Cc: stable@vger.kernel.org
> Signed-off-by: Naman Jain <namjain@linux.microsoft.com>

[Severity: Low]
Should the Fixes tag cite 12da89e8844a ("block: open code bio_add_page
and fix handling of mismatching P2P ranges") instead?

Commit 38446014648c ("block: don't merge different kinds of P2P transfers
in a single bio") only touched bio_add_page() and
bio_integrity_add_page(), which 41c665aae2b5 ("block: relax pgmap check
in bio_add_page for compatible zone device pages") already fixed.

The separate check in the page-extraction loop came from 12da89e8844a
("block: open code bio_add_page and fix handling of mismatching P2P
ranges") and was moved to iov_iter_extract_bvecs() by 91b73c458182
("iov_iter: extract a iov_iter_extract_bvecs helper from bio code").

With Cc: stable@vger.kernel.org, the current Fixes tag targets older
stable trees that do not have iov_iter_extract_bvecs() and already carry
the bio_add_page() fix.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203084315.3776=
182-1-namjain@linux.microsoft.com?part=3D1

