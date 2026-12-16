Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A9483606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 10:37:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIQwGIcq
Received: by kanga.kvack.org (Postfix)
	id 804F86B05B1; Wed, 16 Dec 2026 05:37:37 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7B4926B05B2; Wed, 16 Dec 2026 05:37:37 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6A3836B05B4; Wed, 16 Dec 2026 05:37:37 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 460A36B05B1
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:37:37 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id B58CFC04BA
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:37:36 +0000 (UTC)
X-FDA: 85549494912.19.0F7A390
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 09B5BA0014
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 10:37:34 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GIQwGIcq;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797417455;
	b=RA38GtunaJjJy3c0ufz6Ugw7U+ZzqiL8dCX3Pt3jxvcW9JPRiKhGqGEH8mOQyBCClAIVjl
	T9mBYxrVIGLWEXBCOfPgzV7fzjZJhcmgQhk7CMrw7hqmRjUyNAvuzA/RHvHUvnCWmdWigI
	ouWCa1reclYFkIlbxZsdBFZnPTBrtP8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797417455;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=neffzqWotsZXzIxdgaR2NTohEQZNrNjjS2vmu2i4rWo=;
	b=QVRjPcPJOKu8Lqw+j9DbiCCZ6SyflqPez7qmZBhYivKMtHEKrctqffNxkTEPqseuotOv+N
	8r1u7XdGc1E6B7Nq8QtOIc/dCvIpcWKbxCh6ewUbkbP+gDvcBh7c1p1vPErihx/UpfwpCV
	thBAtJSmcGhM48gqY4wuMhf48b8Hxh0=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=GIQwGIcq;
	spf=pass (imf25.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C80116129F;
	Wed, 16 Dec 2026 10:37:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43C691F00936;
	Wed, 16 Dec 2026 10:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797417453;
	bh=neffzqWotsZXzIxdgaR2NTohEQZNrNjjS2vmu2i4rWo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GIQwGIcq3KexW/SoZRHkH8z/ZGOOsSovcJ/JdTgoP73QTKoyOqlkmTCIUdYsejZQK
	 fuC26AwtdIfMASS/H8yU4fKOWn8sO09VcQ80qxLyyzhwV0akVTiNxjoGNi0CU9KQOc
	 vUkGg4C4jpZLQghP9BqF047Edh+CWJahvBp4jbG078SjLbD3D5aJpVYgHu+KbEmFha
	 CnmvaSiXJ9o3UvVLSNkLXrgcdpJ9/98Yc14E8DzLiuOjTqWr+s1tq0Q1/JaCXmQVje
	 tXAB7GpqPxDVxiIUp7PbXH4AK2m8JiNV14g9o5+ll1ITEMcfBnKK2mGJiZUhjcq1Ic
	 3e4l8YHC/YzUA==
Message-ID: <sashiko-outbox-272768@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hongfu Li" <hongfu.li@linux.dev>, "Gerd Hoffmann" <kraxel@redhat.com>, "Vivek
 Kasireddy" <vivek.kasireddy@intel.com>, "Sumit Semwal" <sumit.semwal@linaro.org>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Philipp
 Stanner" <phasta@kernel.org>, "Jason Gunthorpe" <jgg@ziepe.ca>, "Kevin Tian" <kevin.tian@intel.com>,
 =?utf-8?b?Sm9lcmcgUm9lZGVsIChBTUQp?= <joro@8bytes.org>, "Will Deacon" <will@kernel.org>, "Robin
 Murphy" <robin.murphy@arm.com>, "Muchun Song" <muchun.song@linux.dev>, "Oscar
 Salvador" <osalvador@suse.de>, "David Hildenbrand" <david@kernel.org>, "Hugh
 Dickins" <hughd@google.com>, "Baolin Wang" <baolin.wang@linux.alibaba.com>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "John
 Hubbard" <jhubbard@nvidia.com>, "Peter Xu" <peterx@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Pasha Tatashin" <pasha.tatashin@soleen.com>, "Pratyush
 Yadav" <pratyush@kernel.org>, =?utf-8?b?R3JlZ29yeSBQcmljZSAoTWV0YSk=?= <gourry@gourry.net>, "Dave
 Airlie" <airlied@redhat.com>
Cc: dri-devel@lists.freedesktop.org, linux-mm@kvack.org, kexec@lists.infradead.org, "Hongfu
 Li" <lihongfu@kylinos.cn>, media-ci@linuxtv.org
In-Reply-To: <20261215-b4-for-memfd-cgroup-v1-1-124d43ed4e63@kylinos.cn>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <20261215-b4-for-memfd-cgroup-v1-1-124d43ed4e63@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 10:37:31 +0000
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 09B5BA0014
X-Stat-Signature: ppy9wsdwrb88axi5dugqwzsgrxyyw7qp
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1797417454-162818
X-HE-Meta: U2FsdGVkX1/R5AJ4UaPVzs75UAFEqkQhOt/7nEy6CQ7baYzNl2NxPH/RwkaYL+HslXB8Dp42Sa+KIIMfu36P4niDdIpnO0rfPmpAUAeKqltJKkhyB33iqPbzNm7/Zn9F0uy7JyzCmDCesnfa1zXa89OmnTUHNhDueYPhckbhsxfTGEKbM66mXXNdoFdI+fqVgYU4aeB+y7hAO0yxQ9d8Bzp225zr0JnItzELS7e9qB6RZl6qGlaUh4/d3eKzonENnMZIB6mcBPpiy+uAyjUL5+bboBwnXkYJSdJQFJ863pnIrwMlNpTZIO0tw9lR6MEu598psh/biKxI0dbkx0RUq/JJa8bz7CnlvsCv1WQX1wXgbKz7aUHTcPEMwPl/Qaxq6LBTWWfc9WCNy1eGyQKptdx7BEK118L5woNBS0V6fn7GYWZQ2SNwsOyswptkV5vfey+Z6vbsdviigopqSg28lFoQKmJ3Avz1OuYAPetoHOP0XWWFcQpctHzugPlCgsJ4U0ocwZ8ro8D7r2dPyidIBmGwp7x6N0fPjwuOzVP3kRXUDjcWK0ck/2z+CBu0j+xL2NdB8/ZJ4Jy0C0ei9gJv4NmT8tEVGfris1DJPtkYRbcMkHfM8OvwfFMYmqqAEhpccffvPLumqt8FY3NO7rGsE6FcRDGxJ0vwf9AHds5JDyNCMe68FkFVjao9wvHav03w1455H5WXZkx0ZB+l6gNcGhEP6f1oB2TMbIej1WTCapd95l8sXQ8wqkfDDx2pITN4JZOr/14uaktIsO3BSiI1RP41deiKr/kfvwdDwSdTUmzUEvj7UjkOgMHjlpLkASmtTs5pDoCY64OFt2IagN9ngT7mDP7+pjvf3u8cCiYtef7NCQnOfnkdob2Z00yfQI6a4O4eBN68izTjMqFUFG0R1dpAVH6wE2LnJGhvTDZrj+1nwQxAFXQH7M1ACzsemd65zt1jcZUWYEh9K1flb8A
 DyN44c22
 kT2Lq0EYZ4rTP9vLaILS4ougs48YGlRI4WqVIhem0Sm4c/mxpAvMp0Ev46hl0QQe2d0W9V8US0SNVZG4CVFYgSDfzjiOxbxKiMaFd92U+YcE7eQ2MBAIpfcgaIJea60+ZX3emB/I1PQteS/Rh2R2crx4b50MkNHpPR7h4Cg7L1VY3CobUgzPwhLL5lEZrbRApG0097+2HYFpFm4iqzNukSIM9YVARGoYIEY+xUxqzdhOKZIbWzZpiVxJXSxMYKLPrqUXjNxTXz8FgYJ8cUD0mUgtuh+zjNzBAqeS+3aegUghkqoG6vwzU+0hjMGaYHzmwWyTIK78jrAVwHNxog2JISc7PJjtnnH7UMhL4pQO/mWbeEWLOx1uuAsXXnVevfGqr5qSiYiUwdp9rZWn07x/lSM/1jITelga2/nc0uDFi/W102Qbln9tTSGn47+PhiI32584eOAQfS7CoqwGGoBLNwf5JF2MDAE0uf4p8JAzzgtT6PKo7LpURfTclac/cGwyRX8Ec9w0vLiUrsMoeCSl64mTzoNmRj2nGGBJx+ne3sjcPmxUMUbFUt/ETVD+aa8NFQbC9zvZd8AG+4LvUY4eBXgxEUm1bOycRm+QkSsMC4pZrkXNsrMsaPqI/VWAGb0gbbAFCuXp60pNR2zBvTMnirTMAHED9vzpDqof2H+hhyeyJbsPL6jG/FI5eTISe2LLQR2Fq/gZ/JR6z4skMIoGUzjY3AG4PVc3m3ZQgEiLLgNmLGwgcTANvpW7TrA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] iommufd: exited source_mm in pin_memfd_pages() breaks or
  bypasses cgroups
