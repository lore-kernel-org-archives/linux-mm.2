Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C0E6D60A3808
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 19:41:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xLo349B7
Received: by kanga.kvack.org (Postfix)
	id 909C86B05B1; Thu,  3 Dec 2026 14:33:22 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8BA7B6B05B3; Thu,  3 Dec 2026 14:33:22 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7A80B6B05B4; Thu,  3 Dec 2026 14:33:22 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 4B4A66B05B1
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 14:33:22 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 8F880A012D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:33:20 +0000 (UTC)
X-FDA: 85503670560.07.E6EAAF5
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	by imf01.hostedemail.com (Postfix) with ESMTP id B87724000B
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 19:33:18 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xLo349B7;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.128.172 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796326398;
	b=wpavDRtIeBjRigw3bdxbduuJL/yem5cm5bH6ra49mVViQpP2WhV4oJLSo7PoH3T/UWl+hv
	Hg4azBMESf8+w8UTQqPRna4zqjUW7QlGKSgqtMR/rfnUAWHEkraWyzrbCwtXuSupNOJtiJ
	tC70zn37Ex+7pWlRZB5GlsR48oAchMY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796326398;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FppSNc8yBGyb7aGO+J+Xtmrgf1nqSQBU5UkSf7pEwOw=;
	b=zrG0tDiBLn63L/8N6UjWZrR7RirHxdZ7k/FnEEvqlPKKVnsTDO6oFZsPvNK4nHiArf/D9Q
	rtRWwjlZz/xFT2/3Tlhc4ME6B2as2w4fc1G6KUaAu+4Fkylz+8JiS2bjO8tjGF+st0bP30
	NdXh/Kh2d/+92RWaaoKg2hN8VPaj1/E=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=xLo349B7;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf01.hostedemail.com: domain of joshua.hahnjy@gmail.com designates 209.85.128.172 as permitted sender) smtp.mailfrom=joshua.hahnjy@gmail.com
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4fb5d96b3so3176587b3.1
        for <linux-mm@kvack.org>; Thu, 03 Dec 2026 11:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796326398; x=1796931198; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FppSNc8yBGyb7aGO+J+Xtmrgf1nqSQBU5UkSf7pEwOw=;
        b=xLo349B75HZ6tcLb9uiSkgz4l4OQ9fubtcFp4K3r/v4ypm7k2eaUVbBIUXxSn5WK7+
         mFR7R2L/FsTMNjWZ7lcdwQHUUAmQ0ius8mRDd9N6f61R+0Os8x7FuVeA4QRB8zj41U5R
         YXyKV5IvJG0eT0Ex01vFAXtWAv657VwQtYLDIVAx0UC+1hCAB764HbMbh20Ycw+l1w/z
         M5Wez3tlZWsz4Oqu/8cGFxc2ob77BUNrgnrY9SDvpeNJJV9Ph5yPG/TqHURHBiZaUvuh
         G3NaSuggknS0BXW5wM1a6+xkv+SCx0918citHrzIoSBdkm+FS7Bhx2HeGYAKjks7eqrG
         rN+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796326398; x=1796931198;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FppSNc8yBGyb7aGO+J+Xtmrgf1nqSQBU5UkSf7pEwOw=;
        b=q9DCrOJHAC/JbeGfJcRrS41IBNkMYdVpdQwLdmZNoo+NRhLo+q7EsAROuUzLJEEJSt
         v8fHmcYz/bsGlkjdqLTyN3RMTjt75d199x1RqjhQo4jGmE3SlpeSgQGfBVoiziO2z/hK
         0lOFcKvYiflPj2kU/KheuRglT5ded2s5QoDC6Yuyq1kBOhsRsSlyx0ZKB8RAEBrCUf7C
         6V4ucoVFaPgZSU4mJGYQ0E2DQATNN8jaAwB+J+vVoQ47FEJwVElk5Ou8wWk+ZqubfoZu
         pZcatDmJpdPO/onqIwlc6IHBVoefjxNQJ6t/4OlnitOD0B7P9DQG51dJiBc88GTp8VGh
         lwlg==
X-Forwarded-Encrypted: i=1; AL+hErG+ZE5/6Wlhnbhccrw79+CLt1nxbFxluuYKBKLAEg22SPJIQ10Ua07EBOuyYZzHBCHuRXUBLUBWLw==@kvack.org
X-Gm-Message-State: APuU4Z9olQ93DQiBDe3YAiM4ZSEXSJ6JBXIA7eWBXjO//tdzQ3OTgTP3
	/qLl8/oJ8WxQfnkGuTWuN1fuS5AKJEFKwXEXW/Fnt64sLHdgMvOSG7tT
