Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2DC5F606A32D
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 06:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=alien8.de header.i=@alien8.de header.a=rsa-sha256 header.s=alien8 header.b=NWPWtbDi
Received: by kanga.kvack.org (Postfix)
	id 47F626B05B2; Thu,  3 Dec 2026 01:34:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 430766B05B3; Thu,  3 Dec 2026 01:34:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 345976B05B4; Thu,  3 Dec 2026 01:34:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 0E6426B05B2
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 01:34:34 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 77C9AA0612
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:34:33 +0000 (UTC)
X-FDA: 85501708026.08.1C0043E
Received: from mail.alien8.de (mail.alien8.de [65.109.113.108])
	by imf09.hostedemail.com (Postfix) with ESMTP id 4BD09140005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:34:31 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=NWPWtbDi;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf09.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796279671;
	b=ulb+oNcXs+MdaacR1L1/tqmSYLkL9spnIBDwTbsJdVoyeaJ/UGqan87EyCNAkSY5NFODh9
	leiXpIDSSI7+nQp9a1iMXQt3oEgnlgCM43VgZ2gntidxQVYFPN6vttjk3+R7G+fkYK/hIm
	K1vRMXzBh2T+RCZwec67ZDMfo9ibOXQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796279671;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zA/vJrhbkoJKVWobgkcpvdnUDA8PWdzKkl4/IV6SW0U=;
	b=7zCvESTyafqeCKZq8EFT9Bw118fdFU0y42AyGqiKDkOH5qlqM6BlWPP5espH3azLgYYg69
	Ob8a5RqLCemk2fBgM27GhlpljxYjv2UvfyFQKHRxDxrzRgGL1HorDfn/eILJIoCNQn3msg
	LTEu7VQLu4Np+r35B//DjxrXhsk3ODc=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=alien8.de header.s=alien8 header.b=NWPWtbDi;
	dmarc=pass (policy=none) header.from=alien8.de;
	spf=pass (imf09.hostedemail.com: domain of bp@alien8.de designates 65.109.113.108 as permitted sender) smtp.mailfrom=bp@alien8.de
Received: from localhost (localhost.localdomain [127.0.0.1])
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTP id 8605440E02A9;
	Thu,  3 Dec 2026 06:34:28 +0000 (UTC)
X-Virus-Scanned: Debian amavisd-new at mail.alien8.de
Received: from mail.alien8.de ([127.0.0.1])
	by localhost (mail.alien8.de [127.0.0.1]) (amavisd-new, port 10026)
	with ESMTP id oV9ulQ9Hl82N; Thu,  3 Dec 2026 06:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=alien8.de; s=alien8;
	t=1796279665; bh=zA/vJrhbkoJKVWobgkcpvdnUDA8PWdzKkl4/IV6SW0U=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NWPWtbDiJJtMSvN9Q2K4dDuctR9+XET8XYhHu3ey9b16vjejd9b8tOlt3NYFGEqZP
	 St5YnAWP2QcQ620t93DUA9EUjrKUjAdAj07zI3GFOGJC+0MQdSdW47reN2AxdTXYBu
	 nC6wVzbJWSjkOtt6Y768+IcyvxL9Onfl/V7agUXzjiKsHs6iubcx62SiHFyt0OimLN
	 JDCH9NFJxoV1UlOXDWR1RP3M931EXzDSZfpqejuY2+hgT0XPoIreGCDGb7POUqepGA
	 iSQrj2/OO3COSTRDpyinLDQ2IsEK1Yrnq+ZYQ+0rv08wYPBqcpp0h4MB78bfQzWnXT
	 w3d8VmS/EGfTVqnGFZeoPmyBR+ZHTm/e6yCjPmwHaqSVcuM7kR5nvbv8vTrjZ94+X0
	 GgMtj7cPylw7eRvDJVfj6gkuA8alS3Njjw/lFqR4XREydVhooCBz1vrBv0864hrWSC
	 NzjU4zaoLtT+LA08OeKbT7jLI2vLEPfZYGoCMo0UMmmRe7tycRZlw7f7MWmjGe1p94
	 99D834cJNBTz3+64ltSeY3yOMfEQzw4AnQgp8GOhFVAxiXavXgABm1x+HgjZ/D76SI
	 HCEV/WtNtoZmxvb/dNX4NlGDEwJ7aQ853JoSpKHqUjgngFgxRPn28B+9vKDPrQtNdi
	 ax5gCpQxqW/FEUNKwch1SyGg=
