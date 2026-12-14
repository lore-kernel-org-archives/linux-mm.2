Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 22F60606A31D
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:23:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=MlvVB0sq
Received: by kanga.kvack.org (Postfix)
	id 2260E6B05B7; Mon, 14 Dec 2026 10:23:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 1D78F6B05B8; Mon, 14 Dec 2026 10:23:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 1131B6B05B9; Mon, 14 Dec 2026 10:23:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id D5A1E6B05B7
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:23:30 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D49F54042A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:23:29 +0000 (UTC)
X-FDA: 85542957738.27.BC7E484
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf01.hostedemail.com (Postfix) with ESMTP id D77334000A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:23:27 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=MlvVB0sq;
	spf=pass (imf01.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797261808;
	b=inFuOJvnK50DK8ZokrBpNf0fXLJFRBT92LhVoPGAHWJGH85jixQZLfLkgvNwGfjtAOE9dQ
	hytB/lNMuUiLmyS/zllkO0wJvsB04uhf/9cpI0T9ekQyKVF52mdrpfWoI8JaVybihN4MHo
	eSo+AenjT2GkcN0cKrNBlRoEBINnu1I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797261808;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aZ5yMzI7aTnxGOltOokfHRJYQYakswVDCNsuo5Ij084=;
	b=AVxKaWwDL91f/ixwimR8IleLjFgRvhEimLt94I9/I7TvABjk0HYcbKcoKlGskk6YDor/r2
	ZNNXuIqucrrUabFG3RHiuuV9w1FLb9KCfdozWlovPH3Ii16zPvhevf+B1yIfvFDNRNrUbk
	9cpTN3f/YuFGSC0VaTXxEI0+/OmF3Es=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=MlvVB0sq;
	spf=pass (imf01.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Type:MIME-Version:Message-ID:Subject:Cc:To:From:Date:
	From:Reply-To; bh=aZ5yMzI7aTnxGOltOokfHRJYQYakswVDCNsuo5Ij084=; t=1797261807;
	x=2112621807; b=MlvVB0sqrKtCECfU2sGpGUQj8Ku6ybLKzn6904g05jW9RBf44CEIGkFf2cCQi
	4SzS7h5Bg9X9Z4kZHElow1y8bY5+88UjmKuTQ9j7zPtoPNuet6w363+b8azC70w7A1LQRA3IHdAYE
	sc0XFNozUw9y9ZrnloqbjHtX2WxX/XW/usKQu1e2sMdKzaoZr99id+Gj+wFSAYF0Q+n1cofa2gqWt
	iJ1OKu+IqXyCevj1j6WKqIUlbls9FLRg1BJW44UpAGC7GcNzoBWn7d+rXM61qMWcYTS6AcJGG3UUH
	aI37thzIsSLO2Rvf9LvE/qlyGUagPzH30UecMt7ju/yb4d5bDA==;
Received: from [191.59.113.155] (helo=quatroqueijos.cascardo.eti.br)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <cascardo@igalia.com>)
	id 1xd7tX-00000005vdV-0ugB;
	Mon, 14 Dec 2026 16:23:19 +0100
Date: Mon, 14 Dec 2026 12:23:09 -0300
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: akpm@linux-foundation.org, alexghiti@meta.com, david@kernel.org,
	nphamcs@gmail.com, baoquan.he@linux.dev, chrisl@kernel.org,
	kasong@tencent.com, kernel-dev@igalia.com, liam@infradead.org,
	linux-mm@kvack.org, mhocko@suse.com, rppt@kernel.org,
	hanchuanhua802@gmail.com, vbabka@kernel.org, youngjun.park@lge.com
Subject: Re: [PATCH] tools/mm/thp_swap_allocator_test: Also print swapin
 counters
Message-ID: <ayAJ3e56VoCZgsyY@quatroqueijos.cascardo.eti.br>
References: <20261213084417.36803-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213084417.36803-1-baohua@kernel.org>
X-Stat-Signature: xziyzsa3n6zh897ztgub34nqpf65n19k
X-Rspam-User:
X-Rspamd-Queue-Id: D77334000A
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797261807-261159
X-HE-Meta: U2FsdGVkX19X9QXsRX/6mP9fQKw9LOlqgZqcDt9kmSDU5jWXW8Us6nMq3CCsHsrXld7Akk1t2hLQeUcHkrR3RWEjlNGe60wF/bOCPdD3+m9MybhJKsC+BS6UV9BldRiaZaKDDKBR41Jrxfk0aWyhwmlbYj5gfrmFYoorN99B7uPwZuduAHIQXkrimLY+O/cgJgSbCLF90bfEignB9baNjo9IuhDJUKi9sZBS+2j9Ryf1ox3vrhlK+9Hga6urF7vOKxkyb62RyDJJbxrY/lWTcWyE/iLtDPesOGZZv+J5KAAD0VP+VQEjRr5PLCTrJqkJOubkhAUaNDrVdNUMyfOOcqF2KWf5i3bJFJsOdzECIRMa/jYedzV0OQBxJAHb6/jjOQTxEftBXn2W3ptgFZzqxibepV/NpKyswH1It5EV/10m1YvC3nyZ73fP0bWX5xPf+DaSgEys5ua02ak48Mb6Wug86z18R8JcdyVb4EPdrmXcHgejhAUu8NaH17kR6ocTce588TrQT7tOQbpqhh5uLojJHORKFXBXTQPJonoom6n3pqlbqd5tRfZFpO+0rddvjhbHvRGEbbd5JD3Z46J1QgBZKoMPLJtBnhu1JoHYA54u8FtnS9KNFfhn7OKBuhQDGcMjDwIe+y/K/N/ttv0jOh0mS29svIEr0s1vpAzwwuBXv/C61PNUi0jf29oMudMOmTmbyyHq/zkEIMQlOv53u2tYKlj1EdUng6/JhgIn7gNqj355soBI/BpB42CQ6SCq4//iAzNct+wu7qyDb7e9xJ43f5IePeGLl3BpD79/sOnuyWpvL2qH6p99kdVuYd43j5GIq/UD5HLNuDHQSZcmGd4Wutc6h7nO22YC9Fe1SLoeom8VOSnGdK1Mq1nfCvHmsoJ0P398kTL5004Kz8aT7ZHbB3LZzWlLkiA6v9W9MIQGgXP02OqKp5paDyLTagxh+52U8u6D1L2jpvHAFKB
 qgeGngwg
 cgo52HAp+qvZnmqs79CiBp+sBuHPcCtFoYmTBxTEQs7CmUxMDzzd7t/lnT1zUMViLtREHuOQOSvPS3wufz2hhtKRfi/Gitiv93yN+QfMzwK1dw+T1n7DAVI2KXd2zE7KTNLioK0wgaKVmqlq9E4AixNXQhWto2ixl5rjrj1TqRrjOen27Zsa8ffZL8amHWxHC6J9nR5fcrKcgbg8V3kgu+LbNJVlGGURmn+GykDuB4gAROUypT/LNg+8wE0HCS0Quxcahtut4Wgd3B4InX9YE0W2gbjJMV5izsAD3n34L8LsvZ/9lt4WMmzIwb69bTIr4MSlYASOTfGFotiXcJzIP4+64vH+DCPfQgGoToNNsES2NUoXtmq7WjexAHZ+6ENP4iamCSI/ytOsaeiunLcc8JXCedolH7zO211OYJNiTCLhj3dpyPNASIj9lNtx69S0PbGKhT1KE1yhUMlmmZJPhl1GrigrDfXq+FQBasp1N7J1kA4uQHZZchhOutg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 13, 2026 at 04:44:17PM +0800, Barry Song (Xiaomi) wrote:
> A major benefit of thp_swap_allocator_test is that it can generate
> swap fragmentation in a very short time, whereas a real system might
> take an hour or more to reach a similar state. This makes it useful
> for quickly investigating swap-related issues.
> 
> We recently encountered such an issue [1], and I used this tool to
> quickly verify whether large folio swap-in could still succeed with
> THP_SWAP disabled.
> 
> Print swap-in counters as well to help debug such issues. To keep
> the code compact, also simplify the existing swap-out accounting
> by removing unnecessary intermediate variables.
> 
> Also explicitly check that the system page size is 4KB, since the
> test assumes a 4KB base page size.
> 
> [1] https://lore.kernel.org/all/20261212035142.88062-1-baohua@kernel.org/
> Signed-off-by: Barry Song (Xiaomi) <baohua@kernel.org>

I have run this on different scenarios (different hugepages-*/enabled
settings) on a 32-bit X86 kernel with and without different patches to make
the swap out pick up slots in order when splitting large folios.

I also tested it with THP_SWAP enabled.

The code seems to work as expected.

Tested-by: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>

> ---
>  tools/mm/thp_swap_allocator_test.c | 62 +++++++++++++++++++++---------
>  1 file changed, 44 insertions(+), 18 deletions(-)
> 
> diff --git a/tools/mm/thp_swap_allocator_test.c b/tools/mm/thp_swap_allocator_test.c
> index d4434df3dcff..d102d6d3debb 100644
> --- a/tools/mm/thp_swap_allocator_test.c
> +++ b/tools/mm/thp_swap_allocator_test.c
> @@ -44,6 +44,8 @@
>  	"/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpout"
>  #define SWPOUT_FALLBACK_PATH \
>  	"/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpout_fallback"
> +#define SWPIN_PATH \
> +	"/sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpin"
>  
>  static void *aligned_alloc_mem(size_t size, size_t alignment)
>  {
> @@ -116,12 +118,39 @@ static unsigned long read_stat(const char *path)
>  	return value;
>  }
>  
> +static unsigned long read_vmstat(const char *stat)
> +{
> +	char name[128];
> +	unsigned long value, ret = 0;
> +	FILE *file = fopen("/proc/vmstat", "r");
> +
> +	if (!file) {
> +		perror("fopen");
> +		return 0;
> +	}
> +
> +	while (fscanf(file, "%127s %lu", name, &value) == 2) {
> +		if (!strcmp(name, stat)) {
> +			ret = value;
> +			break;
> +		}
> +	}
> +
> +	fclose(file);
> +	return ret;
> +}
> +
>  int main(int argc, char *argv[])
>  {
>  	int use_small_folio = 0, aligned_swapin = 0;
>  	void *mem1 = NULL, *mem2 = NULL;
>  	int i;
>  
> +	if (sysconf(_SC_PAGESIZE) != ALIGNMENT_SMALLFOLIO) {
> +		fprintf(stderr, "Only 4KB page size is supported\n");
> +		return EXIT_FAILURE;
> +	}
> +
>  	for (i = 1; i < argc; ++i) {
>  		if (strcmp(argv[i], "-s") == 0)
>  			use_small_folio = 1;
> @@ -167,16 +196,14 @@ int main(int argc, char *argv[])
>  
>  	/* iterations with newly created mTHP, swap-in, and swap-out */
>  	for (i = 0; i < 100; ++i) {
> -		unsigned long initial_swpout;
> -		unsigned long initial_swpout_fallback;
> -		unsigned long final_swpout;
> -		unsigned long final_swpout_fallback;
> -		unsigned long swpout_inc;
> -		unsigned long swpout_fallback_inc;
> +		unsigned long swpout, swpout_fallback, swpin, pswpin;
> +		long swpin_4k;
>  		double fallback_percentage;
>  
> -		initial_swpout = read_stat(SWPOUT_PATH);
> -		initial_swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH);
> +		swpout = read_stat(SWPOUT_PATH);
> +		swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH);
> +		swpin = read_stat(SWPIN_PATH);
> +		pswpin = read_vmstat("pswpin");
>  
>  		/*
>  		 * The following setup creates a 1:1 ratio of mTHP to small folios
> @@ -213,17 +240,16 @@ int main(int argc, char *argv[])
>  			}
>  		}
>  
> -		final_swpout = read_stat(SWPOUT_PATH);
> -		final_swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH);
> -
> -		swpout_inc = final_swpout - initial_swpout;
> -		swpout_fallback_inc = final_swpout_fallback - initial_swpout_fallback;
> -
> -		fallback_percentage = (double)swpout_fallback_inc /
> -			(swpout_fallback_inc + swpout_inc) * 100;
> +		swpout = read_stat(SWPOUT_PATH) - swpout;
> +		swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH) - swpout_fallback;
> +		swpin = read_stat(SWPIN_PATH) - swpin;
> +		pswpin = read_vmstat("pswpin") - pswpin;
> +		/* Estimate 4KB swap-ins assuming no other mTHP sizes are used */
> +		swpin_4k = (long)pswpin - (long)swpin * (MTHP_FOLIO_SIZE / ALIGNMENT_SMALLFOLIO);
> +		fallback_percentage = (double)swpout_fallback / (swpout_fallback + swpout) * 100;
>  
> -		printf("Iteration %d: swpout inc: %lu, swpout fallback inc: %lu, Fallback percentage: %.2f%%\n",
> -				i + 1, swpout_inc, swpout_fallback_inc, fallback_percentage);
> +		printf("Iter %d: swpout(64K) %lu, fallback %lu (%.2f%%), swpin(64K/4K) %lu/%ld\n",
> +		       i + 1, swpout, swpout_fallback, fallback_percentage, swpin, swpin_4k);
>  	}
>  
>  	free(mem1);
> -- 
> 2.39.3 (Apple Git-146)
> 

