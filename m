Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9B446606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:39:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FKZu90ta
Received: by kanga.kvack.org (Postfix)
	id 085DF6B05BA; Thu, 17 Dec 2026 02:39:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 0362B6B05BB; Thu, 17 Dec 2026 02:39:06 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DF1A06B05BC; Thu, 17 Dec 2026 02:39:06 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id A821C6B05BA
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:39:06 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 2CB37160223
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:06 +0000 (UTC)
X-FDA: 85552673892.06.7AF902B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf22.hostedemail.com (Postfix) with ESMTP id 8A602C0006
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:39:04 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FKZu90ta;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797493144;
	b=UH+MAewt0dwWzGUzftPiai0dfi7STXFIZwbhsosbgwh2x9DRPMpOtXnxKOJTNVoi9e4SM9
	HjiNfkkGTj4un+DHfylYXxXvTk4tagh9zb16q275qtJDcEzm3uMzEZaQ/9RvS57gbtwIXd
	Wcu7bAuWpB+IeW1f5NlT32dM69ThlKA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797493144;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=shzk0tL1j8MRzmQUUDDC50Li5NOXNySWmTwozRfkHi4=;
	b=I6Zmv17I4KN3AiJUA657HnVPevOWvmptPdkb/NgXKDb3firbVIyypHzUSm5uUwpTm40BvK
	gobDqt/JaUWZ9Gki5Sd53XcvhPPhKT+I3oZ3ugRo6fMH9SdGk4bdajH0p5gyKMvrMFSEfR
	vtiZfRlTzPSTxtDKdlK96C4V1O+zqMI=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=FKZu90ta;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf22.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B50B4605C9;
	Thu, 17 Dec 2026 07:39:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43BFE1F01565;
	Thu, 17 Dec 2026 07:38:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797493143;
	bh=shzk0tL1j8MRzmQUUDDC50Li5NOXNySWmTwozRfkHi4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FKZu90taQZSNLbNkHdhpFgbKG0CBjO/ujgnxSU+NtMBqDJxTdvN0C1UUDiwmK97Am
	 DFNR/p216wBZhez7ZpJC4K3wiEtnF7IvIQzmunEj1LJT7BzOYjVfXiAxBtavq3dhFh
	 xv1edkBPLr3YQkk6fUfTOBsWHhqC2Aar+QKWErJAE5/ZmNGu1+2s27dEd/5OEB1llE
	 F82NA3wMoo3AFfhY/OotGWxibDOseLcsOVh2vuDIA7fZWbE1dZ/eCxupigCRuwhtFB
	 JpOqWGq8D8519pHs94lVetar6Rxt617xt9ULpmnAxuO9wSBFmO/xbmqTZho9D6W3lf
	 qRcRWzP7D806w==
Message-ID: <sashiko-outbox-274702@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 10/28] mm/gup: don't follow special PMDs and PUDs
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?RGF2aWQgSGlsZGVuYnJhbmQgKEFybSk=?= <david@kernel.org>, "Zi Yan" <ziy@nvidia.com>, "Matthew
 Brost" <matthew.brost@intel.com>, "Joshua Hahn" <joshua.hahnjy@gmail.com>, "Byungchul
 Park" <byungchul@sk.com>, "Gregory Price" <gourry@gourry.net>, "Ying Huang" <ying.huang@linux.alibaba.com>, "Alistair
 Popple" <apopple@nvidia.com>, "Andrew Morton" <akpm@linux-foundation.org>, "Balbir
 Singh" <balbirs@nvidia.com>, "Yang Yang" <yang.yang29@zte.com.cn>, "Xu Xin" <xu.xin@linux.dev>, "Xiaokai
 Ran" <ran.xiaokai@zte.com.cn>, "Oscar Salvador" <osalvador@suse.de>, "Dan
 Williams" <djbw@kernel.org>, "Andrey Ryabinin" <ryabinin.a.a@gmail.com>, "Mike
 Rapoport" <rppt@kernel.org>, "Peter Xu" <peterx@redhat.com>, "Suren
 Baghdasaryan" <surenb@google.com>, "Chengming Zhou" <chengming.zhou@linux.dev>, "Hugh
 Dickins" <hughd@google.com>, "Jason Gunthorpe" <jgg@ziepe.ca>, "John
 Hubbard" <jhubbard@nvidia.com>, "Saurabh Sengar" <ssengar@linux.microsoft.com>, "Wei
 Liu" <wei.liu@kernel.org>, "Naman Jain" <namjain@linux.microsoft.com>, "Michael
 Kelley" <mhklinux@outlook.com>, "Roman Kisel" <romank@linux.microsoft.com>, "Dave
 Airlie" <airlied@redhat.com>, "Gerd Hoffmann" <kraxel@redhat.com>, "Baolin
 Wang" <baolin.wang@linux.alibaba.com>, "Liam R. Howlett" <liam@infradead.org>, "Nico
 Pache" <nico.pache@linux.dev>, "Ryan Roberts" <ryan.roberts@arm.com>, "Dev
 Jain" <dev.jain@arm.com>, "Barry Song" <baohua@kernel.org>, "Lance Yang" <lance.yang@linux.dev>, "Usama
 Arif" <usama.arif@linux.dev>, "Kiryl Shutsemau" <kas@kernel.org>, "Anshuman
 Khandual" <anshuman.khandual@arm.com>, "Vlastimil Babka" <vbabka@kernel.org>, "Michal
 Hocko" <mhocko@suse.com>, "Jens Axboe" <axboe@kernel.dk>, "David Howells" <dhowells@redhat.com>,
 =?utf-8?b?TWF0dGhldyBXaWxjb3ggKE9yYWNsZSk=?= <willy@infradead.org>, "Jan
 Kara" <jack@suse.cz>, "Muchun Song" <muchun.song@linux.dev>, "Dave Jiang" <dave.jiang@intel.com>, "Steven
 Price" <steven.price@arm.com>, "Rakie Kim" <rakie.kim@sk.com>, "Mel Gorman" <mgorman@suse.de>, "David
 Rientjes" <rientjes@google.com>, "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>, "Kemeng
 Shi" <shikemeng@huaweicloud.com>