--

commit 4b7f48a1559f9d97d9f8ce4e6ddae05c0bf28d0a
Author: Hongfu Li <lihongfu@kylinos.cn>

iommufd: charge memfd folios to the mapping owner's cgroups

This commit threads an mm_struct pointer through memfd_pin_folios(),
memfd_alloc_folio(), hugetlb_reserve_pages(), and
alloc_hugetlb_folio_reserve() so iommufd can charge hugetlb memfd
allocations to pages->source_mm rather than current->mm.

> diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
> index fcdbde007a9ab..2ecf30917823e 100644
> --- a/drivers/iommu/iommufd/pages.c
> +++ b/drivers/iommu/iommufd/pages.c
[ ... ]
> @@ -838,8 +839,8 @@ static long pin_memfd_pages(struct pfn_reader_user *u=
ser, unsigned long start,
>  	 * we can compute npages pinned, and avoid looping over folios here
>  	 * if upages =3D=3D NULL.
>  	 */
> -	nfolios =3D memfd_pin_folios(user->file, start, end, user->ufolios,
> -				   nfolios, &offset);
> +	nfolios =3D memfd_pin_folios(user->file, pages->source_mm, start, end,
> +				   user->ufolios, nfolios, &offset);
>  	if (nfolios <=3D 0)
>  		return nfolios;

[Severity: High]
Can pin_memfd_pages() pass an exited pages->source_mm here and either fail
pinning with -ENOMEM or charge root_mem_cgroup instead of the confined
cgroup?

iopt_alloc_pages() only holds mmgrab() on pages->source_mm, and
pfn_reader_user_pin() skips mmget_not_zero(pages->source_mm) when user->file
is set.  If a confined child maps an unpopulated memfd and exits,
mm_update_next_owner() clears pages->source_mm->owner to NULL.

On later pinning, get_mem_cgroup_from_mm() sees a non-NULL mm with a NULL
owner and charges root_mem_cgroup instead of falling back to current->mm,
bypassing memory.max.  With CONFIG_CGROUP_HUGETLB and CONFIG_MEMCG enabled,
hugetlb_cgroup_from_mm() returns NULL and fails pinning with -ENOMEM.

The later commit "mm/hugetlb_cgroup: fall back to root when the mm has no
owner" avoids the -ENOMEM by charging root_h_cgroup, which leaves the
root_mem_cgroup bypass unfixed and extends the same bypass to
hugetlb.<size>.max and hugetlb.<size>.rsvd.max.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-for-mem=
fd-cgroup-v1-0-124d43ed4e63@kylinos.cn?part=3D1

