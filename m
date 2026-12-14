Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CF496606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 05:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=gRviQEcG
Received: by kanga.kvack.org (Postfix)
	id D1C476B05B2; Mon, 14 Dec 2026 00:43:11 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CD55B6B05B3; Mon, 14 Dec 2026 00:43:11 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BBC7D6B05B4; Mon, 14 Dec 2026 00:43:11 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 9C59F6B05B2
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 00:43:11 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 353A4A8638
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:43:11 +0000 (UTC)
X-FDA: 85541495382.19.4978580
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	by imf20.hostedemail.com (Postfix) with ESMTP id 601F11C0003
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 05:43:09 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=gRviQEcG;
	spf=pass (imf20.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.44 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797226989;
	b=DGs7Yhc3JsAxq2BfRUuyQx/IoXb2A3tTi5ydGNSTqS4k8/RYAGp/AD/8fGkVNLniSaQJUa
	27XZLpg8nqFsTtkggYzoXBlcRsBpv/UvhJ/Qp10k6E0lqgX+gCe6Q03Ofy/4VXS47f9Ynk
	Ck9YkMrXx9+GbG9rTF/3RYa71b0i9JY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797226989;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=cAXXWauuMzbvWizeRhMT/vAB4Ddz8ieefPWVmMJTMso=;
	b=VytBwLZus7p3PZKXj6FCJzIxb4uE7OQ8nU5NghPmfcAMuz4bUCWLr4wGdO25r4Jq120pYq
	/4a4QPstQaTL96AErDuAyMyJiCitcjUHY1jFEOeuPMTCetwCa+ov1oI7ixQIkYluqQwGix
	tG9/bgFuooDFBSj+zZFtKngRGCpprY0=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=chromium.org header.s=google header.b=gRviQEcG;
	spf=pass (imf20.hostedemail.com: domain of senozhatsky@chromium.org designates 74.125.82.44 as permitted sender) smtp.mailfrom=senozhatsky@chromium.org;
	dmarc=pass (policy=none) header.from=chromium.org
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf160dso2485009c88.1
        for <linux-mm@kvack.org>; Sun, 13 Dec 2026 21:43:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1797226988; x=1797831788; darn=kvack.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cAXXWauuMzbvWizeRhMT/vAB4Ddz8ieefPWVmMJTMso=;
        b=gRviQEcGANyzbYzqn3T8vNyc/vCfDA0N8SUfSxJFInofiHp415Jnv4HiByt7xHe27Y
         /f8TW08g/794Iy+EvVeG1fxsSXCgsNg+M698APJbGLo24/PpL0m/0R9SujtuwoTQ7nvt
         6A/mfDPhl5rLaeAmO960OJkkTdKpjB8uwI/68=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226988; x=1797831788;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cAXXWauuMzbvWizeRhMT/vAB4Ddz8ieefPWVmMJTMso=;
        b=DOCzX8Bcin2vPbSm6SKebkZR+/b+B3xUWKbxCKI8j6LSMOoMWayxL4AMQt/OqerWsx
         3oGkVnoO37SfoxPtpWQJsaSUCeVl52upNZE2VdqOn4TIjX5W7FySXhHt2C3Z+9+56s5J
         cS1n9rghPku7LCl+NLfuPY5blW/g1KQi+ElB6+5WOJ2fba5bOrF2TciN9dEGfw4uPed8
         W0TW2F9bgkFoqGDzYVZyruPeCR1HUlD0Unhw4eeymzsR/Q5hQldI34wLidzjaUaEXsXT
         Axyy0qMfn2k/pYcVCWwUQ0g0be68z4trdQtyjcH1i8Gm+x6dMi7igbE9a/YyQ9eS/1mV
         4Nvg==
X-Forwarded-Encrypted: i=1; AL+hErGoq4VJSand3E57J4J2GCUR84+MR/SFqVIxG1Xd/zCE/sQ+Jvz77x8wytjtueoNtCjjj+J6hXGixQ==@kvack.org
X-Gm-Message-State: APuU4Z/tuv60k/kxuLwR/lBlH/0UYKt0q0u67NinFlkvLo6rGVto64AD
	hOxCXbc9hJ3PtmFHqdK3/QdT/tq+UrtSV2kkRGThy0AnyP++R9FJLYcv5za5DI7SCA==
X-Gm-Gg: AZFdTZcq/zUSvDxmVqtjRADyw6DjEZGbosLvsNO6IrV6SEV5OIZ77SmcJC/ih9d1ISP
	tuBcsCLr5G7yjHolRB3fr9l16k9XX4qSlUST7cLqAx9buKhcCcLADIgENlQgj/7b9/IAn/NfYEy
	2jSkdvSi3Vp8mI9RjVRPZiQwX718ylfc9hrpCKtgyBS8st9esuAAQNI6ug6al+QXijJ15LIy+DF
	CU5rLEzCd7NM0wv2zIxpuT7xFgnajZ4Zph2USGsuDtnMFHDoINjvFiHHPK1S8Ipx7JjRxwY0GIZ
	EEHL7MKvukoyxojdADT7R8Vc8vb1msSN6ja3BYiv3pggUTKlzB+qMpZVWuIQYQOoulRxO3UM+qa
	RaFpWyeEBglTy7BJMZ/dmYv5MyYdeoq0owttd3yqaWLsllMRmB56JVO6/ea8uX7UukiDfvwm2fW
	0hNm4tJIcwiDJfydgVriD6/lSKdKLK6lXpwT4YIJ/lAoo+yTnEWdlVe5ph5rTi7oTeUroFZTeNb
	N7b+My2UyMIdhMVB6V0eXtjb4ZdcL96Gkvcf8u/Kbef6Cpb7hobwBSBiFU26tkD9lSx9Zf9Va3I
	Fj28fYNK/WNgM0+Te+eyqY8R/8yBitU+FNucXRGGTPPC/GgPhU9p25oTBqQxDx0hPNG+Bw==
X-Received: by 2002:a05:701a:698e:10b0:151:6e80:ba7e with SMTP id a92af1059eb24-1b62516056cmr3479320c88.4.1797226987830;
        Sun, 13 Dec 2026 21:43:07 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:5d55:2fd6:29f8:aa30])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62db581e7sm11943540c88.11.2026.12.13.21.43.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 21:43:07 -0800 (PST)
