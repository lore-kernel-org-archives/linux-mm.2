Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB44F606A32F
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 15:26:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=TxtQuAF4
Received: by kanga.kvack.org (Postfix)
	id BF4556B05BA; Mon, 14 Dec 2026 10:26:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BCB546B05BB; Mon, 14 Dec 2026 10:26:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B099F6B05BC; Mon, 14 Dec 2026 10:26:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 7FDE96B05BA
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 10:26:58 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 06192A810A
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:26:58 +0000 (UTC)
X-FDA: 85542966516.20.CBD4A62
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	by imf05.hostedemail.com (Postfix) with ESMTP id F2DEF100009
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 15:26:55 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=TxtQuAF4;
	spf=pass (imf05.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797262016;
	b=Bqoku9VUUV0ERCN7t/gl/2/CUtywWHhNYUnEdHpqN/PlOaPaxABqslXBZ5aYNC9xFRwc8J
	b6NFFc4biLfa46yRVE3Myr4Oc6m+yOJGfvkUeShXn1u6EUoDrGbArg2xvW19kzQ3H+phyK
	/PG1iWl3dyxpeDrDtox2YvHSjZXK2dE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797262016;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9FQOTbxw4Y5IiMh2CmHkyT1lY4F9X8Zw3RJfkeb84FU=;
	b=jlw3X7HFqdqMgR6PfqujqijNgUjJZvXwriYG+OiqEAqdcbcwaKmTDCo0vPvokYqr9NznRz
	We4RqJqt2C/SkBAIE/xqhDu5z7a+qJIdYPg4yaFzVE2Z2dn/JFOxBHY9KCRlrKvtcORPgt
	cXDjg8c1GfWot9mdnq9vJLD+J7woI/g=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=igalia.com header.s=20170329 header.b=TxtQuAF4;
	spf=pass (imf05.hostedemail.com: domain of cascardo@igalia.com designates 213.97.179.56 as permitted sender) smtp.mailfrom=cascardo@igalia.com;
	dmarc=pass (policy=none) header.from=igalia.com
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
	Subject:Cc:To:From:Date:From:Reply-To;
	bh=9FQOTbxw4Y5IiMh2CmHkyT1lY4F9X8Zw3RJfkeb84FU=; t=1797262015; x=2112622015; 
	b=TxtQuAF4/V01aIugwwpvjWqh55USrqLPNJl+Cp0+1yuP/AcBLDA/EEavkOUP8DSt5WvOVnk7Awz
	iAm8XQvFLAA5TMEYjDlSL/JWXMsIf55COuHW0RrdEqLMXi1UJHxoUD7luo/Bw40Gs3txiaBRSGouD
	MqlrHaH/nAPqCqmNRcmjHhg77FazPm3o4e5Yr4DCExJTLiYZjgiASCM1tS/jVtXTlXntX+k9yrCOB
	Ixgdf1rFDbKmeXsapZcRb1ansZouCMN3RUoHgDv7trfY4k2/4VtfVgvB97mY72nk989BohY15BfuA
	zSIiF5slUrDt9t9FWzThHiUEW/CkewAnIMhw==;
Received: from [191.59.113.155] (helo=quatroqueijos.cascardo.eti.br)
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
	(envelope-from <cascardo@igalia.com>)
	id 1xd7wr-00000005vjk-1STm;
	Mon, 14 Dec 2026 16:26:45 +0100
Date: Mon, 14 Dec 2026 12:26:36 -0300
From: Thadeu Lima de Souza Cascardo <cascardo@igalia.com>
To: "Barry Song (Xiaomi)" <baohua@kernel.org>
Cc: alexghiti@meta.com, akpm@linux-foundation.org, baoquan.he@linux.dev,
	chrisl@kernel.org, david@kernel.org, hanchuanhua@oppo.com,
	kasong@tencent.com, kernel-dev@igalia.com, liam@infradead.org,
	linux-mm@kvack.org, mhocko@suse.com, nphamcs@gmail.com,
	rppt@kernel.org, shikemeng@huaweicloud.com, vbabka@kernel.org,
	youngjun.park@lge.com
Subject: Re: [PATCH 1/2] mm: swap: do not try to swapin folios larger than
 SWAPFILE_CLUSTER
Message-ID: <ayAKrCmnFYYXFEtM@quatroqueijos.cascardo.eti.br>
References: <CAEmasaVGWCA7qZXhy594mCJ9sWH24cca7FQFfqxC7hJc7=xWmg@mail.gmail.com>
 <20261212035142.88062-1-baohua@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261212035142.88062-1-baohua@kernel.org>
X-Stat-Signature: f6hsiuaokm9uu55fsibg7yw95ns9fdea
X-Rspam-User:
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F2DEF100009
X-Rspamd-Server: rspam01
X-HE-Tag: 1797262015-756121
X-HE-Meta: U2FsdGVkX1+VsIeyzrtD8XZhg6GwJ0H63KTi0D4mAsAbEx4md/C1Kij/gqEtt7016JlvxGD9okfL3NPKo1GIpknq0X/Rs6/ZQjWqvv4r4G3Bt0RzvZvYvRyNC1iYXphYRNWcFSnSXo8WkwkkwhxWGpVvSvQxANXqGuya/NsB8YC7jBUdntGH+WcE2vR5UbNtiKq9z52YV7M0mn0Nj4fsFqDLb2Gd0Fp7nAv5FhspCbnd50z8RT0JIw5l2CssCVwrSbSVCi3QF7XPZErigcqAGItzs4ttMEMDJcmnTMigCT3jZnHG3vMs3hdy8gGxYdnfqiZVnpOS75MM7q5Ajv5e+nW/niAVvuqhN0WcTf1U8572cThCgLzkrcogZEwQ6GQzakiRH4SSoHSjjMlrs0tz6H6aOR3BxnyjcIcJH3FNxNtM5kSI3icBc+xvA8nGVza/27ta0TUdQgJdj8f1L9JELEAYhO1RX9Vt+LRwBJWtTZ72q02v3saymqe/kEDEpfkKb2oDXp589KjkCmXbUvR/IpPRKkl+s+Z7PdM1XIthQJ8/8APggnDOAGpP3laVqE1PbBE0DOXag3B64PhD6xzX6m9DFvg4ZobgU2E85UY4MABD0rOMih9YBfp5c6mTQ+BOWwcAN1qI+57shYT0+7xlsFoxXZYXPEMh8Rnd1TKzq+qpj7qXIyPb/k79hPdWOVi2d/tmoMh+JZGY8no9pDCWdIygJFXuvzL51CJxhTOSw8xxqkH3C/XSsa1OAlWUOtgTtAXjY9jIkmwFfSF0tAA7VLnR5p3l4pSAjPje6djQb1gsjyMQgx9Z2n09O7f4DNMWfvVp+u2m9uKqgJhCxZZ76R6RyffBgqgM4o8mtSmz65OUh/GlwL5JU2ANZ3XDowTVmnsvUm5HTFtdlMPzFxc7S61pOpLY0hqCPeMVqsXk9xV1l4HuWWp+yDtAeFZjc1K8g2fj6vfH7Vb69ffZWk7
 niS3JwyR
 7LLH4HmFL/wLbTB+nuwbb7HIOYwAh1Fj+236050r/0uPMi1o4AwIho6FKdP3eCWDk14poaImkrWrrGmcPstTsICPkdHrHNSEN4tX/ovCh+d17cE5h3Y6ov9RPHOvP73AQUwrrmauZQM5X297wrcjvKFxfVZc4Qe6rUhkaKwA7LydnhktWfigrb+TOwoG9HNWSe+Ap40aFhSqEY9stm7PtDhyNMQxcknhWhTAm7iChZZ2YNvyh4grgmzBjF32d7QLD5kPOxcMaWP+zNf8R0VKH0SrwshWFWeTwFT37Pi3yWyWt/1x3L5Q8Kyesa4n8opTnJccH0x2oGecPMUaLXElBB4VtW6IxaOe/ZcrwOPdSQ0mpU/YkmV0jP9w3rX9RoSW3T/Iz+XB4x7HjETC5ClmDjsNDdCFqIHU9b08fmaXtUrJUUp7a3DoJhnwMLt+O9SL+98FIrrh2l4fuKxl63u4egINSBna413giQ/tRh5M9rOGl2Q8bpr1EEuapWI+UEB/joUKjkWNQUCUA8efZ8mDbmwZnYKlNy1YqEcOZHLXykZA2YV36GZcaHKManv+QJ4w8mBBJ
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Dec 12, 2026 at 11:51:42AM +0800, Barry Song (Xiaomi) wrote:
> On Fri, Dec 11, 2026 at 11:21 PM Alexandre Ghiti <alexghiti@meta.com> wrote:
> 
> […]
> 
> > >
> > > Yep, there's certainly a chance of swapping in a large folio,
> > > but I suspect such attempts would rarely succeed, as this relies
> > > on a contiguous set of pages happening to be swapped out in
> > > sequence and getting contiguous swap slots. Meanwhile, we would
> > > still pay the CPU overhead of trying.
> >
> > I was surprised by your answer because even if the large folio is
> > split, the slots for the contiguous pages are allocated one after the
> > other, so I thought there were good chances for them to be contiguous
> > too.
> 
> 
> Hi Alex,
> 
> My point is that with THP_SWAP disabled, we won't be able to maintain
> swap clusters with order information. The key mechanism for preventing
> swap fragmentation is associating an order with each swap cluster.
> For example, a cluster that has served 64KB folio allocations will
> preferentially continue serving allocations of the same order, rather
> than being readily used for order-0 allocations.
> In a real system with a mix of mTHPs and small folios, without
> THP_SWAP, all clusters will soon become polluted by order-0
> allocations.
> 
> I think the right approach for a system that wants to support
> large folio swap-in is to support THP_SWAP in the first place.
> 
> I actually tested this using the simple microbenchmark that
> simulates a real system with a mix of mTHPs and small folios.
> I modified tools/mm/thp_swap_allocator_test.c to also report
> swap-in counts for both 64KB and 4KB folios.
> 

I found that same issue that when splitting large folios, the small folios
are added in the LRU such that they are then written in reverse order to
swap, leading to even lower chances that they are going to be swapped in as
large folios.

Adding both Kairui's patchset and a fix I worked on, though, did not help
much. It is possible to get non-zero 64kB swapins, but it was 1 or 2 in the
order of 5 for the 100 iterations.

I will send a v2 disabling the large folio swapin for non-THP_SWAP.

Regards.
Cascardo.

> diff --git a/tools/mm/thp_swap_allocator_test.c b/tools/mm/thp_swap_allocator_test.c
> index d4434df3dcff..516ba7519213 100644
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
> @@ -116,6 +118,29 @@ static unsigned long read_stat(const char *path)
>  	return value;
>  }
>  
> +static unsigned long read_vmstat(const char *stat)
> +{
> +	FILE *file;
> +	char name[128];
> +	unsigned long value;
> +
> +	file = fopen("/proc/vmstat", "r");
> +	if (!file) {
> +		perror("fopen");
> +		return 0;
> +	}
> +
> +	while (fscanf(file, "%127s %lu", name, &value) == 2) {
> +		if (strcmp(name, stat) == 0) {
> +			fclose(file);
> +			return value;
> +		}
> +	}
> +
> +	fclose(file);
> +	return 0;
> +}
> +
>  int main(int argc, char *argv[])
>  {
>  	int use_small_folio = 0, aligned_swapin = 0;
> @@ -173,10 +198,19 @@ int main(int argc, char *argv[])
>  		unsigned long final_swpout_fallback;
>  		unsigned long swpout_inc;
>  		unsigned long swpout_fallback_inc;
> +		unsigned long initial_swpin;
> +		unsigned long initial_pswpin;
> +		unsigned long final_swpin;
> +		unsigned long final_pswpin;
> +		unsigned long swpin_64k_inc;
> +		unsigned long pswpin_inc;
> +		long swpin_4k_inc;
>  		double fallback_percentage;
>  
>  		initial_swpout = read_stat(SWPOUT_PATH);
>  		initial_swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH);
> +		initial_swpin = read_stat(SWPIN_PATH);
> +		initial_pswpin = read_vmstat("pswpin");
>  
>  		/*
>  		 * The following setup creates a 1:1 ratio of mTHP to small folios
> @@ -215,15 +249,23 @@ int main(int argc, char *argv[])
>  
>  		final_swpout = read_stat(SWPOUT_PATH);
>  		final_swpout_fallback = read_stat(SWPOUT_FALLBACK_PATH);
> +		final_swpin = read_stat(SWPIN_PATH);
> +		final_pswpin = read_vmstat("pswpin");
>  
>  		swpout_inc = final_swpout - initial_swpout;
>  		swpout_fallback_inc = final_swpout_fallback - initial_swpout_fallback;
> +		swpin_64k_inc = final_swpin - initial_swpin;
> +		pswpin_inc = final_pswpin - initial_pswpin;
> +		swpin_4k_inc = (long)pswpin_inc -
> +			(long)swpin_64k_inc * (MTHP_FOLIO_SIZE / ALIGNMENT_SMALLFOLIO);
>  
>  		fallback_percentage = (double)swpout_fallback_inc /
>  			(swpout_fallback_inc + swpout_inc) * 100;
>  
> -		printf("Iteration %d: swpout inc: %lu, swpout fallback inc: %lu, Fallback percentage: %.2f%%\n",
> -				i + 1, swpout_inc, swpout_fallback_inc, fallback_percentage);
> +		printf("Iteration %d: swpout inc: %lu, swpout fallback inc: %lu, Fallback percentage: %.2f%%, "
> +		       "64KB swpin inc: %lu, 4KB swpin inc: %ld\n",
> +		       i + 1, swpout_inc, swpout_fallback_inc, fallback_percentage,
> +		       swpin_64k_inc, swpin_4k_inc);
>  	}
>  
>  	free(mem1);
> 
> Unfortunately, this is the result:
> 
> With THP_SWAP:
> 
> ~/mthptest # ./a.out -s
> Iteration 1: swpout inc: 948, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 942, 4KB swpin inc: 234
> Iteration 2: swpout inc: 955, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 952, 4KB swpin inc: 221
> Iteration 3: swpout inc: 950, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 948, 4KB swpin inc: 226
> Iteration 4: swpout inc: 953, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 951, 4KB swpin inc: 224
> Iteration 5: swpout inc: 953, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 948, 4KB swpin inc: 226
> Iteration 6: swpout inc: 945, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 940, 4KB swpin inc: 229
> Iteration 7: swpout inc: 946, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 944, 4KB swpin inc: 228
> Iteration 8: swpout inc: 948, swpout fallback inc: 0, Fallback percentage: 0.00%, 64KB swpin inc: 947, 4KB swpin inc: 224
> 
> 
> Without THP_SWAP:
> 
> ~/mthptest # ./a.out -s
> Iteration 1: swpout inc: 0, swpout fallback inc: 233, Fallback percentage: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3842
> Iteration 2: swpout inc: 0, swpout fallback inc: 232, Fallback percentage: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3831
> Iteration 3: swpout inc: 0, swpout fallback inc: 234, Fallback percentage: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3822
> Iteration 4: swpout inc: 0, swpout fallback inc: 233, Fallback percentage: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3814
> Iteration 5: swpout inc: 0, swpout fallback inc: 225, Fallback percentage: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3825
> Iteration 6: swpout inc: 0, swpout fallback inc: 228, Fallback percentage: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3804
> Iteration 7: swpout inc: 0, swpout fallback inc: 223, Fallback percentage: 100.00%, 64KB swpin inc: 0, 4KB swpin inc: 3833
> ^C
> 
> Obviously, I get zero 64KB swapin without THP_SWAP.
> 
> Also I can confirm from sys:
> 
> ~/mthptest # cat /sys/kernel/mm/transparent_hugepage/hugepages-64kB/enabled 
> [always] inherit madvise never
> 
> ~/mthptest # cat /sys/kernel/mm/transparent_hugepage/hugepages-64kB/stats/swpin
> 0
> 
> >
> > I missed two things:
> >
> > - the tail pages get their slots in reverse order, which make
> > can_swapin_thp() fail.
> > - sync devices prefer non-full clusters first, so there are more
> > chances for the order-0 slot allocations to be scattered
> >
> > But Kairui actually fixed the reverse order here:
> > https://lore.kernel.org/all/20261114-swap-thp-split-v1-7-dfa8d4fa448d@tencent.com/.
> > That would make large folio swapin more likely, making Thadeu's patch
> > more relevant?
> 
> Right, we definitely need Thadeu's patch, but in a different form:
> simply return order-0 for swap-in attempts if THP_SWAP is disabled.
> 
> If Thadeu's system wants to support mTHP swap-in, it should support
> THP_SWAP in the first place.
> 
> Thanks,
> Barry