X-Gm-Gg: AZFdTZdsZLZHI7BY0fJL50B114Ar5NqqnOjddPxtda+Xo+WPnyh5FtOH9jlLXt959Y1
	KSOkL2UwBIh/YzapYzV3bcPee3tYjZ2eVDjJsf79u1awlcjiA+Acga+QPn5R2qOMsytt/Oo1hiv
	iw36A25e56Srh3TFMF5sSPeV1NLBIKYqyYP4QvDkAO3hhjf7HsBKgTYDA9dLWDgSQYo4PViOxS0
	Yb5EekvkbLQPV8WbXssCoI3t9qogneTNKP3MrcUk1vFj2qo2pUQrcHsqncm17pn1GdphIamCbfd
	5t1UkPb3cNONC2hQDLETYdmlPaRcmBnkozUUzM0K3EstXQ9a6/SQEsp6lK+XwMXbYbWorg9C9G9
	bVE4UzKXLH2wzBn/2h6buFB8GVtb/wMm4QE8/QWG4zDONywL3mpHRLutw/RHMi074ecpJb0/f96
	85Z176BdGd4aU+2sPfpw3OPqm/eDBwN8JlBKCzyCe1tkRCm6+Gyqp8IOhsZwN5JIEfC9yOSMqvL
	a7kqxH6cYRRPlbrOzfSJpV642SqSQwxe/eBxdxv2+Qm9RxAOwJxMe9C5Zqk8sYJQJ1lmm2VWwDR
	z1eKbqKmE8FtbT8IpGohgBiQrvgAhdvSC4JDMlXxMnnQmIirvgLlMES0F9H6NOKmC/qG0ntx0Zu
	ri5Wz
X-Received: by 2002:a05:690c:9990:b0:8b5:9d75:1856 with SMTP id 00721157ae682-8b5f5d01993mr17242867b3.11.1796326397656;
        Thu, 03 Dec 2026 11:33:17 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:59::])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202bc515sm181744537b3.19.2026.12.03.11.33.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 11:33:17 -0800 (PST)
Date: Thu, 3 Dec 2026 11:33:16 -0800
From: Joshua Hahn <joshua.hahnjy@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Sashiko <sashiko-bot@kernel.org>
Subject: Re: [PATCH] mm/fake-numa: fix leak of the distance table copy on
 errors
