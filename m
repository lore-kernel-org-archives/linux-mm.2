Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 075D1606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 14:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E1uCn77f
Received: by kanga.kvack.org (Postfix)
	id 01AA16B05B4; Sun,  6 Dec 2026 09:48:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id F0D446B05B5; Sun,  6 Dec 2026 09:48:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E23EB6B05B6; Sun,  6 Dec 2026 09:48:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6520F6B05B4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 09:48:57 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AEF09807C7
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:48:56 +0000 (UTC)
X-FDA: 85513840272.28.5CF0E98
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	by imf13.hostedemail.com (Postfix) with ESMTP id D45BB2000F
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 14:48:54 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=E1uCn77f;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.54 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796568534;
	b=aJcdu2zzUOA9+e+fSygfRsuBJxlI15wBf/8Atp2JbveE2bx0Zn+byjyYK+MtqYgkjMr6W0
	B8BgWM2cbsv8m2sxjnSYfU8mrinvr/ELrsHndXgFYtocVuvQ253qLawu5WgNHorNyNO4o8
	COCqOc4eU7gxVUKmr0n0QdipzC2j264=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796568534;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=v0SwwSD63nG+kpFHlGeCk9la8mbXXADrJ/91MvFkfjM=;
	b=QDDxPKsCQBjz00jMafCfY2Bi9o8v7pEOCJdgyTAadj/v1Ws3x0YzDwIuXJdrpiQoAsBK5D
	dUEIWe9e1Uxe7NQc6zrb+R/9hk9+mMWKmSK+9RfzSRAWyUKvVYNVi7a5Ucg2YnJvXedpFs
	fGFHooj6xozL6ixw6ijtSMsjCZW3g68=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=E1uCn77f;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf13.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.54 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5198302d38so413326566b.0
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 06:48:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796568533; x=1797173333; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v0SwwSD63nG+kpFHlGeCk9la8mbXXADrJ/91MvFkfjM=;
        b=E1uCn77fv0iQkUMSIX85ZTKlcyb8T85+N8h9aqstFsDA8dCdlGCIWAnvoveWIsb+l1
         jTpAiddAGnKN1gbk15JQgxgsVqIEjKHcxKI6dmOxf+NktJBCtry/BW79nUvDcLZg8s05
         U36+1ABbDjCJ1UJtaOL1vRMfvqrf1n8h0Ekf5CUIH0DpyNbd2dxAyLQwQTOYS58ufQ+0
         qEFMRfvv+g93LIxfnGN5ryZcdtjUKJ6ST06aa9Gnv1Pfbw3YJTMDfIwmtLMugA34LFWC
         HFxJSA957ltfZoWnjnSAgjKBDqKiCW7uXQP4pwUoXU4LShWZCPXsi5jfoFvWc2EkJPha
         mcOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796568533; x=1797173333;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0SwwSD63nG+kpFHlGeCk9la8mbXXADrJ/91MvFkfjM=;
        b=fDr0o+7HIIrX45RzwIpm2peSG4dZQLVpeI+iKjpmq7EH0ZclRpfSsHM2Yd2LBeTR+u
         d7o9t2mqMGYsaJicOHEyzPlFuSf28J2KwYRg5GCoGeQYRyULsxI2Rs1wGtY8c1FDK0kN
         ucciNYEVVxW6KsSyXamozuI/dicbVqh+f0gDgHqG83Z5bI8AlU9bmD0d0ufp1O0g869H
         isLL077rNTjySWyjpx5xw8zP/pv8iArKAjTiY2Ci8QbB01/x/8zN01ykRR7pTzOiWm8Q
         0sfuD9dc+bQ6MFy4jN8NaKW8Kvom20VtDW+S+aW6J9t0Bk1qCrfr+TlvF+6CcDZWOUJE
         yniA==
X-Forwarded-Encrypted: i=1; AL+hErE9FDb9Wj1RcIXndnqGNBsnJ7v7yvD8NBIaR1bByPmRGrAzuYd0BuZhXYbCWH+9QJ/5aFsir1eshQ==@kvack.org
X-Gm-Message-State: APuU4Z8cKEGIh8FZB8Fc0F4Z7y9zk9aVNokQQDW8wNV05koSyHH7fNpj
	R1OS52rKS9GNTiRpgtv3e/8BX4vWRVPigcZC8LbTQwI3mgXkYAb7xskG
