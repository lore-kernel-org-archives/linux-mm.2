Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 74702606A329
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:32:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPGBjV9R
Received: by kanga.kvack.org (Postfix)
	id 8551E6B05CD; Wed,  2 Dec 2026 04:32:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8062A6B0643; Wed,  2 Dec 2026 04:32:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6CD2A6B0644; Wed,  2 Dec 2026 04:32:50 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4BDB66B05CD
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:32:50 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id C607E1A0222
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:32:49 +0000 (UTC)
X-FDA: 85498528458.27.FFECA4D
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	by imf05.hostedemail.com (Postfix) with ESMTP id E1CE9100007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:32:47 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sPGBjV9R;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796203968;
	b=y4hBF5dIUsxQ48nB6uQ2j2P28oxrMZRpTpulEs+ij6CqDhJytbkG88x6itgXXHWIWritoX
	6Rmf546D5nD08suOOVVedI0rQrC2u+ihpofLGVYCZbw9qvxmjGTmGkBdrZoomNbwlhMsMd
	v4O4x4C8SnS92haK9RYPAAOpmmSu7Wg=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796203968;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
	b=BQIj4GjWURHYYbWzuEUqE5/acWqis29Wm1yE3AnmVcKrV6bzKpFxa1WMqYDm3OWtSIeb5z
	B5RWOxU6v8koIDnxGOd3LmQEzrbisvgHfV+9BtEsG52Yq3+nbqDQ7UzuKZF4hDgEX4H0Zi
	WTn/7/wbJu1xDEgS179CZSyqtb2w0O0=
ARC-Authentication-Results: i=2;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=sPGBjV9R;
	arc=pass ("google.com:s=arc-20260327:i=1");
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf05.hostedemail.com: domain of jiangwenxiaomi@gmail.com designates 209.85.128.53 as permitted sender) smtp.mailfrom=jiangwenxiaomi@gmail.com
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso11540175e9.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 01:32:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796203966; cv=none;
        d=google.com; s=arc-20260327;
        b=gNUZh+FP/Us7s4Ech89NTrnLY58XWEsJL+/VidogInF/dQBp7NdWeqPgi2RE5SY7Qn
         wcx5gySW8w0v/LtYiveDuWJ41N2jzGCzQUBaiqI8z1tC9W8RmgdEy6x+7z2LWx+nViTY
         5/gJyseFS/DrNrndKX/hrrbqHMMVXW0QyEh+mCOnguu8xTXscmie7nIu7uWBKFq2es9B
         n1rWEKFXR8VnrfgCh8GsMPr4VmYNh9nwayd1Skh+sdmz0UY932qIObsW2Z/vTve5xy7q
         HHNQ6NUngKnSoHJ6t6FqjJY3GaK0wmdfHCV15Cc/R1JhSVCMMLGcvQgQDyZddlbdHUo2
         7Geg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
        fh=0oTumZvbBxYVqzVMHmAF/NiZCjnaL4Airge3j+2yxPg=;
        b=BDhrx9XIdUIlX3BWPxDt6anJJ6bw0TQBJXgcyLrCGtZBaulZD2sIlttqymlJNw9OP5
         U7219whslN3xXeau9wNkhy6LMYH5/PJOhhFsuiOEJYsjniu34pIThzw3sjDU75in71zd
         oFDHUJhyZP8ZR35a5/UBKWoN3tz4H9Q3b3d4n/m5NqB95OnpsGKkzInLtda9kzYN0p+v
         LV4DG7eSyQS/862Q26Pmlw5fs0VrnOHirudRc1An+C8jzfJ55bsQoHfy+nhY45foAI4K
         sdc/9I27Cz1WTg827Stbuwz5siv2ceB1GGdu0lD+9RrOF3LV8pW2BV4tljiHOcpYTej7
         2wUg==;
        darn=kvack.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796203966; x=1796808766; darn=kvack.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
        b=sPGBjV9RhHqaRY8kJ3a0CXhN6tLZ9psv0VWFWMlq2Sk9kWxu8rIRVriY3a1u58OGb5
         VOCbcBGtjg1bwF3566/DHWuuJry9YsPqUFswuQoxvxP9YuAwH2hLNL33mHFflNQJeQAC
         Tvo711HR3iTV2QIvXTFQm1lTaZYAD468rKloBD/yZ6nVq+WmoLbli87tMPC+UbHzY117
         IlaeVVUvaMwZsntJPaMcGqWDfnL/sHzALM11tgLvp3GRlRtkqT1btfwFQxDWV/X5/ZRZ
         MjzTZf6k+9lINbnPqI1MDTtg1AaUCEjr34Jg/CvLpBExFuPJwYhR5up4BXCra274S1kM
         95yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796203966; x=1796808766;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xr0CDEk+v3vDvvS3q5/uZu8Pi8gKrSdiPxxNXswZMgU=;
        b=k7PgW7s4+iwa4kzhSSFfqm2lmXVHAgYR74hyvXHDVE8ieeE/ZbtdfCnByBruJGE7Yw
         fsaRN0WcYvcrrYNnOOJImmCg6/aMPndtSFtxYz/WIJU8Q0nAQyK1CYm8VlRvQWHC5LpC
         p8RAoCCLX6UWO7Z/stBm/vYEEtITMGjyKDK0aflAfhFMtPPwfZcTB8ITiHlg4WZQGzIU
         h1MCxFEGZLMaBytAH8kJulKznFhzKnYgyKAqm8jTPuSNL0Vvkh9m8Fju9ZllRUGjltx/
         S7RN9AlGiGT6GcvpbQEFeOgajMUiWngHlwg/S2llZ2P4SSrDW3S9H0si12mDydXj3Y4Z
         yH+w==
