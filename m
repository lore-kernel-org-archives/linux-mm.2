Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 738EC606A327
	for <linux-mm@archiver.kernel.org>; Sat, 12 Dec 2026 15:51:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HtBTTEcB
Received: by kanga.kvack.org (Postfix)
	id 862596B00EF; Sat, 12 Dec 2026 10:51:36 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 83B156B05B1; Sat, 12 Dec 2026 10:51:36 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 729626B05B2; Sat, 12 Dec 2026 10:51:36 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 475486B00EF
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 10:51:36 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id BE410120C42
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:51:35 +0000 (UTC)
X-FDA: 85535770950.23.BBC5E32
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf14.hostedemail.com (Postfix) with ESMTP id E8D38100013
	for <linux-mm@kvack.org>; Sat, 12 Dec 2026 15:51:33 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HtBTTEcB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797090694;
	b=mFvZ23fpUv9R4AVyV75IKPQe2LSQs9WAFS67W/g8kRLHe1q/eizceW3GqD0uqpN+D0ZpcW
	ogKb9saxENP3yfOo0+ttP0+1Innj/si30Mvx2xllwtySAaxLqaxhZYzXf6lGtZu+i+xnOx
	j3e6nXZ3eL4RDk/CuRKBVFR81/LOsM0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797090694;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oBJRJDDIUXwTGGlv/+E2cCIa+NtLJPwQ3BFkouHdia4=;
	b=miR4dLXOrNwrfshlGQovYxc2Xz+lcbKHlTcx3AiVEnYnzhxqNUgfyt5IsQ8kYUGPKiNjwr
	ii5Qf8rlfNzvniaSF2uaYZeMDdAuwMivjtiRCkjhk+ESTb/wdBcRTbCljI0o01HJ4Evwmd
	bc+MC5RiN2YjmbUbkWdADCX5DKtkcBQ=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HtBTTEcB;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf14.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D0DA34447B;
	Sat, 12 Dec 2026 15:51:32 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ACD41F00936;
	Sat, 12 Dec 2026 15:51:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797090692;
	bh=oBJRJDDIUXwTGGlv/+E2cCIa+NtLJPwQ3BFkouHdia4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HtBTTEcBO7ziB0zq8/AptrYyx5bJheZ8ihvmzfkRc/UxuR8j2229WmHyseq6lEMPa
	 xT49Dmu2JEieGGT97CxPhsZUi74s8KypiqRIdpXtYgbt+SyQWmyhyV3cxQrEc4/4aR
	 e8bFkyztraXpq7ZosF73peUXrZkVhHqR2hch/rn+5JLDMTNfKAqfEXNJTJlJx9kGm7
	 hYiSDUhoIQaUB6odIl8ihcLW1sSilyaIWxUr6MmJPmEh5nmHv1aGPtBXeNPiFZKgyE
	 Td2wUoRWrxm2ITT4hOQ4548RMX8djA4cFiraK793h8CipKyxbmD7+eD4PBzPYNbGtU
	 mtj3XTbqLPHRQ==
Message-ID: <f79e210c-c81f-4b77-a240-77442650b5ae@kernel.org>
Date: Sat, 12 Dec 2026 16:51:24 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] xfs: don't retry unaligned dio on every -EAGAIN
To: John Hubbard <jhubbard@nvidia.com>, Christoph Hellwig <hch@lst.de>,
 Chris Mason <mason@kernel.org>
Cc: Carlos Maiolino <cem@kernel.org>, linux-xfs@vger.kernel.org,
 "Darrick J. Wong" <djwong@kernel.org>, Dave Chinner <david@fromorbit.com>,
 linux-fsdevel@vger.kernel.org, Jason Gunthorpe <jgg@ziepe.ca>,
 Mike Rapoport <rppt@kernel.org>, Peter Xu <peterx@redhat.com>,
 linux-mm@kvack.org
