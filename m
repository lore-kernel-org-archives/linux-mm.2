Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 81361606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 19:57:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HSFwocpf
Received: by kanga.kvack.org (Postfix)
	id 666656B05B1; Wed, 30 Dec 2026 14:57:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63C5C6B05D5; Wed, 30 Dec 2026 14:57:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 5538A6B05D8; Wed, 30 Dec 2026 14:57:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 238E96B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 14:57:39 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id B6E804019C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:57:37 +0000 (UTC)
X-FDA: 85601709354.11.CB43B2D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id F169280004
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 19:57:35 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HSFwocpf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660656;
	b=AH3Ek8mw7BADSAE27Q/eBVPzSoSyYTQ5yoVrKr+N4W37FuuPAmQTP7yztpBPdqBFVxBbwY
	L3JdHc6BPA3x+XCw/QVm6sN/AYyZBcf9X6M7m5ytFJa714w2hny9ee+qljKKqyaCfhRMPA
	rAU0SIg+0pA1LGgotG5FfdCTg7wRS3g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660656;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=tHbz8+FUqIxIve03uFCHkwFRFE8TY7GTdGjWhqSML/o=;
	b=AWAHMJtRUtCIepi5Hlupr1FNCStO9DhG9FUMTVIGDegcWWmRAsQyemDUA9XNW7BGuVDo04
	CJ1M1skY4PGPFSL1n4owKClQ9Hts0AVpyqlmGxQKt45MxNxbXJODyl4T6CjO7h8FXoKLrI
	WheALKZEMoJX6Los0bUI7SXeR3ivwVA=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HSFwocpf;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3C2F243C63;
	Wed, 30 Dec 2026 19:57:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 993121F000DB;
	Wed, 30 Dec 2026 19:57:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660655;
	bh=tHbz8+FUqIxIve03uFCHkwFRFE8TY7GTdGjWhqSML/o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HSFwocpfZi7fUWiujBXCYXSr2xILzBA/Pd+zCRJzPxaPkCzVtHaWi1c+xz3a+xRsr
	 zwlCRXkGK5HZPZDqH3dVdEEtPklZCN4y/5vTWDoq1ohSKqIyOlTpwkIfswWgaFabQ2
	 rZCMDYLLuFfglweaklg5HVasFMG2fRN/hnvHYu+0pdNv5uke2INbmkZC6FJKaTnKob
	 oktptS6lZaShtK3FoykeZ4wxKMCOgSSpvrVo0h0e4J9KnZuhsfbnx2c/8xiZPfvsPG
	 5Xl9anickic6uWJutsw5OC196fvnpbfDDoN/Algn2VcyOVDUk5S2GVyRkzUHUvKjJq
	 WXJR40EkSLYwg==
Message-ID: <47097c0e-b0d6-4e35-9215-4574bc9c521c@kernel.org>
Date: Wed, 30 Dec 2026 20:57:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/ksm: initialize cpu_time baseline on first scan-time
 advisor run
To: Hui Zhu <hui.zhu@linux.dev>, Xu Xin <xu.xin@linux.dev>,
 Andrew Morton <akpm@linux-foundation.org>, Stefan Roesch <shr@devkernel.io>,
 linux-mm@kvack.org
