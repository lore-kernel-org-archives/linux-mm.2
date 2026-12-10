Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7039606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 02:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gye00eBn
Received: by kanga.kvack.org (Postfix)
	id 0297D6B061F; Wed,  9 Dec 2026 21:18:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ECDD86B0621; Wed,  9 Dec 2026 21:18:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DBD5E6B0622; Wed,  9 Dec 2026 21:18:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id B4E8D6B061F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 21:18:43 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 697F71405D6
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:18:42 +0000 (UTC)
X-FDA: 85526464884.07.D25455F
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id C7D664000B
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 02:18:40 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Gye00eBn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796869120;
	b=VUTE5kDHIs2+JyxCXRJKiKSk/XBnGWzz7u3d4K1cRJ3HqShAB1Qh1AQ27bFP/QWr86ZjHa
	urDCW1/c3JGueYLQBt20oF0EhVHgE3r/yRWRh2OpR2CU4hYXLHlZVuta12edAcuaMSnIbF
	cHwhnEaNRKyO4gJXw49y9TE5tAfDO+M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796869120;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=bWz3KEdVw5y16X9ExeNGoGarYJoWXifadYfeNnQpKEw=;
	b=LH7x4kNduSX3tfD3Lc+tKoLUpLMbbhdRq3A5u21JR+dtkDc+grtkDnwQjB/+LqOi5Npi40
	MFohI5NguG1os37mNKyN39t78MLgL0uStiRRkZF8RHBg36srJOmz/SeprQpPVrKtViH9Gs
	DWbL1gJIUHTDcRkjGSw9mDD+b0IjSuw=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Gye00eBn;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E124142380;
	Thu, 10 Dec 2026 02:18:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B7EC1F0092B;
	Thu, 10 Dec 2026 02:18:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796869119;
	bh=bWz3KEdVw5y16X9ExeNGoGarYJoWXifadYfeNnQpKEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Gye00eBnoVo+xq6vKJuv+Zo0raxV170LdoyKrVxB3YA+A4HocYvWpF1vOBsuvf55s
	 HpkiXkWrYgzYk8BEYt8O49gCOmwsELvhE/sa4Yv7YtHBXj4K1C9LdBq91oFS02KyzY
	 69U8KClsEInvQXlIVb0RAd5qxA1EVf09MRizIIXovu0DaRmyl6tFm2mRvvVISER6d+
	 OJ3AgTFeaFOenv7bVSruSHnP7uSuC28yFoUPO+UhSCVYLRAgegfRbLew1+xATUDEzx
	 bdl6nFg6TTyHkh3qI70CjBhMeZ4EsWW1CKUBfjRRgisisZvaQnhck1NiMw+IrP7f6F
	 iSHZ4yuqHu/kQ==
Message-ID: <sashiko-outbox-259983@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/2] damon/core: fix 32-bit overflow in region merge
Reply-To: sashiko-reviews@lists.linux.dev
To: liujinlong176@163.com, sj@kernel.org
Cc: akpm@linux-foundation.org, damon@lists.linux.dev, linux-mm@kvack.org, liujinlong <liujinlong@kylinos.cn>
In-Reply-To: <20261210015604.1486685-3-liujinlong176@163.com>
References: <20261210015604.1486685-1-liujinlong176@163.com>
 <20261210015604.1486685-3-liujinlong176@163.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 02:18:39 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: i7to19nwwtkkxj5a5hdwy31o68bw4mbq
