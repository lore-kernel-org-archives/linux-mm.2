Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BE1A7606A331
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 16:14:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VLp0npcu
Received: by kanga.kvack.org (Postfix)
	id DB5186B05B2; Tue, 15 Dec 2026 11:14:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D65AA6B05B3; Tue, 15 Dec 2026 11:14:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C543A6B05B4; Tue, 15 Dec 2026 11:14:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 9F6A66B05B2
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 11:14:53 -0500 (EST)
Received: from smtpin21.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 39633C0178
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:14:53 +0000 (UTC)
X-FDA: 85546716066.21.3524286
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 6E9E780002
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 16:14:51 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VLp0npcu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797351291;
	b=5JZDphwTCC5jTHcrukUykc9xOAhY1ytV3nPu40dlrBqpiwQVoDrvcIXUr9Nly2r0PCO/qI
	YVuseNRNAMpigK2F9IMjUgtD8bAdD7J7zfqcFXN4zVFBoeuLcTiplUfRn3pSAymNaZCPox
	XOAjRKEWnIyPTPeG1O+EzOy0Vl872lE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797351291;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=R77oWq6iTNi/qar5oPmukwLtuIE00JqIvg5tJUB6Bzw=;
	b=fEshvaheja6Fh355A2qJ+s0QcyyYIYNkOVL/PDEG2QH6o9IHcgso1IdjUMnQ+a2pAzuqHU
	SGb4tYn8Yz4ZhmAUnYvGlN3QYzThINEz11XCzviekZNTt1Ueg3BeOEhLGvboTbvq/0+NNq
	zJtkjaF/1OMdK1Ue3qeqEEr+mBz0cSA=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VLp0npcu;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf30.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4E255423DE;
	Tue, 15 Dec 2026 16:14:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAC4C1F00936;
	Tue, 15 Dec 2026 16:14:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797351290;
	bh=R77oWq6iTNi/qar5oPmukwLtuIE00JqIvg5tJUB6Bzw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VLp0npcu7LWq3f+2pOqyzBbngeXt3A2fR/mRWK1yrCNl0ZhewtiM5Eyi4MX8h8hz5
	 kfGXczCkPrlse0t55JbWbL6Zjld+10g3ywX+pj/T2cZsmNUF2dp6vXlIadrMPULgJX
	 TvVmUPwc5guEnErctYYpxRrWvIVw6eYaQEclDAfB+Uud1Ct9myE1F/M69eK/1k2aok
	 XVRfsxnZL1wtB0gbVQv2YychhI8cX5uDe/195hPSzsCDFiKrtXgiiBKvRmp/tgkxeP
	 j2j6NLugxKVFKzg6/mL9icRWNtzk/mlFFgKPoDP/uwIoJo+557Q8Xi2R2T2v1T5uq8
	 IINjDVUxmNv6g==
Message-ID: <451c5832-5c09-4d21-bc1b-4f9b0ae31955@kernel.org>
Date: Tue, 15 Dec 2026 17:14:39 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm/gup: check write access in memfd_pin_folios()
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Ding Feng <dingf3ng@gmail.com>, Andrew Morton <akpm@linux-foundation.org>,
 Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
 Keenan Dong <keenanat2000@gmail.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>,
 Kevin Tian <kevin.tian@intel.com>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 linux-mm@kvack.org, iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261215142008.23424-1-dingf3ng@gmail.com>
 <e5f06147-a710-4a11-8ed5-b743835151b4@amd.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <e5f06147-a710-4a11-8ed5-b743835151b4@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 6E9E780002