X-Forwarded-Encrypted: i=1; AL+hErEIrLwF3wHQviUJmRoXLBBz1lqIias52qRtwtnQiQW3sz+P78XuH36PR9WnN+qkf9Mh0ywVzYBACQ==@kvack.org
X-Gm-Message-State: APuU4Z8rxy59mrCbsx2DNbIMXAxt9g1aYrd799MUSDOVD/g+BDr6sLzY
	luaCqqv+PCThnqw0UYADLu9ebSOrrCVD3sb2TIZ9kzRgFE19j8SCFT5M06aR6dmZ3ySaE4KBUAv
	2dGdMMe6YTVDJMo0SNLP0B8IlrIuq9+8=
X-Gm-Gg: AZFdTZcbb/jC0CgYRPL/VCpuAmnF4DADADbkdjY4zLHdwpmhv1HoR+3Ex0D4lCmI8tf
	IT2cTnUhVGqcSGd845BEn0eBq5sMTJPMVPaQqgUfgHNt+aW5vl6PgmOIqs7Z0ToWh/6h7B9giUf
	Rt+3s+z7p8HXXO4ClHBpjOIRxmG9XTxIyEt5uN6E7oYtHnBtjNdZ5MROgA8gJz0RfWr1J0nvlt7
	5lftIqJM4VZ3D1jHMsjJlVo4bdYtsoWWk7u9u1KMRWKKMk+8pNAZwCSHrEuqmxtOVdbBHNE380B
	nEqCyK/k6BeJLkxiVD6ESjp02LaYhniC7CqJ7TNz86syYfMTbl2jyQSA0141/QkYmgUfJNb/qe5
	Y+EtoDiRQNOq5YT4ocRs1cvdJuc+qRAZiTS1hF+LGk4S0K9uxiDeOzKy8BWU=
X-Received: by 2002:a05:600c:c4a2:b0:4a3:59c9:a744 with SMTP id
 5b1f17b1804b1-4bb88807d87mr796008335e9.7.1796203966261; Wed, 02 Dec 2026
 01:32:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261107134953.748622-1-jiangwenxiaomi@gmail.com>
 <20261107134953.748622-10-jiangwenxiaomi@gmail.com> <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
In-Reply-To: <949c3260-6740-4dfd-9ab7-b50c3f471497@kernel.org>
From: Wen Jiang <jiangwenxiaomi@gmail.com>
Date: Wed, 2 Dec 2026 17:32:35 +0800
X-Gm-Features: Aa3M54oYpvH9I9hCyRFUrr_iFPvS2VatmYkfmy1-pUd1sL6OBstrytuKA0jpZ-8
Message-ID: <CAHKocdEU6x7UKuQ7aSLLyFWAc=M65uDGYextPuRHwKYfk+VbyQ@mail.gmail.com>
Subject: Re: [PATCH v12 09/10] mm/vmalloc: map contiguous pages in batches for
 vmap() if possible
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: akpm@linux-foundation.org, catalin.marinas@arm.com, will@kernel.org, 
	urezki@gmail.com, linux-mm@kvack.org, baohua@kernel.org, dev.jain@arm.com, 
	ryan.roberts@arm.com, anshuman.khandual@arm.com, rppt@kernel.org, 
	leo.yan@arm.com, xueyuan.chen21@gmail.com, chleroy@kernel.org, 
	maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, ajd@linux.ibm.com, 
	jiangwen6@xiaomi.com, linux-arm-kernel@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Stat-Signature: qr5hmof45mp79bj8fxfak5rf1u7j66gg
