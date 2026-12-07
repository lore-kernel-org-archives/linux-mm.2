Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A6DE2606A686
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 22:25:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h+Y3Nzma
Received: by kanga.kvack.org (Postfix)
	id AF25C6B05BB; Mon,  7 Dec 2026 17:25:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AA3466B05BC; Mon,  7 Dec 2026 17:25:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9DF566B05BD; Mon,  7 Dec 2026 17:25:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 34D156B05BB
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 17:25:34 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 73105C0A3D
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:25:33 +0000 (UTC)
X-FDA: 85518619746.26.C77C85E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf18.hostedemail.com (Postfix) with ESMTP id D69A41C0012
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 22:25:31 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h+Y3Nzma;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796682331;
	b=iENqB1jIRux9QfUTENKMYx8/Flq25VWj4L5tUlWzArPvzhz99XzqaRi6HYuNI22yMfvjD3
	I5N7uInmWnrknZTQdpah4bJWUiRWKpDJnub0yP0z0oh9vcT+nBhbbuJjM+qzee0HRIY5gu
	baQxr9uGqI+bvnO4rSu8C1XHa7HKLYI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796682331;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cgaHhUpfRVJfblc4cXhdT6m1g43MOMaq9qwWxuARFtk=;
	b=IedJK6hvIvf3jegA5mFZSlfb45umNM9O2ifXnxr1BtLx/wXffkZtCcLTHaGN8MPy6kw+f0
	kNniq/ApDp/Lui5pJ4bs8RjQ1uYkHvWtExModL7VoRwI5I3NYcX7X3eTILViVuj6cH55y2
	wMomdBw6FJ/X+0N1r96SuePVs9pX7As=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=h+Y3Nzma;
	spf=pass (imf18.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 79450600FE;
	Mon,  7 Dec 2026 22:25:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A44081F00936;
	Mon,  7 Dec 2026 22:25:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796682331;
	bh=cgaHhUpfRVJfblc4cXhdT6m1g43MOMaq9qwWxuARFtk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h+Y3NzmaJttPjMhx3+5ly95GRAJt+/zbsWlAX+6aUFGGQcKg5Awr8kiO+GU4BRQvJ
	 VYwI1OQZx7j0U9/pxIPTIOROY+sMohMMMXYMovkhzp9wsO/SjQbTV8HfYocS7CjLe9
	 KXi1ibfGmI/ti76Y+VFojRjuYt45cNmKV3y9gnQXveL0AC/7gNylJEr/BgTZLMHGOh
	 gVN2ULb5YYxznckc2UErJR3R2vMEKKWeiAzZtCCDhjrd73bDAnDDLi7xClQO3X5s3o
	 vTrNioWAQ6BLQIj7vqabAOdT3RHKewGBHD047hEZeUYasQit7nTt3DWIEohbRQ4Uan
	 uEhmvd/+pxM4A==
Message-ID: <sashiko-outbox-255285@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] mm/mincore: use correct swap entry for large swapped
 out shmem folios
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TG9yZW56byBTdG9ha2VzIChBUk0p?= <ljs@kernel.org>, "Hugh Dickins" <hughd@google.com>, "David
 Hildenbrand" <david@kernel.org>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Suren Baghdasaryan" <surenb@google.com>, "Vlastimil
 Babka" <vbabka@kernel.org>, "Shakeel Butt" <shakeel.butt@linux.dev>, "Pedro
 Falcato" <pfalcato@suse.de>, "Jann Horn" <jannh@google.com>, "Andrew Morton" <akpm@linux-foundation.org>