X-Stat-Signature: zrx4cggq9hfx8zfq1ynq6ugqhop9n3mt
X-Rspam-User:
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797351291-170557
X-HE-Meta: U2FsdGVkX1+9k5DEIV8kx9r2uGu2hckYcFN2qRgVAtjftdBTmyJKr0qhHb5kML1cR8rnAkTdd1+WU60aCpyk2yXboquYPNnTfQTz2D/HOn6sF+mI2n/HYcrk0TkYpbvHa/1TsyOok3Yps67KTuzjCUkMnckf/pfQDFOJLumfRHz95pFTOmUINX7Tr2Bwa+7CJuVGcVwLULY4ql9ova3NfQwTkXYBCzHMqZ2sL5VQnOpVwsZYoAYHlq4S4uTWF7jmOhJfRzHjvgZKixGz8N5qYeMYEMGEQt7ZYevY9v4wdgg5of8O4NcMbqN/eZB5pW+z0YdK7ROiv3vYdcBPhgomWQlZIDnWz0mrPAIBX7uYXESUefi6iS7PLFAg6pYlY5NFHdYBpmXOlF1zM7qEMpZ6BSjobw9Y5Xj2AztgqAyTP5LvFD4JHKcxryhsjskSiIe+yD9jRSAThho1eWobBo8simJTwE14R+1eMtbAwDVCg2fN/GpZa+a+roRgBBRE9o59Cim0oeERxaJxfY/luQYWbDUNvMtJ+Ik8uFvMuxVMv+ryy7VTMKILpchctuEzhm5xDzCqZiC8ha8flkCWfZLVMqvDpBBSmH7oLauu0M6D0/LeRGipPe97V3kf4CgAgv5p7s55qwrKVtw+XnFm/pe6kmtlJ3ABXrn+WHpZ8rCAI1dpqaxT5RaVRYM2HlOHd471a5adl41ym+SjMIzmed+wpS9doaWabs/BlK+0PxhfRO6NHxQVgBe2VjZczVC0jrKgL7epPjmo1W6gmk/+hYGOr9ziHqeKONbCSvaQThwVlfohMe3njDWrGdZuDiDKNMisgzst/xGo6Nx7FChOpvT7it3iNgkdn1ULrvpJMviMEWFZ0sMGOMyj+zF2HR2qO29qyxPYEprRvkQS6eVF8kvBx+0SI37xPCsAlTX0hl38B4Dwk60MwgqQmjny3bXinxqvjHRU8IdRVTnKQt8geWr
 Z55Gu1VF
 5ZlA/iJvy+MUa7NEm3rkHJoqKfdb28OASdmIjw6grJbURsDz5anDOPFOW2z4hqtgGIVN+UDj8UaPYk/dxLMa4IRsTAXoKPKzdthrEXq0Z0PP2mmV92TcNcwN6tniBTasl+R839SF+VwRERYuduRbxOzWqTL7vuuYRSj9k68wUpjJInqwTllZa8rz3yh2VfeZPFkLDMdKXZcd/R2GVkEHiPUnGEgTX/eHexPLaM8z4/LanX2myEUwh5vGbsbb21CIjcYAP5VJsSdxuYWjU2KVuJw+ebckutAQvnU9DtHuMY25UDYPgdSlPFj7Vu4KlLQ4aDwk2drJrOiQnwMzS6puIjzdO21egggAwscBZB//KpeydWikeDDRY6y0RIjG3aXzh0FsNac4ALxirwryeKXxG5j53+G1FjOLszynuV1Puclg+bqaKPiHA/dYsXRZpqS/kFph5FIjwBnSCGhm2mV8QYhOD2imnJLfBnwOAkMDEFsqKtfDK5GE0mS5erdbDFhDnmKtdYBw2NJrw2qL9gnEBQLeGqjgXJD6yceQ2WcvBzD5Lc/3rtRb+2/DNBw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/15/26 15:55, Christian König wrote:
> On 12/15/26 15:20, Ding Feng wrote:
>> memfd_pin_folios() pins the folios of a shmem or hugetlbfs file, but does not
>> know whether its caller is going to write to them. udmabuf does, and so does
>> iommufd for a writable IOMMU_IOAS_MAP_FILE. Neither of them checks that the
>> file is open for writing, and iommufd does not check the write seals.
>>
>> Add a flag, MEMFD_PIN_WRITE, for callers that write. With it, the rules of a
>> new shared writable mapping apply: the call fails with EACCES if the file is
>> not open for writing, and with EPERM if it is sealed against writing.
> 
> I think we should just always assume that the pinned memory will be written.

Yeah, that's what I would want as well, if we can do that.

Does iommufd have weird use cases?

-- 
Cheers,

David

