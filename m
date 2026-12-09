Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D7D70606A31D
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 10:23:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EmFV40uC
Received: by kanga.kvack.org (Postfix)
	id E831D6B05B1; Wed,  9 Dec 2026 05:23:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E5A8B6B05B2; Wed,  9 Dec 2026 05:23:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D6FC66B05B4; Wed,  9 Dec 2026 05:23:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id A7C0B6B05B1
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 05:23:18 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 460C4A7BD2
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:23:18 +0000 (UTC)
X-FDA: 85524057276.04.F6CC4E6
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	by imf19.hostedemail.com (Postfix) with ESMTP id 697991A001A
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 10:23:16 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EmFV40uC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.44 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796811796;
	b=HorignGYxeEgLXQZTBqMo2GHGrDVUCMM/Bonb0rr/j4TOz3dWIvf3R79OsR7/sEC1UUeXV
	/s10EzpuqyOrXT5NXue1sCOwfZn9e36njgnqn3ImJ97uAAlsr7NpOEIBpIJ0lRs7IQCWF+
	ac9j+yLhpOMVWQSZwOPb+jILIWr63s8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796811796;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jEf71iT1XX5iFlF5WXp6x1cJF2yGkid9NcyH7TVBGQ4=;
	b=X9HSNbYrGYw2GUmwepQiFlG3qWbMECFr8lixtZ8OQZB4gNKbYyFdz3e64atbxeV0Uk2GpW
	zg0Vlo76nmegdxsuiPDhi0lQp6/9X059PrxJGdMJYBkvTPddLHV6oTugBqJGsVrdqOMfSi
	fdmAQ3BLKXxoezeFAhfHFWJWqbeTtIY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=EmFV40uC;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf19.hostedemail.com: domain of urezki@gmail.com designates 209.85.218.44 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c5552751333so103141066b.3
        for <linux-mm@kvack.org>; Wed, 09 Dec 2026 02:23:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796811795; x=1797416595; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jEf71iT1XX5iFlF5WXp6x1cJF2yGkid9NcyH7TVBGQ4=;
        b=EmFV40uC3z54Za65/n9YAggSCaL9uIxNsfJJQZyTGVJxSaqUlon2m28Hjvj1wsMHRp
         EXumFmeGIUcXogJiGAv1Lf33nPIQyEBleYnM7aH5CcEpg8MZJ9LGj2G3jeIZ8O+dKqlS
         IpjMyqQa71FChuAX6jgBnkS5cMCcqFl4ZJiCKhRZ8rzZVbLPvtyfSoxNWRWZtRr9zdpI
         vensAEBYbAi92R18TAlzW99fNuF3jH/Ksj1/CSf8fAzOnX2yYBzEtq8blgjiB/IvihXY
         K8xAQ6dOT3BJMDI5OIAPkqu/QP6dMcYpy16BunBsZXpfu62AAMyUBN/Y2H2HExkoookF
         5E9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796811795; x=1797416595;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jEf71iT1XX5iFlF5WXp6x1cJF2yGkid9NcyH7TVBGQ4=;
        b=S7LyDp8a4M+NlS/7C+5mwBdPtGNQ23ydrQD/YbfmOrkkzi1D3mxSZAY3mYYSYZNxXb
         V29wdCCQaThSdBQcAYoGiWY6e+Mu8paduLDqlaqeRMmdEv/bGEgiBVkb4KDSILu01qv6
         gIiCpgXMmPgDEq7kGAAX3wcOvU9dwM5MUJTQOZTYxpeR7lFhMBs8a90872Jn6ZEUNVKG
         EhOaefjmaakJFpd71D7MbW4LPUk4bGxECnii+4/oBx2nHeI1Vie9hqIteroowuCklhSN
         cX2dUQzxv5sZFiWsEKHIR2U31cwQFXdne9LE7j8Qyq/3WTrle//cQAWEWUejGu1MB8fX
         l+0w==
