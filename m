Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 1F94A606A322
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 02:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=RSqkiLcx
Received: by kanga.kvack.org (Postfix)
	id 1FF5E6B05B8; Wed,  2 Dec 2026 21:27:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1AF316B05B9; Wed,  2 Dec 2026 21:27:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 09E156B05BA; Wed,  2 Dec 2026 21:27:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id CF9FC6B05B8
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 21:26:59 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 4595F1C3D23
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:26:59 +0000 (UTC)
X-FDA: 85501084158.20.207E989
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	by imf01.hostedemail.com (Postfix) with ESMTP id 6A4F840003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 02:26:57 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=RSqkiLcx;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf01.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.210.182 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796264817;
	b=vGNqgp+m7coxbGZcgt1uqLVPG2Xa/9oHPh2ioIc8tUMBVQ1WreVMc+xpQVjh0AIBtdwTU8
	TzLrBilxuSQKeoPnEI3XvrB2DuJz7XhYBbuCpuTVaR3v6YQED0S7EAAHSIvEZbsDcdAkRh
	nbrNmu0WAQk6r91FEdel8xvDOfUtjZk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796264817;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
	b=PBdPaRntgRBlDoi40Vm5zHNLP4OgMduLOsfNQhIbxzts1je8tfqvkO4hjpeUJtzkFuxGxS
	WFYK9jT3MSW6gDfhvQWLUFu0cMKS/Wx49TPq8xU4Sxsyui66duKw2Ay9vQyhm2twn5YpN4
	YDjiBOGZzUHSqFEq9eIsvECc6Ft1/m8=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=RSqkiLcx;
	dmarc=pass (policy=none) header.from=chromium.org;
	spf=pass (imf01.hostedemail.com: domain of senozhatsky@chromium.org designates 209.85.210.182 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so6645328b3a.2
        for <linux-mm@kvack.org>; Wed, 02 Dec 2026 18:26:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796264816; x=1796869616; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=RSqkiLcxjOsAcaMKDpB92dGO2vF8mccgZ+opZKW8q55CHBWwQPiS7HgxFbbMQARWww
         PLGOZ2+Ws80TbgnX8qp57GGY5Xo1he4STBIhXyY3skZde11aG1wrq6YDKYgZ26PaRdzA
         dYdK42IugCweWmvJ5XV8Z+1EvHvZI1BMckwN4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796264816; x=1796869616;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZuWHotirrXo5v4RAc/fyfjDZBuY9GdPowdqT6Eyte44=;
        b=yHnd/kDbfZZ+dm9s85V3b5J3FJb/IUwm27FqByoG1O9cqQSYZphEcnoyLiIaBAiHn/
         6oLwEIB0ElY+DE+JXE/fDu/VHk4CKE/OH1kz/30iIW5rvErheMY14OGdEgaEjhH+z6JC
         kn8l1adc6CfEOQHpgSk1jMKZvl9xMGbbcvivQGOxYt/g3jyxx4raUKYb3tO0fKo9qpGZ
         htV1an/FPBUpfWeMYlxnLlmCMTauUhHwJzrM9p3PtgyTebv/R+6rR0xA3plBQJ+D9eCQ
         cT5+JmEM6SkWHGACZVx62oEY4FHijt349wVIurjyh69gHnAdme9ddW0e7o4pxz/zm52y
         TLoA==
X-Forwarded-Encrypted: i=1; AL+hErE8ld890Hp7LhFNzotYmu2bIADRJImu4ZB1T9k/jdjUuJb783Gz/i7M6gG8p9pLQ2rVEBa7CxbR0g==@kvack.org
X-Gm-Message-State: APuU4Z/T62hRRojBG/aTP+VgDLGNHg5/ekHTBwMjYszljNQOQpCmtif5
	yMu8Xo/Alzm4OxthTvxYAuZcqkGH2WLvinQR1X7P/PEbXujbhB6RpbaWWIZ4vxZGBQ==
X-Gm-Gg: AZFdTZdoOxQvyGRq0p2DekwDEQuv9kixje/1TbEgujNQzxPhSMi5B+CJC3rKoJO7DRI
	tDmaMqMKC8VPTBjqtHxrbGFvUjiir97F8SVH008arCgAlVGnW1T3yUX0JKRJ1eGQRHS4kptgLae
	CFiK3QnVqJIAROj36RWZvvxcWTsRTe3SXAzVSh3UKNUf1bDhVzDFEGXBeegR/udqiVKBwwbGsyI
	uDKYXj7RJBkI+vOlYjjFx0afPwaf1lSBI+WPM21BhCaCAh/xc8bH88fKddEiTSWeQr9NOjvO/BS
	t8YY47ryvHW3J+7LTLGf6Ji/7KXVMPdLIafVdf6DDyjxCTCFFw4suRth0Ru7mHDlapA4DR5j+1I
	W9w9nX9aW6+pCMen7v3j+SewOxtryLJEbvVQwyVl9t9X6vfpbfK9mdj/M00O/0yAmHf1F3pIu0h
	+0YpSEI+YELb0Tu+pZ/K8newYuEQapqQUUlcnbss8EEXwjRQQz8qt7n8bbhYnBZkEj8n3l3Ftg/
	TtowiOaW1mf7bqvru8dkYcV3NX/0ypgJBdP66HWJ7sJOIqXDxDfYKO9sE22Wo1aqL9A1PDE0Vhe
	FzE0mvUpKq+Ps69A58Dshy/zG5ZCm760Ms7MhF5FOXhx1GoUaJGT5l8pO+g8Un4TMeunEA==
X-Received: by 2002:a05:6a00:1ca7:b0:880:4b56:dc28 with SMTP id d2e1a72fcca58-8c87b9cfac2mr43595284b3a.15.1796264816319;
        Wed, 02 Dec 2026 18:26:56 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:e18c:e957:aa04:7114])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8cc4eb26293sm19327408b3a.16.2026.12.02.18.26.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:26:55 -0800 (PST)