Cc: linux-mm@kvack.org, "Hang Zhengyang" <hang.zhengyang1010@gmail.com>
In-Reply-To: <20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org>
References: <20261207-fix-mincore-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 22:25:30 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: D69A41C0012
X-Stat-Signature: j4maebje8xbxu11fz5ee7a8poomzeqqi
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796682331-923272
X-HE-Meta: U2FsdGVkX1+SNniMF+qvojGo7PWQxOPQp4EEoDxI2YQCeHtlri6fi/doHW8iub2hz9ZWOo1Xy9xEq92KDOZB7p4kd1iAo8N16XC3SDkPhuoBSlSa4Kem80g9fzDJEZyeCxRqo6M1prl7k55ro8Uy6IGtEBRWJ0gLwNfzCEsgzih3EKV4mdrvd97/BwJgwcq58zKAGoPbldD2kRlUPc2P9AfQR1WqMjla4QyPt+cJyCzQ7foFoOZv2E8ajNyAPBj81LV9vuT++ycVM94ukVtWpl0/+urRAj4uSGgzClxHsbSW/O/n2z9e6YH2CihREWnOgW0orZ7D0oJTEyUTqqnIutNm5lHg3mCnsbAzc5Z8JEeZ2eSHaIaUtCagZlLKqmEd1Jd4D0oyqZLb9Q77lgCE0Y+nCicyPGPoDAQBzkc1zEWk6/lg/dRQGxCLm+onMnwQvWqcPyg+qPWITbyKsTZVn/Vd0A2gGhKEo6kcPTuhM3OqMKjeZOMALd3VkNVIVRityP+aeTgQk28k9o68msUY8eOVqp+YeMxNG6f8jIwj8/amolkeE74szZT5zFzeWD1+v1dV5ixQmwIRI+eFh3/G3cP//VdJD+UoAqOCgiar9p4+d17DB14ulK9dnpofdIR7BmFGPIpUCozC81l0PDfLK8K8Eb17J19TzoVcfm1JdDkN/qv6vKuSocz02E6YtaGB1Gg2GcpS1RIP6EIRCyRrLzzU9YGkOFrRYnsKUPZcj+pheyas3BS+uxTIouRdXC+RkvFAhdm04jQYH7Kk8PhueTynVGAQtx914qekERGuCQMWL5pHZDe3GNLrF3YKpZnUW9sv3AIQ3CNTStqPe+iSbQdxPs/9Rvl5CGLciKEW4sLt2RtCsDH8tjmb3Rn8d0iuwo6YnTporrU3UXOVhmmtuAcKOpgzdSCQZSq5+DCFAhFTTqoJX8wF6dYmlUz922EpLRJTfYY9cbxya9uXvMv
 +/3/Uf2L
 UhcySUN7jrwVrHWDHnsWH0hYeQU7rHonsPugruxHUfHAhp6IvC+IrrZ+aDNCsGpqNFgED/Iy3LBRzDCFkgKVMzV5qg4baMkHfH8PDvqsuX9IPiku1F0TCUSwFzeB9hK61LdKf1ssEqJoAmZmaz9vL3jHhEVDnp3P75I4i1lJhGzvCva4grWjZkavFLircBTWmjlJ0WynRmSKj6mw8baXCM/YWCvDFpKxIsDo6AHAnOtell+xfNNzwT0sHuytm7xwCvkuzwZVTBMpo0a00xA9KnQAHijVpnGj8grwDb/dYevUutbPXoC4x4YimhlE3MpY2W2Q9D/tK/RluEFPVkC/A6I8rztJhoS7XGMTfIVptC7jJpQNN6OltyxoKKoh7KJlGIK516M3O2TY7ptA/fQFZVRdh78DDSiGVXt9YnoOj83VRAPLMudRVvwfxWQkAU0Yojs68Tfu2mdG1VxTyMo9GgVp8xy+ypYehmYMPpW4kKpb/VrOTofPo9mAp2fhn7hPqfc4adHuB+ohy6Ae71qogWgtmPcE5uZvMDxJFpiHnmpRkx6+flWT2NWcQlwGGlbajFGRvTEntuXmlmxjqJXXzndx16XZ9VDB+vuO6dGVQMCsS3YmRdqEfZ+DWl4cxhBWLrmKJWilikdeKeDCgB6LOW6g8zuFq9C8/oD2GC07sZe6ki3WOzLhfH7zn5RF4iUDn6j/9uFl+CRez+elmkzrTLRDdH9xHFfXzyEg86NTl3CScgKJPujZVSg32dDQu7lqorewG0o+M3C+SzF+bO0D2cz1/q4sH7LNQIApEZJ/7wVBHhggINHNcpfLzplnrIQzEHVobuzVvEs/z7skwT9Tl1Ks+oh1zvJxVzBdLm3EEQl92w52Do3bLfoEASt4y/OMme+hi4D5Qg6l9LfHcnSlU8oTI2GAFZSq9/Sg+bOmb004kZN0=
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
- [Medium] mm: mincore_page() locks i_pages and re-walks xarray per
  swapped shmem page
