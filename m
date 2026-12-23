Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 966C4606A31A
	for <linux-mm@archiver.kernel.org>; Wed, 23 Dec 2026 07:46:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=OtKHBKMM
Received: by kanga.kvack.org (Postfix)
	id AB1F66B00EF; Wed, 23 Dec 2026 02:46:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A13746B05B0; Wed, 23 Dec 2026 02:46:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8DB8A6B05B2; Wed, 23 Dec 2026 02:46:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6D82B6B00EF
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 02:46:33 -0500 (EST)
Received: from smtpin26.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 1B4EDA95BA
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:39:49 +0000 (UTC)
X-FDA: 85574448498.26.BCAE3D5
Received: from mta1.migadu.com (out-37.mta1.migadu.com [95.215.58.37])
	by imf24.hostedemail.com (Postfix) with ESMTP id 0F474180014
	for <linux-mm@kvack.org>; Wed, 23 Dec 2026 07:39:46 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OtKHBKMM;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.37 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798011587;
	b=NwHT7GMR1r9WR9RL3vYx4waJCzRWPvUnLmYFUsT/ckntHQSXR2alhxkF74fb55fGCtR6os
	PzIFpWx7jHjcs7MWiQA/EMXk3S3B81x8zyxQLaI3o2Abl5oJQJXJc+/IkcNWRLdDDiIeCT
	YvIbzX19qzSl/Jrm9nlv7gbL+//ZY6U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798011587;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=YQSD3wYQCp7IsBrNLE9S1LTGlJj01P29ucRalNtTu74=;
	b=nokLJtTrXe0XrOAhZaEdHmdVn6ytKH91HLDSjG8bjf4vSPP12C4gkTpy4hMOYg/p7hlLx1
	u7rynJQsv/2y0R9D3CLhxODxw4vT6m7Wa7u82uzNjzHslo4Ln+G0GmKiN54P6gt4B4z+L0
	H3m9H29SzkS65z4Z560e73O8Z6qIZWI=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=OtKHBKMM;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf24.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.37 as permitted sender) smtp.mailfrom=xu.xin@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=6m/iIu6KhxbUQSDNtz2wG/0akU4W29IEqpMjXBeJ44o=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798011585; v=1; x=1798616385;
 b=OtKHBKMM0T7E3i1M5L3g6tk+GYifoxQ0qxSamr1qy7taLVsNI0D6XG5bRgXRmjtEwKBRASGL
 n786qTZiwk+UpU9vUsjDL8kTWYiJqqSd5lo3UFpFDY43Z9Txp7qMZVHmGxjNiIoI1l5aMTgcd64
 IKSyn0GvnkJtdiayRRjB5svc=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id d67d1f6e6661a778;
	Wed, 23 Dec 2026 07:39:45 +0000
X-Mizu-Trace-ID: d67d1f6e6661a778
X-Migadu-Flow: FLOW_OUT
Date: Wed, 23 Dec 2026 15:39:33 +0800
From: "Xu Xin (vivo)" <xu.xin@linux.dev>
To: Jinjie Ruan <ruanjinjie@huawei.com>
Cc: david@kernel.org, chengming.zhou@linux.dev, akpm@linux-foundation.org,
	shr@devkernel.io, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/ksm: reject a zero or truncated advisor pages_to_scan
 bound
