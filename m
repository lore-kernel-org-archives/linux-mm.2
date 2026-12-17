Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6FD35606A698
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:19:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S+RVe8al
Received: by kanga.kvack.org (Postfix)
	id EA50F6B05B4; Thu, 17 Dec 2026 05:19:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E27176B05B5; Thu, 17 Dec 2026 05:19:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CA16F6B05B6; Thu, 17 Dec 2026 05:19:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A4C9A6B05B4
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:19:48 -0500 (EST)
Received: from smtpin05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9BACD140232
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:47 +0000 (UTC)
X-FDA: 85553078814.05.BF557D5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id E680C100004
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:45 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S+RVe8al;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502786;
	b=MQQsCQMlUW9mSUxX0b5DjSSz8m0Q+98DpUCSZ6xHMKIDQWIUkBxjCBHUDCEdO1dy/cedjA
	z1Uv4NILnn7DR38EcHzQFTzzhNPalOHVcKPZuKTKxcJw2WVLA2knCmtZXTeCKT0sJ9la2p
	80SmpjLPiKBVOyvspKo7juXOUR4o2Lg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502786;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ujC7jHb1/0WMlH5XofBapjTJyimdbPTNxY26sQNFnF0=;
	b=uOcctFpTEeXlNlSxa+0eYX/SwMp5rH5Ujv+5OkWktPQldAj51euV9VyckSv4ievKqGCvdf
	KvaloEp/qZbjYEf96/Dury8kblvrVKtVAoHFsPkqdmBKgygVV62MyHiD5U/Ka1GgCZrfVZ
	i9JIGzAG0coFtlPBroZF+6VsJXQx0TE=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S+RVe8al;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E1D3C4199F;
	Thu, 17 Dec 2026 10:19:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80E721F01564;
	Thu, 17 Dec 2026 10:19:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502784;
	bh=ujC7jHb1/0WMlH5XofBapjTJyimdbPTNxY26sQNFnF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S+RVe8alrveG4sEiU8ekcjQIfogHJCwzwz9Md/NIhgC4Ts+9XgBipM7n1+gnQEiDN
	 U4qa/Nrk6exEeuJjdY86h9gv+vQc/a5KXxQXSqltm/M3LiZE+/ZvePgWA4kbiL5/3Z
	 mzvdSr/smebAvfxZGonwJn5ipV4rtg2e3pIzorxTkGpDnf1bOhUl+PQFs0Kfyc11A/
	 tzzZMcNftn9ugCiBp58n8CxAj58fu09ZLFZiy//rDfYlZk4vPhM8iFaXNZkomyT/lR
	 u0JFd2Uvxq9glGkiNsaQtvEJKui8bzUwxnmOIR9jrS/1K0CNXyGLJCLEEByASFvE1Q
	 NwI7pyrUoV6GQ==