Date: Mon, 14 Dec 2026 14:43:04 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Minchan Kim <minchan@kernel.org>, linux-mm@kvack.org, David Hildenbrand <david@kernel.org>, 
	Huacai Chen <chenhuacai@kernel.org>
Subject: Re: [PATCH] mm/zsmalloc: pin the module once its movable_ops are
 registered
Message-ID: <ax-ByfKgg-vYb78t@google.com>
References: <43b2b2de2be74de98e7759cc2ab0ed8a.1@linux-foundation.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <43b2b2de2be74de98e7759cc2ab0ed8a.1@linux-foundation.org>
X-Rspam-User:
X-Rspamd-Queue-Id: 601F11C0003
X-Rspamd-Server: rspam03
X-Stat-Signature: 8ej9fdajdp9nk5qf5ixr4zf1weyqpoas
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FSL_HELO_FAKE,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_PASS,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797226989-228398
X-HE-Meta: U2FsdGVkX18CGZbbkJYUZUOMpnLuuBBoMGBY3AAaOefq8mAx74Otxxd81aLylWGUSvZRNKiNNOhKFFgogvgZ0ic/4fFDg0ffZJ+dOtc3100KjXhiQWx+YkbEsj6mkMD/jBUfLPscLosAqXe88E+ilH8bNYFxCSZ8IeFbBuMAmaxosrAwnIeBzKMyivuCxWZwhk6CNcQUFdWOU2Gk7XnW2D0XebzGg+32klwmJ13tQaXmEQYZ9e84JW4W2vSUdkFhWdHEjVyTnmB7E1HJWbaSZAwNWMu9gwqRuzPrS7CKiz4b4/V8B5BjrZKVUkK/h18El1Khmkjr36NVWvB+XTjnom/UR2rPkHEUQKMq5kYsBh+Zn0QMDYrvn1Ihz+jyGsatzkEz2Q1wje81URb72JzKPGB3Pa01N/+U2o92G85S1Dfo7S95OoGWHJ/mwzULu7IMtHtF0Lgu4Vbb/EOdauf6297kldOICSH8uUG7nTP7tA7hSUSmtz52Xbq/a1o/2wTriSKuEuFBHq+ate1KF6ia/ORquicPW1rnq/DtwBFLQBi8KRoKyImym/yLrMBNNVTWtae7yC2AYOn7vin33CNZItDkGw994qPc0IlP4Bih57T7YeNOScMs4tpr4opxpTQxZvIKkHfuJNCzBguobZKETfC9iRs8hmDqIbpOGZaGbYo7p4s06ORFeRtLL8bB/LoBh16ggwWhH7ZIcjw+N6xxmn+WvmhEeoe0WkMeGGe2tZCaMZ6JnE1C+XU3G4+2+MhFafDdTjecjizWvcUvwvxWtTNavuIMhfVOyxMMQoU5zeDfboXzd35nCWXQkYWTwG/6c59zF69GjGO/LP1ezLgAJbbV/R7OVa+5VuBU67ZZePi3anNQGuXBgSuG4SKCciRUxkDOqOMa4WDIcJ9rAkhLFHvfN+ss4cZxjd3TqTVYxBYtur6ZYKlwEE9UuwQCH+bEzut/IFBDbOhCHzcsrTM
 eUadxAnL
 zVbkLQf+j1IYAiREoWzZIZkn7KeHGaufTnx9XDNUdHsMcPbwwU8i0vvl0b8HHUES+88e6IdMV5wLmoMZhJsl5WDyLMoXDGx1MhPvWhTJhcYcMDYhgiihtBmRMJGHOgcx4RwEpdI4aKTFCPrio9tZOzAnq8YCLPl9HuUoNmX6sHJ5FsTcOXlToTuRHTCbD4i7xaiPPvvn/BkhtBdy6r3ttf10GxCasmqs01CwEXwgr4+jv2sQLbptDordcCTh+9A4ZbTJClc5TBAiEcOfBV40R6dfwCaeL8/xLHPCq6vM4RE1uoNX58etf11BRTUUX5yHZafTcz086ywlsgAkrDuFE5CVnKDpkLw/x5H8xtUKTntMPjaAvFTL2JlHxeRc5Pt4qFWOZJ6a57XP2mPGQyfp7+EpppUUBd52frhfPnpmXgRkdDKB7oKqPrD4HKjQ80y8IxCYo2mMfXI+Wy+OVhOxzQ1ID9an5eyA6Tg/iYyVGaxIF2SOKCra9KDYH0BTkly8hHMKJlpYRCBinqG5ISjtVP5Gh7RIISydqfxAIy1goHaJkMdvBDYk5EkfhBR/LfIS11izpzqr4Yb+FXlDr/qN2oOpUsETSGwCrui12h9Rjsl78fJpo7y7v1XMImMSDEawUt+Ipgn6U8UcXZjHqVB+f4/m9bF4DMaGR6vTOlYl6uASrW4PG2S6MBye2BQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On (26/12/13 21:07), Andrew Morton wrote:
> Unloading zsmalloc while compaction holds an isolated zsmalloc page can
> crash the kernel.  zs_exit() unregisters zsmalloc's movable_ops, and then
> putback_movable_ops_page() and migrate_movable_ops_page() call through a
> NULL zsmalloc_movable_ops.  An isolated page can outlive its zspage and
> its pool (zs_page_migrate() has a TODO about that), so unloading zram
> first is no protection.
> 
> This needs root, and the unload must land in the short time for which
> compaction holds an isolated page.  Nobody has reported it.
> 
> Take a module reference once the ops are registered, so that rmmod of
> zsmalloc fails with -EBUSY.  The cost is that zsmalloc cannot be removed
> again after it has been loaded.
> 
> Fixes: 053c8ebe74f7 ("mm/migrate: fix NULL movable_ops if CONFIG_ZSMALLOC=m")
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: David Hildenbrand <david@kernel.org>
> Cc: Huacai Chen <chenhuacai@kernel.org>
> Cc: Minchan Kim <minchan@kernel.org>
> Cc: Sergey Senozhatsky <senozhatsky@chromium.org>

Reviewed-by: Sergey Senozhatsky <senozhatsky@chromium.org>

