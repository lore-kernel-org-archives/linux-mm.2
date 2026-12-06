Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 611F3606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 17:49:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hTcHeDIt
Received: by kanga.kvack.org (Postfix)
	id 552EE6B05B2; Sun,  6 Dec 2026 12:49:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 503A76B05B3; Sun,  6 Dec 2026 12:49:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3F2DE6B05B4; Sun,  6 Dec 2026 12:49:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id DBE2E6B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 12:49:10 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 6549B1202F4
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:49:10 +0000 (UTC)
X-FDA: 85514294460.26.C94FFAB
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	by imf27.hostedemail.com (Postfix) with ESMTP id 8BDC240005
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 17:49:08 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hTcHeDIt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of urezki@gmail.com designates 209.85.167.48 as permitted sender) smtp.mailfrom=urezki@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796579348;
	b=y5gSoPbz+oXKnRXCuwl2kXxWJXkmOqeIjyyToKi9nWb5h4Lbi5q5DsGHXuTiUN0Y9k2RR9
	4F5B3yTq5ZIAxqtHwCH4Cy2MsnwI+NOjmH6/CVEubhY5147x8RD23BKx6A6MTzEIoZ0RA5
	4DgWBRo/hPJxK5ckydB1TPMo/HbjaWU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796579348;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=/V8UA7UNV7mMvbTRjfb4p3WjDSvOCUWwehurnzwjjyg=;
	b=lx9iXbpljQmDbpixcWHlo2CVtA4vuR5B3njczb+7KOn7Fqee4K+YDgKxhiJtQnZvCybKKB
	ssmpvNfvhq5/FGCaWZWdxK7U9+vl+VSvQP+siqWtfCgfl4Ghs0PuPnTAwxi5QOvlkRGv2f
	fevUqdlVCpHVngURoNLeDe8m3DJQLIA=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=hTcHeDIt;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf27.hostedemail.com: domain of urezki@gmail.com designates 209.85.167.48 as permitted sender) smtp.mailfrom=urezki@gmail.com
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c39c3bb0d3so249374e87.2
        for <linux-mm@kvack.org>; Sun, 06 Dec 2026 09:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796579347; x=1797184147; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/V8UA7UNV7mMvbTRjfb4p3WjDSvOCUWwehurnzwjjyg=;
        b=hTcHeDItOpRw0HwaknkP2woC66/H1DKs6+cczR0dntyA6XCk+G3f332mY46i378mYw
         9VtIr0h/ufn7PclyRP/i4Eh1PHGd6TEjafJvUPUBAs9O6lf/NNEB7gInwjGApiPkl68W
         DuW4OBBbwzjZXUean50GDphLv4i2OCSjEFGkVB4yUn/px8gsY/+Og+HJRK5hn9h9V5Kv
         zLvAkHhz+s3G0vysorXCBqK3NNIZTg4S/y1trkqamtIdNj6d46lz30yvCFzcLU+0oTPm
         9oteHGvELYCusFF16E00uxDWAhaVT+g0zJxS0IGp1i/F2wYxs4vVf7DpYfhQyBS6iqVE
         RxzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796579347; x=1797184147;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/V8UA7UNV7mMvbTRjfb4p3WjDSvOCUWwehurnzwjjyg=;
        b=sb519FmeJi7Dci+Zv/BrK61fLPnhKdynD+yhJKPeyOKCt2K36yxAqBeViY//3eL06J
         oz/9a6t2x7f40K8C5o+nnUpGSFHb82OdWonCSy/OyPR0J9JVlnhefYqjZxpvBg3BjOjy
         yJhVzBXn1xF1LMVI17lGpiWcIOPqMQ/ksyzL9YL3IqOb7dwCmivwIxmDxfXaFn9hbyjo
         zQGW8tWO+gTGwA5nbM7lt3TAQiRCWJrTKUdIyMjKtccpBp34R9AzprarpcwefmTtxTWe
         ac8OgVm7jIJaIbNbnYzs8Kq6IEr8+lbv6qffJ80e+q0XeJAg4P5YXsA/ejW9ompELdJI
         1HJA==