--

commit b4750ac201fbd33cbfa621482435a8c6dcfa0e43
Author: Lorenzo Stoakes (ARM) <ljs@kernel.org>

mm/mincore: use correct swap entry for large swapped out shmem folios

This commit introduces shmem_swap_entry() to look up a shmem swap entry
and its XArray order under the i_pages lock, offset it to the requested
index, and use it in mincore_page() for swapped-out shmem folios.

> diff --git a/mm/mincore.c b/mm/mincore.c
> index 0fe50f8a7e629..1e4e8ab3bc573 100644
> --- a/mm/mincore.c
> +++ b/mm/mincore.c
> @@ -107,9 +107,12 @@ static unsigned char mincore_page(struct address_spa=
ce *mapping, pgoff_t index)
>  		return 0;
> =20
>  	if (xa_is_value(folio)) {
> +		softleaf_t entry;
> +
>  		if (!shmem_mapping(mapping))
>  			return 0;
> -		return mincore_swap(radix_to_swp_entry(folio), true);
> +		entry =3D shmem_swap_entry(mapping, index);
> +		return mincore_swap(entry, true);
>  	}
>  	present =3D folio_test_uptodate(folio);
>  	folio_put(folio);
> diff --git a/mm/shmem.c b/mm/shmem.c
> index a5713109c843c..cf2ac194df49f 100644
> --- a/mm/shmem.c
> +++ b/mm/shmem.c
> @@ -1238,6 +1238,54 @@ static bool shmem_free_swap(struct address_space *=
mapping,
>  	return nr_pages;
>  }
> =20
> +/* Get raw softleaf entry at specified index, and the order of the entry=
. */
> +static softleaf_t __shmem_softleaf_entry(struct address_space *mapping,
> +		pgoff_t index, int *order)
> +{
> +	softleaf_t softleaf =3D softleaf_mk_none();
> +	XA_STATE(xas, &mapping->i_pages, index);
> +	void *entry;
> +
> +	*order =3D 0;
> +
> +	xas_lock_irq(&xas);
> +	entry =3D xas_load(&xas);
> +	if (xa_is_value(entry)) {
> +		softleaf =3D radix_to_swp_entry(entry);
> +		*order =3D xas_get_order(&xas);
> +	}
> +	xas_unlock_irq(&xas);
> +
> +	return softleaf;
> +}

[Severity: Medium]
Can this per-page xas_lock_irq() and second XArray walk regress mincore()
performance and scalability on swapped-out shmem mappings?

mincore_page() already walks mapping->i_pages under RCU via
filemap_get_entry(), discards the value entry, and then calls
__shmem_softleaf_entry() to take mapping->i_pages.xa_lock with IRQs
disabled and re-walk the XArray for every swapped-out page, even order-0.

In mincore_pte_range(), this runs up to 512 times per PMD while holding
the PTE spinlock (and page-by-page across unmapped ranges), bouncing
xa_lock against concurrent faults, reclaim, or truncation and extending
PTE lock hold times and IRQ-off windows.

Since mincore() already permits lockless snapshots, could a single RCU
lookup derive the subpage offset directly from xas.xa_node->shift and
xas.xa_offset, or at least avoid the second walk and per-page locking
for order-0 entries?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-fix-mincor=
e-large-shmem-swap-v1-1-a6b7a0e56ad4@kernel.org?part=3D1

