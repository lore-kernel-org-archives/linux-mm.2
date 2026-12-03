Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D256606A330
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:13:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzR7f6gS
Received: by kanga.kvack.org (Postfix)
	id 57EAA6B05B3; Thu,  3 Dec 2026 05:13:16 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 530576B05B4; Thu,  3 Dec 2026 05:13:16 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 445826B05B5; Thu,  3 Dec 2026 05:13:16 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 233A66B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:13:16 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id AD2ADC0651
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:13:15 +0000 (UTC)
X-FDA: 85502259150.16.EFE3A2D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf30.hostedemail.com (Postfix) with ESMTP id EABC180005
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:13:13 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NzR7f6gS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796292794;
	b=g2oV/mFfkm2QIkC/r2evWiokEGCJRiDMBCw0X/tjsqFmStA9g5vfizFYMOF7KQH+YwejyC
	KFwxN8bBTTf1Sy9ZpcuHmG20CAgLSXvQNJy3xcFniDx8lJ2yffhumU7iZr+dIW5vRMlTQy
	DoFo8eaURxC1RmilxSpUOcdTUC3AI3w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796292794;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+zEl96ZthCLab/3483sX2fIbsyxRRI1Y3nzMkfpNVAY=;
	b=EIQbpNrNYmr/QBD7bmiPttEWEuUnV+BFHd8Qj7GvTjjzOOrQxE1UQB7Or4y3EEhwqNC/Qr
	6fcrdrD2CKimi2GymL+eG3GWob4hGJMCkDSXupXuWIrwj+sWmK0x5V9gtnsH9w6PT0OSbX
	qYjJFi2tOKH6DRH1nYb1nJkyrtUkIEU=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=NzR7f6gS;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6B73D62607;
	Thu,  3 Dec 2026 10:13:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5BB411F00893;
	Thu,  3 Dec 2026 10:13:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796292793;
	bh=+zEl96ZthCLab/3483sX2fIbsyxRRI1Y3nzMkfpNVAY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=NzR7f6gS9H1WR4xivPyDY2o60pAXHIm5kEsz8FySym0uYgMe/Fh2Ear46U5rEzrx3
	 9w7zWwLp88PrNXSjsqPz09LfmsnBf6RMa7bibA9ijt6GEDs67tEkV9J+vCwck0+bgC
	 Qrqqx8x07CgufQhXqLAr4Nh/XrjEOlO4C3yEXMPYl5ygvLBlLtoM82aVfdPMAOCHtH
	 R9t+NOwUvUeHO65Q2GOn/7JMv9aMj7Wd/t/ccq4tkCVzyLnJx4dDV6EpD5ek8oVDVG
	 +YJ7FNEFSxS92RT/LDaRoB9Us/MwLcJvnaz6bcwO5JB2GxSMKDcaO0YSmfb63+HGiS
	 5zDrs/xCLVNTw==
Message-ID: <61ae71d8-4697-429b-a857-6b7d56198f4b@kernel.org>
Date: Thu, 3 Dec 2026 11:13:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] iov_iter: Allow DMA-compatible device pages in bvec
 extraction
To: Christoph Hellwig <hch@lst.de>
Cc: Naman Jain <namjain@linux.microsoft.com>, axboe@kernel.dk,
 akpm@linux-foundation.org, viro@zeniv.linux.org.uk, osalvador@suse.de,
 logang@deltatee.com, leon@kernel.org, kbusch@kernel.org,
 ssengar@linux.microsoft.com, linux-block@vger.kernel.org,
 linux-mm@kvack.org, linux-cxl@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, stable@vger.kernel.org