Received: from stx.tnic (unknown [IPv6:2600:1700:38ca:c00::2b])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (P-256) server-signature ECDSA (P-256) server-digest SHA256)
	(No client certificate requested)
	by mail.alien8.de (SuperMail on ZX Spectrum 128k) with ESMTPSA id 3988840E00C2;
	Thu,  3 Dec 2026 06:33:48 +0000 (UTC)
Date: Wed, 2 Dec 2026 22:33:45 -0800
From: Borislav Petkov <bp@alien8.de>
To: shijujose2008@gmail.com
Cc: rafael@kernel.org, akpm@linux-foundation.org, rppt@kernel.org,
	dferguson@amperecomputing.com, linux-edac@vger.kernel.org,
	linux-acpi@vger.kernel.org, linux-mm@kvack.org,
	linux-doc@vger.kernel.org, tony.luck@intel.com, lenb@kernel.org,
	Yazen.Ghannam@amd.com, mchehab@kernel.org,
	ashok.raj@oss.qualcomm.com, jic23@kernel.org, linuxarm@huawei.com,
	rientjes@google.com, jiaqiyan@google.com, Jon.Grimm@amd.com,
	dave.hansen@linux.intel.com, naoya.horiguchi@nec.com,
	james.morse@arm.com, jthoughton@google.com, somasundaram.a@hpe.com,
	erdemaktas@google.com, pgonda@google.com, duenwen@google.com,
	gthelen@google.com, wschwartz@amperecomputing.com,
	wbs@os.amperecomputing.com, nifan.cxl@gmail.com,
	tanxiaofei@huawei.com, prime.zeng@hisilicon.com,
	roberto.sassu@huawei.com, kangkang.shen@futurewei.com,
	wanghuiqiang@huawei.com
Subject: Re: [PATCH v23 2/2] ras: mem: Add ACPI RAS2 memory driver
Message-ID: <20261203063345.GBaxENSUIBMDf1JfvL@fat_crate.local>
References: <20260726212812.89266-1-shijujose2008@gmail.com>
 <20260726212812.89266-3-shijujose2008@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20260726212812.89266-3-shijujose2008@gmail.com>
X-Stat-Signature: wyc8whwrf3zptnpzbydoawwd1bei465w
X-Rspamd-Queue-Id: 4BD09140005
X-Rspam-User:
X-Rspamd-Server: rspam04
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796279671-309460
X-HE-Meta: U2FsdGVkX19rxKInx26HsZmAYQahb8GXiE1VRUot+z2ChFezzSobM7ypdP/OPo3LxYMsTlqCSHfdJmtwcyvSk8Pq365aN0YfVuSj/jB0CipAFVgFM+rwW4fTjpHhYdAi9rcJfZG33OlvX9u0MZ7u7i73kzaS6vx8RbwyXdWksbdYZjfmFbsGhMf9qnY9rvzC98ueWktXcJL0HOj59bbgvObPGU9pc7yysi9+KZudql57zRZokYwK7ZHDyWvkBKL6icfk0dfkq2oiRE+q+e1Rr8g+33CimYggT3JNoxSr4b4B+YBtB1OEDobhIN1fwarOmzGhvmdDzr4WboCDkHibAXQaaX3hmP0PPtjTVeDJwaViPNXTiUv/WdxbDO3FRW2fb0bIw8CvAKNYe1SaSBiTvr+3a2CSxLS6cuynd0PvQYEM+lwXPODegVbHs+izlmztpDnLl2FXwAfv8iDpL4aYN/9BrubORq+orHBfcFmYndnNiNSOA4H5og7KsCfjKL4xfvYSFAzRrqBcRI9AMu6WbLSmoray3E8YL9xKHr8ICsExvVTdJ/bvA+Prjuw4pC0HDTYn5iZfY/SFiZ+X0Oo0qAHU/8oMZewa1iWZCKlXKuT+ZiGxHXqUt+X7diYqhALURyzC0gJ787s50LtgAPIZGPRJsQzrZTGjx2nTSGQvqAIwuTursKfcSZP8O76ghCMhBNMF3bg2ElhUVNNOOOCxOIH4NkJLGv11ZaRh6DFZIpX/DKiqTwZUXzC0Dg3IRxMEWJCOPAgnn/9O6O3HNpBxb9rfUpPd4Q8XSrwPxYxXxx5MjxgSanzNho07Sl7RSVtS7hqOKgV71CpxewLbg9nSOozgzCg/EA9MFdf+JxgGxllwjMTAQHTn/w70jWuWXtJc+e3IfC98QdWCNb6bOLz+gVHj83UJfump+UE40suT1RRRlOTYAaKWSQINNPRxKqfQAqsjqV1KIYtOdnFv0HP
 Pl6RHhqU
 CGiImoA65t9qvs8JPqPaJDo+qnhjwFYjiiGkTEoh1uE630GKO25cX+ZvQ2A8DMfTN5aJ8y/KMG/mI6WIBNApTDx4HLCV4aGhNIhSogFmvh8OSAUWamslfGCcmjq4hK7kgtI2sSIcCJ+0fJ/+BB8dCBaCcEvjiYNwbhHFZuelhASM70ZoYy/Bq9QmmAvKbuLlttwAA1a+emjANb7sKMg4TpEpunrejgy+esQoZMvku0Vu2UJp8VqRhDiA2+w+yY+8srgsa8VuC1JR8JyE5rZMEwxoa1lomo3eixYv9Qe9O4/SpxcaGkH8EovR6qMbcNtOuQgRDVKJaqqR1my+F7yv7r4w+RnFwTDh2Gc4moghwVc3e488Y4OuuSzYCxzXUNd0FQwtiNsONTAw+o/5y89H4LYuoz2tg/LtJaLzkYH0XcB7uhNesEsuhWhdptxCxcr1Sz+rP3/yVuuvgVDB+9XRehFlKqSLS9WviyzjFL8TkqaJLr4uINzvSp4eBceSrXhZDt6WgeN8AQDN1vDE97FXS7EkF5juWT3LzoAp6TOu+DYdzjZ4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Jul 26, 2026 at 10:28:12PM +0100, shijujose2008@gmail.com wrote:
