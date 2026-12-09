Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6B874606A335
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 10:20:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SHAJD28C
Received: by kanga.kvack.org (Postfix)
	id 861896B05B0; Wed,  9 Dec 2026 05:20:08 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 838916B05B3; Wed,  9 Dec 2026 05:20:08 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7279D6B05B4; Wed,  9 Dec 2026 05:20:08 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 510046B05B0
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:20:08 -0500 (EST)
Received: from smtpin29.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 49408120347
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:20:07 +0000 (UTC)
X-FDA: 85524049254.29.885C203
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	by imf17.hostedemail.com (Postfix) with ESMTP id 641BB4000F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:20:05 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SHAJD28C;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.49 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796811605;
	b=onQKZGs8djGeS87LCbCK0WTVT75ib2rCEydGPaGzI+fUYZf0kfdXQRTRdiWWm5Z1Bpk6zG
	XrmsGq4Q5pFBNLbr2tOsc8Ud7dSTiN4af7THMq0oc5z6ix29vNY4LHA6t2ZnEuUnrgsU1+
	AoxCtZuj0tb9d+ve/Z/citBVwOANx9Y=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796811605;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KqBrV1C8+2yjDS5YBAIsPKrDFsi7F1ivNKcLo0TEBDg=;
	b=SG6TfSoWyycSLAUCjKHsrYHjpudhT2MmowmSZZhfgbbfaQiYbkv5sqlVPTCDl1c1YRDVBg
	po36cJv4XYEy2XjWGkqdQhz0eVoaJPvaW6KO9YMBxHk3mCBRN+WsfwJUreUzyho76b8rf5
	hxcBqO9Dmz6AL+I7m+iCLOfPBfjcdEs=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=SHAJD28C;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf17.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.49 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso936619a12.1
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 02:20:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811604; x=1797416404; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KqBrV1C8+2yjDS5YBAIsPKrDFsi7F1ivNKcLo0TEBDg=;
        b=SHAJD28C6sY9f+w3HIGZmndsk2wWPcC4GRRuPKDob8U3amS7d9qFwu4yYvhX8f0hvm
         PuU2ag4TLkC/xQrl/1K32bRHomsxC+gzRgH/yfmBo2V5XwI3pnDUVNSbZs/RNuNlfydv
         k+F8UNhx28GxpHkn05TU7qUq18I5d6e3qrAbF6R897lebA4y1mVCVqWU/Ce30BX6nYwe
         i6X5EBQ1Fia21lLoI1OggSgSalORoglF+Ii9bE1LQZcSln0VIklMHrBWewdofopPPxJ9
         twbuFZ9bbma5NISnR8sePDVYpLRSgeXUor5qY30X3EE88faOTI4dxw3LLyUy3A7ZdAEY
         pxrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811604; x=1797416404;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KqBrV1C8+2yjDS5YBAIsPKrDFsi7F1ivNKcLo0TEBDg=;
        b=yFoAVAu0iuWPKE58Yg0zyoxSsuOh16XASdWfEFp+SIOXmDyYzR88f6e71hQ0IKIkZT
         UDJGoIwcBT19lJZ7Ie482eZRwzp+McrZetB1Oipcm/OQXLFvxGc1QW8T5Mlz0cB2cY2u
         cSJ7uxA2HNBzKN0atftsWQSyFZTjPw1L8iR+iy0jwdpN+DTOIF9EksV/0SuLHgrSFsY2
         ffgV6+84zJdMyjLFwNFiTUxf8h8FTsoEqAeK4uwd/a1Gsqw6bYKGEeSS7btyVi1TzGgR
         X0iYVXTZo+J9koCH22Yp95ptkXZO8OQh2mf0OSVn9Ecp4tdUiMRds4v5apz7c/noLjlY
         fZ9A==
X-Forwarded-Encrypted: i=1; AL+hErHv4g0XQiVVBYwuGTEcmll9DjkDNt6/vnyvL8mU3hNoyZEPMTCZpW7etkKGL+q+VSRVIlGfM2r5PQ==@kvack.org
X-Gm-Message-State: AB4q+uH8AmJxxEFIdfLQY/ccttL5CjERlkyDPxaUHv93r5Dhcwe66yxQ
	yoF62ZPraCkOarfFWJAg9jrmStbSODLvTb6BTQqxKkGlrms9aE1U7KwG