X-Rspamd-Queue-Id: E1CE9100007
X-Rspam-User:
X-Rspamd-Server: rspam05
X-Spam-Status: No, score=-7.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796203967-599620
X-HE-Meta: U2FsdGVkX1+r0ZVVYd4cqnXBfmM3O5sE9AhPjb677U5ACxNwevMg/MLonLVYX3dAWXqCQETonssnEcxZN94CAQdRWJnXdnpPuWiA85KwiDVfUIE2isewdbEs9GmlNcXyhzUCdTU7H/rhYq4MRlBZGA3GEVS8mYJwllK7p1/gF5ShKoeS4c0Ekf2H4H5g3Zq4HhLHIrqOE6ep5grpanYqQNVm0si/UtdNQRGOVNG+gWSjge85QjRt/SDLECvj6cx6WFn+HjUdwvGTkNYOraE5GZPL/wdd8kPn05udDfIxsonYzt0ugZ321B/zWUTGueFFQDDQVoNtfloyFV6vZEB9O9HT4bm8F04MvE9how1du5Zg48LTZUCZBrQsVrk4NAdI2kk2nV1JuFqZ5zRLtrLhutJ0TWvto6shWXH5MJKExItjnmfV4hW5OJC+ZO3nuqNewFUQ3O+i4cg/KfC/CmDikGhnTR2y9IlvUvGuEl6hnIoAiKQPFXVMCspwwi6yRbHTvXBD41qwzrrLc31j9OCM1pXOVrA6iYs+6sMaa5FUK15HuRd6gLtxLty47oY8t7NLWNwVBN7j9u3DxMtLuLkDFJNUJ9MX42ydWovUJSOasud0MeZYnBDcAHrl9HSKYj7I0DwKfqJDhMSH/cl1Tr5AAwRYx/xIR7dFrr0/ruUq8Nyxa15n6KQFPDR0Z386DN+VslVqaESPyjGapptb7iaUjTKOcirsecf9NTM431HDI0pNl7675z2sLK5EHmSAu8pbkECH0byP7V1mD67grHOMicEM3YyvWMP3uu0BwkYxNyQf8L+1q7xPZM5Vhyg6o2vByD5UiRLJvDCZAQ+l5KrI5NP8vJhmsE2qNWo74yNscNeZdQvU96zOXqoW3AM/C138amNaUtEGbfqtDAmnh5zxZBaouQlg3fpTCZgmY555patS5NOHv1HafkOlfuwXDWCfMkRo6JYgLNqB/8AFJhE
 OC9eTaOv
 sH9j4LKPMhjDQucJTUxqwt7faTmN4+cH2hz7AZlWrspumQ8JiQM3FHKMKVeJ7zlpat3JLr+0J0IMZM+MQXWj/PsL8AUqcz6YfA2EwucFLBbXfbf6Jjf3p983FTiEdEgYMUHyJQgvxcNrmtbAMn//sG+JXPJO2g+uvrOLrO1fw5kh/MVIYi/peYWU8fdytMS1sl1GjzAtMw6EECzSuzfMKd3Xc+qH45yoi2h1X0W0Ie5j7DHPXg+h07xRC0Td1pQOgT1arKh5liTJ0KEZw1kPBaCIuQzGJHruUi8DA8L0DyNoSBjorCV5MrzZN0UTVgCImkxhW5DRlLF1LJ6kWaZBEGUgyHknoPQ9nYRw8ZFYRpBqc2jMjkKHugh3sxXDrQO0TTBQydgaLTUaeYuYyARk7v/+CCGXJah5OmS5YjfaOyNMlc07iG0Z52wwnJDez6tNKEoW+Bkv7OtYoFpzNxfA4q3kKksq9WnzcwAZWqsSy5c4i0ruD5XL4E3iFaGb5zT1Dk4nTUkjNm/OPfBJVe9YIuUWh6926ZHoh6W6TbqHq80zLZaRgWgR0rgACmD23c86c+25dW6cIgSMvgNGKj2+SMR87cFZjbziKrvPXqSob0XLcESrGnUKBkeuqfmsdPCcpQgTIHgCu1l3bTrFNpgKN8+j6P61rqrBkD2Wl9wDlkSCRBaEycvfJAIVNPcIDH9er2RCU4fZJUfTolFPfKDTBVrwBRafu/VqXEqYOLzw1WGIUEyJHsLJrFPNCvTD1XWeB+bPBOP4kdX6KQcceUbg/56DX91XDCwrU4MAM3CpVmIMK5U1p0g9BXHDcwzhM0J2LEB8e
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 2 Dec 2026 at 17:13, David Hildenbrand (Arm) <david@kernel.org> wro=
te:
>
> On 11/7/26 14:49, Wen Jiang wrote:
> > From: "Barry Song (Xiaomi)" <baohua@kernel.org>
> >
> > In many cases, the pages passed to vmap() may include high-order
> > pages. For example, the systemheap often allocates pages in descending
> > order: order 8, then 4, then 0. Currently, vmap() iterates over every
> > page individually=E2=80=94even pages inside a high-order block are hand=
led
> > one by one.
> >
> > This patch detects physically contiguous pages (regardless of whether
> > they are compound or non-compound) by scanning with
> > num_pages_contiguous(), and maps them as a single contiguous block
> > whenever possible. The mapping order is determined by taking the
> > minimum of the contiguous page count and the pfn alignment, allowing
> > graceful degradation when pfn alignment is less than the contiguous
> > range.
> >
> > Pages with the same page_shift are coalesced and mapped via
> > vmap_pages_range_noflush_walk() to avoid page table rewalk.
> >
> > As users typically allocate memory in descending orders (e.g.
> > 8 =E2=86=92 4 =E2=86=92 0), once an order-0 page is encountered, we sto=
p scanning
> > for contiguous pages since subsequent pages are likely order-0 as well.
> >
> > With large mappings, vmap_try_huge_pmd() may free an empty PTE table
> > left behind by an earlier vunmap() and install a PMD while vread_iter()
> > walks the same range without the mmap lock. Set VM_UNINITIALIZED on the
> > area until the mapping is complete, as __vmalloc_node_range_noprof()
> > already does, so that vread_iter() skips it.
> >
> > Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>
> > Co-developed-by: Dev Jain <dev.jain@arm.com>
> > Signed-off-by: Dev Jain <dev.jain@arm.com>
> > Signed-off-by: Wen Jiang <jiangwen6@xiaomi.com>
> > Tested-by: Xueyuan Chen <xueyuan.chen21@gmail.com>
> > Tested-by: Leo Yan <leo.yan@arm.com>
> > Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
> > ---
>
> Apparently this thing here fixes an issue:
>
> When CONFIG_PROC_FS and CONFIG_NUMA are enabled, a race between vmap()
> called with VM_MAP_PUT_PAGES and a concurrent /proc/vmallocinfo read can
> cause a NULL pointer dereference in show_numa_info():
> CPU 0                               CPU 1 (/proc/vmallocinfo)
> -----                               -------------------------
> vmap(..., VM_MAP_PUT_PAGES, ...)
>   area =3D get_vm_area_caller(...)
>     alloc_vmap_area()
>       // publishes va->vm into
>       // vn->busy.head without
>       // VM_UNINITIALIZED
>   vmap_pages_range_batched(...)
>   area->pages =3D pages;
>   area->nr_pages =3D count;
>                                     show_busy_info()
>                                       spin_lock(&vn->busy.lock);
>                                       // v->flags lacks VM_UNINITIALIZED
>                                       smp_rmb();
>                                       show_numa_info(m, v, counters)
>                                         for (i =3D 0; i < v->nr_pages; ..=
.)
>                                           v->pages[i] // NULL dereference
> In vmap(), get_vm_area_caller() allocates a zero-initialized vm_struct
> without setting VM_UNINITIALIZED in area->flags and links it into
> vn->busy.head via alloc_vmap_area(). When VM_MAP_PUT_PAGES is set, vmap()
> subsequently assigns area->pages and area->nr_pages without holding
> vn->busy.lock, without using VM_UNINITIALIZED and
> clear_vm_uninitialized_flag(), and without a write memory barrier orderin=
g
> the two stores. When show_busy_info() concurrently traverses vn->busy.hea=
d
> under vn->busy.lock, it sees VM_UNINITIALIZED clear on v->flags and invok=
es
> show_numa_info(). Because the stores to area->pages and area->nr_pages ar=
e
> unserialized and unordered, compiler or CPU reordering allows
> show_numa_info() to observe a non-zero v->nr_pages while v->pages is stil=
l
> NULL, crashing the kernel when dereferencing v->pages[i].
>
> --
> Cheers,
>
> David

Hi David,

Thanks, the analysis is right. This patch sets VM_UNINITIALIZED on the
area until the mapping is complete, so show_busy_info() skips it the
same way vread_iter() does, and clear_vm_uninitialized_flag() orders
the stores to area->pages and area->nr_pages before the flag is
cleared. So this race is covered as well.

Thanks,
Wen

