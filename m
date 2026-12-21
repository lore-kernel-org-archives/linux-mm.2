Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3C760606A332
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 09:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G0hS+GxD
Received: by kanga.kvack.org (Postfix)
	id EF9F06B05B7; Mon, 21 Dec 2026 04:36:03 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ED38D6B05B8; Mon, 21 Dec 2026 04:36:03 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DE92A6B05B9; Mon, 21 Dec 2026 04:36:03 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id B792F6B05B7
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 04:36:03 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 3EA01C0502
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:36:03 +0000 (UTC)
X-FDA: 85567483806.27.AF0AECE
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	by imf15.hostedemail.com (Postfix) with ESMTP id 52B23A0019
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 09:36:01 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=G0hS+GxD;
	spf=pass (imf15.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.176 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797845761;
	b=Oy020Dkos14QkonvUhNTIIqAMFMZFqmIp7wsJKPV2JRmV9F5phvOflAMYzSqsvqysvopff
	PFlHTehPxky7R22o9h7HQEXwJuV5Vnh4vjFG0r47F7ovDwD8bRwuxfvgB9+VtW6VLfGUTy
	+7JC5XSrQKNnkP4y+GTL1Kxhe+c8RHo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797845761;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=wIGHN0sysowzFdmHIqEOEl7nUTAOzhkguGSK2yglJOI=;
	b=a5yCCvkrBrGNC6AN/ep2fuOrZA55XMik5h7T/QVysoH87TKXmVBC82e3iODYLWYdNXOsr2
	T4qv4hm6/OPbMxA6zuxtIXA9VDlcVGpAopYFil7kF0XOxxvrISoQ1575ljoS9VycU79weH
	2IQZIcxXr9OgGOjA8JzQLZmZpRYonmc=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=gmail.com header.s=20260707 header.b=G0hS+GxD;
	spf=pass (imf15.hostedemail.com: domain of lianux.mm@gmail.com designates 209.85.210.176 as permitted sender) smtp.mailfrom=lianux.mm@gmail.com;
	dmarc=pass (policy=none) header.from=gmail.com
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8f2384e6587so1105028b3a.1
        for <linux-mm@kvack.org>; Mon, 21 Dec 2026 01:36:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797845760; x=1798450560; darn=kvack.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wIGHN0sysowzFdmHIqEOEl7nUTAOzhkguGSK2yglJOI=;
        b=G0hS+GxDe0BAOGBOfrh0G5UQHAqMfWkTQpZg8ZEHzC9LKy8wnY7bvXE4VHOLHKrDKz
         GBiHDIBZOeG+6UnvjxWrssTHFJehaNrG0GqJWp5/YcKxd5Y7iO+9ey3kZR/VUn+qoqRW
         MTNe9B1IekUsRZDO3P9tPeeeA35oTiclA3bYhQn1b0D2ixlQZu/kv7m+VSxe7AGRT1zy
         SdhLLQ9aSjR0aIx9gsMTQqhyI6ZnA3Vc6tC/7PJZ+5kDp56jETEaFKBlxh8rwx5BFmup
         wru4fKBzujrq3oW9YPdeTIk8LpBcY/9Y4E7IJZKFEorrV2LOp/bVvVcvfzEq6ozRmPTu
         GlEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797845760; x=1798450560;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wIGHN0sysowzFdmHIqEOEl7nUTAOzhkguGSK2yglJOI=;
        b=miwIpPT5EqLkEGDFnGSq3OeSKm/+TJZDvDF3BPZB3j7olNQhYv7HTt0K2dtluxNDHr
         ZkXl5e+5yyLwZyhZCxs5sRFKZuVv1sJ3Qwii04HBKOaTSyaGdr6G4NOzIJpEVofQq4Ku
         /NxEjTXp4nNoWn/xpZ/55HEToPMEIDGm2SunutCfkPFSe7cvHG3PyoKya2hB+wJvbxcT
         WVOu6Eqp+Ihgle2j20WksaRbWFYuFJA9/tTvJBOKwALTIIW88Hqn6XDM85cFGHJIbRQe
         Iy8BAXy8r3Mw1YuJjK8T7ICTMfBizax/MLR0SCSg42osyaoqgGpGZ4r7+xYcfOE7sOB/
         OldA==
X-Forwarded-Encrypted: i=1; AL+hErFVaDU7wK24Tfgd8A+9EL7XKQRvI7EMF4mEJjZ8EazrF+xBUSdHUhxNoyTNbYu7nDA5eOqp6i9G8A==@kvack.org
X-Gm-Message-State: AB4q+uE2PfZ4qbAMjeO2VDc8oDzI06tfEK8RGbM/pxQBJnd2iFvVegC5
	4/2gHqz+fZeoijXoXXQ3AG+4UfkfEZ2YYmeqxAHL1Oxah9IZ7pDAORTu
X-Gm-Gg: AZFdTZeZOUhHbUNHKY6Do5Sxob0Dg16Ut/UbWdYYf64mqRkpwV3i4vc8pd6f+oOSBRP
	UFBGxriOvopIeb/GACIFUV7DvC7G7vta9svz9dCOrgQ/lHNThphSKZfrI64yWekO/PmQCx43iHw
	ezob9/575IM3CkXbyjuWgC5LUpnWbcrfU+35aGqntUhhgJNKHPQQabUno5PaCwRTRUA+VYUt/O2
	LAGKYN2sxOtYiB+9n0jW33DHX11lgnfoJeVscsgC2faMOCNeTz83N3oHwqOfy3FlxyCSOXaXfMP
	LhaanQ6GkEUW+qPbil+3Dmg7bKp0SWqRXUeNmjPp0DHnsGNg4CNk48Iny1AlqO42Oaq+3ATdUdc
	jpkU+qNCXiBr8BtCzDfGO+fPnDs6MOjDKIJiCaiooDZoF22ra0l9dcODJriltnSrUvkikk4OXNn
	K/LBZmbn36dSJUsESpBZ/EpTlyNNvAZdEPRXWF7NtJfPvVSq5ziWn+X+XCDFdtu9tbQ+IHJVD29
	VGSJzHwGDGZAa5v3w+hgQ4g8fjqgqSFasFiISsDmfh1SeAFK4DoTHyYZyXvEXas3PmGcyxatz39
	cVD0gouWPQl5B7rFX1Fpmz91ArDrEIPQ7Tv2kluZwwd9InI7PFKVGWaN+RZBv1XEr8L+QfZ5Niv
	LIUlJ0bc=
X-Received: by 2002:a05:6a00:4aca:b0:8f2:25de:785c with SMTP id d2e1a72fcca58-8f246d95631mr4625043b3a.36.1797845760057;
        Mon, 21 Dec 2026 01:36:00 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462928c5sm4963145b3a.51.2026.12.21.01.35.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 01:35:59 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: Xiang Liu <liuxiang.277@bytedance.com>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Barry Song <baohua@kernel.org>,
	Bo Zhang <zhangbo56@xiaomi.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	Yu Zhao <yuzhao@google.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] mm/mglru: fix premature OOM under min_ttl_ms
