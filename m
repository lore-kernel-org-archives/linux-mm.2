Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 79A0C606A32D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 13:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IO5t65yp
Received: by kanga.kvack.org (Postfix)
	id 322FB6B00EF; Tue,  8 Dec 2026 08:22:20 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FA206B05B0; Tue,  8 Dec 2026 08:22:20 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1EECE6B05B1; Tue,  8 Dec 2026 08:22:20 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E04606B00EF
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 08:22:19 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 5DD81140B27
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:22:19 +0000 (UTC)
X-FDA: 85520879598.21.4891FA9
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	by imf19.hostedemail.com (Postfix) with ESMTP id 773E51A001A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 13:22:17 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IO5t65yp;
	spf=pass (imf19.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.46 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796736137;
	b=48iq++p0k8051BkU1Ur4299PEHa/2HrpxYMGMCv2OX2/1tGyC4GDl1lSQ2V5Y5596QbKbM
	FWx+pKxWYAtte71VctTbX9eX4B1AYR+M8x6I0rFH6l09xnYYB2q9gGM+o1i9Z3JDJYs3XQ
	9qpsAc/vEtyO9yvCBu6w0nHXy1k6CAI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796736137;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=WB4d6e+f9S8tuzkUSC8YLm+w6/W+SKzH4Oa/oBPkJC8=;
	b=RCEnuci9BO9ZIbQN9MUZCKqKm45YLiqkprYwPxomTK1FbNT+dYsCO416DlHshKaZWavRHe
	fnFW4lOIvwCVgKdXZRHVqmdTP9E4wumzMaAJWMGO5ForL3m8J9nc6qbUpXvSe//87LHZrK
	amQhz3kyIgjwrPlxQqhxIk3O4Fg3QRY=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=IO5t65yp;
	spf=pass (imf19.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.46 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso5522817a12.3
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 05:22:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736136; x=1797340936; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WB4d6e+f9S8tuzkUSC8YLm+w6/W+SKzH4Oa/oBPkJC8=;
        b=IO5t65ypGaSPbpE8g2G5os/qkJB4Ny3A2GQvdw3yXv6Ul42gkwWNQKd9YIS83wroge
         11StN/OUvdc+TcvCKhymtJlur1b8JAAUtCpqczho8dUouCBsBoKFbIMsTr55uuv7wVu6
         phYMRtMmTBDbi6VuWNnuYEWBT3yppXdiWNwQT73xbq38CeIOiks82XXuVi300GsK5ReF
         tWYjhtxQp5uHJHHOybmpu+dm+NumIoE4EZisVMc8fn+Io36F2r2e6JzSaij+4h8ATGVD
         0bIerfDE3yxvEympjMDLEkJR7vBA3u4oJVHxYvNEJnjILNhxCqlCDcOS9pDtGgydmlqa
         64FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736136; x=1797340936;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WB4d6e+f9S8tuzkUSC8YLm+w6/W+SKzH4Oa/oBPkJC8=;
        b=kiFsGklH1kZpC99L19JkSsBd8nWkuLt9tCkItOsGV7B9LKx6AxB5VPuxGnYgRWEMDp
         oZoelJO7IQvVMWkdV+kt3PlW5c/blQzEEDyAnKTF2M1tL+ZWEw73cI0RiXbupt0Cb4Xx
         cFLUrUq+HjVYsXK5L9GbrnhUoqe2BPnz5BcUd6zD42Lq/HgOng6EL/xnrKc68CHtkW6g
         2bUDPii0RoTQsvl8kT67QmKd+9d00zU2xt6921ODMgOxVcLFvqRUiZ5sibUwQodWXnel
         GA8mRv81abVbv+DvC+B/314VV5IYdMV3xqohzHocQHmtdFdDVc6W+WxQkXQN8g1E8+5M
         0vEA==
X-Forwarded-Encrypted: i=1; AL+hErGwD8uA6+ywImkEHtNlkAkDbeA/smsyFDtlFjp/W3cv7aHtZlzwEguLPY2VX5sDDMpVhr1aEnp67g==@kvack.org
X-Gm-Message-State: AB4q+uHgKMEU+FZAvobECOHgpO4lQ0wtnYHjErnA6Ckp6Y+n4EbW6vQK
	nBjfjdD6FByL1SkjocnaH7TlBIrIM6F5a+Mbp4B6rwRbB9EUwtom23ie
X-Gm-Gg: AZFdTZdKfK7PwwdYTfOM6eT0VC83dClGgXyCwlLvrPtkS/xMLl/tYinXzmdBDijXdQ8
	066Br2roXCSM4Q58OO0UpQJpW99eUsnNZ7BPD/WDAG8Z/LvBjTk1PMAuMtY6eDluYEcG7z0H9c0
	4SoVp2QETZ3+YpUGI2U/4fIWvephDo+U8/zQci2bgVTbrYZXm1vM2OYnl0soeSo2QtZns1obN9C
	CaVdbZcnyp28nnfMfsdp0KxmQxlK51sHJZWkeft5F62jw/RcAciggW28Q+CHtd9SybDKO3tjF3s
	iqVq1NZOtOYZl5cd0BJD4jWKxlspPBEUcZBfuyjHWD2/AIFtFyugevg4niUJeAD4gyIdgz/bNZ7
	eEpfKL9zUSUYzETkI8PaPVy+q39QilhCZG10VOxT38XS8or+dHnS4QNAom9Z1yN1233vbyBfq2b
	tvysgePJ9Q9wToSELpEZyj85JDbhtirdl1RsFl7dekKgHmAX+y89zzafsIzIr7XQSflINBySiXj
	eXvGT+LRwvNQoNZsBGCDyugISHGmRh54MOaVBacX1Ukp62IOEsXlIXRDhkHSbCSsAVY
X-Received: by 2002:a05:6402:785:b0:6bd:62fc:ca19 with SMTP id 4fb4d7f45d1cf-6bd62fccbb0mr1660518a12.5.1796736135714;
        Tue, 08 Dec 2026 05:22:15 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfba586sm3865768a12.15.2026.12.08.05.22.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:22:15 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Tue, 8 Dec 2026 14:22:13 +0100
To: Ye Liu <ye.liu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org,
	Ye Liu <liuye@kylinos.cn>
Subject: Re: [PATCH 8/8] mm/vmalloc: compare addresses directly in
 vmap_init_free_space()
Message-ID: <axgEhWoKcTy0vWWa@milan>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
 <20261203-vmalloc_cleanup_1-v1-8-6ebde19040f4@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-8-6ebde19040f4@linux.dev>
X-Rspam-User:
X-Rspamd-Queue-Id: 773E51A001A
X-Rspamd-Server: rspam03
X-Stat-Signature: 3gisshpdg6owy9juy58iyejgudes51e9
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796736137-678652
X-HE-Meta: U2FsdGVkX1+xq8XqdMX03zfbzZq0yc9130QupaVjtB0oZUBobz1Fco3TNOSAzdJnjQ3vDx5LErDM0bMLU4nRcDFZSTGoB3FB04CITJyCqdb1fHmVg3zEyKan3KL02W8eQtaYWaWpxDCSIUnrIE994VFjHRK3ctrnQLKhpdyz/HpPTyHOyqWEeotFCHICcJe8iZOnGyzAwlB3Xiv7wZEjkK7+sT5NMiGgNmz7WeTrrz7Cl7boFVtmLLHBhdcZAPd1KSBow5DwyLdWuwjfbifX7ZiXbUiPK2NPyy7oXzD8pbLN4fpYT3+ZmTsnf2cy47x94rOEi2v+l48uaDiSZnUw+uNZm0oyTxguZ7XqyWQR90XtQrlusAQYJeDFmNyxTm3BVLCwKTvUdbKlq2B4tBfK2g4pz3MF7hjuu7Qoaf8m9Yc7Cs1iMIj72U0i9iYHHm970apb1nx+yZT1NQ9mOn4eGoG5P5qESVPoE8FxvtPHyhNrRaR0dcoNES71/vLZXPaC+LjcaPDj99Z0HM2O2q3RQk4zwQ2PEL6d9NlnIp2RFTv0nTfD8i2zkT+5J3bw77v48G++O2Qkn67kmxc3Ykjrf34B2hhSwEfDxN8X8Ny11i5W7HsJhCPrXyT4mPPybZVTCKRKM7mH+aphqfgmymTiuFig88Uzwl1zpWzKK+wKC4tgbuCmYjYmuVT6fAS4yMaBJ3mul+iZASvt0DCwFwP8B6Hj1krkQaCxl/2j0g+xuzp8NEvC53PA/qRqwaBkt+xu3zbxb40S86ZRceuyr9ugxILQll+E8VVUKLiWpfcA8RA4ZQWpxSAxJ3zX20gLHEY49G7zdsGHG/xkAo3L85mpheRwTxeA0o72i8OPat9anhNVuuAIM2nGRpuNefG7u+V8mFrCDN4OTvb3D/0QGgmJbaUsHZMon9/wh7a6RlULbF8c7DdxA4O+Mbmk3rZFje6jQky6OH3NRXJ4TAJDwmQ
 vU302r3z
 cvDtYu2J1QrTMX8rCH8EbKQalWxVXJuodt4dA7I/U7U+98uvayhANqOyig/ecie/mc+IMw28GkaNfVCpswMspZXyWdERj5yISM6uYoUiqDIlS8B6hBvuNlB7/5SLTrtOVom7Kv6+b5y4ezq9/XeP31ukX6A1mQPeize2XpNghp9Jyx6SW6knnxG5HgIGRo0rbQS1o5PzE3UfUFiyfGFzkPypoWQUobKgxlYcuU9tBBZBZXd0TCNMRXRtESE7DH0pLak63kfCnMsKx0QMYobNlQaO1yBgDEpRBURwyYq+SncFI9kHCSjZRL8MXbqwfjdCkFmhINrjb7jaTaFD0IMZ7Nc+w7TVN/2NukfuHB2w6948ToxWr1xrczvNrbNF61jwEb43MsfRnG4RJC42E0fub7BpcQzRSGywdsgPa7P8GsyY5K/aMBkgBCAgTn7oacUeboOb2LkWviQJPm/WhWjTJcGYJakt7elrgoKROly7nvSYEM2KEMPACPSmiDAUFuKIht/Vzd4Hk+UrsVsrTjA18Mr8rmciWg/TS9Mn0Ntco0vUE4I19rcxRVwcTciT2uSGxPsW+Ot+cHv3bRx/TEXi3H9L2Uidek7kqmUbgU4r6ErzMN954OP6XXqdykGKHJIfteBBkC1bLFH/Ie8t0eznQQbdCe6yqavNcisu5X2x+6rCbjzhv4sVNTVMhTz1qm/f8jddB0nJjjpC/F2DNcVwq22GzwlBQxcQ2gHos
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 09:22:19AM +0800, Ye Liu wrote:
> From: Ye Liu <liuye@kylinos.cn>
> 
> Use a local variable to avoid the repeated casts and compare the
> addresses directly instead of relying on unsigned subtraction, which can
> underflow.  No functional change.
> 
> Signed-off-by: Ye Liu <liuye@kylinos.cn>
> ---
>  mm/vmalloc.c | 11 ++++++-----
>  1 file changed, 6 insertions(+), 5 deletions(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index 66206de44267..7eec038b8990 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -5661,14 +5661,15 @@ static void __init vmap_init_free_space(void)
>  	 *  |<--------------------------------->|
>  	 */
>  	for (busy = vmlist; busy; busy = busy->next) {
> -		if ((unsigned long) busy->addr - vmap_start > 0)
> -			vmap_insert_free_area(vmap_start,
> -					      (unsigned long) busy->addr);
> +		unsigned long addr = (unsigned long) busy->addr;
>  
> -		vmap_start = (unsigned long) busy->addr + busy->size;
> +		if (addr > vmap_start)
> +			vmap_insert_free_area(vmap_start, addr);
> +
> +		vmap_start = addr + busy->size;
>  	}
>  
> -	if (vmap_end - vmap_start > 0)
> +	if (vmap_start < vmap_end)
>  		vmap_insert_free_area(vmap_start, vmap_end);
>  }
>  
> 
> -- 
> 2.25.1
> 
LGTM:

Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

--
Uladzislau Rezki