X-Gm-Gg: AZFdTZcpTqOsxMO65b06fh459malMHhCtJ4u+y5CRwUSTt1REN7L5W5I1mkJmphntSU
	oEqvUK0xVUy82b9RieFXuQHAA3OMra56vc18/aLoAr6O6SE9blyD1ECHlKkHsv1zob7XVgb8vbD
	SPV3WSuT1W7qitct2y+KqA3fIzRAMf/hCiQDR1KZVp+2PNymHeeRKHzwBFsnPCbd1kAH2dZdnVG
	1fGa2ur75ZKLJeAPstHbMft3q6SZUEqOUurvfZzknQd5ir3Vut/6K+1x+bB7xyS/ClYiFsvczvy
	yQrp55BAOrQHmQnXuw3ZQwwhq22A9EFSLRhCkw/uZ+rn40PeBTjkynsfAyDVIc09YtSXinb4m57
	hY11Fh6UG/otSxMmkd9KxLbfL2ZgTRUPcQ/f8PPK2luCZa2vFtALXiV4xz3BaHMPIsMW5cDmXXO
	PlMY9F3nbISK8rELZKtt4n7d5mMvdxUoV36SaO30bSPEvIs+jMIQHota9pjUXFAZiDUVngkKNUz
	dpvYYtVZGDgRQC9N4t2EfyZTQHClS/SdYAB8jm7PILCbw4neE56HLQJxC90RuFYprFp
X-Received: by 2002:a17:907:73c6:b0:c51:fd79:890c with SMTP id a640c23a62f3a-c52620020e9mr465694766b.5.1796568533438;
        Sun, 06 Dec 2026 06:48:53 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b9289sm337785766b.10.2026.12.06.06.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 06:48:52 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Sun, 6 Dec 2026 15:48:50 +0100
To: hu.shengming@zte.com.cn
Cc: akpm@linux-foundation.org, urezki@gmail.com, linux-mm@kvack.org,
	baoquan.he@linux.dev, zhang.run@zte.com.cn
Subject: Re: [PATCH] mm/vmalloc: skip clearing page array in vfree()
Message-ID: <axV10ioMMM-fvQME@milan>
References: <20261203165513646NPjqNhu4nc7m3b7zg9wRc@zte.com.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203165513646NPjqNhu4nc7m3b7zg9wRc@zte.com.cn>
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: ufeqrdpnywbfbt5s97krwkxk9ztqxk7f
X-Rspamd-Queue-Id: D45BB2000F
X-HE-Tag: 1796568534-991660
X-HE-Meta: U2FsdGVkX19l4+0BIXIb4MFJFP5lE3exjw1WVPhX4ORtFhy546Ou1ZHH/c49o/TAwOVam6/0Hr8G4BHY8bRddJapw8+6O4ghiCOxooyap5K0b1mRBKWT82T6LWjEduQcWzgvHn78xVCswbn4YcvOW1tuwpUfnsKx3ZnUBN34yw3niWnerV7NqvjwOFXFqaNHtJQcUseG7wy/GFvc5vXDq9UmkRYMGVQfW93ZvnGyhSvIs7Mw0mucCkaFEa+lvtDFRPc79mZXFCnbcEAuloMmWrUfOTiNJ/oMh7igjjoY29JLEQ+lU7c0ia6dOqzRHV/GP8XCEPbWFVyP/iZCzz8P9mYZY4KIvzr6H676chyE+AeNlg2OoyXNudWtB52jByUEMBUNkDe+fKAxk4cdhpRDKM+3d1Fu5nvfON5CEnAd7GYOm/Y4g0QiWHDW0XbGF8g0Mez5BKVjOZNOIis4F6BFVxvritvg2khDmDYlcgyzo9JMa6Uyl7wo6kw79oQEQs0BNO+zw9rSuf75kObuAHvLEMrqQEVABF39//vawZveB6UJ7jWbx52DBpQtYvctRO2+H8WKKGspGQ8WTOZCQoRUX6jZ1AfxPOVH+EX8Uh8kM4OKBFj6UItasz0B3WIS4qdBMXxF//N/kSqlmtcSQozRm3sow474zWIU82pVoNVmtop/AQkDgd1665sIgyyy2k/yTgcrsk1K+lHgV1WYnzOPGEqAY/OaXjyJ6z3/9MV1C4VXNWN6gkWWmky0cFBEP3Mwsdun/1Hu5cu70lYgrefj9VSloSjaBzBEye0fWaDkcTceoLZqSRl8SyXe3E9yRPmkkYL4ISATCdQhz8ZWNaDbQwjucmNXkcTBT8uHzUk0lXiGbtzU4fEEcKxp6FzHiEuJGpoAGweBbCxcrU2Sqd++qJIh0CK1E/hQFUeryNgmNKCySTmIzkUtUyBlLVt2rBWahiq358ohtU3Gtgt3Kzp
 oiLAXFnd
 t9GLdBKjI8spl0bksPs8rZN8wrcE8Ia0x8AwovvUImpTOGTznCj7L3F17k/XhTAx1U9gZ6dvsD6EyiIRPmVWi7COJg6ZfQLjR2kSBKlTqFlh65s2+7mzuLeLsPAPeiz/KSvG72+djDO0Ojcxmal/wBCRebQ98u6axS6N63I6GND1UjM2d4OtuIzl1SK19BPrh1LGHQK0JvPDnTA0IwuFIAv511PSYEBpnZ5YJrtrZvaCWwC9AHrAM0PKHxPNOP4q0SpjTBqGoJiAGZx4bwAToV4T0tfeApWw0x+dS1ZKPB36mVtIVEG8WvKXnzV40/Q2GcylpRcek+Cspw4KTa2DPrIRf8kUXOMzAqUomrmRMkWqizgNYdHoGF3v2ls2bLQhJ55KDviLU0OcChv7NHA0qOBoXuuGyN8QKPYMh7KXTf5y2geYfI0FtXHrkbzb0PRGEQxhwcevt49ygF7oqjqK7ijh6mf0jU6ayUzv6sV6+o0eXeT36zZWMj4VjP6wItIw8aTlKVPkKfcLvQ5mWi3zhU+7xjrwWcLVM/fslrkYWru3H60OMFfpxfz78HKrDqM5pxYAB0zXdmmt7eUVTQCilPmS4Kcge1Ivgv30iDhNAGGF+mBavNw11Tv6f1Gd7HDTcIhtAusiXJAuB/4+ZBbsDj7AjxrF7vjQmkAYFTnICOSc3iwsKQBGzRVk/vufcqU3TJi+7Hi0tRjtaz8McO3Wn/pLYuuA2YBvsgyowNQhg3R8rLOZcivGspsVR1mL9PgiI3pQvwJug+CwLgcRIZ9hSBj26/pgS/3gWa1z2+InOfOIFwgV3Fz94cB5qqQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:55:13PM +0800, hu.shengming@zte.com.cn wrote:
> From: Shengming Hu <hu.shengming@zte.com.cn>
> 
> vm_area_free_pages() clears freed entries in vm->pages[].
> This is needed by vrealloc() shrink, which retains the array,
> but not by vfree(), which immediately releases it with kvfree().
> 
> Add a clear_pages parameter to skip clearing when the page
> array will be freed. Pass false from vfree() and true
> from vrealloc() shrink.
> 
> On a 64-bit system with 4 KiB pages, this avoids 2 MiB of
> unnecessary writes when freeing a 1 GiB vmalloc allocation.
> 
> Note that Baoquan He's ongoing VM_SPARSE series adds new
> callers of this helper. These callers should pass true
> to preserve the existing clearing behavior.
> 
> Link: https://lore-kernel.gnuweeb.org/linux-mm/20261129150755.191662-1-baoquan.he@linux.dev/
> 
> Signed-off-by: Shengming Hu <hu.shengming@zte.com.cn>
> ---
>  mm/vmalloc.c | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index 320e981188c9..fa402bd38879 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -3541,14 +3541,15 @@ void vfree_atomic(const void *addr)
>   * @vm: the vm_struct containing the pages
>   * @start_idx: first page index to free (inclusive)
>   * @end_idx: last page index to free (exclusive)
> + * @clear_pages: whether to clear freed vm->pages[] entries
>   *
>   * Free pages [start_idx, end_idx) updating NR_VMALLOC stat accounting.
> - * Freed vm->pages[] entries are set to NULL.
> + * If @clear_pages is true, freed vm->pages[] entries are set to NULL.
>   * Caller is responsible for unmapping (vunmap_range) and KASAN
>   * poisoning before calling this.
>   */
>  static void vm_area_free_pages(struct vm_struct *vm, unsigned long start_idx,
> -			       unsigned long end_idx)
> +			       unsigned long end_idx, bool clear_pages)
>  {
>  	unsigned long i;
> 
> @@ -3558,8 +3559,10 @@ static void vm_area_free_pages(struct vm_struct *vm, unsigned long start_idx,
>  	}
>  	free_pages_bulk(vm->pages + start_idx, end_idx - start_idx);
> 
> -	for (i = start_idx; i < end_idx; i++)
> -		vm->pages[i] = NULL;
> +	if (clear_pages) {
> +		for (i = start_idx; i < end_idx; i++)
> +			vm->pages[i] = NULL;
> +	}
>  }
>
IMO, it is not worth to introduce the flag in order to control
clean-ups. If you free 1GB of vmalloc allocation, bypassing a
clean up probably would not gain much.

And it looks like you already tested this where the delta is
small.

--
Uladzislau Rezki

