Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DA413606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 11:33:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B/FJsJ+g
Received: by kanga.kvack.org (Postfix)
	id E949D6B05F3; Wed,  2 Dec 2026 06:33:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E6BD56B066F; Wed,  2 Dec 2026 06:33:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DA8C36B0671; Wed,  2 Dec 2026 06:33:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id B7C0F6B05F3
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 06:33:09 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 462FEA02D1
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:33:09 +0000 (UTC)
X-FDA: 85498831698.18.4109BDE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf25.hostedemail.com (Postfix) with ESMTP id A92ECA000B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:33:07 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="B/FJsJ+g";
	spf=pass (imf25.hostedemail.com: domain of pratyush@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pratyush@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796211187;
	b=DwS0Sz52+2JLtSXThalQ9teSUqG/HJrICzQPFyU+TKN6a16ravlYXRN3Shuqm7q5VwkEvR
	KR69ZlR+VWrHdFR15OpiBal2L3YxNoSC92KfsJfZiDqYI5MV17f9/5l1Khf1Xxvsfa6Mph
	lvzNMkhd7kqa6XRxyJyVsyUlleAsn9M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796211187;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=acqk7hdofjtIuzK+K6r4xJtY+td5A74q3zdcmze/G+4=;
	b=IgXw0SN5gT/tQpBdLVI+kAA60NHzp3YJI71bVcDoIahwYTrddGfWSOtEEOYgRAlYHqJPrn
	wEb3FxKKfplTA1fT0T5qa4XYACDzNLjrfTkdjRuyw1sSH/NvBl7ByaeEEFfNK4E0AKoflA
	0gxlEsqIViDibjJvd4fSfaghiCrFyIw=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="B/FJsJ+g";
	spf=pass (imf25.hostedemail.com: domain of pratyush@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=pratyush@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B091E43C86;
	Wed,  2 Dec 2026 11:33:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 255091F00899;
	Wed,  2 Dec 2026 11:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211186;
	bh=acqk7hdofjtIuzK+K6r4xJtY+td5A74q3zdcmze/G+4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=B/FJsJ+gpH0K0umZk21R0xffjzAf/nmFcfDzy1dWEfGXzjgIgYCALuc5TgHI+0t+b
	 IN7uaUYl5KeY2u3gfIhUmVv5hTuXkjRMWAqgF2YOs2ws9VjfAPi3oO8lOluD9TH5jx
	 /atp2Kw5RXY5uaDrkL0FY3mnZnUpQ7S2Yqw2tRk0s1wCt0PAYiytyIUSzGCTrSKpPd
	 aOmXkZS4pDHnWswrAZCUwq5EckZdJBTSqnoQ1judYEYHO2b38T4xRuKjC6LjCGBKqM
	 s5z8CdJPoB9KU5Dqldqtvgwtn9xBHhsOev4qUIvXSo5PUhLHLymWbX9EKMKgfbqxyn
	 PiRXAYn7AlKmg==
From: Pratyush Yadav <pratyush@kernel.org>
To: tarunsahu@google.com
Cc: Pratyush Yadav <pratyush@kernel.org>,  Pasha Tatashin
 <pasha.tatashin@soleen.com>,  Mike Rapoport <rppt@kernel.org>,
  robin.murphy@arm.com,  maz@kernel.org,  will@kernel.org,  David Matlack
 <dmatlack@google.com>,  Alexander Graf <graf@amazon.com>,
  seanjc@google.com,  jgg@nvidia.com,  loganodell@google.com,
  arnd@arndb.de,  dwmw2@infradead.org,  baolu.lu@linux.intel.com,  Bjorn
 Helgaas <bhelgaas@google.com>,  oupton@kernel.org,  alex@shazbot.org,
  gle.com@google.com,  pbonzini@redhat.com,  Andrew Morton
 <akpm@linux-foundation.org>,  kevin.tian@intel.com,  joro@8bytes.org,
  kvmarm@lists.linux.dev,  linux-pci@vger.kernel.org,
  kexec@lists.infradead.org,  kvm@vger.kernel.org,  iommu@lists.linux.dev,
  linux-arm-kernel@lists.infradead.org,  skhawaja@google.com,
  sagis@google.com,  linux-arch@vger.kernel.org,  linux-mm@kvack.org,
  linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 05/19] kho: Add feature header for fine-grained ABI
 compatibility
In-Reply-To: <9huzse0imhob.fsf@tarunix.c.googlers.com> (tarunsahu@google.com's
	message of "Mon, 30 Nov 2026 16:02:12 +0000")
References: <20261110050202.529473-1-tarunsahu@google.com>
	<20261110050202.529473-6-tarunsahu@google.com>
	<2vxzo6bbwlqv.fsf@kernel.org> <9huzse0imhob.fsf@tarunix.c.googlers.com>
Date: Wed, 02 Dec 2026 11:32:58 +0000
Message-ID: <2vxz7bhrvrx1.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: A92ECA000B
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 5tq6n59jk6xdkxui7rcpzdg66eqhkcht
X-HE-Tag: 1796211187-743855
X-HE-Meta: U2FsdGVkX193euR3nIkob7309Pgqd6uECinc30Ip7o+9QWacm2Qgl1n+msOZGuznyCHF3xBjnT5IXwkkale4dyATf9XJr+UpCG1165Sf2WTJGM2E2XJruENJ9wukEfo1EOc3bO5ODDGiAMwbrK5/EuJ8apXHF1IPv3i3XIQG4+xFuyyrtkA45zNQMS4m8rEhuroXUdAzx9JRY4Y6KmmxPx+vaKoPQi1QeSnClOjjVjKR5h40HqhPMLiFCozFsv9HEKDdCG9xFo/h3rxUbsTCyGYq/pVHpDTjAENZqnQowabHpOzqsmC0vASdayYqG6bKN1OB8E1d7q0Ti7IyIGyx6RYC9Dr9ncqOWd5gFrAbE6HgbuFEVJw7BqvMnX1GMFti+6+0FwHZDGaGDJLLEWfT9UIxY67hcV00oc+hcuL96pS92QDLJ4vickuvr4CHK3s8K7XIGNk/l4LdQq9PRANkyNzv5UHOTeYNWa6kE10OHhe/B3kcVtELVHkTUuQSHXDU0I6EsdzWI8EYsLI5y1qLcB69+p+/rBvTdYsP26Qd/urWXpIE11tiTuEhUm9CiF2p6DqbxcymTWusJpoTB4NhFiCwsMbN/ikT2grQbKpvPIbqOAnsr6f+lgi6np68n8VKV6T8jMh/ffIOyow+v2ubuFlmFOXFUnaNdupbv9Uvz4k+SppD0MR3JjpjnQdpDTuYKFVyTpvGuP6RCVAhlISHxBYrcT+ysXww/CaLtAHZ35PxR70/7Jx2ljV335BVXqFtpMBpBCyZ+UoSdb1NmJUYo8MWKfOogSGKI2QuxU66bLzp9aH5RiioWi2m2mFwrsVOxWShMV8BsBRRbfjfoMTYKye6Upe1RMm0JHt/v04TIfL13qG2CmA7UslZJ7l86zWvOBvBnTix108VIIfn7T7xvw5Yq2D6k0jF6n8lUWKslgUGOBvyBncQltXKeZ7MbCWyrI+TNrFfslT8QdagzR8
 U/ooSJBo
 kmeJRMI7UT+XjtFKFNI36lf6U1gZ7gnGmj6JXVQ46uqO26f6iY9eFjCLfcsiY/zbkrDkvcfqgyuyEWjhT2d3MoiW6EkAdmBDyQ/Z0jOJ8Bos/uykJbfONxZbU3OFA4kRpmyglFWSyAfjAQQzcCuPtAMz+KZmRXSQfDhJwijny10B5ACvx4KTfZ343DWkZVr12Q3IkkEUMpFzMrp6ev3kuZMvlLbf+ZNl7aItLEKIr8rAI2st60O1P9XbzIvjm7bpJSeM7h+attAoldoLQgr3D04vjaT/pijOYhK8Zw8wv5s2RFETDJhZxMW2EowUpMKkV6u5TdmWDH5OP6qA4sN4mT9gJFUysfIFpW3nytzVrfzPpgr2n9RCHrIL9F3LgSDQJ0dmBRhOuyST7QenpBJce+gpVPdjc+DlBVNUPP29Ow2s/8E8yDymAbcHB2WMBOBEu7im1cj1NwMGlDzfXS97fV1WpSn97LrOgXZhWtFy1/Q03028=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30 2026, tarunsahu@google.com wrote:

> Pratyush Yadav <pratyush@kernel.org> writes:
[...]
>>> +#define KHO_SER_NR_FLAGS(nr_required, nr_optional) \
>>> +	DIV_ROUND_UP((__u32)(nr_required) + (__u32)(nr_optional), 64)
>>
>> That's not number of flags, that the number of bits in the bitmap.
>> Reading KHO_SER_NR_FLAGS() would make me think this is just nr_required
>> + nr_optional.
>
> I could think three name
>
> KHO_SER_FLAGS_SIZE
> KHO_SER_FLAGS_LEN

This one sounds the best to me.

> KHO_SER_FLAGS_WORDS
>
> which one is more clearer?
[...]

-- 
Regards,
Pratyush Yadav