X-Forwarded-Encrypted: i=1; AL+hErF3rVS5Aa5Gazy8ykiTS+iLEJFI5PRHNjtH/UHR5erYkskgqwIuSr2iDWZvEjJim/AxPsqMsTJUYQ==@kvack.org
X-Gm-Message-State: AB4q+uF1wzkHE6CD2aPf3YHRy8AQsg9k6yY5FOa5ITpM566Xrjz8lZj8
	5HAK3i6W+LYZEWucUMSGPiYVgQcLgz6hMleDKe60qPNgwXmCbgVzHIGS
X-Gm-Gg: AZFdTZefBvs46Cy4z9SD1ow3Du85xXtJNCg//zwuCQhvoDAt+hD066nSdX5AMDQi2zU
	2DZFmIH6v29Ao5tLqATEjxvbgz38HtBgNFyT95Ad5B8rIb9bIuJijVGuhuY40Z4llP2ujG1OI5m
	iGwMkgL6A2ot9MFbYxvflkjaHqnS62wHv9YTtcfBMvLoaMgwrXdarcf99eE9bUyRgQf9WNbYyV8
	sV5el0ll58GUt/I1989Uj5DZu03EWMQQ2OM1XsfOQY5msLaCyRkLTD0VsO3rYMCQuorD3xgHlMU
	XT6CyCX4VoMttr3YaAXPIVzyfIM35vryf33aoaP9WXc4aEBGDncLSzpSMv95tOZd2bk5cSDV371
	tc03D9p4MPpvZW66Z46+i36eJ3aU3mv1IJ0GuLdt0Kbs7DFZy6qbBEtWiZ0GgfkOSMZk/eh+ic2
	AkawXhR8sswN7X+LUZXZhwF0/uslxKqld+3B+aR6LRBO0u1c9j8vqJyxi1uPE8f11mmNagL90rS
	XS4RLHmUL5IuUN0PQDrgnb/btwpSkwhaizxIGAwRgR/vEDSQQNZJ4wFBLuTNx1BC5aB
X-Received: by 2002:a05:6512:2581:b0:5c3:916e:b850 with SMTP id 2adb3069b0e04-5c3916eb965mr797356e87.2.1796579346579;
        Sun, 06 Dec 2026 09:49:06 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa355asm2390911e87.65.2026.12.06.09.49.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 09:49:06 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Sun, 6 Dec 2026 18:49:04 +0100
To: Ye Liu <ye.liu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org,
	Ye Liu <liuye@kylinos.cn>
