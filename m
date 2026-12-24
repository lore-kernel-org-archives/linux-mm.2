Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0D87C606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 13:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecCPOhVf
Received: by kanga.kvack.org (Postfix)
	id B4C856B05B3; Thu, 24 Dec 2026 08:52:44 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AFD636B05B4; Thu, 24 Dec 2026 08:52:44 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9EAEA6B05B5; Thu, 24 Dec 2026 08:52:44 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 6B5CF6B05B3
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 08:52:44 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id E8E56A8931
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:52:43 +0000 (UTC)
X-FDA: 85579017006.17.43DBC61
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 353A51C000F
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 13:52:42 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ecCPOhVf;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798120362;
	b=GdSDM7EudLjcGT/RBGRwlm4xcnH7juMqr1qYuIcvVm8UnM2E8m6YDBZr7cN40gzuHOQtHQ
	EzUkGBl4tKuXfJClOxDBERFiqV1aIIdx/9LXeDXKR7S64mVgPsXuSnn+NE5yGeKlLuAvKT
	pCBswkAAmZaFmcC+z4vAmEf15pIxopQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798120362;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=5nfO5t2ApkSfyVF5pmK1opSlqMozpMoJ1VvA39OEuiY=;
	b=d8p4f6lvNHw/DfAspAWTyq1qJtFfn/bHlud8Z4Uk1MUHJ3RtPUQiwZZaFz2nM1eKxN6CdL
	JrHa3do9GKlmoWZKmG+mA+l/DVfNjbK9P9dDA4EyuQK4t6ntU3dYIRW8Vw9Oul6CQ/avQd
	HcQJ3NgIgFMuzzh6jbu/UUN/inpmekk=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ecCPOhVf;
	spf=pass (imf20.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 3D75160D13;
	Thu, 24 Dec 2026 13:52:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51B3C1F000D9;
	Thu, 24 Dec 2026 13:52:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798120360;
	bh=5nfO5t2ApkSfyVF5pmK1opSlqMozpMoJ1VvA39OEuiY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ecCPOhVf0KVRfnnKYJGCg9VTr8kl1IwEDYMfzJ2J+3U3EyE1cqgWy3eHsZzcwMHlZ
	 Gz3Dje6H0+miYkaTttKQbdtf1IcDSvhfk1THgap7RUP9Ja0gl8vF3HbdVGv+amWDBF
	 Xc2HhzqjIUM2zIRT2/Dot9VCIBCunidiUFxyRiRVtoHvZfVcX5DGwvIkw/DKBV2Idt
	 6HTob4dpejwXEI8I0Grlnbl8iVyHFILHUFIuW+EzA9whb4ygqK3lrtnF3qMAblhEHK
	 RvoPbwxPioztpD2nTBJw6438YldCPSfTxrZdOpSG1i12Hxuo1J/Uk5+FR7SMNRe93L
	 gRhBWdFKbBNpQ==
Message-ID: <bd22ad5c-b49c-4673-949c-d1ed1d40146f@kernel.org>
Date: Thu, 24 Dec 2026 14:52:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4] mm/gup: check write access in memfd_pin_folios()
To: Ding Feng <dingf3ng@gmail.com>, Andrew Morton
 <akpm@linux-foundation.org>, Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
 Keenan Dong <keenanat2000@gmail.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, "Liam R . Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Gerd Hoffmann <kraxel@redhat.com>,
 Vivek Kasireddy <vivek.kasireddy@intel.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Kevin Tian <kevin.tian@intel.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, linux-mm@kvack.org,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 linux-kernel@vger.kernel.org