X-Rspamd-Queue-Id: C7D664000B
X-HE-Tag: 1796869120-75943
X-HE-Meta: U2FsdGVkX1+pOVnKqhF+W+jFZOkQxkwcFVmOGna6fz604CFjkln44bX+E1IlsNcXtjrJnoVW2sXzZ7159U9mxbqT4yWpXd1c0uBLpxP7eQ0z7ECsI/cvJk0xqIhfpVjBsQBT6ihKwbRSpb+eggxcLjaOluuS2Q/52/AhC9ELjQir1IbBBrbeNAsUuUDsiYNDfwMZwNyiz5O5FePUvaZs1p4BnAzNqC81k8WfUtelJzkApDCOAUW30ZRZro1VLTEy3sl0/IVUVJkI9eANPBYzvKAYLKUw3njokRJZAQuRy0Qdew1Y3LDRrGUZEHhyLy3Z+yFyEJ4lq3/NaN0nmN2Y2V7bVWASSL4oXIZ+wr15p4XtQ3GDz0cfe89s4dPmCOIkNR5crX/NoHT1tL2USsHR8jKZFk0fQ84k6JnbB0/GipFts1rNf5DrbVjN2C+1mpRDktNG8SiVKJHU1wJKEqEy1ZGBNN772pXLNdGlp7RsFtdJwdTvvmOtIjwhI+42vwM0rtOaKnKIO34pbVJzKhraEY7xXrii9Cxzzk9Hpqae/EoHRXERbg4bX1DEHqIkKMNY5EWj0qgFNRvOFjXW4bRsRno7XjykbgE7pgI7kj9+w7FY0xXMRdxvL/oUU7GujeWE3y/bfyBIkFMmvCmtnPeoeVAm4eqF6mvo7cT49x7RBWDPnhHSV2HXafjPn/h/b7yp3RvOw0DJkdALVgCw72J8+6LozqkVCzR62X4S8HNmsy9AQKtnxEieu031bAnDOpAk97ASSdRaVwfs+SRuTGJ8Mo86d/wxX6RndVhiLpWD/9iLnuRM70cN6mbzkTKuft460RXYyS3fe3veIpC/u20SgBjXrxKaLeSsY+3IJMfjoiW2NJomtNZPDemxH4vxAZnT/tq44tpfhTisq6z/g3Wns/vxBY1CgHb+DP42nNfMRSro+cxhVJmBdjXudB/TarKlEVzGEgu4sglfydpP9Tt
 3neFxPmP
 qsZtkjMLzWtPCSYVpG0N9S2p/7tw/F2HhhY9D1QRojKMgVi9U9WZINYRVV+GwMbcRsNp4cgOyygY5ClUd4NZLmLvm6q3303UAWaxRKmPiOLCrbGiYMR58Ndoy8LbPJ3TZapTiXhrCCZlkzLd02nYlBTKOLldPGLW2bUC56nJmVp8kRiSn4kJRBCRPcpL3EmoWRErcnQoi1gxRmpnfP8TC/cK6YRX7VH7QG9ikxSeclYqAgRZF6mmQIAHipYvqjhsKaC8RRPwtwdoAMqMIotP/L9jFwV4sJAzRIbN6yedAUo8jyn8S2+CiLLw5F/2j8UdY+Hw7/bhKuGnAZ2xS/Vm+I1A1IpmLzGjEMV5j7BrKmo1rSowoS8yA2BAl5MUOMPZzeDQGoqfNnxwdB3NWQ+ZrptiKw5BYnGd/wJTOlccqzUWF8cbN/Uj5mO/KTguXizgznCvi9Dclz1NT7SE09LlF85OkIVOIjIJqV52gBTi57SI1jaDDkqFpp2fWDtHZECt9otpl7A4W9tHaCA7WDHDHGpsEE36RTyg+99iw8xTkZN5cp7XDu30NtLIF3K4l4uq2W/vnPbZEBV7hkijvrTNpMhlCU07aSS1QrLds3eYTzGwqQegEmxXDmkZuYix76/n7t+ga3wHVlw8J79HtX8R93axJp72j5UejipS4nhomCgjuSrH0RKLYhdT2p38HojL88asE16m1AtxsyajgUGxckQWjwmTFAQI+GHG4Hv0ICibhrxXZO8NAojbRSKNhNcuAR38O06M129VBi20=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mm/damon: missing Fixes trailer for fda504fade7f in region merge
  fix
--

commit 386601487404ac46addc81b0dd4a5bb34fda5865
Author: liujinlong <liujinlong@kylinos.cn>

> damon/core: fix 32-bit overflow in region merge
>
> damon_merge_two_regions() computes size-weighted averages of
> nr_accesses, age, and probe_hits when merging two adjacent regions.
> The multiplications are done in unsigned long, which is 32 bits on
> 32-bit architectures.  With default monitoring parameters and 2 GB of
> monitored memory, the age multiplication overflows after about 2
> seconds of monitoring, since each region can be up to ~200 MB and age
> increments every 100 ms.  The probe_hits multiplication overflows with
> regions as small as 17 MB when probe_hits is at its maximum of 255.
>
> The overflow produces incorrect weighted averages, corrupting the
> access frequency and age information that DAMOS schemes rely on for
> deciding which memory regions to target.
>
> Use div64_u64 with u64 intermediates for all three calculations.
>
> Fixes: b9a6ac4e4ede ("mm/damon: adaptively adjust regions")
> Fixes: 57c6332f2548 ("mm/damon/core: introduce damon_region->probe_hits")
> Signed-off-by: liujinlong <liujinlong@kylinos.cn>

[Severity: Low]
The l->age weighted-average calculation in damon_merge_two_regions() was
introduced separately from the two cited commits.  Should this also
include:

  Fixes: fda504fade7f ("mm/damon/core: account age of target regions")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210015604.1486=
685-1-liujinlong176@163.com?part=3D2

