Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7B5E9606A68B
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 11:15:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBFb26v6
Received: by kanga.kvack.org (Postfix)
	id 940986B00EF; Thu,  3 Dec 2026 06:15:43 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8F0D46B05B1; Thu,  3 Dec 2026 06:15:43 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8071E6B05B9; Thu,  3 Dec 2026 06:15:43 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 608A16B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 06:15:43 -0500 (EST)
Received: from smtpin17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 02C5340609
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:15:42 +0000 (UTC)
X-FDA: 85502416566.17.B1B69AC
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id 6239020004
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 11:15:41 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iBFb26v6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of pratyush@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=pratyush@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796296541;
	b=IXuGLPVzNeC66iv+QRVNg5NpHh9ElsfTEp99I+ry8APS+6zCd/dL4q/gWrJBO4diC7J77N
	qvkn1xLgLGrmKyVqt1uUipFwbvMSyIe3dIzLjTl4+nKrU2R+BygSD/GIhaToT3ERVWZ0Cj
	jGS40EyTdcRAK+fqK9kwMLrIXCWKmmc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796296541;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uQOJQDVsAmAQj1jOYhUfnBovhfRhYhEi07GkABlF4qo=;
	b=7gojyzahXWhC8n0qa7+5/kkHJxKwDNHh2Ig/uawAHyoMlojQ5ohmzXDbeWHPWfeci4uQmy
	IxUDaGLnIjHcwDWemwMiLrmxFZjogejz2loBB9oPKn6ucsmjABFG3LQ53dTxSDgMu4Yr93
	ww0e/YgnnmMeHUuMzdri3r/osAne93k=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=iBFb26v6;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf13.hostedemail.com: domain of pratyush@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=pratyush@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF110626EB;
	Thu,  3 Dec 2026 11:15:40 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D4B61F00898;
	Thu,  3 Dec 2026 11:15:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296540;
	bh=uQOJQDVsAmAQj1jOYhUfnBovhfRhYhEi07GkABlF4qo=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=iBFb26v6WBebih0XRybk1FN2/D7IsiH8setvPUwxk3h7NzQzkO57M01m1VzLIjjAd
	 c/EZu8sq+OeFuhIU5g52A9Pw777y/W5FJ7BtaWB8xEoZciGlc+4+cnBgI6mAkoibul
	 jXEHxcyfJeGMor25tf6zYiRSG/HJ5E+m5DW8YUkXBhORds6BpcTD22lkOH4nb+/wxN
	 PVT3GmEw+QRaHff1I2oj0OEk1ITs7vVoOtIuH8eFpHnLzARIk90pdPWziEdZuF8woP
	 g9C0qnLItjASn57zQXNpOCp0CmRiNFl5FGkZomU/BCwXl9drW9Lylh4M/Ns1gmSByO
	 PPpdeSCSB+rfA==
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
In-Reply-To: <9huzjylro1lw.fsf@tarunix.c.googlers.com> (tarunsahu@google.com's
	message of "Wed, 02 Dec 2026 20:43:07 +0000")
References: <20261110050202.529473-1-tarunsahu@google.com>
	<20261110050202.529473-6-tarunsahu@google.com>
	<2vxzo6bbwlqv.fsf@kernel.org> <9huzse0imhob.fsf@tarunix.c.googlers.com>
	<2vxz7bhrvrx1.fsf@kernel.org> <9huzjylro1lw.fsf@tarunix.c.googlers.com>
