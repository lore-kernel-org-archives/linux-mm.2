Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FACB606A329
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 16:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=C0+QkN3L
Received: by kanga.kvack.org (Postfix)
	id 615246B00EF; Thu, 17 Dec 2026 11:12:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5ECF76B05B4; Thu, 17 Dec 2026 11:12:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 503066B05B5; Thu, 17 Dec 2026 11:12:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 222186B00EF
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 11:12:07 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 972501A0382
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:12:06 +0000 (UTC)
X-FDA: 85553966652.21.EA6311B
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	by imf04.hostedemail.com (Postfix) with ESMTP id 92EFD40008
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 16:12:04 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=C0+QkN3L;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of ackerleytng@google.com designates 209.85.219.54 as permitted sender) smtp.mailfrom=ackerleytng@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797523924;
	b=ziqQDwSch/n8VJMsGBIBbEd5qpugoyGegbNlM3qh+SltD7Dn0enLYiE0TJkujzOqWvepe7
	db/fA3XGIXEPs6TOLtBbviml2nRTKVuK4Ge/csG6LEkhz3Uol6Zw2eU/oW3YMj/uaOwcGp
	1cBeXGt+qZZMzHsJQnuu4WSzAvhz3cs=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797523924;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
	b=0/LQszlO1t9Ibcz9ptzD3bUk4zXN4h6Cjrh2JQXilCvyUpbkRaIsnWsR29vW+nONyo3MKM
	i1Nx0sfqHSoEjmiObcexUiM7yWu1nUSGi4zYPCWljxgVbLoSO0T/lU8kr6STye7BeHCh9G
	L//BNSjFOGkq1S6c7GVEiBOxn2bcNhg=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=google.com header.s=20260707 header.b=C0+QkN3L;
	dmarc=pass (policy=reject) header.from=google.com;
	spf=pass (imf04.hostedemail.com: domain of ackerleytng@google.com designates 209.85.219.54 as permitted sender) smtp.mailfrom=ackerleytng@google.com;
	arc=pass ("google.com:s=arc-20260327:i=1")
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9215934a14cso9551806d6.0
        for <linux-mm@kvack.org>; Thu, 17 Dec 2026 08:12:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797523924; cv=none;
        d=google.com; s=arc-20260327;
        b=UChqWafVReviQ0Zhy/ojDupKYFPclH7C1phVzLvpYY4jN2YHC0Se6aI4yYzxqoAkym
         9AaP657JMI+tPMxhfzo5UpvV9YtM9s/RDzjKloUhwTY0xaprmhoM4fe8fzhnOjg5Kf8b
         0KNR2oW/9ygbdNfM76CMpCUfXcj2KGvNk7pC+dv1zk1EBXxtpdv4RVSIgp+mPAM/xZua
         P1+6rWwdN5EktRLiOtJH/fJeeuAVuASUks7TyfdxxAGJsZgsh6PfmLdmdil/Kjigs9KR
         oq4pWPN3r6HcxyEUEfxzcSopt8gHF3NAU4mk47Ief6Tjk/I5hB3ZUI5/tfuEqadJhHux
         3g2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date
         :mime-version:references:in-reply-to:from:dkim-signature;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        fh=ClSPu3dwWxbxVTG47Nhs+aArljTXUp56H7lOouGLKPg=;
        b=n7nBA3jVlUGi/Jv4NYnr+SaBcbWKo3D16RO9qxsRel3ZDE7Jx83clbY+ufyIy4XkGC
         iHXwxc4pU2IUGqynX7pJ5slrhJ3AWVKKq2f9vIbQqqIWsFBV1YP8Hdx3CELg3a5Hqebj
         XjNWWZz1VFxRY99+xrgiCThhhpoROZESoPl1mCiXszGFaKGXykyoklNR0vW+wUlQ+VK8
         tOFh04lYcrIkYAsNRwAPyAb+d8B9aAPFnpY+PIM9Zray9qw29y043NZ87FRhd8WmxDm7
         n7PHj2rpGDwYZ5Z8XWsNh+fjM5Q0B8XBQ2yH3jmFkOnVoHhWBapOfkS0unUvgXLH9I6N
         MZDw==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797523924; x=1798128724; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        b=C0+QkN3LyGpvxFrPLuYnBLv9dLYVM93mpIpk0eAH08B7RDg7B+3DjAHT2GyE/1QmcF
         HFAW+/N0Uo+QgrT2tejiV8OnvWHdbtIUXqnLCzzV3XEJ+C+Fef3LuuFJTNC9GipJMBB4
         c9WIA+lMEkOpGlnW0Ey562q+pfoyUoju6wWW/3O48zNHlk1QnJlE8W9U6nXP58vjh8dv
         YWMb1+2klOea3O5WJjF6PnHEiooXHb+KCuJnIxwFZA2SYjR9zW2Od9qSZ1+zNWYkfKWj
         B6UJAWCppXDH6qGsjzeWKuXMGL9xoamV7Tr9AfjXwbmpHnreSecSZ0VLFwJjHB7PhgVC
         5Rzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523924; x=1798128724;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:mime-version:references:in-reply-to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IvwkOMULvEUtMMnoDUnXLkANVnCRqB63JOGqahYuO1s=;
        b=fQ9/bNa8ivJeiOT+ikRO9cnOvH6S9yg7fa+sLIWhP/r4y7vU1GdUNxW3egzc2iny8e
         WzqEon9e5IRHZyZ+VumpMmX5UPN5jbf//dmR6lMpUqtlwNyWiyJDST7tIDk/uY8h6G4Z
         fQkhLQS7Ebut2xt1mOmLQ7KVLOpRm5lngy8sc/L8xlNS1JE0jjcYML86PV88ZEAw6TqT
         kYOdq2xnzJ3oFtaif2Kas7Kq7wkZTUVwJdUDhXe36MRVCzs/BoDqeMTH5pYUyfDNiXnA
         4JgxUUDKKJfCyJlKJ8B6FZgcjuE7vT3EIus+TFA4NQE+1RiFwX6gi1BfPMVFb0traxed
         WhDQ==