X-Forwarded-Encrypted: i=1; AL+hErF/MUUOYkSC/Bp1JPNCoL8TbweAkUXSUQ1a0yKFWnREvbO2f9Fa4lNvaW/3eGexgy+pWJlmUHvk3w==@kvack.org
X-Gm-Message-State: AB4q+uFUb/c8ngQP7ZrJeO0S/GTOdQeV/iF9T+xloKxKfirsNenUQBRV
	EAJ0FDmjFNloWFMF3385Cg1KOuVmJlqZuS7WRdlOvweiZNBJtw7Bdl/R
X-Gm-Gg: AZFdTZd46Hnz1CfIMai/2i2Rq4/x7qkcP/vyQpf6SB3gJRcBWA2zle4ZAscGTp75yqp
	1kZAJc3x/Ql3jdP5MXm6Wd8jnXiOA7hGfUk1l5MBgR649eorCnQ8KU9yfM+RtCE0jslpqy2OvMg
	e/awNh7zDAp1to1OF8zNVMTZQuCsQdR5m7LYLxfCO+aqk4p6NVOvVAG4uXQ1ETEBqPgtBZy9Rd7
	yx4A7kOUOAveshzkqxjM1AdedG6sG/PV/C/4P1659sXore3gDQ4XUKdshUUZu9BpsCLDdZ7r5XR
	2PfV4giggE9cw6w/mUM0MF0yw0N4+29tn7rE0DNgkTyr+H4LQj6CieZ6/L0Y0m1NW/bZNykgKcv
	Vy8bqWz7rx4qoJ7Rpj1zYQRYXIg26gj2w+QW05c/pkEUgFaYtloEQp5bdkWQZYKCvVPVOZmdSZL
	+wxT14KW9LCvSbqobpEBk7ZLQ2WnyyA5WC/QUoVpyqP6V+W8y7TPnXtwHJs+3VVh3k+BdiuQujI
	hQWwGMFam1lJCvtQKriNHA8c2gJl3uokfDQTS5WDLJS2mxLw5Nu3+N0n06kxQTTpGgD
X-Received: by 2002:a17:907:3da3:b0:c55:93b8:9deb with SMTP id a640c23a62f3a-c55964789damr181180166b.20.1796811794776;
        Wed, 09 Dec 2026 02:23:14 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c8dfbfsm64768166b.74.2026.12.09.02.23.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:23:14 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Wed, 9 Dec 2026 11:23:11 +0100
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
Subject: Re: [PATCH v6 04/10] mm/kmsan: fix the metadata cache flush ordering
Message-ID: <axksD0r1AqjKsBUx@milan>
References: <20261203092728.157806-1-hao.ge@linux.dev>
 <20261203092728.157806-5-hao.ge@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203092728.157806-5-hao.ge@linux.dev>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 697991A001A