References: <20261223153916.31285-1-dingf3ng@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261223153916.31285-1-dingf3ng@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Stat-Signature: duicbktbuorrk7bimqn9ddygnwhxpsau
X-Rspam-User:
X-Rspamd-Queue-Id: 353A51C000F
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-13.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798120362-632248
X-HE-Meta: U2FsdGVkX199JwMsMtt/txU4p0+qsiVnTuvyuLx5xQpwEGRA9PEr+1X897RulM4HOlQ+OmDaifZfvSJlKfusbJRlEAw6wCabXFxKUOW4OKjWS+REobGQzGowiMP0lJ9IYk/uufaaKIOd5IV28ZBSIBgkc6TcQIJ0wrEg2yPII59dXhEcGN1mfNFHfraAEmuGiHTPXb+p3/8gyPKnRHr7FAviEtS9WKhwCbcwy+zWepF7zyc3gV71+YR2LCt0vNEUNGdVPyEdZZC7CYkbcvS/HvMPWni17SSnpvzvzG8FJyc/aU48awioHrf7RZET822rUk44wiCgOeKIRUzRB09R+pJtXBvLvwLzNkalioiUGRW7RMLjtMrHdv6pjWv/gTM+hQLMW608WEqQKLdJHnsF/OzVhRgh9Z8xIEjAvYqv6GBfAWtM3Nk8ukXKTIsm9VT6BvuHKbZebjPS/0oUZSYkmGDLiLzMWUU3ejpt8eAVze/cPxsudsy4W/J1Su0uVbLlfbZiy0WaCYNUHgfypEXc2WwtryAVRBt87bqqOGDFy64QN3yfg05hxjhi6BjkXkPf3dfKydLYSlwhcTdyXEgN/2gaYyiA5OV+Xd1E9PqvNkRmzJQR4iUQu8g/cDI96+6zEZOkAwI5Jowx3+EJbs7sdzZ3WUyBvozDg1ScWQDI5yJvLk9xZULyy0iMdwIuvH1Swi4Jc+2rV0YTTyRQiuxHoPvUghdlIV4hD9n3oIIITWChf1+Cf4gNWsd4LZhOrXH7mMhYFwiVIeGff0Ft0w7G2vJLljHwy8InXJeF7fmAZEAKTPPw2s6e6Wv89FbnSfjMzjETibAHOsevzuya626hlYkGHH28gcB1fbaVFzXRYqhkGd1zrqIOLTsoFAb90H8LS657hbuTHgtARvQrT4qRYR17scgZYxveCGaF9wNKHUBehN0GuhvLynyqhrqH2TLvTxLAKDQxYb+8Iwq3qvj
 5xIPZ5BZ
 N8375xdKPYnLy7mI6a5Oqa+KQwb+//Rl+7VJy4lvI5uwmXZFnvDG2V+UAvQlJutzgyBikQ3LwmTY9CJhxc2cX72Wok8kPrzGqzoj/ISui6Jy9lohGPiwH3QXJxxEgd0WUqPfodYr1VPuNlZB6RQ1phOa0J2ZqKiaTLUn8d2GzmTBizNWSF/Ew7rRkqpCOpzmFlazmKKFRatXPSSmtKMm/ri3SqXId2mxCHSEjvEdimDgwXrHfFfFHFp33GreUtqYI9y5Hjmbeq6yJzWTBt1RDiD7qIm4o+8URdlXzdRfQte4gOmsUHXXHzU6aaJJpKXBlXLWJ6ALiztL1ULu8IqiFKn/U7+u5mfb9t1dYaAZaOn1sWhgaN7/llryYeGkHZ/+wr5X/ijRqq8FU+D2PQ6ogA5JSUpw+r743gcx3vfcgV3aU3iwwdsqg1v7NLQyLKIXzz3ex+2r0Bq5UpuNcE5PMHVU4BCly3pn4ackrGdKlCAeC82+P75P+r4TtwE7D5c2tjoA54qFjhOvc2Z02Z25xsAl4Kor814ObWW6bt2R/FbypCwzqs99Ay4rpJ5P/T5ho9SS+Bkkcq8JVXpp23WmANm/+YQtLD49qB93l9023UsdOs2yBCS+oFM5VVRf86tbpeRdf93Pfa+b43/jXBlzK4FWZNhIbAxDeb5W3LTYoT3ldR1efuptrgq65arCKexje2JOIldp1Lkpxroyv5AQH2KfKBdqPtUHGZS1I
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 16:39, Ding Feng wrote:
> memfd_pin_folios() pins the folios of a shmem or hugetlbfs file without
> checking that its caller may write to them. udmabuf and a writable
> IOMMU_IOAS_MAP_FILE both let the pinned folios be written, yet neither
> checks that the file is open for writing, and iommufd ignores the write
> seals.
> 
> Pin for writing unless the caller passes MEMFD_PIN_READONLY, and apply
> the checks of a new shared mapping: EACCES if the file is not open for
> reading, and for a writable pin also EACCES if it is not open for
> writing or is append-only, and EPERM if it is sealed against writing.
> For a writable pin, i_mmap_writable stays raised for the duration of
> the call, so F_SEAL_WRITE cannot be added before the folios are pinned.
> After that, memfd_add_seals() sees the pins.
> 
> A caller that leaves the flag out gets the write checks, so forgetting
> it cannot skip them. udmabuf exports a dma-buf that its importers may
> write, and passes no flag. iommufd passes MEMFD_PIN_READONLY for a
> mapping without IOMMU_IOAS_MAP_WRITEABLE, so QEMU can still map a
> read-only memory backend, which it does with IOMMU_IOAS_MAP_FILE for
> every shared, fd-backed RAM block.
> 
> memfd_luo_preserve_folios() does not use memfd_pin_folios(). It takes
> its own references to hand the contents to the next kernel and never
> writes through them.
> 
> Yiming Qian and Keenan Dong reported the iommufd case and sent a fix
> there, where Jason Gunthorpe asked for the check to live in
> memfd_pin_folios(). David Hildenbrand and Christian König asked for
> every pin to count as a write.
> 
> The udmabuf case was found with the AI coding assistant Claude, which
> was also used to write the patch and this text.
> 
> Fixes: fbb0de795078 ("Add udmabuf misc device")
> Fixes: f4986a72d6e4 ("iommufd: Add IOMMU_IOAS_MAP_FILE")
> Reported-by: Yiming Qian <yimingqian591@gmail.com>
> Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
> Reported-by: Keenan Dong <keenanat2000@gmail.com>
> Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
> Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
> Suggested-by: David Hildenbrand <david@kernel.org>
> Suggested-by: Christian König <christian.koenig@amd.com>
> Acked-by: Christian König <christian.koenig@amd.com>
> Cc: stable@vger.kernel.org # 6.11.x
> Signed-off-by: Ding Feng <dingf3ng@gmail.com>
> ---
> Resent with the lists on Cc; the first copy reached only the To:
> recipients.

I'll look at this after the holidays season, as I am sure it can wait a bit
longer and is not super urgent :)

-- 
Cheers,

David