Date: Thu, 3 Dec 2026 11:26:46 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Nathan Chancellor <nathan@kernel.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, Richard Henderson <richard.henderson@linaro.org>, 
	Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, Heiko Carstens <hca@linux.ibm.com>, 
	Vasily Gorbik <gor@linux.ibm.com>, Alexander Gordeev <agordeev@linux.ibm.com>, 
	Christian Borntraeger <borntraeger@linux.ibm.com>, Sven Schnelle <svens@linux.ibm.com>, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, "H. Peter Anvin" <hpa@zytor.com>, 
	Minchan Kim <minchan@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>, 
	linux-kernel@vger.kernel.org, llvm@lists.linux.dev, linux-alpha@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linux-s390@vger.kernel.org, linux-block@vger.kernel.org, 
	Yann Collet <yann.collet.73@gmail.com>, Nick Terrell <terrelln@meta.com>, Gao Xiang <xiang@kernel.org>, 
	Chao Yu <chao@kernel.org>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Eric Biggers <ebiggers@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	David Laight <david.laight.linux@gmail.com>, Sungguk <sungguk.na@samsung.com>, 
	Jaehoon Chung <jh80.chung@samsung.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	linux-erofs@lists.ozlabs.org, linux-f2fs-devel@lists.sourceforge.net, 
	linux-crypto@vger.kernel.org, linux-mm@kvack.org, linux-doc@vger.kernel.org, 
	Jonathan Corbet <corbet@lwn.net>, "S. Biplab Raut" <Biplab.Raut@amd.com>
Subject: Re: [PATCH v3 13/18] zram: lz4hc: compress levels above 9 as level 9
Message-ID: <axDTLreo7yRoRPrp@google.com>
References: <20261202-lz4-vendor-upstream-v3-0-a53bffa82fbb@samsung.com>
 <CGME20261202173411eucas1p14d1249acc61409955248334d8cb8e96a@eucas1p1.samsung.com>
 <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-lz4-vendor-upstream-v3-13-a53bffa82fbb@samsung.com>