References: <20261203084315.3776182-1-namjain@linux.microsoft.com>
 <9755d72b-d081-44a0-9de6-0f9deda1e339@kernel.org>
 <20261203100355.GA6235@lst.de>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261203100355.GA6235@lst.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: sdjpkdrkyzia3t88xep7g763kp4q5smq
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: EABC180005
X-Rspam-User:
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-HE-Tag: 1796292793-569819
X-HE-Meta: U2FsdGVkX1+whxUluOg8nUh0RA5xAe0nbd6Z1M479nyxEYyDLtc+E2Orr17c953KwzS1fXwfo20jzZiIqkSIVR/SOCKJqyQTtsautT9pukMDlw87vxZvMCEENgmvIEe6xYc6hwSkWC+fvnQz4ued2Bs1fl8olAPDF3sJq5Hr8DuQ1d42YzmPbax8c5eeIj28X6qj8dQeMWrVfyvW4faYL5i0KmsMt8uBnbMoMiFjTOf+1+pfs4SQ6T7rOMfkKp7UGIsvZIlTlxB24OqFc4WvIwYNGFzqJIgvh6XaeX6huPFYKKhgG6V42RX5viMyjMy4Ng9/vAXyme9OY+ofDyG+a3BtGM0TSECJMzxplZcOoCPNep1YiYrBK5ZDAU5ghtw7PyQJSXcehPSvTjQOL18Ye2ROVkiSqmXM27KCaH0xL877pwWIc0HFUBAG7Qmk06B297lvTnBRqfFA+GVGxuk7zaT2PJF/H9/+MjKjlWJ76okrpqqXKJ0KFc9slM4mZVGj2SXwLeXQHx6oZJFSSdEZsR9K7lKcnMBB6vBUIpsAHXnzRl1HpMp4CEuZ33oUIUFg4PA6Isxo88YycI09IOLJ6KPsWc0dfv7r9mtTuoEsm5lqHVqjMt3MPypIGWVrOEhIN+wZpBbCh0WjF8R9xamwEX15SWrJymFEpftMg7/b9U2wxL1K1B+tJVbjYoUby6gGi9U/1S6Xv9v8glJuw3qBXEjEOqhhbuqqqZvcQQFoqtqsx268nwVl1wKndoTTOVYL47ALVjguu5CUhMqlGCi+5+RD2hCLLDPgOcJYWipUPWBApUBxCYLRhFvyq8kU3cNpYjatsbrv35ssyUSzKtevEUuzu8X8nCGbsP0H04FDcDmk9UUQXJVrjFBhmBUaURBN3YJ/oE1W/YK9iUoGACUNfuR7YlqM6ZT4hC5gKYwjFppR1ec16zNVSmTPl3W221ylD2mPMEWWOlA76Q1f1dn
 oBpi7Fxw
 F6faGAY0Vvldayuyy6cIE8PgCKDXJWANzx9ALPWopZeIV0rDJX6FgQiyg3zs+kY3OlYw5QkBa2q8doHNOjIuoNtc5bgOL8Ng3hp6am1C3rymZiO61hVJD4kgb7eLqBP8ZTxq9O+HcHyKISJjxv6Jz2gyV/58Qk40KgqkaUKmvRkV/vM82Rp4srSI1nKQE/quONxAPYmeHCTkMLrhlDlEX6XEBoSZfbYhe10Ucv56ykZyq/5BIZfCUldb7TePcGSIJudV6U6HdwmfSdun9aXmLmZV3BkGrOVxtNKj4jrmpX2+SBg1a/kKfu/mKVIVEKUQTLO5gEml4A4NgR+X6riSIaiyz5g3DcqIhEMj/pQn/mWj8Jk9f2+NqSBnzW7XAlbCrgayclUo2K+t1SxRY2nEhI3tk5DaC24aGJH2e9vpygNwgKr0EM91eEUyrNwie+kEwJ3w9vfKEK8uNwvA9E0/bDKx2NWMIX2xQItl2XF97yeEbaOTf67iwmDApcF6LpLDcOoZYEptAnV7ci2J06SKwZWLXhWSxVCjHYDIgRD3LzAVW4/2+v2QH4nCdCbQxGnTywmBab1tivrIGLi0=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/3/26 11:03, Christoph Hellwig wrote:
> On Thu, Dec 03, 2026 at 11:02:29AM +0100, David Hildenbrand (Arm) wrote:
>> On 12/3/26 09:43, Naman Jain wrote:
>>> Commit 38446014648c ("block: don't merge different kinds of P2P transfers
>>> in a single bio") made bio_add_page() reject pages from different
>>> dev_pagemaps. This was needed for PCI P2PDMA, but also rejected pages
>>> with compatible DMA mapping requirements.
>>>
>>> Commit 41c665aae2b5 ("block: relax pgmap check in bio_add_page for
>>> compatible zone device pages") allows these pages in separate bvecs.
>>> Commit 13920e4b7b784 ("block: add pgmap check to biovec_phys_mergeable")
>>> prevents physically contiguous bvecs from different pgmaps from being
>>> merged into one segment.
>>>
>>> But iov_iter_extract_bvecs() still rejects pages from different pgmaps
>>> without checking their DMA compatibility. Direct I/O uses this helper,
>>> so a non-atomic request submitted as a single bio transfers only the
>>> data before the pgmap boundary and returns fewer bytes than requested.
>>>
>>> Fix this by moving zone_device_pages_compatible() from blk.h to
>>> memremap.h and using it in iov_iter_extract_bvecs(). Rename the helper to
>>> zone_device_pages_dma_compatible() to make its purpose clear.
>>>
>>> Fixes: 38446014648c ("block: don't merge different kinds of P2P transfers in a single bio")
>>> Cc: stable@vger.kernel.org
>>> Signed-off-by: Naman Jain <namjain@linux.microsoft.com>
>>> ---
>>
>> [...]
>>
>>>  static inline bool folio_is_device_coherent(const struct folio *folio)
>>>  {
>>>  	return folio_is_zone_device(folio) &&
>>> diff --git a/lib/iov_iter.c b/lib/iov_iter.c
>>> index 56c59a2b589d3..32b57f5747782 100644
>>> --- a/lib/iov_iter.c
>>> +++ b/lib/iov_iter.c
>>> @@ -4,6 +4,7 @@
>>>  #include <linux/fault-inject-usercopy.h>
>>>  #include <linux/uio.h>
>>>  #include <linux/pagemap.h>
>>> +#include <linux/memremap.h>
>>>  #include <linux/highmem.h>
>>>  #include <linux/slab.h>
>>>  #include <linux/vmalloc.h>
>>> @@ -1968,7 +1969,7 @@ ssize_t iov_iter_extract_bvecs(struct iov_iter *iter, struct bio_vec *bv,
>>>  		unsigned int nr_to_add;
>>>  
>>>  		if (*nr_vecs > 0 &&
>>> -		    !zone_device_pages_have_same_pgmap(bv[*nr_vecs - 1].bv_page,
>>> +		    !zone_device_pages_dma_compatible(bv[*nr_vecs - 1].bv_page,
>>>  				pages[i]))
>>
>> Nit: ^ I'd just fit that into a single line to de-uglify.
> 
> No, avoid ureadably long lines.  This is excactly as it should be.

lib/iov_iter.c, your rules ;)

-- 
Cheers,

David