Cc: Hui Zhu <zhuhui@kylinos.cn>
References: <20261230074010.93307-1-hui.zhu@linux.dev>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261230074010.93307-1-hui.zhu@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Stat-Signature: 7eeohpdnf5kp7m4x6i4w9y37hyo4trhk
X-Rspamd-Queue-Id: F169280004
X-HE-Tag: 1798660655-235439
X-HE-Meta: U2FsdGVkX18m3kCRiX4M7gNVQOCydbOrmAVivRO2l34KgicUHqZL8o0OfKBvLm6ZElUyZTD8Z5hnOcNSjsO0rE4eq64zDExVf+Sb0qWVNxFpUq9VbPdlrAfb9Nb2JCKYLiTtU1IHTeNawOatzpzEIloyMs/nKy0qsDIwtS40xjujiEel/tsZfI91TPkc/XAQ/I/eYkWMbExDifrrSkKVoAiFfFLeM9OZO6JpgXW5CsnEScDZmPbk3OPT3wAOQDOZ8Ugn4mDgBgKZm11BQR27+lnPgj/VFOH6d+kv4zxu5qbSh0TsQGj0Y/xWfSvQFDk+TCYCej1TXYsM0biJBkVimMOsTIjlKC7y5/l6QwgT0gYSPcPCw8zchZCv5s6r+8MgIqOItwTc9hZKaa94KtfYz7Da9OWrbDPOnphZIHIU25/IXz9Hqcx+Dnxhfvak9NA0sZx8WVZ7YDSRwt32RomJU8Z1eZ5jcrGtVPQ+aB6Zk0YTcRBLwIiCG5qVohI03L58x0LCmk4FoMJ9swrdtP3c00zdW5IY797Mdajy0TOb2wHzRP90faUJtXDRNs4AW8nhoRimuxY6QHXs6rO1SfYJGcdwOysWyJ2ERSw6rujkHzf7q7zmVB4NDr9ETw9ic/OKQQPsjRayU4MrSEVxbs+5U7bF7kPNgfDP1wWHXQgs0GwWSzSjDmxq99psa4efpZQkhPTS9TBBYoycUFc6lSHAOWMY2m0LXx8mn7unKYhKMmi59AoW7CK5MG/rKDp5iIYHdAtgMaYXDaF/ZiVeCRk8otHEzOsmV7qXUPWZnYGeeAecs9oh9/56NnTzT7su6XsZvj874OnElBdQZzSTsWcYhKpGnen5QXBrqJ3CHGiAfHubAHigoJ9ODIkiRNiwAdK7c8MvBLZKfG13rBFIejaVUZQMVywalW83+uj/PLQhq6nreFBeapCCZ4y3r0tIYENGvP4CDiXIu++bTohEkCF
 ec5/PRpA
 Mdp80ZZevzchIWmKY0RncLjJK+QlrLzeamFfGgU42MnhlF9S3wCtkIQUMXIqqjY6AyarCvgRiHsXUo3aAtSnVH5+Nr1EgkpJKQaHoaDX8yCxAF8j1VXqf0ePHEDipXno/qCQGBfDJ/WGohThs27qtrNvuGrF1jKbz0XNXwmmux0jjPbZeW1ccOsnPsOeL+cVtND8JrOZL1QYz3PyD6pXIza2C2BitHNU6BW50RAl9RMZP1dUM7lxSZPuezbcglheST4KleXLglgRDlGuPeKSeRUnINvi4FWchuK31gvYxbUNJHKJi5ZU56TdTnQN2JauneINVUMQHjOQ12o4C3HrQ3I0GdzNsFouZwdAhmu4LNYvI2jgaVbA4NZvshdkBA9DCur7swcFmrq8KSEbJ+Kxm0NAnj+lXP2DVTauV5mXwbYUhcJlP7bZ0pnqI5JeU4NcBcorvR1O4z9ufv8AGieB312ccaEirxwcMghYIuT9ZrVdBpC3MWjJqK4ItHMYfqZnG4uvPYe3X94grFRO1dwJyQVeK0DvpY+vBE4on5anw6ZfPxyE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 08:40, Hui Zhu wrote:
> From: Hui Zhu <zhuhui@kylinos.cn>
> 
> The scan-time advisor computes ksmd's per-scan CPU cost as the delta
> between two task_sched_runtime(current) samples. set_advisor_defaults()
> zeroes advisor_ctx when the advisor is (re)enabled, but
> advisor_start_scan() only sets start_scan, leaving cpu_time at 0.
> 
> Since the advisor defaults to NONE and is usually enabled at runtime, if
> ksmd has already run for some time the first scan_time_advisor() call
> computes cpu_time_diff = total_runtime - 0, not the per-cycle increment.
> The inflated delta drives cpu_percent far above 100, collapsing
> per_page_cost to 1 and squeezing ksm_thread_pages_to_scan down to
> KSM_ADVISOR_MIN_CPU (10) from its initial 500. The second iteration
> recovers a correct delta, but the tiny batch size combined with the
> EWMA smoothing of 'change' makes the scan rate oscillate for several
> cycles before converging.
> 
> Initialize advisor_ctx.cpu_time to the current runtime on the first scan
> after (re)enabling, guarded by !advisor_ctx.cpu_time to match the
> zeroing semantics of set_advisor_defaults().
> 
> Fixes: 4e5fa4f5eff66 ("mm/ksm: add ksm advisor")
> Signed-off-by: Hui Zhu <zhuhui@kylinos.cn>
> ---
>  mm/ksm.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/mm/ksm.c b/mm/ksm.c
> index cfa700425418b..9e2950b835b9a 100644
> --- a/mm/ksm.c
> +++ b/mm/ksm.c
> @@ -365,8 +365,11 @@ static void set_advisor_defaults(void)
>  
>  static inline void advisor_start_scan(void)
>  {
> -	if (ksm_advisor == KSM_ADVISOR_SCAN_TIME)
> +	if (ksm_advisor == KSM_ADVISOR_SCAN_TIME) {
>  		advisor_ctx.start_scan = ktime_get();
> +		if (!advisor_ctx.cpu_time)
> +			advisor_ctx.cpu_time = task_sched_runtime(current);
> +	}
>  }
>  
>  /*

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org

-- 
Cheers,

David