> +static int ras2_scrub_monitor_thread(void *p)
> +{
> +	struct ras2_mem_ctx *ras2_ctx = (struct ras2_mem_ctx *)p;
> +	bool running;
> +	int ret;
> +
> +	while (!kthread_should_stop()) {
> +		mutex_lock(ras2_ctx->pcc_lock);
> +		if (!ras2_ctx->reenable_bg_scrub)
> +			goto exit;
> +
> +		/*
> +		 * If ras2_get_demand_scrub_running() fails here, re-enabling background
> +		 * scrubbing immediately may not be possible or correct. In that case,
> +		 * the admin or firmware may need to re-enable background scrubbing
> +		 * after demand scrubbing has finished.
> +		 */
> +		ret = ras2_get_demand_scrub_running(ras2_ctx, &running);
> +		if (ret)
> +			goto exit;
> +
> +		if (!running) {
> +			ret = __ras2_hw_scrub_set_enabled_bg(ras2_ctx->dev, ras2_ctx, true);
> +			if (ret)
> +				dev_err(ras2_ctx->dev,
> +					"Failed to enable background scrub ret=%d\n", ret);
> +
> +			goto exit;
> +		}
> +
> +		mutex_unlock(ras2_ctx->pcc_lock);
> +		msleep(1000);
> +	}
> +
> +	mutex_lock(ras2_ctx->pcc_lock);
> +exit:
> +	if (ras2_ctx->driver_active)
> +		ras2_ctx->thread = NULL;
> +	mutex_unlock(ras2_ctx->pcc_lock);
> +
> +	return 0;
> +}

Uuff, is that part of the functionality which is supposed to reenable
background scrubbing once demand scrubbing is finished?

And it needs to be a kthread because you cannot know when on demand scrubbing
will be over?

And that "logic" around kthread_run() is an unreadable mess for which good
reason?

What are we trying to achieve here with those gymnastics?

Why is it so important to restart background scrub when demand scrub is over?

If the reason is a good one, why don't you have a simple thread which checks
whether demand scrubbing is on and then doesn't do anything. If demand
scrubbign is off, it would start background scrubbing again.

What is that unnecessarily complicated synchronization even needed for here?

Thx.

-- 
Regards/Gruss,
    Boris.

https://people.kernel.org/tglx/notes-about-netiquette

