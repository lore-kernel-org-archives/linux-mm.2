Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D10E9606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 02:09:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFmhE53l
Received: by kanga.kvack.org (Postfix)
	id EFD4B6B05BA; Mon, 14 Dec 2026 21:09:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED3656B05BC; Mon, 14 Dec 2026 21:09:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E13D26B05BD; Mon, 14 Dec 2026 21:09:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id C3DC26B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 21:09:44 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 5BDCC1605C5
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:09:44 +0000 (UTC)
X-FDA: 85544586288.20.462CE90
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	by imf15.hostedemail.com (Postfix) with ESMTP id 90FA3A0003
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 02:09:42 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eFmhE53l;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of nogunix@gmail.com designates 209.85.215.171 as permitted sender) smtp.mailfrom=nogunix@gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797300582;
	b=ZVu2yajX/nsiSAs/Yl6AKRX328MnuQIpfgx5y04+UEByrUTL56b8S8scndDneous8FTwPU
	OgCovKMuWsW/Zz+799vYBkdXFT9t87SM87bZpBbmgRyabuzKDjeGQjrvhwXxyyStMYf7jJ
	R9OXoBI6U6uKPXtDO4Pe9FPYdhACzQE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797300582;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aiTRr6rVv3oOyhJqMSj+EAVDYJliSAn0rTB+k3ghdQI=;
	b=2VFinE1N6rR7K6cHA9pvp59y3lcEE5Rh+neQV+3YpOtOGT21x3uRy/V0MbongvQ+npg8AM
	NNBI8H1cwn6BptX6SoWADiSJC5YfaiaoJKmcrSJz/78zaAY2HQO9anvpmg9gk3COkUiAuG
	YmwASO2n69HqdvWwIO0ZXE62uo028Js=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=eFmhE53l;
	dmarc=pass (policy=none) header.from=gmail.com;
	spf=pass (imf15.hostedemail.com: domain of nogunix@gmail.com designates 209.85.215.171 as permitted sender) smtp.mailfrom=nogunix@gmail.com
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3c73bb1c3so5095a12.2
        for <linux-mm@kvack.org>; Mon, 14 Dec 2026 18:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797300581; x=1797905381; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aiTRr6rVv3oOyhJqMSj+EAVDYJliSAn0rTB+k3ghdQI=;
        b=eFmhE53lmz6Y2vRLhx3Xk8lJCnozAKdQ68y1x+J5jAb/6M6WWsvdX/q16EWt/bKYUU
         nMM/XdV0iDErhBBCkXHad63HQWZhOTLM8Rka/RuHejI17OOJaUV7KRuPwlFMeHtXsMSr
         MUQ4ltf+5iEUDspbkkMsZOacIjhVarf3Fh79Ns2pJm/sr2Pgfoy9/I/VwMchNZYWEFQ+
         nMKh8L1Ss+oGA6H/vldtvQSyTW0UflifawfQOotUWtZKj2kdVyeLAON0CCvJgK7ci4WE
         sY9Lg0GknWUv4dZf4AyLB2ZbVXdUYb+8exzl4bwOCrsj5eVo2uXpRQxj5wzfgSO+Fe1/
         HFHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797300581; x=1797905381;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aiTRr6rVv3oOyhJqMSj+EAVDYJliSAn0rTB+k3ghdQI=;
        b=lDRofr3J+U7oKfQt6SwJu7cvq8kaPG1t/E0B4ihKlNl7RDP9gsF/iF/y9DcU1pwfoc
         2OpDSWwf5nrajJumwzNQItdxqJk4TV1TdJQwZnqwv0qDX8+YSpWBw7uQ59Eg+hEy5s3J
         fbn5e/xvwgzn6CjCnNGlS45mNMCbjFfj4wbxHfOCuQF233z4+JHMjYJhPAUNcRBSATi4
         +PMiqvXafy60P+pWXtuwf2yYS6EobTE7MjkfT/QFPEipAN64iQsrxEfD+jdDueM6xiac
         T1Xj5LU8dSmkpGiswZPMVz3I2Ku14Tq+sqRn+tgbD32yheo32PIEN2tcm2SDhjzXNffa
         OiQg==
X-Forwarded-Encrypted: i=1; AL+hErH/Zu3SbPAPABMh9ANXjce91gXVfQmdl/R02kVOF+O977RvBI9fZcWkHZyOjmbwDPWR/2FoluSKYw==@kvack.org
X-Gm-Message-State: AB4q+uFNkAvsxfu/oNE/hCjb/KKIHUojeOzsevWC1BuK/gAB2Yqo9XtW
	MJeh+sEfEIMBlaImEw5g+nYb3p65A4/6UTC+hrP9pPtgV4LaINVfGNnW