X-Rspam-User:
X-Rspamd-Queue-Id: 6A4F840003
X-Stat-Signature: iypjxjheobmspchfkcaaqhwcjjsakfo4
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam02
X-HE-Tag: 1796264817-197150
X-HE-Meta: U2FsdGVkX19pFShGkOneNdPddsF4F50DoFxfuelANT8qTV4v44W7szHvfe/sK/R1NFGDssXHBdTPwPuZ2aDNVmzOqhmfrWP2sachVIBiUQU4urcpmAF1kSSc87muPvYOjVX6neq97KBmLa8PftBAnXoRvodgKvFtYuzh9VvNe90w6EmdzEWlidE1okokQXBa6Lu4MNNRiqOAfN+uku/I9FHqpg1q9ue2PF74PrbKDu3hLwjV6UhB20HivygLoWRqodat+e9XRYDOTko3HIFLxptrtcUIndqDQjr8oPSpKKIpZ1ZRMwm97u8Su1kvRYnV3NiCu5G0MFqsigCelKyKwCuTXn0zZXexb/Eo3E7GdaDnir71wX1Ybe4fqroSdV4nMuhhGzh7zJlehTcoapTkO3CyOUtHtyQAHWlscLFZHXWsxPiDxrgLbh+TE8AMZFCUcH4X5zqYCH9dHmKew6csJK0KsoxlykapMqp1CsxzZh/JqT053w/kn2H4oFW4khFcMXZ/fQBYd7bDwpvQ8U2B2RjuO8PaK8UuuhnINaSJIPQ5338w0yK+qADW+J3nYQCBcM9opORK/gduVGAYEuq95BXuThqoAxQHyC/KX93s8hR6HvN+y8eWohaKYsHfjSykvMl6939gqGDGOm/6CZtYQXnIdnblEDjeMPuoanE45jJXCNndS1ymGWQob5eK9cQ0VG/rFktG/2FgUmh8PxMp19rEY+HWsqISd9ED1GAjEaGGrkXTCvlw6Oneeu4gAirUB48no0eMV7mCVnRufjxXC72m5JrTgp+N35jylErPGqKDR+SrFv9fJVF2VsSYLI7FllQ8GHrjVqulma48oEUZJtdItI+0Oq9MAgbLxr5VbSAUEdM6QyDV6RU/YOanLnbM2InTdqiaRnkaLr1bzwnJm4rLVgbe6ig4X0PlQJY78YQgx8qBtO2qViljY3j1gVDqE8IG2jJzs3ffgCuSG1D
 hnkCQ8t2
 X/nxnjng4yi0DtkOQwgBt/DNhKfL0s6jl6Bq/wcYL5AU0DNOWUtp3DHXPPggx8VfXodYMbkLTE+ckScqqJD1SYcgt291q0X8gSwxvhfsW4KQETDSFmopSCR+/yNq95MszNhl0rYdoN8CivZaD0qbLj3peqpljUzWs5g2O5Yvb/v6x14c7o5JAsdOgOMReCmWbyVPCmbkZcrQmEv6h5cfF//vNvA0Pn1Jce0qzndDgIr+iEYLtpp7hYjxj0RWPuskGI+v1ppJpJOnIJUi/c4/ohMlu2cWePuKd+YzoCCFtRXAiJ3e2tLLfwLg6jN7/ynADvmex//l9SumrvYTVkCaVGillclqrE4q31z6Wjt/J/NQrmm27GP3neLzmPvdm7szfk2fnVGmPQGQV2lWLjCH6HKkdVAqi361DiGrv5jrjrBUToF8ny2yi3Y9u20rzq9Zp2my39Aih2d86hDAK47F0YbnjgQ7xGzcvYUy51dupkRdjIw6w5JgAx3Ji8CKDopbtdIXDjpJI5KahjnsGqIL06PEKeHAt5pdfv9wnEMUJOwClCnBaxeIFIX//jjpsadlp08aawC/9y/9Xa7xmOgAmP4BWP1jXmVLZHCflU1vyRpfLq60oJY3Cd93urOO/SV4wFQYakch6P0BDxE0+VUtv4pvbpA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/02 18:32), Michal Wilczynski wrote:
[..]
> +++ b/drivers/block/zram/backend_lz4hc.c
> @@ -36,6 +36,16 @@ static int lz4hc_setup_params(struct zcomp_params *params)
>  		 */
>  		pr_err("invalid compression level %d\n", params->level);
>  		return -EINVAL;
> +	} else if (params->level >= LZ4HC_OPT_MIN_CLEVEL) {
> +		/*
> +		 * These levels select LZ4's optimal parser, which on a page
> +		 * compresses 2-5 times slower than level 9 for well under
> +		 * 1% smaller output.  It suits data compressed once and
> +		 * read many times, not swap.
> +		 */
> +		pr_info("level %d compresses as level %d\n", params->level,
> +			LZ4HC_OPT_MIN_CLEVEL - 1);
> +		params->level = LZ4HC_OPT_MIN_CLEVEL - 1;
>  	}

My preference would be to just return an error.  We should not correct
"bad" user input.