Cc: linux-mm@kvack.org, linux-cxl@vger.kernel.org, "Vivek Kasireddy" <vivek.kasireddy@intel.com>, "Lorenzo
 Stoakes" <ljs@kernel.org>, "Wei Yang" <richard.weiyang@gmail.com>
In-Reply-To: <20261216-fixes_core_4-v1-10-294d43c772ab@kernel.org>
References: <20261216-fixes_core_4-v1-0-294d43c772ab@kernel.org>
 <20261216-fixes_core_4-v1-10-294d43c772ab@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 07:38:58 +0000
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8A602C0006
X-Stat-Signature: 4zz8patmqaf955euidso6demzxswwm6d
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797493144-216215
X-HE-Meta: U2FsdGVkX18yqQOE/qapF9lhXmZVinoR+Nm8Rt94Zk+fQ6BWp6ka0noNuePS/zmCJ1n5Cr8DbNQUtM2AfbZ9c9yYxPotRFmUBGUC9vUrmf2mnjkRtw6cM7/F4mMXcxkeCUrRjsruSHSbA0/ajqhr5FEYYzpkTWzY+m0DJ0/jhQZvZ7o3JLMcz9Fu/5UBJANRpR+miFoZYFtl+zbsIdBD0YiDgml6lfzqLgyyT3Y7uUtqs6THI7ldbdpzA6m+WD4jFHoBqooDHu7OiqbhUs+a/rKaT+W1j4kccodWJNx8GQe5ekRUNuPCP4GS5HPSCucfkW/44IOhw5IybBW1BYj9+6mUDhCQ5MjLSQI64IkwOeb2H+TzX054f5JFQJgoIiDwuLR3GHMvBbsG/QKf9IVvE/HzdLNXecTnn5KW6Tkpg7sK+3xtltAgxYEb26OiB+8o9z8+zl65NMlq0OixjUxTvVueO89xdWFBdLbBBE4BhDDllmU0tUZFy0bgaHnVPTqG89B0Ul30N7klEdHcGqnJN78D5mraB3PUDCV3yEdTg/yw26oDh3LF8iSUAeQ8fyonIYHJSMtv1FD7hWcgVhPMXF10yN9i8VQ85oc/4sjOsqNhwAN4jEHY807LMg4gQoK9W2To/58j+/fwDqGN1e6XE5lnqlmLaeLxCTym9U8hcjNqNtazBOEiUAnJIZYJP0u43q4ng/eocEyVGMxXf3hZLdrHoy54uS3ycWm1THLtrBON1nOcRcycoeJx7n8huLI7jh4c4QDgudwYCek3nLohwMV2CerMA8icbAgvctRy3gsubzvKZOGF3Qx/0XP3Q6NVV2qN23/PCeHvHhzeo1HkxsHsopsIKmqMziXId9KXGU7aLpS9yp1P2wcFp+FthxxFqMuBLA/Z3F5ajiVbFHv1Sd4msJcpvYzl/TfW5jaHK1WQP8oEVl8YPYqA8sfCXuRZ4Af00VfmF77CoZy1s7Z
 yLXP0Rac
 ZsCls01tDsVztUSHwDjlG/URxRLBBAywTesvQDbtoePf9OlkWNEgXy72OFHEz4nl2OlLFo3GV7x/7h0u4CUsyi3JPZOhtSjFs++rVzlsdwEsLidTtsD794DrGJPeyS+VuCxCCkKWMvQlWvfMDi89F8jEXmeOb2GU4vxsWtxGHmnrH4kvnkU+AB4kEqqd+pp7lxJ/NkEXZKZXSmgZsaaRKQDj2IRtaORFmL/6DnDch6nE7CTtXANQUerjWZM5uqKCpGjQGp+FRihd8st7IFVzoX0jnsI9upXCV/xptW2jBFcpPeF30z5DPGcNJ8hWvm3N2TrsFyqwmWOLPrGICmnAyvbtOG4fIE0GXsCp62N+ZPn+MKM5HV/Euy9mqBRbd1ALsTpUPlJzsG3+HhJGhKTeOk8y16V9tN33I1UP8WvHBtyWGCIzy2tYHXDqoCeEg3Au0GiVETeXDuB76MyO7XwBYXl2nzG0uzM92OtjAUlMItqTNE/6+XEbhj2t33yzeYnyLhoFCXhAL/DsHToXoBxiCjvTA3m4iKrBAR/GNqmai4CR0hYJdQ6Ha71f0GSJB/eTuq7vRiuGEdygBiDQ6OSKXNpZ5K1DBzQoy/qaexWVmPjtz6AuxLODl9Y9cR7Qq9Gc9pP0g4t3n8QpO8EUAqR4VWmGBg5dfWimRa/z81NVxpFuX5LjPhuZGLJOu50kLasUiBz5bjaU00DHWMpkGJeAAteQU+po0mQHy/nP9/Cfex2fCpZ/nQi/XlUGf5w8iL5fRq9UQnwkhKgfAQx2Rw3gSKuGhLHhJbdZan/t/lm/4pAZJOI7Zncs6EYfEIGhZ2FuyKlBvKAQNVmsAyg97zylMIYmRTxrDA8qc4SJDqBMCLPoZSJOcrn0ZVOmGID4UOAK0PYT3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/gup: follow_huge_pud()/pmd() leave page_mask unset on
  -EEXIST