References: <20261210190441.31702-1-mason@kernel.org>
 <20261210190441.31702-2-mason@kernel.org> <20261211065803.GA27134@lst.de>
 <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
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
In-Reply-To: <9603d0b4-ef29-4b14-a2e3-7f25a6a3462c@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: E8D38100013
X-Stat-Signature: r5d4e6kodppnoqstmgw7pacti543ifww
X-Rspam-User:
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797090693-529298
X-HE-Meta: U2FsdGVkX18A7Q0wxxiLqZ23HCvw65cyfLm/LTD2rIIhme1mdRgZTyvnwLHruOLQ+wAY+EYqQ039N1B+4zDTj4uXKjQSItd/nGXKIyIV7rIeCg6C3Bsr/3mvSUAxwokyl5UMcWcokFEbSHSQcJKyAfi1lOhjGkl4TP1UEduwKo0pNAg6ad16rfbMPq2IstXB519qwktOLyLvwo6zciQyVj0PfSOG23Qzvn2uBPxhNJLE/2wOLz+kFT5dfeCbRArDkfr90F+RvZhCz8FiXL6Kv4MXVeLkIYTrVfn3ZMZ96tCRqhvvRBw1JyIyzFgxB7eYHqlWy7slr46TRwmpEbuWBdLSiRF7pHCP1CK5LRh/xOlNFevZJJPk1bFAybRyxszv6kJbtAm3HZwQ/7O1bbypFUYAlyS/26cuMOG+UD7xrNzOntWNwMejWQ5FNeXRMHG3lUdZciaOg/cCJ+Bp3/UnAtt7XlseBMZoeNbyLXggtMcBzWFnfN3hpE1qFIyJRTzzLy6xWaxQkunL233TD9m2zi7gLqXLoX31RSKrsDjpW3aMGKjLXWqWFz8dg4ZHqel9r451BoRmDq0RtqSy4GRWgxNXSpOyb4Omi6YQBm5+EUeVAsdrQ/UK/5o8Xv4qmkJWpoffZjd6TjXUZBituk2tV753lpAL7wpJ4b4W/W6BMt7ujgT9elsiz8gxoHusHw4EkVYkadIHRann/rOWfwhD+pm1Na35KBKWP7NEzQ3aLn9tHmxk5/I1WUtJz3d5wNHs8Zrrog5IFB2VBSiwFkNiHNdLDBYd5NN6fxepZ8g5gzjp/CbF9Mg5muFdtyTsQ6kaJ9Hq4tlOT8osEhFusIRK1YZDqSYnM6SuUiOR4tmCuHhlyfnT8jhGfXQSUibjeoEri4erDq19XLWLSXHwLPjp1mXTuN8VLACOO5UujPp3dwJ9Yy9dZdI63/Ou7htgqnyyV9YTBtGuSvjW7H8kglS
 4aGkoibi
 IQcRxvLcpSsmBvF0K9ihUwoKE4cwlQoJJ+Vn1QO2XUoUqJAK9YjB/eCZz/iYnPACGJzF2fNoEY5DHy9JVy0SYrg0I5KKWdEET0OpFozMMpiUrDAynfM9wC+gKpCJ0Y0dDwJ+jh+1JRt6zsosnoOh1ysUBcedkBKy8/JxbUWtNuXFB5RXemnSKLhcoZdKrnSKD5ta2P9BRBQ9qIa9SEUPbuKEKZYGA+Vgz1HXtDRlK4RDbExfG0H6yIyr+ynAed8teaRDSaJbN5LE2dSQm5PXUMtapLPquG1CpS1ogHOsHxxc5vuFMcwCxZgnuKrnhGOKKY6iUkyRe7rzoDuamliR3DXzZfqPQ6EM7giNHgan/ND+xLHp7EQaEls70XWn3UUhTG8fakKmkcX03w9DP5wr2SMTR8VUkG0+YSWmkuo2OUGBKHXoZkp+7kQyrEOsrBFfQOMcKJAYZDvLVoNZigtG68hHGLSnD6jRQ1uZPA+4B9g3bqRM=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 03:17, John Hubbard wrote:
> On 12/10/26 10:58 PM, Christoph Hellwig wrote:
>>> diff --git a/fs/xfs/xfs_file.c b/fs/xfs/xfs_file.c
> ...
>>
>> The XFS overloading of -EAGAIN is a bad enough and we need to fix it,
>> but gup randomly returning -EGAIN and propagating it up looks like
>> a real problem.  A killed task should not cause -EAGAIN and this probably
>> create problems for tons of callers.
>>
>> Can we please revisit that design decision in the core gup code?
> 
> Thinking about this, I agree: it seems to me that using -EAGAIN, instead
> of letting the -EINTR flow back organically and naturally, was in fact a
> design mistake. Because it introduces an inconsistent, and I think wrong
> return value for killed tasks.
> 
> In other words, something like this seems like the right thing to do:
> 
> diff --git a/mm/gup.c b/mm/gup.c
> index 7d43ce717b24..4dab311c9607 100644
> --- a/mm/gup.c
> +++ b/mm/gup.c
> @@ -1664,8 +1664,9 @@ static __always_inline long __get_user_pages_locked(struct mm_struct *mm,
>          * lock must be released when this returns.
>          */
>         if (!*locked) {
> -               if (mmap_read_lock_killable(mm))
> -                       return -EAGAIN;
> +               ret = mmap_read_lock_killable(mm);
> +               if (ret)
> +                       return ret;
>                 must_unlock = true;
>                 *locked = 1;
>         }
> @@ -1998,8 +1999,9 @@ static long __get_user_pages_locked(struct mm_struct *mm, unsigned long start,
>          * lock must be released when this returns.
>          */
>         if (!*locked) {
> -               if (mmap_read_lock_killable(mm))
> -                       return -EAGAIN;
> +               ret = mmap_read_lock_killable(mm);
> +               if (ret)
> +                       return ret;
>                 must_unlock = true;
>                 *locked = 1;
>         }

We already return -EINTR on pending signals from GUP, so I'd assume this is
fine. (but we better check the other callers ...)

-- 
Cheers,

David

