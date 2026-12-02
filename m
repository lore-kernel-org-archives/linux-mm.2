Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B3904606A32A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 02:34:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7DpO1Xt
Received: by kanga.kvack.org (Postfix)
	id 1EE1E6B05BF; Tue,  1 Dec 2026 21:34:50 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 197CA6B0606; Tue,  1 Dec 2026 21:34:50 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 05F7B6B0609; Tue,  1 Dec 2026 21:34:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D14886B05BF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 21:34:49 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 798D24017A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:34:49 +0000 (UTC)
X-FDA: 85497475098.04.5FF724F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id DE4B02000C
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 02:34:47 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S7DpO1Xt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796178888;
	b=oWE+6Q8Ekw9rBlRfpG2AYhGSA0+DB50QeOPq7b+WDtKCZyxmsU3hki1rbhtTsVZwukjC64
	ez7rVRb2uRV6zMZHeNP2Rn1d/NsgeJ+4+d8Og0Lp0kP0Q8OlX6vcGqod05bTRR0oU/0I0t
	a6aHpKp3832pkdW27qiE5wOOWwXBcW8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796178888;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:  content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=gqI2ZG1zouuYRK9pUFS7ds6HrUX3OxEg15HtKDNesaI=;
	b=5ReqZvDsA1icix3mtpII8jw41xm2sMIvMHTFSZ3kvWq5bvO0dfQuRj87hS/WTKhvriuls+
	LSFX2/ceb8JkIaFjwCGrIrTXZeo8tGXq95ySx6l9ACEg7i3lK6fldUn4sqqE83hCQ9K6iX
	i7qVCgMKrFwGqazv+C5k1Y/81zkgMCM=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=S7DpO1Xt;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7529B6132F;
	Wed,  2 Dec 2026 02:34:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE5841F00896;
	Wed,  2 Dec 2026 02:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796178887;
	bh=gqI2ZG1zouuYRK9pUFS7ds6HrUX3OxEg15HtKDNesaI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S7DpO1XtUnZtm+EfQVqO6kjGp9c2U9EGPjAKxU2wB7ZoyeLvelrWXVYSas3x5dO0L
	 zUDt5RX1oK7DjPCxBXIrErztIRMx+Z6uKeFmQkQFsfQd1kJnXrwyUiu85FABztpUJ2
	 jsCGCvOMQhVIMeVQ+MMqxs2PMCIcA7oo97YsXkxMSaqiBXWEcM6j49DhD9y+w2ORVL
	 Wjg5jC29/zJnByCe3nayuk5UhAzpOlBYtsOjkoghGxoHlVtVIuOI/3w6YNBUB5Zeew
	 Df5sTlTuh76omC2FvZXjdUtm4m344WgjjSxtOUKp+FSuGdxzb8qWn58sCiI4O5EPHD
	 QtzZYHoZ1Pslw==
Message-ID: <sashiko-outbox-244666@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 06/43] mm/vmstat: Use THREAD_SIZE_MAX for the
 KSTACK_* counters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eric Curtin" <ericcurtin17@gmail.com>
Cc: "Ryan Roberts" <ryan.roberts@arm.com>, "David Hildenbrand" <david@kernel.org>, "Liam
 R. Howlett" <liam@infradead.org>, "Vlastimil Babka" <vbabka@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, "Michal Hocko" <mhocko@suse.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, linux-mm@kvack.org
