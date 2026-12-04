Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 54FC5606A32F
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 17:23:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhmyuoQX
Received: by kanga.kvack.org (Postfix)
	id 5944C6B05B2; Fri,  4 Dec 2026 12:23:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 544816B05B4; Fri,  4 Dec 2026 12:23:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 432E56B05B8; Fri,  4 Dec 2026 12:23:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 17E356B05B2
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 12:23:58 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 9D1A31404DF
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:23:57 +0000 (UTC)
X-FDA: 85506973314.30.9C9BB50
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf21.hostedemail.com (Postfix) with ESMTP id CB8DB1C000C
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 17:23:55 +0000 (UTC)
Authentication-Results: imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZhmyuoQX;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796405035;
	b=UtC1ipjWRJtOTfP8+bgPkpSnUQ9PuhmiLo9Ax9c7Pf7eJYc/EsRSqZt4B+bpU+Odxwch8+
	jP/zYwcq2cmbIRScCqaZgSA2rMe2mdTl/YFEKjQfRVmJxQHayX7EkTrLFQL91fsVyzR69p
	YCis6EBwcf7P0btpG9CxX7zypFW1QII=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796405035;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=AcZeisMWzugpc/YBft+nrKY7Ay5aer6oJilxnUWDoNw=;
	b=UNcCs+lqv9CpKd45s37J54pCsf2cFgpWQmxfE2oYli+WDgPhfrq942YBZ4kUandYuAaTTb
	0NkKwxgqnB5XJ0PcG1IqGnD9SpwglkAuPAK3KDMSqmmJtYZxqS94xhhbTk9X8TtRa4zBQN
	wSX7WJ8RORZW71zgGtWQsW0KvHsASyY=
