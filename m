Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AFB52606A339
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 07:08:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=K+7ILSqB
Received: by kanga.kvack.org (Postfix)
	id D7E526B00EF; Tue,  1 Dec 2026 02:08:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D07E26B05B6; Tue,  1 Dec 2026 02:08:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BCF6F6B05B7; Tue,  1 Dec 2026 02:08:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 9BF866B00EF
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 02:08:18 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 265CC120CD6
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:08:18 +0000 (UTC)
X-FDA: 85494535476.20.2FAB9ED
Received: from mta1.migadu.com (out-176.mta1.migadu.com [95.215.58.176])
	by imf15.hostedemail.com (Postfix) with ESMTP id 3FB81A0011
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 07:08:16 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=K+7ILSqB;
	spf=pass (imf15.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.176 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796108896;
	b=mUaH1ZpdBISVn5fj/v8rA6Cd0CLfnPkF1W+EFJ1VDjzGexGuWw7I02K6I+luv5krCqswL2
	s1/Bso0y3oeWhTBXV2B2PpgwnLNJmwT04H4z7EIwf3xFy9Ufv67uYmDRgaE7RrMGKgOqXi
	jut0AoWhVeuCtUf3Yu04YANtrdBKH9g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796108896;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=e/5J0vfv2CO0FhnEt7YsNBITmsvnc++RYav8F3gBubI=;
	b=DhwEyPJE4t2N1XWBxqlVp62kju/lB90UqMgOS+sFJCDfA4NTgtOD6RqsbXBW6Bg+djeQVP
	HhsoWfDCaEeVdkh2X5uk7hOui7zrpJxEHxzwUaqiDafXTp7ClGEJl/2epzjS17RmuL/AFo
	CeXTrZXY9DCIkaYyDgAXCLA1DIErbpE=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=K+7ILSqB;
	spf=pass (imf15.hostedemail.com: domain of xu.xin@linux.dev designates 95.215.58.176 as permitted sender) smtp.mailfrom=xu.xin@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=U4yW6dzXXiTAnFtHvCmub/OaDcRsgPA79o8w8Icsahk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796108893; v=1; x=1796713693;
 b=K+7ILSqBr9DYV3tqLTEfEoC6h9wz54fv7J1yRKbAkfxvo9W6kMXYKQ3y3K092ij2G73n1QZQ
 NIIdjmjtd3ikNGfClxVborQNI5vuA2CXwC65UMBRGpNT2LIF1g4D25yX3zFnDlWd1Jln6lMmcYY
 1lY7+xBCwNj58jk7OtIqDErI=
X-Envelope-To: linux-mm@kvack.org
Received: by mta11.migadu.com with ESMTPS id cf95ef76ac9b300d;
	Tue, 01 Dec 2026 07:08:12 +0000
X-Mizu-Trace-ID: cf95ef76ac9b300d
X-Migadu-Flow: FLOW_OUT
From: xu.xin@linux.dev
To: ndokutovich@gmail.com
Cc: akpm@linux-foundation.org,
	david@kernel.org,
	liam@infradead.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-mm@kvack.org,
	mhocko@suse.com,
	rppt@kernel.org,
	shuah@kernel.org,
	vbabka@kernel.org,
	Xu Xin <xu.xin@linux.dev>
Subject: Re: [PATCH v3 3/3] selftests/mm: skip the ksm PROT_NONE test without FOLL_FORCE
Date: Tue,  1 Dec 2026 15:07:58 +0800
Message-Id: <20261201070758.518354-1-xu.xin@linux.dev>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130173950.41003-4-ndokutovich@gmail.com>
References: <20261130173950.41003-4-ndokutovich@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 3FB81A0011
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: 8qjmoigm7p7mmx6dcnwr8d64tg89bkcc
X-HE-Tag: 1796108896-357585
X-HE-Meta: U2FsdGVkX19iZDPNM3uLBBfqdpwmg1V1JLPsJE9/pE/zmNz7F0+VGdYUmPnIkecWSJ8G0xC1gXRApep74Bj1NR610WS2byLBu1EDCEMRZa/WhwyuPjt8lzqXXSIdhB/rJCJfI8gCOi+9k7iN9S143VozDUrbnzaBMledHN85xV2jK/rki0lit/n6K/AkhWGlWHYCk1hc4Xy0U6cZL+a6CEQdEm2zvxWrcWe0H4Ai8+tGo+lNPFTyqfTvQ0Y2FJC6pe2mvZE4zATflii33YqdA45js6QkPP6aBqJhnBcsVTvowQrw97G1eYb89Ze3zjCtrAoE/dfne56yCqpfGeEP6ROZuJ91vqIrHwH1SN7vZyjH5d34L/DOcUHVtng43h8h46Gmj6SgOKeETrPEZkUO7UeQgowtMxdscfdrHfYe9GK6OSjVMLO0oJvhN9WL+cYV32U2uVknNckVYzaoc0WR0uYrshToYw1zJ0tgFF17QObjxKT8BVSW7M6nJJSoxCvHmKetqlPEiN++eknILxUycL8anwOyQK+DgNv9xLdi5+ZsXw810Q30bcPBiAnXHKP0dB77et+UJJBx/2Ko0AnePznoD/UHxysRlir0KThqd9EpjCsqZ4fpjTmtvTaaYfLW1We2fzp+KL8CmdYUDtCRLQ1sSfj50o+Gr8hETpX95MNXWT0bDWbn8i86/hV5LNMVvn0HVfEXhUhY44kCHRzN46PAwR94dxOFH4TEw0vKhTeSTnaxIPwMRWzBfuB0fP9peeI5QyF7keprn8sDPpGavWCavxz6Mkh6e9m0WmxdWQgVtkn20vohtwfsclWNX1bMnntZWUzcOxG7nWi56PyjC4kxPXYGHIdH+766Q/646WZYBFiD2JYAi1xDyoOG8+WUunmGRzhMjQjc3YKD+dK10r4bY/3rKm/LSCYG2BP9P968ESt3NTaq14FB7BuE5c6NB2mySAhr33J8k7rVPjO
 7I9mumih
 Bj3Sg/JBFFzX1gNvCeh+VNTUuVLd8NXl8MOZBXg0B0F6X2orR8RtHn9N9SwCUnvLpSHL8vfHZV2wwb6JXmDINc52qznjkBNreeW9L4/Niy1mhDRszHAkIf7deIo+PozRJo3oEye2VeHxvp3e2i0Zx8SrK+nnFggfv78aXSEkw/on2rjqReiT8vmN8bVsRMhURoyu/xoxGqy18LJ/HKEi+ypqR/dVa/RIqr0YP42D9A/QDoE5ZDsIxA79uyhsHc/GYCIGkAotsp4HPxtmViQRWBU65iiZz5XKIFThwVXrgci5cdRw2OOYEanE6lSEWa0kfZN6Vp1xBilc9k70PSG/B4NmtGHxovju/xhU6suxDITxu1OW2JgEIjQOunOsZZUfmXKCOb3ooPwoOm2Ur9KStkp7vsmK7vHlgRR+HO3gKlLY9YJFlyekiLrKpXR/eRFNeCgcJhSv7brrVLx+RZ0H8WFmdUiPlNs0TL4q5I6Y5wWn8i/Fac5VrGs+H5CGSzQFp04w1
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> test_prot_none() stores a unique value in every page of a PROT_NONE mapping
> through /proc/self/mem, which is a forced write.  With the default
> CONFIG_PROC_MEM_FORCE_PTRACE the kernel denies it, so the test reports
> 
>     not ok 5 ptrace write failed
> 
> instead of skipping.  Check the permission at the start of the test and
> skip when it is denied.
> 
> Commit a3907a3169d0 ("selftests/mm: specify requirement for
> PROC_MEM_ALWAYS_FORCE=y") asks for CONFIG_PROC_MEM_ALWAYS_FORCE=y in
> mm/config, which applies once that fragment is merged into the kernel
> configuration; this skip additionally keeps an installed binary from
> failing on a kernel that was not built that way.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---
>  tools/testing/selftests/mm/ksm_functional_tests.c | 5 +++++
>  1 file changed, 5 insertions(+)

Reviewed-by: Xu Xin (vivo) <xu.xin@linux.dev>

> 
> diff --git a/tools/testing/selftests/mm/ksm_functional_tests.c b/tools/testing/selftests/mm/ksm_functional_tests.c
> index 31c06c72203f..ffb25b250d2f 100644
> --- a/tools/testing/selftests/mm/ksm_functional_tests.c
> +++ b/tools/testing/selftests/mm/ksm_functional_tests.c
> @@ -629,6 +629,11 @@ static void test_prot_none(void)
>  
>  	ksft_print_msg("[RUN] %s\n", __func__);
>  
> +	if (!proc_mem_force_write_allowed()) {
> +		ksft_test_result_skip("FOLL_FORCE write probe returned EIO\n");
> +		return;
> +	}
> +
>  	map = mmap_and_merge_range(0x11, size, PROT_NONE, KSM_MERGE_MADVISE);
>  	if (map == MAP_FAILED)
>  		goto unmap;
> -- 
> 2.43.0
> 

