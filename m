Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51364606A325
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 04:50:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=LKvsIchD
Received: by kanga.kvack.org (Postfix)
	id 58E5B6B00EF; Mon, 30 Nov 2026 23:50:15 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 565CF6B05B1; Mon, 30 Nov 2026 23:50:15 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 47BC66B05B4; Mon, 30 Nov 2026 23:50:15 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id E776A6B00EF
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 23:50:14 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 6A878C0D49
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:50:14 +0000 (UTC)
X-FDA: 85494187548.07.7F16F8C
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by imf02.hostedemail.com (Postfix) with ESMTP id 97C2E80009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 04:50:12 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b=LKvsIchD;
	spf=pass (imf02.hostedemail.com: domain of namjain@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=namjain@linux.microsoft.com;
	dmarc=pass (policy=none) header.from=linux.microsoft.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796100612;
	b=QFLsZEaCE5cYt0RcbJp7LWRNsHCPYFsDYk/WPafIyMZ38C2emcysUlhnGwY7RfXRrbv7Np
	56GtXMCQxOVqKdjnSQHkaAZ8TF9EYj2tMB5WHQ4akzat/7J12raczGqbjYuf+1ErwTMxYi
	9Y2NFYqcJU4sGatWvZnpNCiGL0hmB6E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796100612;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SYxW4dHrNkJqnmDL1hbr5mxfcfuFNr+PTeqC6BvF4aM=;
	b=XNDk9IVzIIZ+Lu/wR2ugRE9fhpELSIbXNFcNohu/BWFakvzbqyqkLYcxNDEC/hSMZ9p58o
	lsLXqG30DA85OxS9yF04YgSkanex6ucKaRZEUDuyu+hqUADWQAhjnBJ1T0ZQ4yi7iigfZE
	pDpwauhsNAKRfC/F8lenWXERpY7tB5g=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=linux.microsoft.com header.s=default header.b=LKvsIchD;
	spf=pass (imf02.hostedemail.com: domain of namjain@linux.microsoft.com designates 13.77.154.182 as permitted sender) smtp.mailfrom=namjain@linux.microsoft.com;
	dmarc=pass (policy=none) header.from=linux.microsoft.com
Received: from [192.168.1.70] (unknown [52.172.102.219])
	by linux.microsoft.com (Postfix) with ESMTPSA id F08FC20B7166;
	Mon, 30 Nov 2026 20:49:59 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com F08FC20B7166
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1796100603;
	bh=SYxW4dHrNkJqnmDL1hbr5mxfcfuFNr+PTeqC6BvF4aM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=LKvsIchD96562D5+jeZqDgw5g2KlBuXV4NHpzI8LJuCUOqDJKInctBtcKIedimK8M
	 TvbqUHO/2zoUnmUJdPvNeJN2JixJwnm8LXgX8AiNUSpbCVIhDg0gW2A6t75u6hfikX
	 rpQQWPG1z37vtdz3Zv71G2TbZ3gKAFk+Hd2Z+DaQ=
Message-ID: <3c137b2f-6111-44b1-b664-0044b6310d4a@linux.microsoft.com>
Date: Tue, 1 Dec 2026 10:20:03 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] iov_iter: Fix direct I/O across compatible device pgmaps
To: "David Hildenbrand (Arm)" <david@kernel.org>,
 Christoph Hellwig <hch@lst.de>
Cc: Jens Axboe <axboe@kernel.dk>, Andrew Morton <akpm@linux-foundation.org>,
 Alexander Viro <viro@zeniv.linux.org.uk>, Oscar Salvador
 <osalvador@suse.de>, Logan Gunthorpe <logang@deltatee.com>,
 Leon Romanovsky <leon@kernel.org>, Keith Busch <kbusch@kernel.org>,
 linux-block@vger.kernel.org, linux-mm@kvack.org, linux-cxl@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org,
 stable@vger.kernel.org
References: <20261126053433.88531-1-namjain@linux.microsoft.com>
 <5cc60faa-002c-4c96-97e3-46d3002718c9@kernel.org>
 <74edd490-26bd-41a4-81ee-cd18b9f28154@linux.microsoft.com>
 <06ea7db8-51d1-49e0-8592-300d084ea5fd@kernel.org>
 <20261130131814.GD29203@lst.de>
 <279a9a88-91ba-41d7-8ac7-d5efec3561a0@kernel.org>