X-Gm-Gg: AZFdTZf6CBAdD2sn8WDtXHM0YcugyFt1BsUvc1q/9DIwhlehfQNK/GQ7ufnnfZ21PV3
	m457EkcG5U3bS3VaedBRrZi3Mo8sHX/0t5ce7iLKjKIabtEjRvK/OZPb3nlXGerYfrKElrT2Nxi
	w1IT+P4KwPSaG02UtrRx6tAyDCt1VK45EeWX/leUGUd5PQ4ycto5/rJ9BhFmBzz74u7dFbeuj5c
	5Ymdl7LTzrSjqmNWV6f9lNDuPRA3QQjL7uo63YFMqZPWr2Cg9IN92TYXeQeROjzRSYLgArrQ11g
	27CbZAATDZ3/OD5jiuU3u9xVDg2aJdknd508npQ6/LZfOhBB1f8cQBUI+KOWvZiHeB4kjZY0lMm
	Z4i9D78JAh4NyGoY/ucQ25YfZbHrkomd4wQy5tQG6PUfBDIy2043AC2NfDzRW/pOgZpRCXdx0WN
	V2HtCxE8DtwCG5aM+UWPF8YqwE5P/rZIhw3IQc3lbFYUoUvq5NqdsxRym8+SHXF8QIjJRn2rawI
	tkoDstgsXvlHg7cr26PiSHX0F14i9H3biNZxgC1prT+RTxbkLbWlFYqWTFni3jOKg8r798PDxmw
	1ctVPVmhIypz4trxsnowO7yZxlEw
X-Received: by 2002:a05:6a00:7692:b0:8e6:5947:6df5 with SMTP id d2e1a72fcca58-8ef4dbb461emr770121b3a.2.1797300580377;
        Mon, 14 Dec 2026 18:09:40 -0800 (PST)
Received: from elitemini ([2400:4050:d860:9700:75bf:9e2e:8ac9:3001])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm206882b3a.10.2026.12.14.18.09.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 18:09:39 -0800 (PST)
Date: Tue, 15 Dec 2026 11:09:35 +0900
From: Masaharu Noguchi <nogunix@gmail.com>
To: Yosry Ahmed <yosry@kernel.org>
Cc: Johannes Weiner <hannes@cmpxchg.org>, Nhat Pham <nphamcs@gmail.com>, 
	Chengming Zhou <chengming.zhou@linux.dev>, Andrew Morton <akpm@linux-foundation.org>, 
	Jianyue Wu <wujianyue000@gmail.com>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	syzbot+8c0d16449ca24f4c9d82@syzkaller.appspotmail.com, Kairui Song <ryncsn@gmail.com>, 
	Shakeel Butt <shakeel.butt@linux.dev>
Subject: Re: [PATCH v3] mm/zswap: make zswap_pools xarray lock IRQ-safe
Message-ID: <ayCfpdLcUZ6T8eId@elitemini>
References: <20261213-zswap-pools-xa-irq-v3-1-ae34b0074e4f@gmail.com>
 <CAO9r8zPop5S72P5oz1dtBB91bHadxcnY8Un2Dfq02pqkEg1GHQ@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAO9r8zPop5S72P5oz1dtBB91bHadxcnY8Un2Dfq02pqkEg1GHQ@mail.gmail.com>
