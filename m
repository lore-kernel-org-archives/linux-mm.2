Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 32134606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:44:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cfrmDnK8
Received: by kanga.kvack.org (Postfix)
	id EA0DE6B05B3; Thu,  3 Dec 2026 14:44:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E51466B05B4; Thu,  3 Dec 2026 14:44:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D8E5B6B05B5; Thu,  3 Dec 2026 14:44:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A81BC6B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:44:49 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id A71C5C0116
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:44:48 +0000 (UTC)
X-FDA: 85503699456.21.A3F235A
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf13.hostedemail.com (Postfix) with ESMTP id 0A4752000E
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:44:46 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cfrmDnK8;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796327087;
	b=1fMcTS2mgCrqW6rHgXqirBcm69cRTcnlDOOOpdHdJcOXK97WfqUVub1/+C3H757U6KnNAK
	Q4IffJLDqVbN/sxcH9vBT5/qn5Z91ow6kXOs5FwsUaK37UAx+R6hWh7GdyIW7RFa7KRvZB
	eCafdQBuNlOmbGktsEo31cT+fGgBNR8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796327087;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jg8kBC9uXpRioU3gYVFfCzao2sAJFfn5g3V7IW8C8TA=;
	b=raGE+8yWChyTYrKuxTAQXBTuGFYV5EcT5gOPSUhtPjJ87U78en4bRPNGWmFKRFzJ+759q4
	zOzaEDZF6v7iRe1ZNnfMpCUIUiLWgTQI584ep3o4mjJ3r8s+29b+YhsvcQJHi7rJgopphk
	29sudzfNmu3ZsRYzeEFpJEdCXDW1FIw=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=cfrmDnK8;
	spf=pass (imf13.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 898A943E6C;
	Thu,  3 Dec 2026 19:44:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 894241F000C2;
	Thu,  3 Dec 2026 19:44:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327085;
	bh=jg8kBC9uXpRioU3gYVFfCzao2sAJFfn5g3V7IW8C8TA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cfrmDnK8MIBN3EkPHu+2B4F/TEA250QO6FcT6gI7Ecb5GHV40lbdTfqNFS6PBkF1y
	 jZZkZz6QS68lOMyyjRX4HaSwmjrptbxtAA71nLwRfw9mAwfnr16JLmgPp4lup0XVpF
	 UoBaR/1pNt9cAV1IiaBvZUWszsotHFYFBd9FabQRu02Pa4a2mbVSu0AUtP3jotcMOU
	 KLO7nA/x6jJpKlZf1+k1aHJdBw0b/SajAY27Ui7P5n+5V/Il1Q8z6wI99cN23ra2CE
	 PvwOTpLXkCD9BeIDwodFD4PjgYma1Mr/HqTQw+gp3ey7QU5g3RC/oHmI3+t/D8VnwM
	 GqGdmsnnp9Zyg==
Message-ID: <sashiko-outbox-248542@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 05/10] mm/vmalloc: reject an unaligned range in
 vmap_page_range()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hao Ge" <hao.ge@linux.dev>, "Suren Baghdasaryan" <surenb@google.com>, "Uladzislau
 Rezki" <urezki@gmail.com>, "Dev Jain" <dev.jain@arm.com>, "Andrew Morton" <akpm@linux-foundation.org>,
 =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Madhavan
 Srinivasan" <maddy@linux.ibm.com>, "Michael Ellerman" <mpe@ellerman.id.au>, "Nicholas
 Piggin" <npiggin@gmail.com>, =?utf-8?b?Q2hyaXN0b3BoZSBMZXJveSAoQ1MgR1JP?=
 =?utf-8?b?VVAp?= <chleroy@kernel.org>, =?utf-8?b?Uml0ZXNoIEhhcmphbmkg?=
 =?utf-8?b?KElCTSk=?= <ritesh.list@gmail.com>, "Shrikanth Hegde" <sshegde@linux.ibm.com>, "Alexander
 Potapenko" <glider@google.com>, "Marco Elver" <elver@google.com>, "Dmitry
 Vyukov" <dvyukov@google.com>, "Dennis Zhou" <dennis@kernel.org>, "Tejun Heo" <tj@kernel.org>, "Christoph
 Lameter" <cl@gentwo.org>