X-Gm-Gg: AZFdTZe3jLIAi9DBClwPotqxvrA05bCir8CBzm/lK74zC/6JhV123IzckAtHHeaVjCh
	n0FF9X9F4uEKxNiTFkKwD4c+dI8fqJ2Mp8Cq+LZRf94zCjyzwJ0fXapC3cDB91+HRIJiyTmruBT
	QqUrTP3Guhu4W4axnGl4WafdRXiMySoQuNvM52Njzlt5Szd9Cg250uEa02ELEeDdzl8rGGTIOw5
	X8E9E4Au55noZcP+B5ogEU5E7n+MfDjD9hs3xnd1A2B+rZPxQF0SBj/UJEwU7WOFRxy9SjLXj+k
	U6zGbme9R73xGVV6fsARMEiBqqBf7q1SJj8FleIdCoPHBPMGqAPSzkpC5U2pWzIfERnnu+Pkred
	F4JlNQ1uH8RRogVJcY6mWFWBY+kvSXTZcQNtWBaxI7uCLPPZouLSi+KGE1QX8tETHex0arB+XhV
	BqrnFS27Hl3z2yr8e0udL30lmO5CaStXrBOxPk5SOzCMXwJl30IWxzIgpYq8M+Ph6bQf/l2BofY
	sCC2tI2dxaRfaZaJBxcQed6gFWPMMeTGvBwkM3PoP+wruiln6didMcaTI+2rS/NWuv0RZ5Exr08
	4EsARbwveMtMhg==
X-Received: by 2002:a17:906:5184:10b0:c50:f0fe:438a with SMTP id a640c23a62f3a-c55960f5b99mr164005066b.8.1796811603541;
        Wed, 09 Dec 2026 02:20:03 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559c30b688sm44204866b.78.2026.12.09.02.20.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:20:03 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Wed, 9 Dec 2026 11:20:00 +0100
To: Hao Ge <hao.ge@linux.dev>
Cc: Suren Baghdasaryan <surenb@google.com>,
	Uladzislau Rezki <urezki@gmail.com>, Dev Jain <dev.jain@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"David Hildenbrand (Arm)" <david@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Potapenko <glider@google.com>,
	Marco Elver <elver@google.com>, Dmitry Vyukov <dvyukov@google.com>,
	Dennis Zhou <dennis@kernel.org>, Tejun Heo <tj@kernel.org>,
	Christoph Lameter <cl@gentwo.org>, linuxppc-dev@lists.ozlabs.org,
	kasan-dev@googlegroups.com, linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v6 03/10] mm/vmalloc: fix a typo in the
 __vunmap_range_noflush() comment