X-Forwarded-Encrypted: i=1; AL+hErFkUP8ST830970AtZ5pFC5Ex+8mgjIMB0CedRamCyrAn/8uhnOZa6zNjHdhpDzyRUM5t4Lo0r8YGA==@kvack.org
X-Gm-Message-State: AB4q+uH8zebA7XpTHoYVO+Q8L3qWLNrs7TUkEZFUFP8vYxQ5RD5rcC9c
	QgEIbmgY/KquKnlEUR7LnzsxWnsieRYboeZLyoal3uE8t/8w8dF6RwnAQR+bfb2rBUYVXL9Dqrl
	HWp6k2gWiKXGfxUltQOahD075pJKaUX/9tOq5KfI+
X-Gm-Gg: AZFdTZdv62jU1VrhoVDXFgXpKX5Xmo5lWV3USbBivmJyOHexM0Cl5HpsRB4LYe1RQgx
	uIiGFhOcBTje+hMkAVwCCC3gH2mGGEHKTL9lrB7BvhT1mIfLMfkFDgWmHeov+UpDSxwvVMaa9RZ
	LA9G0XyvKJEGNZ/R6s2wGnfzNAV3S6nSheAeH3/OLa236B8Qzwfdwz9vTLCPxG9BC0gaM48Zeny
	nIsYPpRfhwpqeupEaWw10HUI0TUJkzsUhXPukywCtVmkXQ9zF27lXq1hbVVf9Wsqwx+1gQ6yjoZ
	zDyY5LYAqIT+3FoaE1bvaD4HsLvLL+rljm32GioaHwBnoIDPxPS3wna+8lRg5Ew3ym/UM0UY9O9
	r2N7UA5qoet/QnPLdS4+pdrcGAGjmb4WtmoMBHWKhCWh1NWqgwJl5+/yVyOb/TcpqyBgy5vdwt6
	it5APVVBdcvQI=
