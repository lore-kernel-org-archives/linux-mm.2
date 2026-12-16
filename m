Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 91F35606A33A
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 17:57:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gourry.net header.i=@gourry.net header.a=rsa-sha256 header.s=google header.b=AP+7zvZW
Received: by kanga.kvack.org (Postfix)
	id 8FA3A6B05C9; Wed, 16 Dec 2026 12:57:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 882DA6B05CB; Wed, 16 Dec 2026 12:57:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 74AB46B05CC; Wed, 16 Dec 2026 12:57:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E7CED6B05C9
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:57:00 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 7445C409F9
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:57:00 +0000 (UTC)
X-FDA: 85550602200.10.A67EFDD
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	by imf05.hostedemail.com (Postfix) with ESMTP id 6D615100013
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:56:58 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=AP+7zvZW;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.178 as permitted sender) smtp.mailfrom=gourry@gourry.net
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797443818;
	b=IVrIKiJMnKYCS0YyoXOOILBv69mgdrVf/CRUmn7OnIz3cWNr59Kf/z8ToE3p7HFnrHji4w
	Snyt/UWRmrSCpfMfaWCMsm0JlCkKFN9RR0r8ON930AJgmcUf1wcYsPNYf719yoq3GY/+mQ
	vZhx3CxC5ZbIhkTl+u+zPKceQXCtq4Q=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797443818;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=;
	b=mz75MOzKtbQAQmZ/YmKrbsRabRYJUOt1UXHicj8flHhwrtsmhhmPhIx96I69C858gVyuK7
	mSu1pbSdnlU3d+6bdKUHvlv3nt6f1b0p1DgfMBAq33qBoioJoTtAQkf5JPmVF3FAeAZHzN
	xCo2Mu/HQsIFC64tKEyFGil++HJ0WzE=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gourry.net header.s=google header.b=AP+7zvZW;
	dmarc=none;
	spf=pass (imf05.hostedemail.com: domain of gourry@gourry.net designates 209.85.222.178 as permitted sender) smtp.mailfrom=gourry@gourry.net
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-930c0f9c1b1so245883685a.1
        for <linux-mm@kvack.org>; Wed, 16 Dec 2026 09:56:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gourry.net; s=google; t=1797443817; x=1798048617; darn=kvack.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=;
        b=AP+7zvZWrPcjgsOU1Ql42uP7xI0Z1A4wa84Yr6JxDxmNWIiCEwG4OMDS+tbeIzSNSx
         059QlNWfK0AKRmk9YvnTdOaAG4Uyrt2ZlAR4VbfoubbA36MbaskKSO/gmLnyZbQaiOIH
         qZRJkfKskj3f7hVGfUiBZO2crgP1xCTlK0hrMuZ3uxFXbHmpsyj6E3QA0G1Jm20dk2cm
         +Yxx7aMJeEJi3JcKa5BYDsUtaDHEa0cT5RDxa8zuicRsd9JZh8cDq6gJOdM+RKRLWPAU
         /VqwSYSZTX4fncZ1rr7p2+Tabzx19OQYf21CXOk34lczNbgqnmmleOmJZO5EXKJLawqB
         2dhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443817; x=1798048617;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qNVv/a63yi/WXhtPAG1r6NdSGb/x/Bsf7kNTlbn2DF4=;
        b=Xo52gNmiHzSg0EAUgZipP6bzOF5L4UFRive07uj4Q3e5RVXjL2tj0adsso7vtQ4gIu
         qhQ2wrx3DTiCqgIYU8pz/pe7GFZQycIgXSeHDoHksoy9QKwOK/a3HhowEXtyv78bTvuS
         1Fniwl60XWMYy8yfnPSp8xAX4ESO28eAC3C+phL+DM4QvfhkUvhjxtFO/Azgm/gjA72C
         s9cyxVIz1QEBnS1jYj3MOd4argyQLXU9Y0ZHkbf7poZUrZdHJZaXNrh5UJsdZlHiEc2y
         mBzpshdCKmSYX94wmf86xwtIaWZioL9NnnIEKH+Qi2e5zsZV42Q3S67g0F5VkrGZ3E29
         aAgA==
X-Forwarded-Encrypted: i=1; AL+hErH0GA73hc4F1cepLakMbrYejr6XuHJKpPZUYiWOcPjlApH/+b7JpEyHnqf7XTVHVHLboKP+TCPhfg==@kvack.org
X-Gm-Message-State: AB4q+uFPeRkqBciSsSgOGhDzL4YlwKYGHwBEqYuqkIPdjF119ktgoB+J
	9pmq0+9IsbD9WauyejXpuuKJfZOIQYHpBwFhIs6UQ9W06WUsmgIOPos8zdsjYsNG6NI=
