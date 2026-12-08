Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 83854606A31D
	for <linux-mm@archiver.kernel.org>; Tue,  8 Dec 2026 22:00:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D8eNbT77
Received: by kanga.kvack.org (Postfix)
	id 6015B6B05B1; Tue,  8 Dec 2026 17:00:51 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5B19A6B05B2; Tue,  8 Dec 2026 17:00:51 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 4EEF46B05B3; Tue,  8 Dec 2026 17:00:51 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 2FC756B05B1
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 17:00:51 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A7C9A8024D
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:00:50 +0000 (UTC)
X-FDA: 85522186260.28.4816E33
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf03.hostedemail.com (Postfix) with ESMTP id AC3922001A
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:00:48 +0000 (UTC)
Authentication-Results: imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D8eNbT77;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796767248;
	b=oPViyGzXJkq802To5sLjvy3dQnqWGosVe2hlTP4p6LdvlbNM6ixFSoQqGGR4tQ+gs87ihu
	Wh0cBkHQITBNrJSiOkH/I1JxcyqYvvQ+y9rc5BYNJDV0ft2nEFrsTYCfi9PXRsozoTCl3u
	6/iiCrhrEXOXVaRKY2zS6qG52bHjLQM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796767248;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=CBNECBGHydo1Ol64wVsRX/2OXTCFa5vGnUWFFr/ENgI=;
	b=Oba6owFm6Yj/w3tJYyFYU5wxKoypPVHXxrJ0AnilFNPq7WchdlNnkmc5N0LPHpLtpt92Ng
	EdDk41FVXYzDFyeR1nRfZ7cgZvdKpXF3v1J2A5clrN4BuGZPecmWHfAMq5/BGL6/YE/QxX
	5ueYz4j5zs5aAApAtV2ybZ0K31GEhUg=
ARC-Authentication-Results: i=1;
	imf03.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D8eNbT77;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf03.hostedemail.com: domain of yosry@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=yosry@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 23F4960E34
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:00:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D1EF51F00A06
	for <linux-mm@kvack.org>; Tue,  8 Dec 2026 22:00:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796767247;
	bh=CBNECBGHydo1Ol64wVsRX/2OXTCFa5vGnUWFFr/ENgI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=D8eNbT77fKPfDRm+pkwcpSOlc5m15rPiGS4EEV4UwvTcjucsTJEViYbJrWDWoTCCw
	 w69704kjjRwOPKbfxJcd6M4M6IC0cNzYHV/kdwhSj+A+nGnGANIaLTomrcaNYahLUz
	 WVzhCnVyWOnv1huV69Imxsi4/vo8UQQQORsP6z8SqRvkFL8GV72xiRMMRfbB1UjTfW
	 CI96AfZ/9GKRG77tjgzCQq0Pcw1Yqi+dNwaIzzNRqSlswafFuvgqejSILconDcu9fk
	 GgxTZhEIwmolaI5/hbpLs6PgGSAcY0J1bxnAebrnCqoc//5d7rFHe8KocC5wI9r+c2
	 BPKzPA1LjH5AQ==
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5336a723adso24026966b.2
        for <linux-mm@kvack.org>; Tue, 08 Dec 2026 14:00:47 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG5dJ0OXwk4mPdMe+V0leTRhWlEajF6KXsWi7UXZLt6/ln3lJ2baoJtsc2qXTuml0fQMWsJmkv/2A==@kvack.org
X-Gm-Message-State: APuU4Z/yeDVJK79/cGqRoU4LWd4LU6KDDk8wSjEq/OxGWFbWxp8JMrmE
	8RS0y0xrn5MGdm4uWimEotCMt6sUdDddA4kUlyvaszooClnbDMe5dP9oB3epSJ1fZFITI03eHdj
	7YceJfccxUsEf4uzFAZBuvEKSK4Zzf3U=
X-Received: by 2002:a17:906:684e:b0:c55:7261:595f with SMTP id
 a640c23a62f3a-c55965f0ba7mr47052566b.41.1796767246812; Tue, 08 Dec 2026
 14:00:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261208214248.2212252-1-usama.arif@linux.dev>
In-Reply-To: <20261208214248.2212252-1-usama.arif@linux.dev>
From: Yosry Ahmed <yosry@kernel.org>
Date: Tue, 8 Dec 2026 14:00:33 -0800
X-Gmail-Original-Message-ID: <CAO9r8zOAnMyTrCjTEv-b8S54GE7p6OFUJKHzAcV-P9hFMLT3VQ@mail.gmail.com>
X-Gm-Features: Aa3M54osIs3PU6skmnGPkQLsqXCakaNyQnBdnZBRcjBS79dUgUT9ACH1L52njYE
Message-ID: <CAO9r8zOAnMyTrCjTEv-b8S54GE7p6OFUJKHzAcV-P9hFMLT3VQ@mail.gmail.com>
Subject: Re: [PATCH] mm, swap: prefer nonfull clusters when zswap is enabled
To: Usama Arif <usama.arif@linux.dev>
Cc: Andrew Morton <akpm@linux-foundation.org>, chrisl@kernel.org, kasong@tencent.com, 
	shikemeng@huaweicloud.com, nphamcs@gmail.com, baoquan.he@linux.dev, 
	baohua@kernel.org, youngjun.park@lge.com, alex@ghiti.fr, hannes@cmpxchg.org, 
	chengming.zhou@linux.dev, linux-mm@kvack.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: AC3922001A