X-Received: by 2002:a05:6214:428f:b0:923:eb8e:ac27 with SMTP id
 6a1803df08f44-92453389733mr41643716d6.39.1797523922802; Thu, 17 Dec 2026
 08:12:02 -0800 (PST)
Received: from 176938342045 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 08:12:01 -0800
From: Ackerley Tng <ackerleytng@google.com>
In-Reply-To: <ayPy3eSzEWcAfZCw@kernel.org>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
 <a970129a-57eb-4771-82d9-5089b0464b9a@kernel.org> <9c324260-0022-4d1a-9318-d430e118249d@linux.dev>
 <31673a10-a223-40c4-8800-fa4ffaca0741@kernel.org> <ayPy3eSzEWcAfZCw@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 08:12:01 -0800
X-Gm-Features: Aa3M54opDRC95X4m46Y5cQ1Nuqcy0vYuIrCiwbZRyFAjv-6gCADK-FxxbpGg9cU
Message-ID: <CAEvNRgF_rv2-bd2fQK7a+UP+fp60tqCOHFP=9E+KvkdKwD4wqQ@mail.gmail.com>
Subject: Re: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's cgroups
To: Mike Rapoport <rppt@kernel.org>, "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Hongfu Li <hongfu.li@linux.dev>, Gerd Hoffmann <kraxel@redhat.com>, 
	Vivek Kasireddy <vivek.kasireddy@intel.com>, Sumit Semwal <sumit.semwal@linaro.org>, 
	=?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, Kevin Tian <kevin.tian@intel.com>, 
	"Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
	Hugh Dickins <hughd@google.com>, Baolin Wang <baolin.wang@linux.alibaba.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Michal Hocko <mhocko@suse.com>, 
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, "Gregory Price (Meta)" <gourry@gourry.net>, 
	Dave Airlie <airlied@redhat.com>, dri-devel@lists.freedesktop.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org, 
	linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>, 
	Luca Boccassi <luca.boccassi@gmail.com>, jackyli@google.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 4wjyme54a9hbxgmqweyqco9r4kgixzge