Date: Thu, 03 Dec 2026 11:15:32 +0000
Message-ID: <2vxzqzfyty23.fsf@kernel.org>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: q8qoqhhsw9fiz8bb5miwmoafa919juws
X-Rspamd-Queue-Id: 6239020004
X-Rspamd-Server: rspam10
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796296541-408221
X-HE-Meta: U2FsdGVkX1+M35uIIffkK/yE3dQGgE15Hq5CnuUxZKtNq7kgNWkrwIvTDH7T+AJMtLwGu4pw2y4XSnl+VSBxTG+TAWHrK5kjl9/L7LdfBeXh8uE3Jt9ZlqkdQfoWCtPWSrf6skQc3/T/eKmlEQhOpnPkNKaTmckB9WFPdqpYE7ywyraUh3b/Kjo30B/+/O0JBaugTtddgk8bnj6BFQXRdLpCgPtKbTFQ/QEgc8IE2zXPqtEK1BlS37CKdAgE545+2dUyHNE6dStzwktHV08fkM6u22D4+w/iR54o4hH5tpDsDLv5O0sknbKuE4pgJ3cJ6GNvS/dQs1KHdzgepT2lt/UhGGPW2lHw/Ms/iKj2fyj8HtYC/NOWIpaCbYQuYqjW+sx5dhMr3G9Jc6booTi/+vf+npudh5CMj162xojjuFMVhFnElYsDQyoWYhd6QI39Nnm6K9gxzbTM4XJV+U5U7gosoWJJH6rSV62ZQW2OVzFPEVy5svDXLjuPa+1poYZaFMhYf9dxLOSCI5DsseJ/ALfeoSsaASooPFhEomq4zEenO9VTfZl0Chp1eqvv2Ey4vh+wunB23/TFll+vxjL0OaSCqF/GWWPmysLtSTQRxiSiZwD0KA/K0gsR4gSNSvUqZBw/un6v46wJBOvdWHj1XiV9P42n3eKwlCnpu7lCnTUjZM+2+Ivz1o0Dg8+CmKgCxHhnXkRotLz1io7QASR3ZhF1GGM6hVSPGpJ65nsX2uHq6qTP50l1qykI966yqdamf9uGK/Eoy4fovCtfhITf6FmUprmKmQSnu2ZCPlWH4gZp1ZDSYFCyQXNKebtRufigm3SBU50UJaBYNSnZITh1NRJrc2Thl/l2WixohXpOuKFfIxHzCzKcX/1b+fNqLc/K27oePXHo2e6/96blMteJWLFFidNfyxWWaDiKXT2kNo/qQ6tbMVFwe4wXmK5JD/Z52F03ZgkbsRTwmjQgUv5
 U+5mZCcD
 19igG6xdA/MlAwPfTpDNh5y/ckD/zoXxV5K/JFF6uT5huT5euKD6jaiDLdH3VcoFCBvEcAgmUUnYRELh9ftWHx7CHbIpHh+gGRG+XzUHK1CeLgIrd4aAsYtN19+59rdpscQGE7KKW9dRDbztSiJEUbEooqfs9wf8e/N/ADt+glu9okzqdXSm6i5DT87B6V1dueEu+pZHr9rdVgJCBR6BZfJmplU+afYVnYxDXv3pEIKWR3zZWLr1jXDnVQdn9Z/aBKjQfYWoyzlT4DgTc0IIuEZbrSadMZlg0hkY9xZ/Aot1QR+Q0ucIhJ4Y7m63z4NVhb60L4JAErN/BTOuKt2Up+PP3i4p7p0Rwda01upUhlig7+n4g44bS8ziLext11HQ+rqIyDmSHmtOkxuu2J7z9n7o7InsFsfKCoQU4gk8BO352M4qPZ1d6kUnSI9IJLXx4doigOFF3C0cg0TYJdlQQYinwey8o/VutQCfoDibnmi+MWu4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02 2026, tarunsahu@google.com wrote:

> Pratyush Yadav <pratyush@kernel.org> writes:
>
>> On Mon, Nov 30 2026, tarunsahu@google.com wrote:
>>
>>> Pratyush Yadav <pratyush@kernel.org> writes:
>> [...]
>>>>> +#define KHO_SER_NR_FLAGS(nr_required, nr_optional) \
>>>>> +	DIV_ROUND_UP((__u32)(nr_required) + (__u32)(nr_optional), 64)
>>>>
>>>> That's not number of flags, that the number of bits in the bitmap.
>>>> Reading KHO_SER_NR_FLAGS() would make me think this is just nr_required
>>>> + nr_optional.
>>>
>>> I could think three name
>>>
>>> KHO_SER_FLAGS_SIZE
>>> KHO_SER_FLAGS_LEN
>>
>> This one sounds the best to me.
>
>
> Just to be sure, your choice is KHO_SER_FLAGS_LEN, right?

Yes.

>
> I will wait for others if there are no objections.
>
> ~Tarun
>>
>>> KHO_SER_FLAGS_WORDS
>>>
>>> which one is more clearer?

-- 
Regards,
Pratyush Yadav