ARC-Authentication-Results: i=1;
	imf21.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZhmyuoQX;
	spf=pass (imf21.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CA3DA61F38;
	Fri,  4 Dec 2026 17:23:54 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 032121F0093B;
	Fri,  4 Dec 2026 17:23:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796405034;
	bh=AcZeisMWzugpc/YBft+nrKY7Ay5aer6oJilxnUWDoNw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZhmyuoQX/XnQe3web/yRNayisM1fEQ9Tu5YQ5TiH1M+rZ59ONf/5uAwqsV4Dz9/Dp
	 jSvQtyS2ZMCBLUP/Vu2ZR/vGnO5iYBuk+7IEFgNTt0x1pViuqnLV2//0+5PWIJsQlO
	 LeeMjxs3f8Fcvljrg+wscH7KC7P2TnICd9eWGa29Jzpionyx0y60v7T4txcFafwvHf
	 Hsc8FFwbS/zHgU6vR8rHvSxF0VziyLmjo+vcACmSBBroj9dpeYGbsa0QKjSLZtc221
	 Ig7Ge4eKCid78aU6MhaUjebQ1+O1Qr11VZ//KrrmqYNfxXmEgOTXMt1QWTr4tO4n7f
	 euFKKunYYol2A==
Message-ID: <c83e5dbd-9649-4133-8d7d-0092928d0572@kernel.org>
Date: Fri, 4 Dec 2026 18:23:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/shmem: bypass swap readahead for zswap
To: Yosry Ahmed <yosry@kernel.org>, Usama Arif <usama.arif@linux.dev>
Cc: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>, hughd@google.com,
 baolin.wang@linux.alibaba.com, hannes@cmpxchg.org, nphamcs@gmail.com,
 chengming.zhou@linux.dev, chrisl@kernel.org, kasong@tencent.com,
 baohua@kernel.org, shikemeng@huaweicloud.com, baoquan.he@linux.dev,
 youngjun.park@lge.com, alex@ghiti.fr, linux-mm@kvack.org, riel@surriel.com,
 shakeel.butt@linux.dev, kernel-team@meta.com, rkeilty@meta.com,
 atish.patra@linux.dev, dgreid@meta.com
References: <axLYJ4jGuzVBHqZK@gremlin>
 <20261204153215.3310837-1-usama.arif@linux.dev>
 <CAO9r8zMNJ8kr1a2H+yF_Wa7GHoZ6vdSCVnc1RPjdD8y2TYgL8A@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAO9r8zMNJ8kr1a2H+yF_Wa7GHoZ6vdSCVnc1RPjdD8y2TYgL8A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Queue-Id: CB8DB1C000C
X-Rspamd-Server: rspam03
X-Stat-Signature: 91tnmnezhocf53kogxzzfoc4wgysgn3p
X-Spam-Status: No, score=-7.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796405035-798250
X-HE-Meta: U2FsdGVkX19FsfDIGCLdFcVm23D+r/InHT7++wCbRSATrQj7VE4ogSIWs6q6IwS4iE9CdYaaIZ/roSCwsr3VoByTzFJYPdX0gsXVoDnN9I6Iq0uUxScv8IL4LdJ8smmA5rGovWZ7BP2psBlMbTonliaizbSHuWaY2UYxx9Fl8iPFNAuARCv8ctVtXD+jKVZS2ASUsPVCqsUO9oxuKOqdsQrPIcbMbwABzBbhy7ThJl0Wf6+FOL2ZhW8L4vKZ8D6Xgt/8r7gZalItwEBGWzzGUn31Tk7Az38Qh1h+7brlJzMFvKVJF2PD7xLr30LbmK8hiHBFwb8Do5SkUGv5eEoZMZo5xAC7RpkgXNDdKhMb1vmEWm2lsYFWWJ8NbjRzKish3TZHiSPJ8l1uE9UttTHY0Xe3CRkM0zXRtcvJ/Vm2OTBfWW5xtso9/hDm5CKwm1J9Fimpq7JAp8YgxnYWI++bHCKNFT6S2wCIIvkdWx8WCb/HVllJM/2IMQrg3u7XngI9k1CImZKD3w2QMo36S/qaoRe8oQ4nktVPYUlCW9VZJXRknjMsP97TBQSWT6ciSiuSaFm9YmUcdwVcc/U15cRk/6308OnfNNFb0YI7t4ZrE5FRY96B2qHs3B87LAR0D6lmiIHw/La1dLenZcZybddadg5pxyzBuDjm/PdqoxL2uVSX99atT3U3gM6HQNNLF0Ram4igZNqe/U5YLs97MECHR1UYjzg2IlO/oTYOp1RlyihfelPyTpHVvmozUJFiH4y2sr40HqW+5KLe4UMLdSwl47e6lzX7eFm35WKwKhhig7BwE8gUaS16+JlwGJoK5saiNShh2za9flb0ZZBb/8NnGCd4koZmJZDP722n8RgM79x8yBoDC6aP+WOyiwcwRe6Z9iyf2hRSIWYOhVqQ8O5pOKHheFV0DTRiyW3uU5oA0EIBn6ZNjhJ9uMzT9m2kfpmiCzo+CozRGRZ6DP5S/MX
 pub9I+5l
 63XxdZEifFIkEVraTUhuSc622xfU6A2wIYJdw3aQUuQWOfGr8kyAjn+Xw5zGHmDfzupCL6LSVhE7XfeGPuy3CgavzJAEwP6VT+95Yn5gYsKBuxG+KOmO2jGyX663nthRzNv8asPhFFktGxzXqK/N5wQxqucLjOrci3zOiJMasNk+2qVWu+A7jFUwOYRwwM8loOHDFVFnYSvyI8fBMFuAqZCeshcCQyUQ/h3tQqQIk9givmtRG4Bvt0eJ+/24LQEIDbUySRN8ValLFqNrad3qSff/BdXT/y5ywXammC3WWPn5kq58RhufXOQ/s4wqK7amkS8L41ZtZPrdg4jN0iuFgLP6Wxj34vrGnRT7NpPpcM28zy3gqmheTH1Pp6UjZjzyFcP+qaIqgdMcec1+cQptbjKN+d4/SLI13uBcnmh1Ho4ylO9aU8FtNX9B4yfx+jcCwYA2BWSZaXMEPjBQvvBp7BxLluLYvpoarnPKUQ901mmbZBcc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/4/26 17:03, Yosry Ahmed wrote:
>> Yes the patch depends on [1] that introduced swap_entry_synchronous().
>>
>> David and Andrew, could the patch go on whichever branch [1] went into?
>>
>> Also this is a slightly broader topic. I always used to send non fixes
>> on top of mm-new. Should I still do this?
>>
>> I see mm-new, but then I also see feature branches in [2] (or is that
>> just sub system fixes?). [2] also doesnt have a zswap tree.
> 
> Yeah I also wanted to ask at some point which tree/branch will be used
> to route zswap (and zsmalloc) changes.

Yeah, I'm dropping it again, I didn't realize the dependency.

I only compiled the integration branch that goes into -next, not core/for-next.

So Andrew should just take it.

-- 
Cheers,

David