Message-ID: <axkrUIjwIelxPTPa@milan>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-4-hao.ge@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203092728.157806-4-hao.ge@linux.dev>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 641BB4000F
X-Stat-Signature: 6oaeq8hn5oytf3q8wxghnzetgjpjia41
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796811605-227467
X-HE-Meta: U2FsdGVkX18gLbikJZH+C+zeB5SXkmbWaWkCdy0IZvUB3QdB4svAY9hUK9qwWpYon1XtGNEpVsdDwT0/e27I4PHzjVlBQWYiXCZXCmvU/WvGlPgx13ChP8dfCPBMOYPOYfn9bRZUhR31Y80yYCs8wwMVV5NnjUygDXjAMkb98um8tqK6eqQlCghDFp8/xga+7gIINZ8gIvItsSt1Zsczwk8jAYJDruOPgVGSUAGJ1BVpK8ZQgyNPI76hZb3bU/L+DcEaVxB71CGKxGKv+jOfEd6jr7/67qCtup2Vd+ex7R67bQhS8dF6UDjlKv3oEbmQOo2KL9jj69VHnczZtPc9cxDZeSKDNooJs0SrrlMA9af4/fyYhRk1QeSPr9/Anh5fin7Xg+KpHF3wtKXuteasBerNhz0hrLacYxhp6zhPSqsV0b+Acl6PiJ7+CDGJ/29Yz9+QLw6taGQpv4n1ka66W3x76BaYdXQFMoQGS4hgSPlAkUFrrNF+9mo5GnwBy20Mw4PxQuLPaFzMZd7aO6vEqMqrQvYYeK5pTN9pbYopDruI2ZE1AuzOUxouIijwX762D6ksmZh7Nxo7bEN0L/HQrzpoV/bUAMBgS3796qT2fWxih5aLr0SUMVfSTheftx0dLGjWz34V9bTSU6XwTIwGvGso24MgtAoaDkogyc+GDcqVqV6RCMkSAXmijtmr9Rycl8qngPvS4KpoxwPLbmqpxH4XWAqL2lHXb80ci87dMPFK7rg5eVxuHUOvU3Zv4cED2kYxntaZDnnK5dsoodFL/sxrk9AJwqtm6A/ugWcRAfNFZPdJkI5eJ+7XKiHjZJ4fCeF1v2I9555BEk3pJvh8fnHHO1YTuiHfYg3wInYNZi6s1tf6Gsj7XrRr6w9MPXzNAKkAa1aCT9WFnop48/vSs4vjjGmqgTqAwFjpw2/Hn8V6OXbBnvVFdSOlLyyYXiHciRdeGY+pU/yK0bfTw9+
 FFng7B5C
 O/+9R2s4gGPa+4u70m6oMWNr5OcnlFWqYpKeAMV8T4/D3TM//nRIMs1Bq/qK/fxzqKAU3SvknJsd3zPDYw0uEz8bIG8Nld3Lxam69bKL+nO2uQuPPDvGl4F6QK9gomaT5QkRsXMphu0aYYoIuj+kAxVuMnFXVwhm9UqQ4Dhy96eRfC6X1gAnHcHoh0ouBEO+kV89NBvbzNVyE0diAvkrSkKa0v8uBsJOejVteZ4+7Fntl3MHPWVSNpwZ1hEB9DmFxZQafKxzCdYnY1Ol7M7/WvPhxc4MVHgDzxfhvVEunY8xL6WZULCXNMwr0XWAMv+itTFRC3TX34KJD7Bq14C8RXm/g/jUy8/sxV1bOypxJfJrKHhSd2b0DZKv+GPCf/c49mTmBUObuPy8ZqtEVi8245ZJPf45w+2zJeDqvkQLwBH71+rEnCVXfhWK+U1eY6Yfxyup914AFlHrQ/tL8pZGWl33Zu5xImU5IALjQ+0u/qyyaUHTsI+wJihqKt/tYMmuG7NJCl7FC5wZb93fpoAR+G3uohOL2sjzTOV0BkY+8bxBlHRwt+j/fUgQxVOlo+spoz5DqxTcKjjfmCZVL6ykQZnC28610P2R02R+ZOb2dDYPsHN+8eGAhjbhf/LUVCaR/xzTpQ8+z3b4jBzNZ8Wibf8OutpzjcrEdGlt7701PHRDOgHHAOFI4qw652ETjRi3kEJwp5N8pUBJgfbJ9wcmxOjTvg64K6nyWd3ihXf2qnfCBglZpzPmjkOt1m1q/0b/hcCfgkucMxn81Cs81WgNmhrOZDHaRjR2IwaHEJ1nyxe1g8Xi6ncOy/xoeQVbkQnbavmKtujjTppZhklA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:27:21PM +0800, Hao Ge wrote:
> The comment asks the caller to call flush_cache_vmap() before calling
> this function. flush_cache_vunmap() is meant here, the old comment that
> commit 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range") replaced
> said flush_cache_vunmap(), and Documentation/core-api/cachetlb.rst and
> vunmap_range() both use flush_cache_vunmap() before the page tables are
> torn down.
> 
> Fixes: 4ad0ae8c64ac ("mm/vmalloc: remove unmap_kernel_range")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> ---
>  mm/vmalloc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index 1fe81a7e617b..1580b2c72727 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -506,7 +506,7 @@ static void vunmap_p4d_range(pgd_t *pgd, unsigned long addr, unsigned long end,
>   * vunmap_range_noflush is similar to vunmap_range, but does not
>   * flush caches or TLBs.
>   *
> - * The caller is responsible for calling flush_cache_vmap() before calling
> + * The caller is responsible for calling flush_cache_vunmap() before calling
>   * this function, and flush_tlb_kernel_range after it has returned
>   * successfully (and before the addresses are expected to cause a page fault
>   * or be re-mapped for something else, if TLB flushes are being delayed or
> -- 
> 2.25.1
> 
LGTM:

Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

But Fixes tag looks odd.

--
Uladzislau Rezki