X-Stat-Signature: 5pxa4c19of9peyuo3dok9c3yncag5yu4
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 90FA3A0003
X-Rspamd-Server: rspam07
X-HE-Tag: 1797300582-263144
X-HE-Meta: U2FsdGVkX1/tEs2x0EZf3h2Dp8KPfzYQt3OfzDkdN1SGFdvo2bpKcwrKT5/MV/T6dLVWj3bN1Twh8/7FB266s3N9m1Gsq05+dm1fzniqxvCEkW5Bf3FfmExbmWseIYJclmTrV/IWxElC9RT0gYIalor1oJlzotXKqImjN7kEFG3e/2A1fc7af5UPUriYwjMAEFkrA+VJ7NgKyC10meE3gvyF0WUDyGX96v9MaI55XuibiIhujAldNRxPFMg5vbD9O3mlBayej7+Z4qsNa52SN7kGyQ2DcOUEo8W5NENRnBTBPQNhyla5ZP8ilf9lMVlMtnSwJOfGweXK1lenLaNl5bxa++49Vsq81Qyf8Yr5JZetvpGgfXvlRaIkv2MY1ek/FpAmypLoJ4jC2VIQWLzB5cBLYFy7zCH76BxXXDx3JZ/kXg789LondtobA59ncD8CA0gWb73OjFsgNEoeCv4UlXUxjyhUWjmQkzQ2EAJvjIO/0trnc3gVrU7ZbeTf2r4KqZbOuTISOt2oOXhCKjbu0qHp2LCIwaqFaKLu+0GyUiTwMZ3VKA+Sa5/sEIx6DEdE00/zRhzrhXm5Htgfmf6F3bGCV1IMzjK7xUThdSDmg+LQfPytwwiMsXXdpKElEcebP+eUYsGmkj3/12ePEG+TMsY6vMZqXOtvSHnzUUUJ4V7Tn8liTpOfoYAuK4lKE1axlyMTHMMnyZJc4mdRFON7objWYAPn+1ewSFxpvX1RF+qGSMU9qLfdrFHDUMFyzkz88amjfRCFCM/nxrbyBLtnPRExfwmVufOx+wWldGOLw0lVcmyMrSCwAoGmzzms0lp5SxEpAB49n2M8z78Jrne21VFCmK1Laxy+KhtLiHI7W4AkRNaEWmsY4U9Z1iuR2jkxC2ON0aASljeVUryBhCiS4Z4BBOKhr3WgLz0wFQ39WL7Um6M+vW/7K+RY/LByyRORY6rQcGW66XyP5RGtZ5p
 snZvCSey
 vBockMEB6XFh638f/C7sAF8+QkPIE1GnvR10uaXVGicfk58vnpFJ8rFRAKoYoqeKhYc8gT6x8zcYi68sMwxoHlCmSZEUj+QKQCM/o285EYbCY3X1+io58pAIo6qAkQgUNssldYy+0Yek7BOLDjttZPpBHJXekzt27k/zMiuCXGeq6K+9qm8smWYLfjWLcoTo85YLnWnFVMyI/P6WgTWwSB20X26wWkba+B7J/ZFBfRhwyvTNfOSE+hQtEBBdsHKGrEL40e2ePHQIA9xrTUU4oXCpiJyp9tZMCW0Dv1F2ZWGVFeLsJIi6A/oGV3Pxq56VZsrBbe9vwdJQ29xUbf52itHVQbmIc4mUFzF09wCVNATgRbrgzbBWUTx4/D+i/RaWNpI9B27QYlsHYXyD/mq2F1PCo7WDH1rYmwL4U87m7CjF7Y2ibGAEjt6UXb6Nj9QcafoXNBZ1fKKppxqSI3G9BfyecrBVgVXbjy8ft3e1tng2Purd0n1GVTEwJM/xfRDb4v+4OBf/Q0OFOQ0ShlZaVAiqiV4gQeYPLNtwvIiQuPFrsJn+Wr+8WNX83iDklRX48E/YpesyoclpHadsae1hrvU1MsqI/gHx2h5LizdjzkZRpn0FAQScHCAESuWy+KxXW9gRkTMMNFnePFqVUeTolW1uONRDnwz/uiAEw+i47jkF7AhRLXyDbgBk6jIBB7GIXFlJ2mHA+a8t3sheDpEnpn1OeWd7RhX+AZXAhJH84xQyWZd7NsDCUbOyYLR8cXofCHwp6rAfAmmiv/sqGBvkTz35i9qrnTFVJw8YFyEwLkP91MYwRmCZhDPl6GdxOw0bCwV6QngMLvUW/dM66PK/wTrQH9hPoNtTCk545HjmbQTMIoIje5TVfi6wbyg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 07:51:45AM -0800, Yosry Ahmed wrote:
> Please do not send too many versions in close succession, especially
> to just enable the changelog. It's fine to note that the changelog
> needs to be updated in the next version but not send it right away.

Got it, sorry for the rapid resends. I'll avoid resending for minor
changelog/trailer fixes and just note them on the thread instead.

> Yeah I think it's possible for this scenario to happen, although it's
> not very common to have multiple pools at runtime which is the only
> way this can happen AFAICT. We can fix it as suggested in this patch
> by disabling IRQs when accessing the zswap pools xarray, but I worry
> about having IRQs disabled when zswap_invalidate() is called. That's a
> lot of work to do with IRQs off and I am not sure if it's actually
> required.
> 
> (Adding Kairui and Shakeel)
> 
> Does __remove_mapping() actually need to use
> swap_cluster_get_and_lock_irq() to begin with? Or is it just
> __memcg1_swapout() for the swapcache folios?

I'll wait for Kairui and Shakeel's input on __remove_mapping().
Thanks for the review.