Message-ID: <20261203193206.3155944-1-joshua.hahnjy@gmail.com>
References: <20261202164612.1573222-1-rppt@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202164612.1573222-1-rppt@kernel.org>
X-Rspamd-Server: rspam04
X-Rspamd-Queue-Id: B87724000B
X-Stat-Signature: 3wen9bh5hhjiw1brbwnobqp7u8fhp7hi
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796326398-397594
X-HE-Meta: U2FsdGVkX19Yp6p8XY5kwc4FH2yFUY9I3fGbElzqIgpkTGkGwFiEZR1A6ZEUHDJKVM5H2r1m/tUe7niyOxzjonclo4zobE3bTo6TRZJ/PUSy304g08Zov05Jd10ZZ10JF+ln+MLZl7CigywtOeVkX1EqvY7tBNFpoM+bLFOS5Gvcul1F2lABtDL9Mqkr1+H4HDSMHDXk8di19fYJ7MOdNmoKwdudyutehz/Jm+yO1pPD/LCUqy0RHs364k857wOaiJsRMY1mPSGiZmD2eIXW9Va5dO2pcMMpR8wn0jkC7q6cnEmOFToGrfvB/SEiJkIQhnuy2M7SJraX2X98icilsa22LDDbiJzegJ2kpINbP4ZZZSBfDcUrJf7cGi6hHD9Ebo73KSnTEbFCgZSPcV9LJGY0l+rkwW3iIRfqGBGqZlbiI9wFaylTG7UWv7B8vpUykISaR+y1tyy1K6rxlA7Qk4RTCITE06iaQBNVHFnufbpY26/z/MHqcU88jNvQGt2TMSIEhvVR/tv+hVs4cTWQMODcGPpxz5MmZxC06v9e/wPZDEKrcLHXHaLPFwAd0dFY6Xxhb1bvg/24qE3t3CK4hu342zp535ad1PF2WsYy4GJ9DQqzA6hMqbVB9y255qibZaM7/cXOcQ52EBTHmYp9MQBSCQXBmiM+iI87VZZAFVZtbuzZwoCX5s641ii6gkkoRyyr4aZiAkJ7ZtyXzEk9JPkpHrvPMR2kgYtDCM1f1EuOfEKk9UX7x/hvfRmjCdoykXu9L35HmCC0INBhji79ebf7EXpyrJCJxdl7a0fNyyQQY6xcCuaweb1+Dy5UhACb6TiaxqUjGiX3YceBqkgDJ3v6qiAOTT+LqAMO/Aj/p8Qixg1OCkBlruwDfMIOLS5p5NdANMDTjqNymaM8TVNDARZiy/5HB29VlkiNJzRIvLbvqTZ249aQGsvfKk5+MUfFkF/TGh5w1QMtraebYHs
 8Nk/okUm
 fpHq+bVUB/x/m4LINo2Ul58ANtj+8Yty8geN+HDhKL57Zrlx9xNP+/PgOsP1dEr0p1alH7tWvW2/YBXv8vjxzvV9fnlbw77ACSf2jbC/WwBLwAObwBF0es5RjUZW5qD8dRW/83iKczacerK7Zn6K0JZ9NQ/6ykyPmnMxQphe69WW7NO7zh8++L8fPS8TI0k0vb6tDcqDqZK3snSWlP8Z/7JkFkwbjhtggaIOSrg2sBXWyQrExBt9SH4EecuqHlkLXYa8dEC2Lu0IZcrbQ22I/PxV78VRzYAkRB5Z+aHormIawn/51dkDXzhY+FHy4bGpTOAO9YvP+ystwmCBY38m6Z5FlfQTaaAfTZ3yAdh5WWEPjZJ9h6oNimMhamnARccA76L+wxmQsgYMcHZ0Srmhx48jPs67z10gNMPrcRYJ6PmC3leIsxZWNRXKRFQJTExVYHonG3bJ0s5grPQPelybGFn6Zjnbh/Z4V4u+46Mmt+Cemk582Eet9vqSMqp7feOzdzm0nwm0qHqE0vMKTP4cxiUmqcjLBI9cnIrmXm+yrkZ1dNmrkT7lcgtTRG6jbmqQp8dJMGY/fWQd8FdOJFBNhmNDDDO6rFBAj0SiYjvnF+Nc6XjHpVJvMWMKmNDWOMZOK2M/XJ0WEmujcNJa1aputTHD+DFB9GcH64b5xT7tX7hN2B3PjDv0Xd1sHPxdtLdpbMWLNpqMRYTe5g0e3r2Uf2cZnXQiatu9axPKAxREFyWSbW1oeah+6iTKYUaySKCchB1YtgMYFlJcGqzr2+HCGErhIz/wAM4cZ0JDELUR5Dx1ruV08/cAlOkrnY+Xybhq8n5PZLKaOHl9l5kkLqwkoFR44kxf2flRYOMPS
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 06:46:11PM +0200, Mike Rapoport wrote:
> From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
> 
> numa_emulation() copies the physical distance table before calling
> fix_pxm_node_maps(), but if fix_pxm_node_maps() fails, the copy is never
> freed.
> 
> This only happens with numa=fake= setups that fix_pxm_node_maps() already
> warns about, and leaks a single page on systems with up to 64 nodes.
> 
> Free the copy at no_emu. memblock_free() ignores NULL, so this is safe for
> the errors that happen before the table is copied.
 
Hello Mike, thank you for the fix! Looks good to me,
Reviewed-by: Joshua Hahn <joshua.hahnjy@gmail.com>

Have a great day!
Joshua

> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-96a473a0-2815-4091-910e-970513fa6467
> Fixes: 63db8170bf34 ("mm/fake-numa: allow later numa node hotplug")
> ---
>  mm/numa_emulation.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
> index 55f26b22bb0be..d79b5e42b5415 100644
> --- a/mm/numa_emulation.c
> +++ b/mm/numa_emulation.c
> @@ -546,6 +546,7 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
>  	return;
>  
>  no_emu:
> +	memblock_free(phys_dist, phys_size);
>  	numa_nodes_parsed = physnode_mask;
>  	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
>  	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
> 
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
> -- 
> 2.53.0
> 
> 