Message-ID: <ayt6tQmGufqOHFbX@dgvxl46587.localhost.localdomain>
References: <20261223071623.1954855-1-ruanjinjie@huawei.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223071623.1954855-1-ruanjinjie@huawei.com>
X-Stat-Signature: 5axfm61iufs7acyfpfupfi5fthaso3eq
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Queue-Id: 0F474180014
X-Rspamd-Server: rspam07
X-HE-Tag: 1798011586-11760
X-HE-Meta: U2FsdGVkX193OSlfnwzqzGynx7kxAeMbi4p+IMkTEz5mRUn4+K4YKS9nNNcGcSEfePU5Z3ZbM0t/qV5Z1R3u6Zeipe4C3dTy/EX8TW6SuoeD+laGOcdVT96V4S0FiBseErA8vvGoGMk623ifh4h+JhlAm2WL3lw0L93xB9nSBxeDM/gZeKpjp01h6t9Xhea/dwFmXbYsCQFt8R+rAYozXLJXDSjf2cAgbSqVu0Lu4fiHuIJ4G3vtP5xJ2tvfnkWKeYunJPTnWWvLWq/L73rn5+S+g++qf/7bVRqnyitwDmANKASu42bs+wkTBhtKxvIL0ilAcSohktLe7v834VKFgnLTAznm18fJc/cwk85bKfP/qIAsj01Kxn0/L8Hf8ioYC1Uwvu+gMoDOBOgVFeoqOfjareLHVGSPblbQQONjRwnSAihfpNnIFyCxOVJhZMH53yn8hn1p6JxlL78tJBV1W+pmqBSG++g6SgW9TIHjkTgPCSe1uRH3cv9sXZhM2KKmV5vT1tMQ3ENtXUL1Ivyhqsq4pUaE0he5pfOMhB5iLtQrh7toNQ6U4NmvvZG9wTQ81LxD+eXHjHQNv3t/wM9ffR0dasH/XzYDLce5x93EeuJ/9uD8mFl2Zjfpf3O/5U1Wa6rNn0ZTEtDQQXwyopnL0i0J0hFjClfSvBvpundySI0s8K8nP2Z+BQF4Kw/hNMPzYGPZdQ1XNKvlWakeb9kyN6DKp5HtoGkfqmyq1jGVrmK8it+Hk91YkNN/6IFhvDkngtoyf1IYT5Kn/RTD+9ybslEheRCsLR/mgEUddrWhNKmp/C87KaOwOEdxeli+g2hvdcVn1jXdrm3CSEVcwm30X+1mDoOBbAHT5jdaGbtssMVoa9DFfmWVLFMfvKbXScSNep7c/1Ysbwjzy6uKS+zA4I6ijRkiWl6HbQhKNMWlDxl+m8HxDp4k8pLtTYw4WpdaFLGfi1hqrTP8jilE6K0
 +l1KhYan
 d1/A1V1sf9IKPmYIVeuqC1k21nZliDfLc/FYqO4TiM9cJ6sUa/yEFYWCtzqb6MGqYzv0Kx8vkrlgbXnEKvTWs9qTfMw/5hfQimcqfWLl9/n6V26I1FXCgXd2jiGdwVb7/SKV5HTURSVkHdxw257SqmKlEEjEd4MsG8kPSoUSgNm/Jn1pL27euUpm8EhA4lh4gUzF6WfUYBPTRVQsHqlPnK4hV/09fojMQRjvt+eB4L91NwCuTOVFTEuMKBYs3wiIxOLalpm+KQf5FxZ0Ru1ioUCUnIXrcNekQ3T87NyeNFiLeRIVv6FcXM1+Am4jrZD2XSYkb7kOPn5TQp149nBzIqTFsYMqBFUfRJ3K9Y9AbTukdiOf6XW4/mUswMVYqsuMafZrguurPROK9rAjupOmTwZwtwCs7pw8JgvzyKYosp90GNwcQLYKklJ5lWq7uS04u9A2+cHvVcUV9GdTlPz8jYSXEDn53UCmrO9FsNjCaMZcX+FKjRSQf+KTOk79tJrsb80+MGzXTuB4qe4R840/a2I9mdFrPEz6ot++8
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 03:16:23PM +0800, Jinjie Ruan wrote:
> The scan time advisor only recalculates pages_to_scan at the end of a
> full scan. Once pages_to_scan is zero, ksmd scans no page and no full
> scan ends, so the advisor never runs again; with pages_to_scan_store()
> rejecting writes while an advisor is enabled, only switching advisor_mode
> to none recovers ksmd.
> 
> set_advisor_defaults() copies advisor_min_pages_to_scan into the unsigned
> int pages_to_scan when the advisor is enabled, and scan_time_advisor()
> caps the unsigned long pages by advisor_max_pages_to_scan before
> assigning pages to pages_to_scan. Both stores accept zero, or a bound
> that truncates to zero in that assignment. Reject them in both stores.
> 
> Fixes: 66790e9a735b ("mm/ksm: add sysfs knobs for advisor")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jinjie Ruan <ruanjinjie@huawei.com>
> ---
>  mm/ksm.c | 13 +++++++++++++
>  1 file changed, 13 insertions(+)


Thanks for your work. Make sense to me.

But Just as David said:

"we're closed for everything except urgent stuff during the holiday season, please try
again next year after we had a decent break"
https://lore.kernel.org/all/78c81b25-b867-4825-babe-329090390415@kernel.org/

AFAIS, you can resend it in the middle of Jan next year, since it's not urgent.

and feel free to add my review tag

Acked-by: Xu Xin (vivo) <xu.xin@linux.dev>

> 
> diff --git a/mm/ksm.c b/mm/ksm.c
> index d24b129932bf..11c274aa79e4 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -3965,6 +3965,13 @@ static ssize_t advisor_min_pages_to_scan_store(struct kobject *kobj,
>  	err = kstrtoul(buf, 10, &value);
>  	if (err)
>  		return -EINVAL;
> +	/*
> +	 * set_advisor_defaults() copies this bound into the unsigned int
> +	 * pages_to_scan, so a value that does not fit truncates; zero
> +	 * leaves ksmd unable to finish a scan and run the advisor again.
> +	 */
> +	if (!value || value != (unsigned int)value)
> +		return -EINVAL;
>  
>  	ksm_advisor_min_pages_to_scan = value;
>  	return count;
> @@ -3987,6 +3994,12 @@ static ssize_t advisor_max_pages_to_scan_store(struct kobject *kobj,
>  	err = kstrtoul(buf, 10, &value);
>  	if (err)
>  		return -EINVAL;
> +	/*
> +	 * Zero stops ksmd at the end of the next full scan; a larger
> +	 * bound than pages_to_scan can hold truncates when it caps pages.
> +	 */
> +	if (!value || value != (unsigned int)value)
> +		return -EINVAL;
>  
>  	ksm_advisor_max_pages_to_scan = value;
>  	return count;
> -- 
> 2.34.1
> 