Cc: kasan-dev@googlegroups.com, linux-mm@kvack.org
In-Reply-To: <20261203092728.157806-6-hao.ge@linux.dev>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-6-hao.ge@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:44:44 +0000
X-Rspamd-Queue-Id: 0A4752000E
X-Stat-Signature: wkzpb1ir5wcd7stqxz9bkma4698rkqx8
X-Rspam-User:
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam06
X-HE-Tag: 1796327086-749764
X-HE-Meta: U2FsdGVkX19hfFjlKgktm53ExgTeVe9HOoELwP5d/76StwL+OuTQo1vkrh68sFyXvkqxHhv1eA6eEF3uqe1SVbI2fCfTQE90Q0YTzi2sS7uclA6IgkPd/3pktrC+4ChHHypJvyy4pe7NXvrOzjyk6ytIH3hrQ27R/M6B+bHqHdlohpc5UpW5Ub8jfRAQ0vMfNY8OjxV8oo3r0uxfKjVhpyvCF7/Lq/HZuoSoV5+7RZPXVXpCuCJhpAo1b/G955or9YV4NO6ZreUAvOfAwwtDJ9wkiBnwy1NKOJTSEC74h3IqUI0JsUYmb+y4RATJYEuZHBBAi/+X073XFVnibRbCtgfcbr7++XvwI7hsUyK2Aflc6yqUw4IlrV7KlBMZejDCxl31Z4E39WmyCetsiHTEEPxbzj6pr6bgVNVg0G7IeLIgkcpZFPb+yREX/G4iB/QwCrX2aapMU5d+flfs/kFYijjSegK0jzlmNp0ohsqtqDIwe2BvhrMEZxqQ1D+rIr5183KVaNt1Pi3hjyHa5uaCJ0T3b54QU3R2aCbuZWJy7kXW3wG93bgcjcz6ppPZBmLO2K+MIpu94l1wJGlRT/jwowRZxsgr6xOlKd5E9Y8KKr3SYLElH2uwJNznAzwWRHRmuKdfIkOdjSU4bqjOoU6aLzDhPisuibPtn13AYneSurvP9bTbDf3KTS3y59Pq+A7+IeJpjULZX6YzdUVVbCo/Tom0a9ecvkF+kjNWulxZUPmb548G4XeLEVXNbNo1nWt3I5HydtmEiFP+/TEFSjoj2uqim7AJUKM30gVg0V0czi6AukqZlfOXMUE2EkghjvHXmJ8eQfgclnrmwlG8mxq6KBBqW384N0EHKaoQ+1iCJl+/wtqJYmn6QbwWFpk/tExot+yTLk+isd8EMYFMncKdJ54EHRjy+bgFUaFkE9P+TjYHLBCty1AyryH/YPYxCQ8/FKp36wefpFrTrbWPPKx
 0SksEOjq
 soFyeuO4tA2cMYRn79ihzcRohJ4Oe6+rmtKcuC2UCJk8ZasgRDoW/Tms6sjhl4Z4i+FQGQyNSrAEV3qenMAoenQDJRb5ui4so0dtbY+GNBKdDGpON4VezbH+y+HFTzBz/2YZKOjds5G6APMiO5P1DXTK4alBP3Cuk4DyqdBbiEEz8hoQsdU8034Rs+acN/XvdHXigW5lQbUgAwqVI8QDqhczkCOZLM7QGhsRx8u8eCuYpTXeGL3VZz3D6HzIO4QKEpkUcXMS0QSUh+AnxKzYvuLs7Qw+iEKyNrFjNbpsXFNsAPwbPJe6xzc1H+aa0KiS94M+mVkzdmdwtlrKDWoxRZ+T0WaPGyKaB0ZPncEmd+LRukhPLzF52FQqB33DvuNWSn/E3+nr5f8Pljm1cUVPCUFkBoG0JeVvY9TTPZeLCfQ1fXZVHBpaoosY3dbO4/dO6JvGBH9Ea+cupfkc3A6xuhlcALuK9LjdnzlFH0bH+6vvvUSe0UEtIzz4PNxGkYShqK4+e5/Sn8OO59JwrjScHyTSHr0wiShmZX0W8T50PAPEo9tVFjEICDH2wYpnzJ02x4QfMBlAeRW6k2ClKg3zx/XEoVk37WUdk/QL5alaudIbUvb5c/zf6ohGK8ll5GBsmcnBfeztMM15efaFK8IFCg6P3VWeNHVFmnLSi/MHfIRftnFms7ugLcZK2TFCBIWE9BiRrYT4KF1l6jAxkkAqSa6g2OrSpOKpYITjIcvvOhWVDQhtypvBZwnLUKbFgyuUZoXRXQ5awWFAPzstvx+Da16LnBqwgMcJ8QjMMFdalcdeetvIiOAgOuDcpXDfpqcnRU5sUlUQJQD/vg2TIGhI8jvfo8uBxIbGYPNOX0NcQp2RArVuZKj4zxRJqqP+07hqtc5HzoNDC3ap27g9CYkkLLJlqcFGZqpc9hIaHTN+yNVmM4p3rl++yAp0qFW3dJZgV3b0W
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
- [Medium] mm: vmap_page_range() alignment check breaks omap_cf_probe()
--

commit 875f66737f08161fc6c689e08e79f67012524a9b
Author: Hao Ge <hao.ge@linux.dev>

mm/vmalloc: reject an unaligned range in vmap_page_range()

This commit moves the PAGE_SIZE alignment check from vmap_pte_range() to
vmap_page_range(), checking both addr and end before installing any page
tables.

> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index 6e25c2db8a9c8..5453df175a571 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c

[ ... ]

> @@ -369,6 +366,11 @@ int vmap_page_range(unsigned long addr, unsigned lon=
g end,
>  {
>  	int err;
> =20
> +	if (WARN_ON_ONCE(!PAGE_ALIGNED(addr)))
> +		return -EINVAL;
> +	if (WARN_ON_ONCE(!PAGE_ALIGNED(end)))
> +		return -EINVAL;
> +
>  	err =3D vmap_range_noflush(addr, end, phys_addr, pgprot_nx(prot),
>  				 ioremap_max_page_shift);
>  	flush_cache_vmap(addr, end);

[Severity: Medium]
Does this alignment check break omap_cf_probe() on ARM?

In drivers/pcmcia/omap_cf.c, omap_cf_probe() declares an I/O resource with
DEFINE_RES_IO(SZ_64, SZ_4K) and passes it to pci_remap_iospace().  On ARM,
arch/arm/mm/ioremap.c:pci_remap_iospace() adds res->start to PCI_IOBASE and
forwards the unaligned vaddr and end directly to vmap_page_range().

Previously vmap_pte_range() only checked PAGE_ALIGNED(end - addr), which
passed because the size is SZ_4K.  With the new checks on addr and end,
vmap_page_range() warns and returns -EINVAL, causing omap_cf_probe() to fail
with -ENOMEM and breaking CompactFlash initialization on OMAP16xx boards.

drivers/pcmcia/omap_cf.c should be updated to use a PAGE_SIZE-aligned I/O
resource start before or alongside enforcing this check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203092728.1578=
06-1-hao.ge@linux.dev?part=3D5