Date: Mon, 21 Dec 2026 17:35:28 +0800
Message-ID: <20261221093542.48744-2-lianux.mm@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
References: <20261216084713.3037720-1-liuxiang.277@bytedance.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: dtua9scf7fbwp7krcpjf18xsbpbs77pb
X-Rspam-User:
X-Rspamd-Queue-Id: 52B23A0019
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1797845761-454615
X-HE-Meta: U2FsdGVkX1/5azqo7TvWPD5Jv1o1JnH7O3KEXi+ZhOS62zxYOcwH6LOnIxe/JRCpsdhbVohWX9LfEG9FlXLiNOsQrNTXsUwAwLzMYEgbU+0PEV4ypk6/2zBVtpNg/y/qJEXf48qk67HPQ+C2HeGMIzZXrLrLdVQcF5Z+eeO2v63KjMQRklUD6QBVabQbSZP57qviMHyleBsgKrU/8Tg8ua7FYWYOB7HX51lgSTBYpgGTlBZlkhXMYMlVi2qlo681p4kyWeitb1K7f1ZFl1xgmWyCmEqs2UBp/yjFz6W+1I8VEt05yQtxNuUedXaos5D0HzvAyvNKFba1GnjDmhyZw9Is5bbaunDPxHDO3QfOQ8HNwpyR7ATQiPryI6Joqlu4eBIA8w525M3UCElShOKJHn7eti6vSw4VZ+dxdCCR2Mwo9KCoS1xHEfnn1IakRacKlvKrauUOVygeuQhWm6PaMjeZBBhI65EWdI+57cUV+n26RsoviVvP4WBkiZAswQj1456ClM4r74XMwyBBPvmssQMFocy/f94Jf+oH1mQ+EERC2tRaN3dlYbzQC8V4K7k5oXQeuiHS5SzFuzrxL0iPpoThnIsxYGdZIAFqsu1r9sSVPy4WlwYfFWAPxplwc4KJwuljQ+hy6y+pXuyHaaghQKvortc7nsubN19Ufs8+1tvusEaMJqSsrMMMWXHeiRL08H8jyGv2D7M681cyH8ndApJe2ijZZ0unUUOUfB++SnMXHNFucTyNBBGIU+F39OQU6buY0AYA9lVeNA1MLpoqTCfGB6eF6nZnfDxx5x34zEIKd2NLkzYX3WxT0I/oJHiQ8mXKEW7aLCzjY7I1m7VBqBQIMZ5/ykECbkima0dihZJ5b3oQwQXYWegLNgHk/euZKL8egfgVXVSQQm2JPXaEOjEdm6ckK4mxSVWR5fQas+iX2C+OjHTic0cIFl0rRUjOEeVh52O7rpWm48amXas
 UKM+JFow
 /4uERBf9jJbS6SKLXKVoGjkBPyq2bZOKBEVZ26MNk0jfveYxE1WeqXI3J6JVZbMT4Cq/PFH012PunDwOpuEzikKiNf69QbiUs1xQ3EZaLxZ/NhIsYm+0eqByIFi1Mqb8GwIErnnCf+zPLvnc4UNUJNpWyzrh18EJtlWZb0byPYDQei92qoeSTK68x/98CPYCAUpfmluv+hSdOCFvCDzLBULBRNmjX7Z1B/fsncboMBk1jChCO5zvKPrp/WEKNAIKCijb78iDa2ZRxn4qim4Zlh+xspFz6qbyLwH23YIjVeSkFjpmAxj8VSMiaUl/jurGgusUtr7Lxnc4gNw4If5YWboCR43W51mpPIQ1fc5c5Nep8/2ItrJI/AAckkBeSTg+Juo0V/Wls2S9EC9puXBSuNbKldy3MUKq3ZXlOFLIi01iDsZ2iuFSgb0O0DyegGL0xVJ+e04/FsaSVkdJUwHYB2kkc9mP47QpDIQubgLpu6HZlMAuqehD75M3n/8U+AsuLJ/YrMMqXHVOz9suppCwSG4GACThvwnk73LJohLoyf0BOx/n5i/VDGwOIidcIEfZyyClmym/P2LbR13gZVbyLGJf/MBWooNM3WgLlTcLcP9/laHDLyvhnE7fS3jv9TOAujXsOi9hX/590sNvqCYXy+2eq41YWy8n8PwBLsa7Fs/7AzXd9ehwN48WH279Km4YYNo+I68gjmAsRxwJHeRdK1Mt+5fk2iYaspQIv
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Xiang,

On Wed, 16 Dec 2026 16:47:11 +0800, Xiang Liu wrote:
> Xiang Liu (2):
>   mm/mglru: skip lru_gen_age_node() during boosted reclaim
>   mm/mglru: cap priority in lruvec_is_reclaimable()

The early return matches the one in lru_gen_shrink_node(). On the
first pass, kswapd checks min_ttl before setting nr_to_reclaim, so
keeping the priority cap local to that check makes sense to me.

For both patches,

Reviewed-by: Lian Wang <lianux.mm@gmail.com>

Thanks,
Lian