Message-ID: <sashiko-outbox-274977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 05/40] dma-contiguous: add dma_get_numa_cma_area()
 accessor
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <40e47489f2926d91d3eca53946f9c4885c428268.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <40e47489f2926d91d3eca53946f9c4885c428268.1797067767.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:19:42 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: E680C100004
X-Stat-Signature: cie114oegmifmg4w3htewrumt8k3fjai
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797502785-480618
X-HE-Meta: U2FsdGVkX1/9sXzVqoKFWWz9ald6KuchvSzGVU6Q8sQlb1xRWqxLOrwWuttug/IzLRs4WiGcAZ0noxOl0MG9eSoWowICGKAj7X/cgw5392PmMM6OqVDfQ/QsJdpt3xHWL0jBru/uuPR96Vgyjr44vGmIBMZL5FqWoZf+wrrmaVbAUdyNZvXGf6es4NO/z7RKvatQIihShm+afAqZA+ZzxuelMjP8AngjP182ys9vlrvGRk/H6tQH4wNmqAyAn1dU9feOBWpBO2Z2ThBnbJREhxr+fSuUMt7Uy3G4UTd6EJuFf01R7MP54o/Ua44Ss7vKEQHsK/Cv5LCPV9GxggnW2l3rvW5TvAlrKeE0wGtdMkzJUfpqPHmc8hofxdA0unMsA159vrPG1UD8sXJPOmWMK8Tmjvyy0kryA3sJcPVIX08ZQhGyEB6DBQ5laOkEXzA2vOKzbQMlzpXs1Lee7xRwAk1+AkaujDp2Zg/kbJG2HbD6B1P5pxA0BnSghvoMOPZ6vgnZDBHAU6b8cRhoFBmyWlZHt23AauATITZ0hdgu/ygDQ4S2CwH+Sfv2Rs4io4lLCZeEPPDik9TWLp+Bbpf8C5gX7LZrw45zEP24Z1/h56XyJPNZIDfaPaKuJ7Aa+h67YA+uS0NXfOi6xHul0dTCvWZ5lRRWN8+m+28KPHJRnlhrBSU3zITQSHMgxHwEMIRQEbGRXllJaXn69Mpmh1SduYEivii1s8RdkR+pY0VUuZkTv7BLYSpFc6zHoN/avzzzJY8L8Ag85mygCwLyZbEjwAfK2p+uwG0afcmizsPF949NeNQpdzuslAguYOYsLWa5kebHc2mt2+Fff5bD82H5WCzYWWhUALMttMmVHb3qL1ptlB/WMSQiYqxnicgq/V/QE2/PjC24hrCMSqDWUdKRSEZNWCyMLkRjcfcB/8qsTeJD6Xf+nGBkBQHAq6Pcbgt2yEJ53BDQt90Z6atMlyg
 K5u17F9v
 Eb0uECaNqjHZB5F+W/qjnrEFuZXVX5dMPPMwQZDgoj3knvoMJBPAGfCxfh35VI5xfPiQsG5z9wq35QQy6xRr2XLfrGyfJCObjZgAhsHsx2aQpAzs0RKgmEM7xAspSQs77QjXsXh2gDHzwtSilZ9gz5Cz0cxsmmqZJKb/sNQByWzgEkKZ73HRObwhwZai8m0ZYVR09HPslFGGHuZIOnFmaudb//BRj70ev1+YP8fovb54P1HVmWMXJ/ALX3uTCRVFlVSzFLyZjiljbYGOhHXiR4Sc04JnDXajO5yrsstuxcsgdMLb8CGM0T37Uzan/NY/8hGvYflMpSEQ6nT0TF+mnnuiS/GMKD51dsw+2Iv3TKoLiGNDZmtj3wxhkYFzmTD/fZW9ikk7B3EwSshCwaZaRATk1eyKcdqFQc78pKGUgq0BrR9BPrNC3jWcb5ulQstFLZFsZJtXze5p7WuArpN+rxicWrD06ggQKhGMYGT+mwI84C7DTaxGt+4fpl+ObwrimJ2fkxfNnO6rpMc0cNSjWWil4dJ3N4e5NzcKPR0D6AQxv4rwuP/l7zEguEk3bEFo7VKJKfNm2o9UTsKi+wXfe1JW320SczmXycoPH+VzRd9JBuuKy4+CUK523YEg4udhCCpAvjaLEt2eI2B9SXbTfF5Lov+hSxYdUyS0K/9TgF5g99ZMetBgDKe1isON3rzBEx7i5h+EbF1WQZ38BK+qtZ55+ExEwuVoSyskYTJ3C7vUavRktOhLcWQ3MynmqxhRzetLSSKoV+ikqsornXBxMGr0mzlSOWE/pxop5yCaEDHa4fTTpGrKGW2MpbpsulRin9Sgc
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] dma-contiguous: dma_get_numa_cma_area() breaks node 0 after
  hot-add
- [Low] dma-contiguous: stale dma_get_numa_cma_area() docs contradict
  code
- [Low] dma-contiguous: lockless TOCTOU race in dma_get_numa_cma_area()
--

commit 9e06a9acc429e40cdc873b61b554a6afc4360f4a
Author: Alexander Graf <graf@amazon.com>

dma-contiguous: add dma_get_numa_cma_area() accessor

This commit adds and exports dma_get_numa_cma_area() to return the CMA
area available to a given NUMA node, falling back to
dma_contiguous_default_area when only one node is online.

> diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
> index 7fe8742c299e0..b716566850c4d 100644
> --- a/kernel/dma/contiguous.c
> +++ b/kernel/dma/contiguous.c
> @@ -445,6 +445,42 @@ struct page *dma_alloc_contiguous(struct device *dev=
, size_t size, gfp_t gfp,
>  	return cma_alloc_aligned(dma_contiguous_default_area, size, gfp);
>  }
> =20
> +/**
> + * dma_get_numa_cma_area() - get the CMA area a NUMA node can allocate f=
rom
> + * @nid: NUMA node id
> + *
> + * dma_alloc_contiguous() picks a per-node CMA area from dev_to_node(dev=
),
> + * which a caller cannot override on a per-request basis. This accessor
> + * returns the area a specific node can allocate from, so a caller can
> + * cma_alloc() from the node it wants.
> + *
> + * A per-node area comes from numa_cma=3D or cma_pernuma=3D, or from
> + * CONFIG_CMA_SIZE_PERNUMA, which reserves the default area's size on ev=
ery
> + * online node on top of the default area itself, all three of which are
> + * CONFIG_DMA_NUMA_CMA. Where there is one online node this returns the =
default
> + * area, so a host that reserved only cma=3D reaches its reservation thr=
ough this
> + * accessor as well, and that holds however CONFIG_DMA_NUMA_CMA is set.

[Severity: Low]
Is this description of dma_alloc_contiguous() (and the same statement in
the commit message) still accurate?  Since commit 31f7e12d621b
("dma-contiguous: pass the NUMA node to dma_alloc_contiguous()"),
dma_alloc_contiguous() takes an explicit nid parameter and indexes
dma_contiguous_numa_area[nid] directly instead of reading dev_to_node(dev).

Also, the CONFIG_CMA_SIZE_PERNUMA description omits that
dma_numa_cma_reserve() only reserves per-node areas when nr_online_nodes > 1
and no explicit numa_cma=3D or cma_pernuma=3D was configured.

[ ... ]

> +struct cma *dma_get_numa_cma_area(int nid)
> +{
> +	if ((unsigned int)nid >=3D MAX_NUMNODES)
> +		return NULL;
> +
> +#ifdef CONFIG_DMA_NUMA_CMA
> +	if (dma_contiguous_numa_area[nid])
> +		return dma_contiguous_numa_area[nid];
> +#endif
> +
> +	if (nr_online_nodes =3D=3D 1 && node_online(nid))
> +		return dma_contiguous_default_area;

[Severity: Medium]
Can hot-adding a second NUMA node break dma_get_numa_cma_area(0) on a host
that booted with one online node?

When a host boots with only node 0 online and a default cma=3D reservation
(without numa_cma=3D or cma_pernuma=3D), dma_numa_cma_reserve() leaves
dma_contiguous_numa_area[0] NULL even with CONFIG_CMA_SIZE_PERNUMA enabled,
so node 0 relies on this fallback.  Once a second node is brought online via
add_memory_resource() -> node_set_online(), nr_online_nodes becomes 2 and
dma_get_numa_cma_area(0) flips to NULL, causing later node 0 allocations to
fail even though dma_contiguous_default_area still exists on node 0.

Any caller of this exported API that re-queries dma_get_numa_cma_area(nid)
at cma_release() time (as dma_release_from_contiguous() does with
dev_get_cma_area()) will also pass NULL to cma_release() and leak those CMA
pages, and the kernel-doc does not state that callers must cache the
returned pointer for release.  Determining the default area's node affinity
statically at boot instead of checking runtime nr_online_nodes =3D=3D 1 wou=
ld
avoid this.

[Severity: Low]
Can this check race with concurrent NUMA node hotplug and return node 0's
dma_contiguous_default_area for another node?

node_set_online() sets the node bit in node_states[N_ONLINE] before updating
nr_online_nodes with a plain store and no barrier, while
dma_get_numa_cma_area() reads both without hotplug locking, READ_ONCE(), or
barriers:

CPU0                              CPU1
add_memory_resource()
  node_set_online(1)
    node_set_state(1, N_ONLINE)
                                  dma_get_numa_cma_area(1)
                                    nr_online_nodes =3D=3D 1 (true)
                                    node_online(1) (true)
                                    return dma_contiguous_default_area
                                      <-- node 0 area for node 1
    nr_online_nodes =3D ...

A caller requesting node 1 then silently allocates from node 0's CMA area,
breaking node pinning.  On weakly-ordered architectures, node_set_offline()
in try_offline_node() has the symmetric reordering window, and the plain
load of nr_online_nodes against plain stores in node_set_online() and
node_set_offline() is also a data race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D5