X-Gm-Gg: AZFdTZfa0XJqF0GMwKE6vfxfIXWdOs2COBOieeMzxVR3E8LU56HqQb+4P+okV6QsdSl
	dmqIS3M0FMUXausnkRUrg44SJ1A+pGpuTmZmDFQ2HaZsgiJOaod14050RcBd68GNB/1JX1efHWP
	zO7+bJ6Bf3BC6xptWLXGy0yy0LBs3L8T5xQS+qZfB3evoG6cEOKj7me/2oITgJDOlqhGPPA3P1E
	TZV54P4ZIM2ugmLTkSc73J6BRcp9U1K0FTMutLX4yzC5DUhsHbo98PfNxGAXwM0FH8bMRunEqeI
	MxWPVGCWnavtU9z8at+c03NB0hZpUtCbmM18WbDm1QILSa0xt4cy/h9zqA4qntprX8ar6LzwjDI
	44dkhkWOC1NrN6YjHnadJjuPDpl+7FnmDxD6+TYOyI/oDoDp0xBWQNHPJ19OjiNF8hILIArOajp
	/nA+nfh0KWklTGo8x85X9uyaiZprCzRxdBnF/Ma278TSI2srq752cVRBJO5IBK4+/djBpBqRfUA
	Gz6q46UD9ykzc6wPztl+NWrrKeRlNZxrUSYvcwXT6WTuWNmrF/Hik1QLswcRzHGaPJ3gdOlwIoS
	1xYNf6au6eUguyrJ6Ww9z/MDSUAdE/EOpjbeiiME80uGUDiezo7kHrGh711qk0EgdbYG+f+xqmy
	WwB+FGEb7HL2cqu4Df4PikjB5grg=
X-Received: by 2002:a05:620a:408c:b0:94b:5b51:c346 with SMTP id af79cd13be357-94d487a122cmr652929985a.24.1797443817397;
        Wed, 16 Dec 2026 09:56:57 -0800 (PST)
Received: from [192.168.50.27] (pool-71-191-145-202.washdc.fios.verizon.net. [71.191.145.202])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f174353sm226176385a.41.2026.12.16.09.56.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:56:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [RFC PATCH 1/2] mm/migrate: allow migration target allocation
 to be capped at a zone
From: "Gregory Price (Meta)" <gourry@gourry.net>
To: Georgi Djakov <georgi.djakov@oss.qualcomm.com>
Cc: sj@kernel.org, akpm@linux-foundation.org, damon@lists.linux.dev, 
 linux-mm@kvack.org, david@kernel.org, jgg@ziepe.ca, jhubbard@nvidia.com, 
 peterx@redhat.com, liam@infradead.org, vbabka@kernel.org, rppt@kernel.org, 
 mhocko@suse.com, tatashin@kernel.org, pratyush@kernel.org, 
 linmiaohe@huawei.com, nao.horiguchi@gmail.com, osalvador@suse.de, 
 gourry@gourry.net, ziy@nvidia.com, joshua.hahnjy@gmail.com, 
 rakie.kim@sk.com, ying.huang@linux.alibaba.com, matthew.brost@intel.com, 
 byungchul@sk.com, apopple@nvidia.com, hannes@cmpxchg.org, surenb@google.com, 
 brendan.jackman@linux.dev, harry@kernel.org, kasong@tencent.com, 
 baohua@kernel.org, qi.zheng@linux.dev, shakeel.butt@linux.dev, 
 axelrasmussen@google.com, yuanchu@google.com, weixugc@google.com, 
 baoquan.he@linux.dev, baolin.wang@linux.alibaba.com, 
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-cxl@vger.kernel.org, sudaraja@quicinc.com, sukadev@quicinc.com, 
 pdaly@quicinc.com, obabatun@quicinc.com, djakov@kernel.org
In-Reply-To: <20261215113757.1239042-2-georgi.djakov@oss.qualcomm.com>
References: <20261215113757.1239042-1-georgi.djakov@oss.qualcomm.com>
 <20261215113757.1239042-2-georgi.djakov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:56:55 -0500