X-Rspamd-Queue-Id: 92EFD40008
X-HE-Tag: 1797523924-659947
X-HE-Meta: U2FsdGVkX1+4iPzeXEvBMAb/VshB68By9H3vlI9jgW+MMl/OUOOU2Cv5HLTfRcCUFnoRUXv5A1XnN8DqZPkv4K8+epcFf8di2soOsdqsL7tnGQoWp0K1+YFE2bEulnNlUj601mAcPOzgbZ0qsMMelJ2aeqYOFsTqG3EDGUTYgna8b2M/0csdk2mWAIZgLzdIx1zJSXhmlRY1VzUeBENObPTblKPHYaPa7Xa2P7gSYTK+r4NbuBfBTDIEDsCjjOoLs3TOAwRJV6dKwa6mF/zDFgECwqFRItu+FsexGE3Zv4KNCVTj1SFE67c5D7xZ/L7iNvItq4p6sTMN60lAWZPI/DYa/G1SyqpfRO/sNVsGZf165fNO204NqjW6kQWHzJIk2ItQ+efQ34U2buGGGm9+fCMehBUpIP0vMvet9Pts81fILrWmG0nTFCqYDUjLf6cDNhWYnDhdFB3q826OwKBkVi/W3lAmVSM+hrUJuQnnQkh595c7d9Mc1Cpbp8Ab1aURQMr9U+zJwAod33mBjFuZjGo5haLK5o0mHzIFt1ZdMQ+MX7x0WjuPSgpZqtbHta9uPAYWp7cm3Gt6u6qvt8GJVKbBZQAbDE+OwBttnmpKeEvoggA9kajsPTF2WagOFQC5yKuy+F2uwUsEG+b6VtcdIRdmIT8MCGaJBhz+ufIUmYOPbGqk9GqlTa4y2J0lt4UB9xbl05YczAR4PIcqVkCFfEI7kopBfJ19D9jY5OZccL9urt0gV3b8W9286f4yiZ5FY6GcEO1gQoypbjJQL7ieGqT/eapPVxOdAmnuF9KtYMD3BqBdP5BADJj8jKLze9bZ3u4I/u6GuNKEovVr+Tbv6MBD1HU7hSg5N6gnzdKkAtOjuKrBfCk42C4P3z9mAe6G6+D1Ws/dcWeZA9W2ScuITFgKYP7InGNBhrKMPyUaCahlXPrgnqrILTSjEBUikOFRc//Q42AHqv9OhVKNQqy
 GJFKtTVY
 7NVmPJJ4ta9efUX1mgV9XLihOGInUo1brXYbOMJuZxodRpIyHo79HVOW6HUIFtpmko24iB/y/ODJc8vohqLmd7EIyGw9HHSA6ioxHkrKqf5ttRvetOqJ67e03I2qz59rz0nXqI2udh+0dbXYdH+RjV/I7mfu4PCFAX220E57O+IRe2PHdgEQjbhsdsO36PF0bXMFphn0026+xKAzRQH734lH0pQNSc9Xh6enQboCOdQ7vdhyYDFJaOMU9TS50pizgGQeoZYrqh+3LTz8S0Jg8EyXBrudmlQdek32sP+rYzkeGHkI+o8Xs4059u5ZDtkF1/p02wzwlOOXsTnidv6F8dfaFTF8wMC3t7Jgcd7AKww+B2rNY2rim8CZ1E94EfG6/RJCHf1xq+soXaZPzh7Dh8i5+WiVBDVA5OlpKzgl2nCKYKnWDp2rlj+oKAbu/vTeI5y3UoiEoTNJH7DHrJLJ2mza/C7/9hY28Q7cgvAIuKmxaIJ2JOuF9nzvs9aLTeR/C8Fujekoa/fK85uo3QOLUJSEHVJNToOmXVb5XYLuspl6FDFqysdSW+Daz/agOd6QKUMP4H/4LkVsRP0eF7ZWDMjlff4+8HQwJVnqvu414yepYFI6R323JQu7n79io1iMClgfBtx/OunMcORSpCdR+WfTPmA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Mike Rapoport <rppt@kernel.org> writes:

> On Thu, Dec 17, 2026 at 10:33:28AM +0100, David Hildenbrand (Arm) wrote:
>> On 12/17/26 09:36, Hongfu Li wrote:
>> >
>> > =E5=9C=A8 12/17/26 16:05, David Hildenbrand (Arm) =E5=86=99=E9=81=93:
>> >> On 12/15/26 11:29, Hongfu Li wrote:
>> >>> A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
>> >>> IOAS has no iommu_domain attached. An IOAS that only serves emulated=
-IOMMU
>> >>> devices, such as an mdev, has no such domain, so the first access ca=
n come
>> >>> from a kernel thread instead, for example vfio_dma_rw() in the i915 =
GVT-g
>> >>> worker.
>> >>>
>> >>> memfd_alloc_folio() then allocates the missing folios, and the huget=
lb
>> >>> reservation and folio charges resolve their target cgroups from
>> >>> current->mm. For a kernel thread current->mm is NULL, so the memcg c=
harge
>> >>> lands in root_mem_cgroup and the hugetlb cgroup charge in the worker=
's own
>> >>> hugetlb cgroup (usually root), instead of the mapping owner's cgroup=
s. A
>> >>> process confined to a hugetlb or memory cgroup can then bypass
>> >>> hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.
>> >>>
>> >>> The series makes the folio charges use the mm that owns the mapping:
>> >> Is that only a hugetlb problem or also an ordinary memfd->shmem probl=
em?
>> >
>> > It is also an ordinary shmem memfd problem. Patch 1 handles the hugetl=
b
>> > case, and patch 2 handles the shmem memfd case.
>>
>> Ah, I missed that piece, thanks.
>>
>> >
>> >> Charging to the owner is just like what we do during ordinary GUP, ri=
ght?
>> >
>> > Yes, charging to the owner is what ordinary GUP/faults do: when a
>> > fault or GUP faults in a page for an mm, the charge is resolved from t=
hat
>> > mm (vma->vm_mm / mm->owner), not from the task that triggers it.
>> >
>> > The memfd folios are populated without going through a VMA fault, so t=
he
>> > series uses the mapping owner's mm recorded in iopt_pages->source_mm:
>> > patch 1 passes it down for the hugetlb charge, and patch 2 sets the ac=
tive
>> > memcg to the memcg of its owner for the shmem charge.
>>
>> Ok, so the general idea of not charging the caller makes sense to me.
>>
>> ... but passing in an MM to memfd_pin_folios for charging purposes? That=
 looks a
