Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5BAB7606A31F
	for <linux-mm@archiver.kernel.org>; Mon, 28 Dec 2026 09:13:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtRs1gSw
Received: by kanga.kvack.org (Postfix)
	id E5D4F6B00EF; Mon, 28 Dec 2026 04:13:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E0D626B05B0; Mon, 28 Dec 2026 04:13:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D27F36B05B2; Mon, 28 Dec 2026 04:13:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6D1366B00EF
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 04:13:34 -0500 (EST)
Received: from smtpin03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EDDDA1A05A0
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 09:13:33 +0000 (UTC)
X-FDA: 85592828706.03.2D6243D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 51863C001B
	for <linux-mm@kvack.org>; Mon, 28 Dec 2026 09:13:32 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jtRs1gSw;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798449212;
	b=mzIIijCjatdDMhxH+xMeq39ydqFwVVwA6O7xT7fqJlDCHsnolH/S1cMRp6/AdXwuXa6QuX
	U/Bjrx97z14Vt9t9cF1cNxF3G8fCdAnW0se+JKSu6ydLrdrAzibe1feb5l5DkWnxkl84Dg
	rvmJF6QDviyrUS49vBn+swM5a258uAU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798449212;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=pVq8f1/namirdc32pQyEuDiNLcJmrQ/HpWJ+ilA06+M=;
	b=zVuYMvNR7CurXHO1P7Cdop+HNbXhz9m8qKxjpCb+ZqjwI/VIDZM9cYRw++SF6P8mZX2hAT
	mlnV6Jxh9ALYry8611QyuJ/g2KAJZxEX9ZhoqSwfr40WETh0zw370G/VI/ROGGrCoR6tu/
	7Bt0YJL9OSk4TGAy/uOYh0KBUWOz/Zw=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=jtRs1gSw;
	spf=pass (imf10.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 78F30434A8;
	Mon, 28 Dec 2026 09:13:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89BC01F000D9;
	Mon, 28 Dec 2026 09:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798449211;
	bh=pVq8f1/namirdc32pQyEuDiNLcJmrQ/HpWJ+ilA06+M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jtRs1gSwqHFehlkRu7z5IwQtEVp54D6+kannBn4Z0RTHcMpnPsSKKKXXhHHOi7RO3
	 eSC6pv5wOY6stSqNMq6pU2tMQXCXF1jyp9Jk49AsszDYXO3hicLWKIkYFZWWEDRwQX
	 4dmgiUq+/vu+BQFUo8oeVC82y0jryecxn3R+LL6TB7x60icEhLK3B1NFC2WSzmMHY4
	 zyJWurV0LJ3zig/XoYkOLwR/hyneBOthM4gKQ7P4YYY/gJ9Qsr2maUew2PU/OCXd8E
	 mF9VYRYPhCLFL4wKV2iOAGkyCKxsAB6y8St2fDZjI4h1X9kYIKFOjl1iqd+3TbHSk3
	 VGfiMiLsoaLcA==
Date: Mon, 28 Dec 2026 11:13:25 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
	robh@kernel.org, saravanak@kernel.org, devicetree@vger.kernel.org,
	graf@amazon.com, kexec@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: Re: [PATCH v1 3/3] of: kexec: remove stale kho properties even
 without kho support
Message-ID: <azIoNZnFL0y9UY8b@kernel.org>
References: <20261224222938.811248-1-tatashin@kernel.org>
 <20261224222938.811248-4-tatashin@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224222938.811248-4-tatashin@kernel.org>
X-Stat-Signature: qdkqb16tiugzzogoyzx5g4iw67yaax3r
X-Rspam-User:
X-Rspamd-Queue-Id: 51863C001B
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1798449212-966352
X-HE-Meta: U2FsdGVkX18hPwNc0nt9gX1HoEzPSutM9/YgJaQlGm9NXCMqXVpYNpgUPwRDOlQ156YLgZABC3j4dGzpqrkmIMzH1uXXsW6LzOzK75CnGe3D/HPOPisE9rI932LI+U5EFPLRdoBJ0Toh+91YjYKP1LgiJSi5D+YQbQ3dVTQXy8N2DKBoKzYIWHbN4rbhHdItMQKikLPdMviWJP3P7FM/j5KkC118TzaGBlGzZ4uavezugPUwFOvFgkPkZ2P6kMaiGDzsn03A0Vdy1wZvBtMEN84kR2+At5JsWoW1D3RwqaW0GVWR8vfA1PQeX9D7Ol+5DE/Q9FgVNFdzZt5RwQHk3QyTuMNAC77V8t8mUCSmYDcVMa9k2H4Hcn8ogQMHDuyanwQg6JIGRIPmPxqjDs/Ue2YbAOYi8+8eGAEvfjnBb4oigOckdfYT/3LYiRdyY/wR6z8E/ej6WO8kj8FvQhZXrRNfp8x0a7p7dQ+Zqnsz7xFrbjgaXhPWcJbMVeOIk9l2vmzAce0hpwM4YaaCZuCu7reJGG3y6OUry/LdsNST/+rhUc13jzeFD6jOLwS4N/k05mUbIL/yucvFHoIgzRjA4qNQ0D8RrIueIjHVIaWakyajQ9IDx+AVVD+6QpOnYv2O2gd9R8aSk9xDFhrB0cZtCyWx6MyqxwJfW9E3Ld95jY6P9Xq7ciYAmzC8nDK/9ao4PiPcOt0IM3cL88ZcuNJqtO3Pd+UUI0AlEjNSxWageKKIGwX4jVzRec0psYDO5qX03u+BMRFfbm0UCtFXMmYSfme2D189wEeFv4I63WXWEZU64NBeyFWPBZGOpICuSZpXxxFjD/MTAcZk+WB7ujrRmU66vkvmXgYLNfgEXaeo+kvfQ+xX5G0MpccbI6iOqnQ3j040pEfnF48NJm9mK00yDuCC7/Otwm/MVVUHUahiD9FMqhM6FqnucFqyDaLoKcUdvcAbYeEGUmImqcpJ1SY
 kknZv//b
 txi7KenXLwHEFOf8UCUa6JnwSQ0UXLbArAp4cP66Lnuv796RH6KOJNGJj6sVWhV7qutQrQw9KhYGx/oR/7eRoE790BR8nibW7VI9ecITvJATdQiDjCeL39zFcChVNtRvTxV8UL/7Jkkj0TOveYoeNY51Vcr2Wq1dmO4M78WtOyxbuBKVjpDmloNzV/BjUSJYIqTYl68sC8ydIDLzDqqlb/kJfZ/M6KpNm9MpxyacdTow0RLNo0XBxBfOwVoJsynUMLuURoiRviPT27YElmHQD17fQQFby483ZxGPt6uLS5dCyzpqfoWbpn3wHftkjxgqdeosju86HAxdUj8wB0QgLW94E3GzVJp0urYjMtjw1dplHGaBjPYDNIRytYOY9d5Bw/OGIvYG+lUZVLXF2vLTJ8CduP2GPnU4b5uLQdAQjtqHKqmzkzReF6sQ4y11H5POJk0u3wNOeZClVDPYXT/6g69fARwt43y8unSsVVhKXj9v6QZL36m8zjoJF9rTF/PUlIwrV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 24, 2026 at 05:29:38PM -0500, Pasha Tatashin wrote:
> A kernel built without CONFIG_KEXEC_HANDOVER ignores the kho
> properties in /chosen and can reuse the memory they describe. On the
> next kexec it copies its boot FDT, but the code that removes those
> properties is compiled out. A third kernel with kho enabled can then
> try to revive state at addresses that no longer belong to the handover.
> 
> Always remove linux,kho-fdt and linux,kho-bootmem from the copy. Add
> new properties only when the current kernel supplies a handover.
> 
> Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> ---
>  drivers/of/kexec.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/of/kexec.c b/drivers/of/kexec.c
> index bb4e0d9bfd38..2c5e1edc1ed1 100644
> --- a/drivers/of/kexec.c
> +++ b/drivers/of/kexec.c
> @@ -258,7 +258,6 @@ static inline int setup_ima_buffer(const struct kimage *image, void *fdt,
>  static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node)
>  {
>  	int ret = 0;
> -#ifdef CONFIG_KEXEC_HANDOVER
>  	phys_addr_t fdt_mem = 0;
>  	phys_addr_t fdt_len = 0;
>  	phys_addr_t bootmem_arr = 0;
> @@ -271,7 +270,7 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
>  	if (ret && ret != -FDT_ERR_NOTFOUND)
>  		return ret;
>  
> -	if (!image->kho.fdt || !image->kho.bootmem)
> +	if (!IS_ENABLED(CONFIG_KEXEC_HANDOVER) || !image->kho.fdt || !image->kho.bootmem)

Can the new case go as a separate if? Would be a tad more readable.

>  		return 0;
>  
>  	fdt_mem = image->kho.fdt;
> @@ -288,7 +287,6 @@ static int kho_add_chosen(const struct kimage *image, void *fdt, int chosen_node
>  	ret = fdt_appendprop_addrrange(fdt, 0, chosen_node, "linux,kho-bootmem",
>  				       bootmem_arr, bootmem_len);
>  
> -#endif /* CONFIG_KEXEC_HANDOVER */
>  	return ret;
>  }
>  

-- 
Sincerely yours,
Mike.