Message-Id: <179744381594.1830275.737200575510357968.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Rspamd-Queue-Id: 6D615100013
X-Stat-Signature: r15764ystqo95edywdrfwg8x9r3ahf8x
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797443818-715855
X-HE-Meta: U2FsdGVkX18VVcc8OQpYtAwgGsXj6TxSeX3TsNgD3vR9nbymNAt1Epqi5c+YomtHYrrIBQhoRX+UoYrGAxTiWhhjZ5YkVWTkXHNImWHvd2kGtwkTLY2uhplfMXT7+/wHZlYg7so4s/R+2hVh8Q/iTWETv3T6emPUo15K95W4zTXwHSpd/41rlU/56HB4mUQRBUZM7YvCQDk2+biZy3gJHe8sUAsyDuldEj/WNpPKSpbVLEm1EZFwXLyZpFWZcHRBr9rUWMxboZeAueHImg2c+87oA+HvfCgKeNxEuDvteYwDHtLRxyf93ERz57exXhFROlMJ2LvF4HThwiAOaDkBnTo4uzdlk5a/8ODD9He7hn6RRUpvtkM/7xapQuMdoXhbDSHiDyQ+hLeehSDD6BvykrgtDzpScAht+bqBoVNOpXWkvalCOWo6wc2+MUp8jF78PMQhjGEVsFw6BrnQoiRnuQ7N1jca0s57+5uGiENvXbu4wR7g3M7Lvnq1xGFeKBuBLPU6DCZyuFSHPtMRVkJlNAi5OOMLP8BlaIZ0ZTawLZxBmZ0ylXfAXmYH3DYq5nZHXLJzINWmySBPTxwQj8mLUoRXCS4c8it1aOjiOJpbbZY2CHf2xQyLYhFrFbaawaQPA092Ez48suzLNtqadnPynCTlBeeUc4QdZhcTwmiDY58tX4luiKjgafaFBEyIssXrkvWgP9tHTJshEFpymwA+lcddMnqreYaFYLtnpsS/bK/Sh/hHtVwz/GCrcbuKWV7OgvHLKlME+uWqAR0y5VZHISBT7mCK+9dhdgVQ3OivGNIEVLfraEsEPqO89cWvUg+TVSYkBFaiGlIONiMkb7CpYqIsJwaVgIMnX0+Pie3nCfmNbHYABHdK9SeOFVu0z652Z/PEIX2yZADVCNjR01vXQAVG1TrU967UBA+4KMRpADG5xkfazYy5YZd71V18T2V+M57YCfKQTqlfpn6lHnC
 9B0W6j1M
 RXAw2kFSMhhl+skeRUNqj+qFshHz8nTLgKHNoT9j6kgPAdsYAjCp6fPc187wOPR4UTidNqjZQfnuCw/JGI83lRD1mihtvU2MDQJUJbG7Emb4m/9ii0KmLvfW+6/B8T/o6gX5x6qWk0ScP04rZ9pUtr8uC5lhnMLbL13heQMsGsm1X0QYbLe+Nt7hpCRrb2D8vPN5PT5cltIX4/79bunTf1Drivylsp5Lx3MI0lwBKsSzfevmBwhR1PqrrNEb7PvPjvaIQs9ODF+qwnOe7eAvqlGxwYZTO9c2sac523VCfnywdGBMr3ZeRuPr3TlKQCPVE5iEZbgG7T8KubbXF6xfiDjRdiF7PO309ZksssdW6L+OUlu4rK25fQqdohDM+ZtLn/c7/Ehmu/lYEtiz68K7bbILX5TX5l31u0D93wkhb1Dnkdjwu/opeJ7jXfoYOvfaXxp+Qy9TeAxr4+1YiSSMtWwn29LwTQPWfJicmBsKzG3XcDOQ9+KDIIBR6fRYG7J4hOgIYypqw+q4XYzTMhkAFzaOXWJzcB0Vt7SoS81wfFUOdRIq7+H2xZo9fjwcl973wJvz0
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-15 03:37 -0800, Georgi Djakov wrote:
> diff --git a/mm/migrate.c b/mm/migrate.c
> index ba7732389a84..64f515bcc00c 100644
> --- a/mm/migrate.c
> +++ b/mm/migrate.c
> @@ -2336,9 +2336,35 @@ struct folio *alloc_migration_target(struct folio *src, unsigned long private)
>  		gfp_mask |= GFP_TRANSHUGE;
>  		order = folio_order(src);
>  	}
> -	zidx = folio_zonenum(src);
> -	if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
> -		gfp_mask |= __GFP_HIGHMEM;
> +
> +	if (mtc->zone_idx != MTC_NO_ZONE_CONSTRAINT) {
> +		/*
> +		 * The caller requested a specific destination zone ceiling.
> +		 * Reselect the gfp zone bits so that gfp_zone() yields that
> +		 * zone; the allocator still falls back to lower zones if the
> +		 * ceiling zone is full.
> +		 */
> +		gfp_mask &= ~GFP_ZONEMASK;
> +		if (mtc->zone_idx >= ZONE_MOVABLE)
> +			gfp_mask |= __GFP_HIGHMEM | __GFP_MOVABLE;
> +#ifdef CONFIG_HIGHMEM
> +		else if (mtc->zone_idx == ZONE_HIGHMEM)
> +			gfp_mask |= __GFP_HIGHMEM;
> +#endif
> +#ifdef CONFIG_ZONE_DMA32
> +		else if (mtc->zone_idx == ZONE_DMA32)
> +			gfp_mask |= __GFP_DMA32;
> +#endif
> +#ifdef CONFIG_ZONE_DMA
> +		else if (mtc->zone_idx == ZONE_DMA)
> +			gfp_mask |= __GFP_DMA;
> +#endif
> +		/* else: ZONE_NORMAL ceiling, no zone bits needed */
> +	} else {
> +		zidx = folio_zonenum(src);
> +		if (is_highmem_idx(zidx) || zidx == ZONE_MOVABLE)
> +			gfp_mask |= __GFP_HIGHMEM;
> +	}
>  
>  	return __folio_alloc(gfp_mask, order, nid, mtc->nmask);
>  }

Maybe i'm missing something, but i fail to see how this isn't solved by
the caller just passing these gfp flags directly in the mtc rather than
having the extra field which then just selects these gfp flags anyway.

If the issue is that core migration overrides certain values
unexpectedly, we should fix that shouldn't we?

-- 
Gregory Price (Meta) <gourry@gourry.net>