Content-Language: en-US
From: Naman Jain <namjain@linux.microsoft.com>
In-Reply-To: <279a9a88-91ba-41d7-8ac7-d5efec3561a0@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Rspamd-Server: rspam09
X-Rspamd-Queue-Id: 97C2E80009
X-Stat-Signature: 4pkyxiiso5rb6fsqicmr8etrr19q97jr
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796100612-997503
X-HE-Meta: U2FsdGVkX1+61er9mCmOidyNb4jb7KM7ckWiNpPrALfC7ATpP+nUvbuVab493PCdFeihImGKLNXlF8yH6NpCpGPwGnfBikSzoSVknbDNSUF/x7XqlwS0/udcx+Mt1sTz1axlW/lw8HadabEKm/im08HHeM9jqcMZq8hWFgKP6N+61OssRWnMUcC53hyM8RlxCYM5/SPqgakYon+VDu+O2yoyVBWv8meWCppU2XswlSqRrEh666XBZoftCbkeA0Hwc1VGJ4Zih7YSoJsZbudhcV8ek6Sbv1NA6IPdulUtekporT+Hbj5iPt4bF35joaSUjxd70rGh7KcsOhtkhme4cad0FG/GU9cZgzuOKjkSDFDC/LvSnZT1JrgYfzVNQbUBLZbBb61K0LD7W6PIMZ+/9nLXkvViDleb/B1QItLP4Y4HXZkhKFnFXT66vXh+oXr8WMGqNF79/Bd7SxNqRphMXwPD+ZaQWSKTg88ZgMhpEduZiKp8CTH8nLyzaLudRLcLWDSU5ieuGWF1nKu6znR1jYjZmYFe11jdc+eGAiwkO5ZR2Gue2Y1rm5PBkW8EU24fw9RJjQ6CzNHXHmKH37Fggy17lRXSLTBd4WTWuzw/ONEcwHXTXBQ7Xe4t8r+b9mE1vo2AHOVBqBp5CRC/cT5+DZvlUY6mGIFtfkpj4smoGmEEXqVUi18fdgf3AwNUv8VLfdFXIiLVNxQRoDOheRBIBGHyqxbuNJEjUl/Pwhq50/C9ggxE0FbdPflbVb4rCan4Xl4kG037RQOhvVWaIGC5i0Oseuzdvc/6Kgaubx5qHe29nx3mzl1iEgnXWA07xIiaxEuq+06GG+M9qXm13ZWEM00HDTempuR2YsuPDcgldHYC1lnN+2rG6nUwdxLLilCWnxf3hiwanhLPIYLKXZ/PKx33rU3yVmKmSB3K+jVMZ1w3Tk4aR4JsBQ94q61aiLorYuKxkdEefOpjFhIJPhC
 DTP4BX81
 d58xCOAHcNz54wgKETrF4TBi+yaZSL+qwsKgsMNK2Oq1imGalcudrSNy6FQHP+2iWEL9QI3SEp28Uox3Ah34rvzcV/DuIgjXPxV6Dqn+PjMwacK2sfg3qjdUDUJktw1smJ1+DKKqC0T10LtxokW5rUu1BEXqgRcUFSBvzZlUkdbqs0dWyUVGwx5PYNqaizXSfVQgC0oSP/tXuuCFHLzojlRf/JJa/1KaiPl5Zcd5MFhdP3Nl714ntMQ2JAJo/ol15oMUtYtCx41Ld7s8bfG0xMdnkI8TC04KnCtz4qpIlwEpjUxIGniYr4lYetoOL43Q6B1CeKZzyu2zAmzRE9R7P+kgNqJmJ+exkl3E40HloKi4EVS2x5zF/ObEk5rbgFQQTpS0c2B3orIe6waZcyb+vnUjSDfMDA+++RkabM5hpSVk/DxAYjgEuzpDNPdKA/cFE08dZimD5Ffe2yG28leMY1Jk8pYvySlHshHnY/fSB2l7vSPE5lJwSZlXBB6REDOOtjw6cGcrlYrwL6dw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>



On 11/30/2026 6:57 PM, David Hildenbrand (Arm) wrote:
> On 11/30/26 14:18, Christoph Hellwig wrote:
>> On Sun, Nov 29, 2026 at 11:32:20AM +0100, David Hildenbrand (Arm) wrote:
>>> Yeah, can we rename the function while moving it? in bio.h the "bio" context was
>>> quite clear. In memremap.h it's a bit weird.
>>>
>>> If this is all about bios, I'd squeeze that into the filename and make it
>>> clearer for *what* they are compatible.
>>
>> This is not about bios at all.  And despite the extremely misleading
>> subject it also has nothing to do with direct I/O at all.  Fundamentally
>> is is about dma mapping, as each incompatible pgmap or pgmap vs non-pgmap
>> pages can't be mapped in the same IOMMU transaction.
> 
> Okay, then let's capture that in the comment and ideally the the function name.
> 

Thanks. I'll rename the helper to zone_device_pages_dma_compatible() and
update the kernel-doc to explain which pages can be DMA-mapped
together and why.

I'll use the subject:

     iov_iter: Allow DMA-compatible device pages in bvec extraction

I'll also update the commit message accordingly, keeping direct I/O as
the example of the failure.

Regards,
Naman