In-Reply-To: <20261201015240.1017259-7-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <20261201015240.1017259-7-ericcurtin17@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 02:34:46 +0000
X-Rspam-User:
X-Rspamd-Server: rspam07
X-Rspamd-Queue-Id: DE4B02000C
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: 8dh9ofmae6k9noi1zw31roj6jnshk88n
X-HE-Tag: 1796178887-760744
X-HE-Meta: U2FsdGVkX1/t8ZuyBWHJOuVXAtEuteaKalgSMR0QfmvGECCG3dsCJTQjcrQ27Z5ROg3QPZJrkFmpmjt46fLRO1ZqI1JES6jUCcyrI8iVmHplfKstHR3crk46veHnqbTH1uDAIM6bGZ/dHKT0iDpO9MUi5Yih25R72Wg/rnOJLIW1HczbzTASWT1AKx6ACWjuj0RntWUq/RrkmAUDVTQiesmNqPncBBa2mjaFm48GY9esM1h0CaaE3yr7IAxhIhS0qogwbNCkAcfpxHHblI/JTLBFjPvuL+jF5H9R0Ly5WuOtA2o1kBCzRQLZ7BPjyF5MBhONDbsrWVY4n0PfgeAsrjAuJEZLYCWcJr9buSQZv7JRzJLtLfiLcv8rJPjfAUtRFDzYNNCoTO+FI6R9jaGR2IPmUHD/OT214jaR/L40giZ+i6rlB+knUO0FV/F0ynXTuk9kTiUj73E3LT7KKfm2L+ilVipiQ/O3IQ6C7H9ly4VSk4pGM6GAu4EcW4v/ceexT6u9UzAq4oLSYlINcLeYgIe8B0IT3qS3QDszmuigEdGXwfEcP6RIdJQC93Fcf5nR2gr+FE1hMe5iPFqeqGWc9B8o6EX8VuIXr3RIXO02dtsSwB6r707nyUWQXhaTN03TiLsgQg69QnngXHhP1H2YbukI2WsQ4Cz+3WXlF/4Zmafu83Wy91HMpiBhp92PdPsDrWhIGMlGqQAlWN3croHtOXAnB2BBzAwhxuhPjKxiegYMNlt8+M6gP+nESHYLZDZvMVh103JTpVNIUpXosQK5FVh6dp05WVs/4TVgw2DZdiqPDe/wC+eZqqdsz8v2tYKZ2Qrxm6lWJMMhjRCwZBU1A/deJeqaV0DofZU1COsXFkbgc97UjQpWhziLV1oqBKpSKF359ip5nOu8WbV0XjjeYdrBBjyraOSoM6SVrl9HhREvRQJxiLCTmJPCplFYfeCclj5TKLb7avjl84Vsmwl
 jnq7zUzD
 fzUlfSOu45bCn8EgSPjgO8PFXXlx1TxuNv2ZP/USeYQFsHXlSdPuVKunSdl5ef+tmalhubGdztN91Ja0GkW8x3U/ebQ2vRGjyTdpIlCk1hmvZtGCWsDA2Il02C4xyYyvQUgYba+Wbqd1yQJr2bYL6DQ5I7f3adNa/3nqcvM/J845SaEhnrEIcgxNa3uHsHwNJeW/Jx8AQgmScun1fbo+ZmJ+n98i2okhPrb58z10wDAEwQgBlODlYO+41DT9+clShIbsFEqK0BY5mNTjdbthCzSmKTeEhWrqx+dlEsd1PA5KQXATsLRmm7jWqnCb73RAbVqYQap5JMQTuU46/wO8fY9+5/PmFnQvc0U4ImX4K6KaZNzlnQCVDcquufSeLZC0DY1HQ2c4/a2FNGkoRrx0LV8Cw5uwlGMPyfInAFEu2s8cGrYSw6yoEdbnkw/1WXakHU9Rs7XPpd0OquwrzfdDKkyA6g0eT+l7earyQ4d5Xc2TaE4vxNAtfRov+c1HON7h5VEaVq7CdNwsr2Y0Jqj2G8KMGYFS3G1PLczQ5Oo8oT8rTxIQ7nu+pwpBWKaJHS0e8zm2D7NOZkzuuviuAMltalqG7patTioQU1cVdgZPyBkN7iY1tz9OAVIPGBBPqMqeOoe4ShoNZoTR17m/4Io2pfcuhgdrncLY6hE2xxrwTYj74L22O0F/Kdnvh8kTnP5fAKmeNAwb32KhQGlZTgbfOWTwhlUPh26zqSNPutKVUMt5ptWAOCp1trgHNX0+ywKQ2GMnLo7nJmbZkLAy5eolZC0JwcEX6Wbs20WDziksYA8Si/dNy0aTUP3IQUJSBlWtuU3kwYdhKe+EV70CcMIN9vWyKEZ6IS9PTtQzlwW8msyBaF+w4DBPNB1cCB9tUsdzNSeI2EQ0bCLyTnLoEeDDgLXLoxXSLhcp5E3q3
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mm/vmstat: undefined THREAD_SIZE_MAX macro in KSTACK
  preprocessor guards
--

commit 8aae6e1cffd42ce45763fea5738eb709fb2b48d3
Author: Ryan Roberts <ryan.roberts@arm.com>

mm/vmstat: Use THREAD_SIZE_MAX for the KSTACK_* counters

This commit replaces THREAD_SIZE with THREAD_SIZE_MAX in the preprocessor
guards for the KSTACK_* vmstat counters and kstack_histogram().

> diff --git a/include/linux/vm_event_item.h b/include/linux/vm_event_item.h
> index 2628ccda076a0..d1bca28052ef1 100644
> --- a/include/linux/vm_event_item.h
> +++ b/include/linux/vm_event_item.h
> @@ -153,25 +153,25 @@ enum vm_event_item { PGPGIN, PGPGOUT, PSWPIN, PSWPO=
UT,
>  #endif
>  #ifdef CONFIG_DEBUG_STACK_USAGE
>  		KSTACK_1K,
> -#if THREAD_SIZE > 1024
> +#if THREAD_SIZE_MAX > 1024
>  		KSTACK_2K,
>  #endif

[Severity: Medium]
Is THREAD_SIZE_MAX defined at this point in the series?

include/linux/thread_info.h only defines THREAD_SIZE_MAX in a later patch in
the series, commit "fork: Permit boot-time THREAD_SIZE determination".  At
this commit, building with CONFIG_DEBUG_STACK_USAGE=3Dy triggers -Wundef
warnings across all translation units that include vm_event_item.h (breaking
builds with CONFIG_WERROR=3Dy), and the preprocessor evaluates THREAD_SIZE_=
MAX
as 0 in enum vm_event_item, kstack_histogram(), and vmstat_text[], compiling
out KSTACK_2K through KSTACK_REST.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261201015240.1017=
259-1-ericcurtin17@gmail.com?part=3D6