--

commit 3d974c35cc6e540dfddc49433f22d2abdffc3cbc
Author: David Hildenbrand (Arm) <david@kernel.org>

mm/gup: don't follow special PMDs and PUDs

This commit updates follow_huge_pud() and follow_huge_pmd() to look up
normal pages via vm_normal_page_pud() and vm_normal_page_pmd(), returning
-EFAULT on FOLL_DUMP or -EEXIST for special entries other than the huge
zero folio.

> diff --git a/mm/gup.c b/mm/gup.c
> index 00e61a5aebcf7..86a9447d3ca91 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -746,10 +746,14 @@ static struct page *follow_huge_pud(struct vm_area_=
struct *vma,
> =20
>  	assert_spin_locked(pud_lockptr(mm, pudp));
> =20
> +	page =3D vm_normal_page_pud(vma, addr, pud);
>  	if ((flags & FOLL_WRITE) &&
> -	    !can_follow_write_pud(pud, pfn_to_page(pfn), vma, flags))
> +	    !can_follow_write_pud(pud, page, vma, flags))
>  		return NULL;
> =20
> +	if (!page)
> +		return ERR_PTR((flags & FOLL_DUMP) ? -EFAULT : -EEXIST);
> +
>  	pfn +=3D (addr & ~PUD_MASK) >> PAGE_SHIFT;
>  	page =3D pfn_to_page(pfn);
>  	folio =3D page_folio(page);
> @@ -797,16 +801,20 @@ static struct page *follow_huge_pmd(struct vm_area_=
struct *vma,
> =20
>  	assert_spin_locked(pmd_lockptr(mm, pmd));
> =20
> -	page =3D pmd_page(pmdval);
> -	folio =3D page_folio(page);
> -
> +	page =3D vm_normal_page_pmd(vma, addr, pmdval);
>  	if ((flags & FOLL_WRITE) &&
>  	    !can_follow_write_pmd(pmdval, page, vma, flags))
>  		return NULL;
> =20
> -	/* Avoid dumping huge zero page */
> -	if ((flags & FOLL_DUMP) && is_huge_zero_pmd(pmdval))
> -		return ERR_PTR(-EFAULT);
> +	if (!page) {
> +		/* Avoid dumping the huge zero folio. */
> +		if (flags & FOLL_DUMP)
> +			return ERR_PTR(-EFAULT);
> +		if (!is_huge_zero_pmd(pmdval))
> +			return ERR_PTR(-EEXIST);
> +		page =3D pmd_page(pmdval);
> +	}

[Severity: Medium]
Should follow_huge_pud() and follow_huge_pmd() still set *page_mask before
returning ERR_PTR(-EEXIST)?

In __get_user_pages(), when pages is NULL (for example during MAP_POPULATE
on a VM_MIXEDMAP mapping such as /dev/mshv_vtl_low), an -EEXIST return
falls through to next_page and advances start using page_mask.

Because follow_page_mask() initializes *page_mask to 0, leaving it unset
forces __get_user_pages() to step one page at a time across the entire huge
entry, repeating the page-table walk and page-table lock acquisition
262,144 times per 1 GiB PUD or 512 times per 2 MiB PMD on x86_64.

Setting *page_mask to HPAGE_PUD_NR - 1 or HPAGE_PMD_NR - 1 before returning
-EEXIST restores huge-page stepping while leaving callers with pages !=3D N=
ULL
unaffected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-fixes_core=
_4-v1-0-294d43c772ab@kernel.org?part=3D10

