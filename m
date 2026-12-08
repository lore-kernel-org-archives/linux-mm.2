Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AB3BD606A33A
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 12:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fO7HRNuS
Received: by kanga.kvack.org (Postfix)
	id 8D63D6B05B1; Tue,  8 Dec 2026 07:36:17 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8AD866B05B2; Tue,  8 Dec 2026 07:36:17 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7C4F76B05B8; Tue,  8 Dec 2026 07:36:17 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 593326B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 07:36:17 -0500 (EST)
Received: from smtpin06.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 217581A0AFC
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:36:16 +0000 (UTC)
X-FDA: 85520763552.06.79B1141
Received: from mail-lj1-f174.google.com (mail-lj1-f174.google.com [209.85.208.174])
	by imf05.hostedemail.com (Postfix) with ESMTP id 3FFA310000C
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 12:36:14 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fO7HRNuS;
	spf=pass (imf05.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.174 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796733374;
	b=lyt35xcYrTo+dk0qO1AQSbe8Q/haE8A3VjZ6L1lh8dXmSTz/wJc+UPY/xUDSm7i1xdcWyx
	buD721IetE3DuGrRf+l3QorcdW0T/JQFV50FFhr6EGvw2XJkZC0c+cADE9foHPFnQ484FJ
	lcPEkSITX5lB8GH0gu/TEr9S+oC+OZo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796733374;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9Ox34pvO98cNzDwj36UPMUMMgOzVtzC7tHafMDOKFR4=;
	b=2ZRaPzFku6nt12h3AJ9/csZIBlR7f/EoM6I+D49Iu3OmsDPPJZWOgeSz1J+A1DuGxnFe8q
	Eu3rV/7OnomfT8fiiDozL4Ax2H8ce/zsOwkXqKGT8vdQKdzbnom3Pk3xsUpTWPDU7x3KAV
	Q9D28gvzXtMS2unLJ6Iyjw5B628VTZk=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=fO7HRNuS;
	spf=pass (imf05.hostedemail.com: domain of urezki@gmail.com designates 209.85.208.174 as permitted sender) smtp.mailfrom=urezki@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-lj1-f174.google.com with SMTP id 38308e7fff4ca-3b0310a1be0so14917761fa.0
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 04:36:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796733373; x=1797338173; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9Ox34pvO98cNzDwj36UPMUMMgOzVtzC7tHafMDOKFR4=;
        b=fO7HRNuSjs3wKIIISvTc1+yf5Lf4hgMFfRmI6/kaMKKfqiQzKzgRhk55zZYMVAV1I7
         0ejjB97QwPDf5wIm1kHZNgVBI0oSk3yNDG0y/ZF4w0MmxIBqCVzdKhAz63nzoJwwh0p0
         9Ybr8Hib0fSrgg052UvWv/YHJRmgHr2I1ObppVy+ke3aNgOKaDLmtSc3Iis81g1BB9x9
         a4HEs5nxSUkRLJrODebOt08+28z2NBdG87nbMlmQ2dynd5k59TpqYBXDZAFbVoQcr0CB
         Zh/f9FzyMqFaRtUBVsXEOWMKcWfHD+aqaWJc0Gwz9H3QkPP1z6ZiWOl9RRl/bVkbtUV/
         9QcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796733373; x=1797338173;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Ox34pvO98cNzDwj36UPMUMMgOzVtzC7tHafMDOKFR4=;
        b=wKO6CMgnHOSyG7dvQktp/aXd+zXx2JshlklHMhiGYO9oep4x43Y+fCVrz9WmW4akY3
         SxvLnRjoIzLCBSESHLKCDAjn6Sg0M1t8+912Rzbj+MP2dPwBk5UALRpVI46pRnUICU05
         Hxf6eaXNbsprRPbTE2aQIO0YEo0JnKpZecTnXnc0rrpoCQMuBwb+V2iVr2gA1lNeoTcO
         i1WXa0RUs0VBm2N87zkMPloE3C7CKEjUAMiJbee71oMv43ipsIArTK/yz4rI3LWh/bSQ
         MDNB4oEEbRVsjLrQ3677pPDzxY1gd/+rttWztUthiNo0pVkqD+G4st/9NWh/eLKqqEds
         WDhA==
X-Forwarded-Encrypted: i=1; AL+hErFIB+Qt+WadNufJr4XhLyMrjH+/OiLvPWLROIo8zpglhHOscT8zx4zF81kP8IsJIn1JbOpWWINfvQ==@kvack.org
X-Gm-Message-State: AB4q+uHImuXGPdiW/Y8oSvB+ko+BKlArd2OnciCnbwweSu/6bfMKdimP
	wmj/jF1GPoPPx70/UOQGnmuCHPvn7ni2BGw5aEBSNliui0zsIpbIrhB0
X-Gm-Gg: AZFdTZeiEEIW2K/Uy0cQaSPCek6C++O4ZdQX5y0HQNDA8IoNY/8xTtOYd/VaQf/PyOt
	RWWnzxVeT0e3SIF66FY7nyTbyw/vOqK1G42by+L3MCiYY8+kBkS8DAN+5L9lkXbj4nTTLjHqgKX
	wCJi5JUCibJPSCuG9Q86f1r/IKLGyOjdxbeNGs1dpYQ5oifUNzv1zRHKG1aJt4IUbkYAGEqCpKR
	PCigMEeMZwfGE2+cbIB+b6JJn9yjvThNpr0MF1NFZ6X4tnkb4+mLtpFACm6MFH5LnnUdvoDOM/D
	irvjzfjtVxWipVLqsh4tVktU2mvSSUjwyamVeaGIWIRD0Q0i+i6vglKj0uht8DwWwhBE6NA8f1K
	sU20jkPAdPnFCEJqUCfb+c6k/zv8/6pKbAMRutrAVrlaqLRShll4wV8FheGXo7W3kwBiLwjl7kv
	Pdev+l/bOKPjRz0neqBUg+YBaeXe/9DoYKoO0bU1r6Ordj/3oGAqJVgcV272PIMKUpEg0MJJ5K7
	MWiTZAA3KfPeRbSpzA+Bt+tCxgYX3MlhuYye8XgpBs9B2K1k74zYkPqWsTV6qHP+BLLzeUyqxVI
	iPbf/NJIDDVmiQ==
X-Received: by 2002:a05:6512:1282:b0:5c1:c192:906 with SMTP id 2adb3069b0e04-5c385f41f4emr3601799e87.4.1796733372618;
        Tue, 08 Dec 2026 04:36:12 -0800 (PST)
Received: from milan ([2001:9b1:d5a0:a500::24b])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037728e0sm41684681fa.7.2026.12.08.04.36.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:36:12 -0800 (PST)
From: Uladzislau Rezki <urezki@gmail.com>
X-Google-Original-From: Uladzislau Rezki <urezki@milan>
Date: Tue, 8 Dec 2026 13:36:10 +0100
To: Ye Liu <ye.liu@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Uladzislau Rezki <urezki@gmail.com>, linux-mm@kvack.org,
	Ye Liu <liuye@kylinos.cn>
Subject: Re: [PATCH 6/8] mm/vmalloc: report node count when falling back to a
 single node
Message-ID: <axf5uoCLccyMeA2P@milan>
References: <20261203-vmalloc_cleanup_1-v1-0-6ebde19040f4@linux.dev>
 <20261203-vmalloc_cleanup_1-v1-6-6ebde19040f4@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203-vmalloc_cleanup_1-v1-6-6ebde19040f4@linux.dev>
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 3FFA310000C
X-Rspam-User:
X-Stat-Signature: m1uhkwrkqzmwg5wocjddbqsch9cudxdi
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796733374-200620
X-HE-Meta: U2FsdGVkX18ygHlwS712kvfV9yOVjFMl9JEJ+kFwTJnTy+lKxNoLtEq4jLgySJNez5+93KZUvXzNI0URnrLQwAjY+vpeRwE8UWqCbG6V02ojCPBx5V7Vyp2hDzc+03DiNSKtjveyLMwAtqhKh7UooaS4bfJZLL7SjhfZHIkaxOtcqImFLQ1OY2g4XLMOORDVlksk6kOaGmA8uJR7M4G5oMWXE8/VZzegL08Ml7InQc1N7VvsgFGhRvGgAtDfPOOh8GbbDkxtSIupbrIJD9sXKYGPJ/8uTgpW8vlIDKDHlNwK91Ny+utbx0Cmng6RVMT4GOXOeINQkWwBBwclhq5nKSgSkiO7Mco0jcd4O2rlRazF3bKxnma983AxZDYFwFwTfIhtkFlGaW1XzFYm3dqpnEgDfRSO1l0Hi27H2Yhi8v6jHgUKblrMhJX055aiuxyUbebxgplHjtzUq09wbON4XpwxMK0AMIDNK7AWQRxV9b8zqL9WDzLg8S04fqwj1NdGafFHztKyf7KaSJsJXELJgToZacztMrHthrODi3fRndytOyiktUE5+9OTBzzJPEwEgwGeD9AYsvflVWuq0UifbUKCCo5K6ksQS41y+lFI/TFq81M6IsFtselEwvuqqJe5FPGSCdVmzfxVGbHJJa+9XjxdGq26g45e8ZV28w9WNHcyXj0bSkUGBQAUtDfOmRYljBBEUkTwnjI6evuoyRAXcrpqcVa+z2gIg8kwuqgAsjzR58jPtlNbLV+rCKM+HHgY0ODTvLAtjdtCZzVif8Q0WIiAjxrFrydrQH/90yVg39g1TMfdktJ00XD4/JcLzgomEV1zNtpdvdroXg67FUoaw+3EhMZrx7PNBJqNTkj0XXotXzdR+jwhKJhLUVmAgOZnX9MKw3lpHbHHnpGUX7QrKQBTGNgjm3l9mwAw72dN69g54zM3ZEIBAYv7WorxBF25lWRGIiZkcHbSqBI4Ad6
 kGwRDQMr
 v5Xam0SRj7pVx/pgWxQNtd++gBSf+6TotWqIHNH0qpLaVatse8QiyiY/2ZKoU7B8UXrd8hqQKoVLv/eDS2XZR/QlqMlHRhp82gwy8g22ZNoDT/50acnNK9kC9IxSlsasbXuXnQUJqQ7UQRMTIF4fS+EclVfn93qpl9+RnPcJOr72XHuaWv41Tt/V+M3WfuK8NDN3UtjfsBMmnvyUZXN/RZIxSsuy6CfIA46YQ2dUL67QYaNNcGeh9AQ9IscT9QPa89XWS0DvluvKJf7EsRKIxpu8IJdGBQUhVSQRe+IXvBL40HFetur56vNugOCAfpEsUQmljQcApngJuYrZ0aOagrWQLCh6vW7Q/wSjzhIuV4Bs2TnzUWL0djmHh/bn+1Ac17AKiXhKOu9zvhw3tJzorbl77RTrJ+kNzVwbCukPPro89E3Y4ms2ekMSTHCPzhCSMC4BVZ0BLkSzRRI/r/d6vw8o5vNAiB2K6FQY9XxPcODMUvz5nJ4l0fSAoKgX1vQNWmhDq3/9G+hCiYArcxjdBTrSsW8+MNJ9QvuLzMGncE+hziElnxvyK8YmFevKWRHeGDBk/PLtgvWBX2YKCHC75hR2XCdOutRelPxYL2GeF2ixavYNXaeIjG8u/LWGuK3GQf7skteRuoFeu2HhMhdxRF3v6lP3TthU3Vvjl2dv0RQmH9Ky5w6xnU52eZZhGarqu3Cbx0/gBllYB2ng=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 09:22:17AM +0800, Ye Liu wrote:
> From: Ye Liu <liuye@kylinos.cn>
> 
> When the multi-node array allocation fails, vmap_init_nodes() falls back
> to a single vmap node.  Report the requested node count and the fallback,
> and downgrade the message from error to warning since the kernel
> continues to function normally.
> 
> Signed-off-by: Ye Liu <liuye@kylinos.cn>
> ---
>  mm/vmalloc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/mm/vmalloc.c b/mm/vmalloc.c
> index e24d04d2f4a0..03cce37466d1 100644
> --- a/mm/vmalloc.c
> +++ b/mm/vmalloc.c
> @@ -5701,7 +5701,7 @@ static void vmap_init_nodes(void)
>  			nr_vmap_nodes = n;
>  			vmap_nodes = vn;
>  		} else {
> -			pr_err("Failed to allocate an array. Disable a node layer\n");
> +			pr_warn("Failed to allocate %d vmap nodes, falling back to one node\n", n);
>  		}
>  	}
>  #endif
> 
> -- 
> 2.25.1
> 
LGTM:

Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>

--
Uladzislau Rezki

