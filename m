Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3F340606A6A2
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:02:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mhrlc5kp
Received: by kanga.kvack.org (Postfix)
	id 56FA46B07DB; Thu, 10 Dec 2026 07:02:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4F8DC6B07DD; Thu, 10 Dec 2026 07:02:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 324AF6B07DE; Thu, 10 Dec 2026 07:02:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id E9A0E6B07DB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:02:20 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 6696D806CC
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:02:20 +0000 (UTC)
X-FDA: 85527935640.25.AC33481
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 9CC3CA001D
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:02:18 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mhrlc5kp;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796904138;
	b=H1WcD/LifjY4wJZTQk0pwuXHeZXkHmqlE1UrCPvqYSH92jgsqvWDrlBpTy6Sg5ZJjFoCI2
	YNRBqOhDjXHF3tqBDOB91OaP7RCA+c5JtyFQSG2iZlftH+lekCsRV72ZyG7c7HIl6XnVuK
	QcSqgyVBYcq+iwvV4cIDvtwIp6iyOSQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796904138;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9jCsT1ebh7ZFbw8sfM/vXdDNvwS20GS9zXEQ8F8/nsY=;
	b=e3SK1SU4Alo1KxQg/Cxfp2OXYjhjKVSqLlQbtrVJepxKRikF2e2m3PoUB9yjlhicotSvM5
	kyDZ02hVozO7pLAeVO3U+OreiV6dqf7RP2cqD0XXERVLTNOjjirenYM0YPOfLG6xpr2cUH
	WmCZrriHi97VzWBc8lB/5dC+61Usj54=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=mhrlc5kp;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2C5D66237D;
	Thu, 10 Dec 2026 12:02:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DD451F00A06;
	Thu, 10 Dec 2026 12:02:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904137;
	bh=9jCsT1ebh7ZFbw8sfM/vXdDNvwS20GS9zXEQ8F8/nsY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mhrlc5kpBm90Lq76jl4pcxxhzVCVVzbZzJNwRB8S2ORen/tFNEGzx/s7tHF/Akcni
	 OTW7Pio923ecLSGzxdM5oAfCSRtuO7MQ/Ym4INKoo0EXuoNoTaA1QCELL9q2BqqmwT
	 w4KmPuAmXiiQbky9vLn5FL5xaaTRGMzdE/GzJn56xdRhzAOC7jVEyymqn0701zAS6A
	 +/pG69C+gC2C1OfIPIHPBFHSBmgofYKHVu0yrBlCadH7c3FHYZng7k+F77+7Mfht5C
	 BFO4FQoEAgGyII4Mwb/APQP/z2oMKtf1emqKtUZu9D8eK4O8OZh5Thh9L/yplsBneR
	 5CvwElKPq+18w==
Message-ID: <11f63899-4729-43ee-b0c6-d6eeb605a1fa@kernel.org>
Date: Thu, 10 Dec 2026 13:02:08 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 1/5] mm/madvise: add MADV_UNFREE to keep what is left
 after MADV_FREE
To: "Liam R. Howlett (Google)" <liam@infradead.org>,
 Hirotaka Yamagata <hiro@pisnp.net>
Cc: ljs@kernel.org, akpm@linux-foundation.org, linux-api@vger.kernel.org,
 chrisl@kernel.org, kasong@tencent.com, rostedt@goodmis.org,
 mhiramat@kernel.org, arnd@arndb.de, hannes@cmpxchg.org, mhocko@kernel.org,
 roman.gushchin@linux.dev, shakeel.butt@linux.dev,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-fsdevel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, cgroups@vger.kernel.org, jstultz@google.com,
 minchan@kernel.org, raging@google.com, ishitatsuyuki@google.com
References: <m2rlaymsgsd4klnonfg323szdnpfmfrj5ljpdre2pab4lhfhaa@xgxxltxmpy4w>
 <20261209183228.1312235-1-liam@infradead.org>
 <20261209183228.1312235-2-liam@infradead.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <20261209183228.1312235-2-liam@infradead.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: 9CC3CA001D