X-Stat-Signature: yhi8cdidt7kqph458tzwsx9rfin1kc49
X-Spam-Status: No, score=-6.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796767248-828069
X-HE-Meta: U2FsdGVkX1+mwYetcFK12FXaXUXieV6ogrs+IDScYzjXwGH+sHUuEIQ4W/E9XdS4PYgg1Nvp5qYnlo7v1nZ7Mti3tziNriVm8XiQt25ccpejj1wf/XLJLSVnM8wy9aOU6uYW/c1LxQ8UFwdDKSD7xVW1QptF4oeKXc0mznmG3et2xAn6azLwT3Tyf33lypa5D4tEgf/DyBJ3lk4J9Hc65czf8beAE94QA7crftVn1NCRqduEZVXz2hdIOuwgJMZlSsUCs3QtPe6mvypqEz7SII4ziBNRI4Gd2ydhslZlg5a0uJ7LyCrDeeyLs+dpTOoLYL0c0klcyMYLLaQyqqETF3SEdqkmrR2dET6eEBTn7tt0v3FksMtPuD4gn9XrlBb64hVk7u5YTvrgsD/re0juhYqmAPm1+sZOO7LqwBmUh742DN/V3JqaRwS1zU6eF7wGuQvm4iM1w0tr3xjlhzn3+mEBw6cQXp7sOfv4398086g6y1Eia8O4TZMDBoerfDRwExd+nECVWsLHxnzfcUnyjJS48FBAQSWoRMFfjycXNvHn4JRqJsX6z1fVbfrUs3nSjTmzskbMhLvKWvnt7snfz2dLnOB6r5EpOtQHr8W2H5KCqCox04HUOh9ONayW00f5BvGH7t1IP3UnMw1CaMnj+Qm6iga4JoOEbBJdDbMa1b2LCkn8cZBFIp7YfAmf0+CTS7Ie3v8QgbMTcCkb+Jh/eLqhQK+QykLtXSIYjIuz3KdqleMr7L+r8nMtDUSR7IVhrOyemSsivec9vhW+fnK0f6uTLb8TNYIgV5oRG6frRZccWeHSxho9TApQ5QD+/KkRfYGwTEh26BJBrtL2yaJXqN0+aSahTKlJqeOq+4AfS2iEtb0fCoij+eX9a432KFiBI5aZ9u+JOw1P99ziAcMTL3QbSgqxl32Uxkh4YYtHHpdUqHf9ZDVUUGgm00CBPdnZs1Ej1AetOO8zf7Cag1m
 jpHe1d2C
 tdTs7RDmqQELObydS3LjZ5QSSPVw/YIRxCUQTHF9AC3s3kvqho4kfoLYIkcltLnZb3BfwJUci0XMX0jAmySDwMMbymLVij4U86kYBI1kZp4kmGHOmiTe585PCMnspL9Y4iqq+Qq4F+F+gVPb0ynJ/RIE3Vwp+z18JIRkM68jaNSOKfgs/qo5QqVkHR051gTcD0HMHvfVOUtT/nOytHok+11QMCQFPfdn0O4P8pqU5bgRgzeJhNHV4RLXcuyPPXWjx9wDv1cFCtmTxH3sw3h7QPN+PfR1/u7KbY6u2xZCvj1GdCe+5xqijeP6NCNTDN4joRAVkPlsJbemmNX4NT1XjcwdVY5SfsASKD2eZD7kY2Xdpt/BN04FnrTF4pAvnt/WPhe/NYggs1BPnWzmrFZNIWPvDqufZaFEJa6X4Smy3QnFeARgE208lhWAUs0t48C6tsc6zC/2O3mdyBBgni4jF7PkbyiKnCtGyzyz7iNBjwuymvPRaS2JbxGg4kUCMNix2XyCm
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +/**
> + * mem_cgroup_zswap_max_is_zero - check whether memory.zswap.max disables zswap
> + * @memcg: memcg to check, or NULL
> + *
> + * Unlike obj_cgroup_may_zswap(), this ignores current usage.
> + *
> + * Context: RCU or a reference must keep @memcg alive.
> + * Return: true if memory.zswap.max is 0 for @memcg or one of its ancestors.
> + */
> +bool mem_cgroup_zswap_max_is_zero(const struct mem_cgroup *memcg)

mem_cgroup_zswap_enabled() (with reverse polarity)?

> +{
> +       for (; memcg && !mem_cgroup_is_root(memcg);
> +            memcg = parent_mem_cgroup(memcg))
> +               if (!READ_ONCE(memcg->zswap_max))
> +                       return true;
> +
> +       return false;
> +}
> +
[..]
> +/**
> + * zswap_folio_skips_device - check whether a folio will stay off the device
> + * @folio: folio about to be swapped out
> + *
> + * This is a hint: zswap_store() can still reject the folio for other reasons.
> + *
> + * Context: @folio must be locked. Does not sleep.
> + * Return: true if zswap is enabled and either writeback is disabled for the
> + * folio's cgroup, or the zswap pool isn't full and memory.zswap.max isn't 0
> + * for the cgroup or an ancestor.
> + */
> +bool zswap_folio_skips_device(const struct folio *folio)

I don't like the name tbh. I want it to be clear that this is a hint.
Have 'likely or 'unlikely' in the name. I am also not sure if 'device'
is the correct terminology, maybe 'writeback'?

I can't put together a good name though :/

folio_swap_writeback_likely()?
folio_swap_to_device_likely()?

Better suggestions are welcome :)

> +{
> +       struct mem_cgroup *memcg;
> +       bool ret;
> +
> +       if (!zswap_enabled)
> +               return false;
> +
> +       rcu_read_lock();
> +       memcg = folio_memcg(folio);
> +       ret = (!READ_ONCE(zswap_pool_reached_full) &&
> +              !mem_cgroup_zswap_max_is_zero(memcg)) ||
> +             !mem_cgroup_zswap_writeback_enabled(memcg);
> +       rcu_read_unlock();
> +       return ret;
> +}