>> bit odd to me. Why not pass in a memcg?
>>
>> But I also wonder: shouldn't we have a different mechanism to set/rememb=
er who
>> the memcg of a memfd is?
>
> It gets even more interested if memfd is sent with SCM_RIGHTS. The memcg
> charge remains behind which is an issue for systemd's fdstore AFAIU.
> Adding Luca as well.
>

+1 Google does have this issue too, in the context of guest_memfd (or
guest memory in general).

>> I have the faint recollection that this was raised before by Ackerley re=
garding
>> guest_memfd. Let me CC him if he remembers what I have in mind.
>>

Yes, thanks for reaching out! Jacky and I raised a subset of this
issue.

=3D=3D How we had this issue with guest_memfd

* guest_memfd is used for guest (VM) memory
* We want allocations to be charged to the guest's memcg instead of the
  VMM's memcg
* We initially did the allocations in thread configured with the guest
  memcg, only to find that it still gets charged to the thread group
  leader's memcg (in our case the VMM's memcg)
* Why: all threads share the same mm, filemap_get_folio() charges
  current->mm's memcg, which is the VMM's memcg

=3D=3D Why I think this issue exists

I agree with David, I think memfd_pin_folios()'s oddness begins with
mem_cgroup_charge(), which accepts mm instead of the memcg directly.

This nudges callers to make allocations in the entire thread group to go
to the thread leader's memcg. filemap_get_folio() also got nudged to do
charge to the thread leader's memcg. guest_memfd uses
filemap_get_folio() so gmem also charges the thread leader's memcg.

set_active_memcg() could be a workaround but that seems awkward.
(Looking at get_mem_cgroup_from_mm(), maybe the part that considers the
active memcg should be refactored out of get_mem_cgroup_from_mm().)

For shmem, is charging the thread leader and ignoring the configured
memcg a bug or feature? Now that shmem has already been charging the
thread leader, is changing that okay or is it a userspace breaking
change?

=3D=3D Sending fds is a problem for us too

We have exactly the issue wrt sent fds that Mike raised. Continuing the
scenario from above, we always want the guest to be charged for the
allocations even if the other process (a little like virtio-vsock),
touches the memory first.

I think for IOMMU_IOAS_MAP_FILE it is a bit more obvious that the file
being mapped by IOMMU_IOAS_MAP_FILE doesn't really belong to the
mapper. When the fd is sent, it isn't that clear to the kernel who the
owner is.

=3D=3D Fixing this...

I would prefer all fds (memfd, tmpfs, HugeTLB, guest_memfd, etc), to
have the same way to handle this charging.

Jacky (IIRC) had the idea of storing the memcg at fd creation time.

When this was discussed at the guest_memfd biweekly, David raised the
issue that if we were to track the memcg, there will be extra complexity
since coming from memcg offlining.

>> --
>> Cheers,
>>
>> David
>
> --
> Sincerely yours,
> Mike.