X-Rspamd-Server: rspam03
X-Stat-Signature: er8fdnixaps6s419mxjz9qx6jgcxaxwu
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796904138-635975
X-HE-Meta: U2FsdGVkX19GHDnQkUxKpg79p1akd17uo7CB4NLKTuQ/CeowvqA2yX03yP5UZ5vnp6VQmdJJTNGSW9J0fzdB3JCFHgduZPd+Q7KCSTT49cwxHqQWtJ3a1xilzleD23Ee1WPeavEulda/GoxsPdY/YCk7nycQIRfwzQUTiigBGU/hm6+fq6JEB9M+kseZHXZCNdiIpiRCbzZxMfp2HZHdko9NpT1BIsmWoAIgJZwVkK+h4x+wdVfn++FfehRtu0yzMFMDA+ni2V65Vrr5wwpWK7Syoev376E0FlNcalpNYSqre/p1zmzmT9I4JySO/0IRrL/0M7nHpzfW8r7hpYeiNsMn3HSMkpX/bwzmj/Kd3OdP8TFCnfPKIBrvFdfjsZ1klXp7dwVmw2J1Wg5mv1kehTJj1obCdrJzJ3MpYQi/c+y723Qb5fzlp2hkRFQQE7zE7XDiHhLi4DfQNtb+dxF/Rl2ybr4+1Q6QWpRWgdOjP3KfI9EDxKYA4LE/Xmkc6XnhLHlXvafSCGdurGuSVQnTud9pr0bgfJHaCBde3KE1MBy+mayd8L1DzrBTze0EOxAjxVR4IMnrpAfbD0WYMjPTMX7QMIGr4f20dU9+WXD9awarRV7ekCuSgq1Omuw/z5Tqj2//sua4yZA3/NfHVpEW2B1IulqYlmy6hkEQ+75JF6enDH4XrVeKXarcVAIBifnz7RVhmRRPWla2Qy7I+bOShCjV101IyWtNAY5gzn1h8mQUb9sWmNjt6Nd8d3pHVc9H74wZJUnFiDH0PFPKI0Ybyhuc6kNkc5oGaALtBQ8VViOVpdW+xRhiYeugr21LcJGLWDoVta+6gtOqkfFsLGElELfiBS8X1hWx4bDIJcipc9mQ0km1UWbjuVsxFNejvuw9RvTHkN4zOafSVc660Z2xcfyRcbi+MRUzcHypjKsX7oJ+VOEhUBggUBer+GOUg9FuL6GK0YxQ1EcDgimCwJW
 EB/tqAIj
 CXAeMcXtdqPOrdpWGq1k+fNFnmaVcu8VoNkGVQqkgK6VcV+w8em6DJ5Ul9X2qJsN0oBfifez6ayOMnrDBOgRTYr7sid97DmmxlV/nAFjzrA/jNuquK3Cxi4blnSHolCjg3ShcMC0uMO2ILCQABk47PIkNkrvE3dUruI9+G5NkwAXBBnQ4no2EFjhjvb/Yovd+kh5nH8OW9TtQ/OgB8X2xiz/oC/RL5SWE8G8IsmN7dqqrk4TCHRAjwD2pIkzxLwmJ3CZkSOaiDEYy2McWOhwbSbskAIGtjwhU2C0bxMS7q9p2Q0EtxmAeR18r9XznOL0yHvsyur6HwxPDw5IN/8DL4K1Av73JXhh4fdhdxxhL767hwIPsajhyAdg5+Y5jzpXX/INzev9YgHfwpesr6bN5CFkDfq3bOCXMD0bN6nxSqWTvtW1fIfPTZia3V8Je/3A/eYhxdfPGVDHg/V5yJ5Q9AgrnRYqu1bR3qbzyHGkDO+r2U0xx1DME2C3ckA1AUkad6fjCMYTr6QQHjWeWJm1v3BduUg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> index 66600e82605c2..35f2c7f2693c6 100644> --- a/mm/madvise.c
> +++ b/mm/madvise.c
> @@ -985,6 +985,105 @@ static long madvise_dontneed_free(struct madvise_behavior *madv_behavior)
>  		return -EINVAL;
>  }
>  
> +/*
> + * madvise_unfree_folio() - Mark an anonymous folio dirty so reclaim keeps it.
> + * @folio: The folio
> + *
> + * Note: MADV_FREE may still have the folio in a per-CPU batch, so it is
> + * marked even if it is not lazyfree yet.
> + */
> +static void madvise_unfree_folio(struct folio *folio)
> +{
> +	if (!folio_test_anon(folio))
> +		return;
> +
> +	if (!folio_test_dirty(folio))
> +		folio_mark_dirty(folio);

Marking the PTE dirty might be cheaper. Any reason we go straight to the folio?

-- 
Cheers,

David