Subject: Re: [PATCH 3/8] mm/vmalloc: fix misleading pr_warn in alloc_vmap_area
Message-ID: <axWgEH0aaHB7qxZQ@milan>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
 <20261203-vmalloc_cleanup_1-v1-3-6ebde19040f4@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-3-6ebde19040f4@linux.dev>
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 8BDC240005
X-Stat-Signature: 5k9cak6a9mkrsc8qy4jiajw5a9a4ghc9
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796579348-694710
X-HE-Meta: U2FsdGVkX18aTvkAaB0datjlfS7G5SeKJT1hC63xNqvskl11NwNFaST9I/34W1iWDMstNu4oKBkvwxfmxCQ+CrGaAuItXZ5topdniktyb/6SjiNzIAwfXRv2l+dUNvEWITaKrNa1EYO6VahW3yB2NpEchQC0z4VKNMHe5fnsK4TW4Wnd6LGA/4jNVJmRPGhojufP09gqRsoXxIOkewb/22F94ZC1XRZdrUNxlnIOinQUzxuc0uMWJVnaKsi5OW4z+rYVEuK37trAg7DNwMf1GylbRLuvKuTjBy3Wo2J7FP/U5d05urZ/KoWa3xpG3dHpFhsYWuVzABPpAHO/He4edwZJBwkVJ89KI+vHe7aeUozTxbn8TW+LTp9cOpwWfSTr1+D/seah/4jC53hGvqRu5DI+JgMUdg5kVhA1/3L0YKNjULV9lG0R8XBJHAP7up42KG9oWGXt+Xk39grRtMeF0miZLZi9TYv+wZo0bCxDS3OSdtGxBGHYIJ09lIxHO5je1nb/n1l0qgt0txkOlOGkkYBo3ez++PFzugIpxzEqEWvD0NMEBqZ8iCf85n8RwGb79CRVr4NytOKKiAwZ4yBW/G4ffTmUIrli38+V/dJj55A5ean6cZdFda+fyYaS8rOCLHaaltcTH4mKQRdk3ehrZ3UJBqeEFO+IHaZM5nceeRkNxY3HR5f5HM4zssuuvbwaiv+yuwKpb9T/cA2aodY7klFLhwCcTZ88WyUCTepIxF8iOBTFluTOY20swh7+RjxQdUjxHS5TfICdqdUdGiwaLRu9UQX3DYkYXsRnneIit9INV/u8jbYssyDh62Ev/nYpQ1q6gN/S/dKn4mFbQaKsrq0WVRJfUXcpYh8xrOVP3SLzjIbOIWuhpmEoD2psk1OjAvt/FaXg181tsz3O5uGrYh0i2VPDT35BCbGGkQkVOHg7Gtem1qf2GJAvQBg2YUaJuFR2IYJnwr0HgZ+URiR
 WYjE+6Zx
 wk46mXeTh4i/1WR7YtI52964GRVCFOsTh1laLJXqgS43XRVDlT+A6KQ25eE8Qpm/NGLFEgKdTmBvg8RjAon32pkZS/0pCRs0k5XymWGKrWAM1gMXG3hteN1a5pWI1e8+YR/uM7dt3OOYf9FcAfk0nJEoXI9JS9YEj2Rt6qKlm8vGWqHTETdnmY70/Qz3F5gzfR0WyyI2MV68kipqgidzOofB5lzFjllcwMpIQhtztOPg0zRCiMk0mYxAMMX6I7pPFrFxDXeU6P6MNOvfHpmQQQLRppNLEQDO+Tqk42/p+KMJbC1jVWl2g2D4f5UbhoIs2JfCoKrBYeUWlfGLR25VkH44KA3lRS/QDJ+pDsAGLqnXxvHr52mCnNEUcHk+KyZka5TwGWj9Lxubph1eRrCOuwGRXto+gfPToRConvAA6uwZwLI52fdOmbkEhhk8Ys8GpL+pM08ER6A4yap1hsED6brzccRUOJsXKd+tiSus/qWC/pxGpMWE50Gt2FQyahKpb2bSuxLHgq7iuICHp6w4wirjSf0Jo7t91DLs41uIbwlSooqidnhDNS9RJTLdpUkZf9ElwpwcySC2ri4fp8a/7y4EpVJp4ZNFmIZKA84uv6eUxRGqDYeY9ialXOHKxcjrkhyNYKmr7CcYemUo/fsTyOMHL5d87GWiF6DOedvj0AhqxVqdbGjBvJ60EL9X0NihGInVJZzOe2TMUgSWNWhBz/QPEGEtOWGWxMQ4fmmdnAi4MzyI=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 09:22:14AM +0800, Ye Liu wrote:
> From: Ye Liu <liuye@kylinos.cn>
> 
> The warning message referenced vmalloc_node_range but alloc_vmap_area
> is a generic allocator called from multiple paths, not just
> __vmalloc_node_range. Use __func__ and drop the inaccurate "Address
> range restricted" phrasing.
> 
> Signed-off-by: Ye Liu <liuye@kylinos.cn>
> ---
>  mm/vmalloc.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index 1f6ef2530e9e..ed4c4f7054c3 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -2211,8 +2211,8 @@ static struct vmap_area *alloc_vmap_area(unsigned long size,
>  	}
>  
>  	if (!(gfp_mask & __GFP_NOWARN) && printk_ratelimit())
> -		pr_warn("vmalloc_node_range for size %lu failed: Address range restricted to %#lx - %#lx\n",
> -				size, vstart, vend);
> +		pr_warn("%s: size %lu failed, range %#lx - %#lx\n",
> +				__func__, size, vstart, vend);
>  
>  out_free_va:
>  	kmem_cache_free(vmap_area_cachep, va);
> 
> -- 
> 2.25.1
> 
This looks good to me. If you change the "Address range restricted to"
statement in order to make it more accurate, shall we update it with:

pr_warn("%s: size %lu failed, range: [%#lx, %#lx)\n",
    __func__, size, vstart, vend);

then?

--
Uladzislau Rezki