X-Stat-Signature: u9w3ahbn76jrhrdi8xiypd17rhdwmayj
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796811796-130884
X-HE-Meta: U2FsdGVkX18vahJDek19Bte2wCCzTYJil38TpG3WpMMcVv3rzIZzo7+Hbulu99fgvWo6oMDZcsy8ZIpx+IZbe9zZd7jTN3r6M8qtAfu9eyOR+77fLcuJBRFBXdsXHsWEChOqx0B2XO9CPaN9o9bMgRyAkrJpJUXUc8ZtjsVQBTSPi+RBfTtFt2QVBPdUisUgSFrsa5/NnBVDNi6Y+jfO0KWpk9Cps/BbTbSDKTcGzikQAvwKweoHj6OmSFJ1eoEeoZPCJ5TDutAxGZLvM895pAseS37I+pCsrWUJD2PXbNwRsxnDG8N4P8J95x/JwQYzW1OS95Z9zrgdnaQG3hkXEsgdITGCRTocoqH6lR7TjmlWCmgJVkvsQpZROb4XhfpRjcwVNAZkBG2Il/7ZSBBy+YoZCPKoYtmc1x572CIFZNEfFDUP+hr12d2AJopAmU0IrFoJPLeoVcZJFUt9B/o4X7zxG1p7D9XlReCjG0VAoKg7jeJWcX/7QkdT4G2zCbuMp8SfohAmyQfcdiegVdUMpefcvVNvTkvxfwzA89z7029c4BNS9kV7GxECcHehTz0FTLcmLO02UJFurTZatGGSLGxrLUSKI/e7G4VWi8M8hlhTS5WOstE5jnT7/RoJeDnWeWiLHTHh232G3F8iNHX+qQz+6FzZj3Aj0kZGW5g0sAmMCsmmwGIjlOk1Bc89or13dmy/b6BKcvEJAPNXypf+cTGm6+x53ve9ikPzmaF1uWmMLJogd2VKlUyRjRAOYdLz9jJTB1YpzNkr4+7wa9h0UxcYHXQSlWBm8qRmkL8mOgoz1VkURA/chm7OMrb/RUqqwNZqeCZ+4Qtdj2b4T++A+03a6NUdXEVPJ/vRFa5thJ5rc80bT0Bx9sy/hDSX7RVGJSnEVvpg19om8W0Ip+vJGr4e8TQcusiWAC24FzMewhslw9pmGk5xkIQI8FVxwwfZzhGr9DnKsaWBvklOhDX
 /8PJMFH5
 btz2LyQj30zlWfWjc/x5iVxhaTQTZIqyk6a+vGi0P1iBSW7CLMpZCOhbVXjg6lh2vvxdR+m6hGfgeG8grKk3mou4UWDCRfqf1rtwAdNeSrh6jeBaJd6OXAwdpJTJrzr18bOfnVs5ArByab6d5bh4l6uH+zOfyeIv2Oepv7OMosFRB4gtyXHPW19Op8BoyqwmN3IRakgzzZRqZ53vVim3L2IecwHsUwTYyw8thagZxSl5moYgGcDjzTNbhcnvC7Oi2WFAbg27sbRd8sNXLHSKo6jNWVZNPiYcTy/2XL2wNU90Q7CldTo6MG3aujD5D0o9ljToJrz00xSuTQKshGbMUpkBJZUUIW7jdWAjGl8JrlFhBXlp02WRUz3Nd7KGI2veEtU6QHb1KocWsXCCwknN4M7zxMgwmzApEBIuJAuFR06C3XJw0whAF3NQLiFK4IkwFfYtC1FPZJQEKBg8mSneo8Sn09z+Gp5GxK6hBvLdig3zmAAWbAqsmcI9bKDrrzauvInsVQIrcvK8rT3EqWpfmx3GPNK36KfrkPOY+O77DrIlpv8wyj7xdWTMBYIyM0xmhvL7fKN1cXWFao5vhZBJNc/bAAy++x0J8N+KJvigujvbg3CtELU4v0GMI70xboMO9245kFfePq8DYLJ3chkQfVWQRzTGKC347HktIlvd+ls+IYDzWINLcIt9n9N2IelzbihoLnigmK8g0+98fioHyEewO3Np2sfwrNgGhWzKU1/l+o3FGkdKc59vrpskGu+cE1q7vU7mF9wdAhJXhr63nym3DbVxMId+CsiMW
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 05:27:22PM +0800, Hao Ge wrote:
> kmsan_vunmap_range_noflush(), kmsan_iounmap_page_range() and the
> error cleanup of kmsan_ioremap_page_range() all call
> flush_cache_vmap() after the page tables were cleared.
> Documentation/core-api/cachetlb.rst is explicit about the order.
> 
>     6) void flush_cache_vmap(unsigned long start, unsigned long end)
>        void flush_cache_vunmap(unsigned long start, unsigned long end)
> 
>        The first of these two routines is invoked after vmap_range()
>        has installed the page table entries.  The second is invoked
>        before vunmap_range() deletes the page table entries.
> 
> Switch the teardown paths to flush_cache_vunmap() before clearing
> the PTEs, and before the metadata pages are freed: a dirty cache line of
> a freed page may be written back after the page has been handed out to
> somebody else. The iounmap side does the flush inside
> kmsan_iounmap_pages(). The successful install path of
> kmsan_ioremap_page_range() keeps its flush_cache_vmap(), as it runs
> after the install.
> 
> Fixes: b073d7f8aee4 ("mm: kmsan: maintain KMSAN metadata for page operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hao Ge <hao.ge@linux.dev>
> ---
>  mm/kmsan/hooks.c | 16 ++++++++++------
>  1 file changed, 10 insertions(+), 6 deletions(-)
> 
> diff --git a/mm/kmsan/hooks.c b/mm/kmsan/hooks.c
> index 69008b085658..f2d6a598ad3c 100644
> --- a/mm/kmsan/hooks.c
> +++ b/mm/kmsan/hooks.c
> @@ -139,12 +139,12 @@ static unsigned long vmalloc_origin(unsigned long addr)
>  void kmsan_vunmap_range_noflush(unsigned long start, unsigned long end,
>  				bool can_resched)
>  {
> +	flush_cache_vunmap(vmalloc_shadow(start), vmalloc_shadow(end));
> +	flush_cache_vunmap(vmalloc_origin(start), vmalloc_origin(end));
>  	__vunmap_range_noflush(vmalloc_shadow(start), vmalloc_shadow(end),
>  			       can_resched);
>  	__vunmap_range_noflush(vmalloc_origin(start), vmalloc_origin(end),
>  			       can_resched);
> -	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
> -	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
>  }
>  
>  #define KMSAN_IOREMAP_META_ORDER 1
> @@ -162,6 +162,10 @@ static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
>  	nr = (end - start) / PAGE_SIZE;
>  	v_shadow = shadow_start;
>  	v_origin = origin_start;
> +
> +	flush_cache_vunmap(shadow_start, shadow_end);
> +	flush_cache_vunmap(origin_start, origin_end);
> +
>  	for (int i = 0; i < nr;
>  	     i++, v_shadow += PAGE_SIZE, v_origin += PAGE_SIZE) {
>  		shadow = kmsan_vmalloc_to_page_or_null((void *)v_shadow);
> @@ -171,6 +175,7 @@ static void kmsan_iounmap_pages(unsigned long start, unsigned long end)
>  		if (origin)
>  			__free_pages(origin, KMSAN_IOREMAP_META_ORDER);
>  	}
> +
>  	/* ioremap metadata mappings are always GFP_KERNEL, so resched is safe. */
>  	__vunmap_range_noflush(shadow_start, shadow_end, true);
>  	__vunmap_range_noflush(origin_start, origin_end, true);
> @@ -235,9 +240,10 @@ int kmsan_ioremap_page_range(unsigned long start, unsigned long end,
>  
>  		if (mapped_end > start)
>  			kmsan_iounmap_pages(start, mapped_end);
> +	} else {
> +		flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
> +		flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
>  	}
> -	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
> -	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
>  	kmsan_leave_runtime();
>  	return err;
>  }
> @@ -249,8 +255,6 @@ void kmsan_iounmap_page_range(unsigned long start, unsigned long end)
>  
>  	kmsan_enter_runtime();
>  	kmsan_iounmap_pages(start, end);
> -	flush_cache_vmap(vmalloc_shadow(start), vmalloc_shadow(end));
> -	flush_cache_vmap(vmalloc_origin(start), vmalloc_origin(end));
>  	kmsan_leave_runtime();
>  }
>  
> -- 
> 2.25.1
> 
It would be good to get some input from KMSAN maintenance.

--
Uladzislau Rezki

