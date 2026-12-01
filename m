Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DD2B3606A327
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 11:08:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U3nCUi1S
Received: by kanga.kvack.org (Postfix)
	id 9A8966B05B1; Tue,  1 Dec 2026 06:08:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 959836B05B2; Tue,  1 Dec 2026 06:08:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 821716B05B4; Tue,  1 Dec 2026 06:08:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 59C976B05B1
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 06:08:31 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id EAC3D1A0CFD
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:08:30 +0000 (UTC)
X-FDA: 85495140780.11.D96527D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf25.hostedemail.com (Postfix) with ESMTP id 30E0EA0009
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 11:08:29 +0000 (UTC)
Authentication-Results: imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U3nCUi1S;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796123309;
	b=zUtlKypT/+qaXIkkREzBxWjaSl23LSwDxj1reUfNEhB/7WpKaav1zkf1VEqFw3kK62y8wf
	Y7YRxSQxgD3Y2rJhfoSK0bOEPwFaFvN9YGPa84ruybBryg0dmyuec2d0axPAU/tdFFAtr9
	tROEfah+SSPJpYMso/z6/kjW/AWhmIU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796123309;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=4j8hNToJV/UVId7/cy0ifB9EYUwttthd7nWamwB5ZJw=;
	b=AZ50Ds4/n3BhjdZKBpTOTim4PXS31NgTrEXnEO/DKeUYGgbg7CbQNDMZyFAvzVs/zD52Kb
	bpYzKuo9EI7UqFDxqxn6Sy4iX23a+Gf/mmr6VUfn/nmpx7gnnaZ0Y0VGcKYSqWJFIoyH4Z
	ktzsBYniqpSz8gMs059qUYGx8ADi1d8=
ARC-Authentication-Results: i=1;
	imf25.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=U3nCUi1S;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf25.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id A322F6248A;
	Tue,  1 Dec 2026 11:08:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 918331F00899;
	Tue,  1 Dec 2026 11:08:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796123307;
	bh=4j8hNToJV/UVId7/cy0ifB9EYUwttthd7nWamwB5ZJw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=U3nCUi1SZ0F8X9tJMaMphBStgMrRjqQJJ9ZoZCx+wVauQnYkZnEA1pNQEW/rjkGig
	 0Dt7xJdMMO40KhSFXlwR7swQZtRNb/fZEqEoHWA7fNLcrVO9TAhIp5GX7J2b7qzcjw
	 PsLJNae/jpFHHlsEjLLgKRBMLM070v6THHs+Hcv3cQffjaHLZB1H/RaasM6liO2y1E
	 lrX9AaaAuoY/xZJYe3iySd2sAqxutYh0L/zZKoJMVecM4BjyZX8Sxj+Ff14kjTt4wN
	 W08U4L5TOfdgzEVamCqSIOqi1dyhHVuSc3EccaXQa6vY5CvQAq/2+5UHUvDsoSDRrt
	 1XBqJoe+HHVTQ==
Message-ID: <cb268962-c353-4bb8-9f07-7569042a3342@kernel.org>
Date: Tue, 1 Dec 2026 12:08:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH 0/2] mm: separate the fallback to mmap_lock from
 VM_FAULT_RETRY
To: Suren Baghdasaryan <surenb@google.com>, akpm@linux-foundation.org
Cc: willy@infradead.org, ljs@kernel.org, liam@infradead.org,
 vbabka@kernel.org, rppt@kernel.org, jannh@google.com, ziy@nvidia.com,
 baolin.wang@linux.alibaba.com, nico.pache@linux.dev, ryan.roberts@arm.com,
 dev.jain@arm.com, baohua@kernel.org, lance.yang@linux.dev,
 usama.arif@linux.dev, kas@kernel.org, muchun.song@linux.dev,
 osalvador@suse.de, dave.hansen@linux.intel.com, luto@kernel.org,
 peterz@infradead.org, linux@armlinux.org.uk, catalin.marinas@arm.com,
 will@kernel.org, mark.rutland@arm.com, chenhuacai@kernel.org,
 kernel@xen0n.name, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com,
 sshegde@linux.ibm.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, agordeev@linux.ibm.com,
 gerald.schaefer@linux.ibm.com, corbet@lwn.net, skhan@linuxfoundation.org,
 rdunlap@infradead.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 linux-s390@vger.kernel.org, linux-doc@vger.kernel.org
References: <20261129202203.1183277-1-surenb@google.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261129202203.1183277-1-surenb@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: bsza6ag5jdoyyycshqqxob8jxippnn6k
X-Rspam-User:
X-Rspamd-Queue-Id: 30E0EA0009
X-Rspamd-Server: rspam12
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796123309-113727
X-HE-Meta: U2FsdGVkX1826Jg7Smzovn48OtaKjdADDuKByBIk0a4U7maJXWGYE2asiEIlqsNxZEleLMAwskks51EPZdxe+SAyzl0m+WpQwTdqpCw1mPOJhynRMV71/HzjcSDAJT2vTBZcgocSANfBjgf+io0WW424Ep3aENawh3KxWWrpP4uK7yzlM+0f7LW/obUJeTM9zF1x1/PZQxwnoRnZz4ySrK0995xSxD65h7BMSJS2bxF7S2hgrRAOshYzyxPYxkX1Sh0pEkk+MPthjHf7vJfhD/X9t/yMFYLKGBQPaw+jImS0lIhSoSyPr8d9UBK5k7OhEPI0J0xTSajTiblRArquy7XRQzC7F+fE+KkHxBYf2dmbvsLzVjEJEVqYTu5FSjdf/y70ph/WITmClT6723Axeh2uHCzADQX1Fr9Hztpbq1JxqeX7tjzDssXQFEPXEGtRDlni+7qHShublHdYRC3FsAhXBrdAG1evRtjuDQOnuIIw4I/ajwOYfd8OFNUTXS274XfG/0GCN3oT8RCZRaL7ZpTZLzEw2vMQB3tfwESv+ZDblgoAKBX4TsAH8jOK+BtbOBuNQCuFh3g+dQZ0IQuW3fdfCQqsM/A0WzAmMe+Neu1VnKon2WoZNNCK+pl22ZlAyHkGxK+XSXWKxmKfTnCzv0g0/CJwagkCLDg2xx5AbhWXSrclYZCTvpnRXbsJKuuZQPy+XBwVE7HkwixK/CrDeTvAwMJCydmKWITQ2KDYcUNgjKi7E+5Nua7XYn8POjiryjNMHRlK9ZaNYWwqXW8IlNIGYCiarVcvcKtia5E3978Ww5P/D5EfQXFZPemuANO1RuNGEc2ypHBL+5/EOOCPXHwTHnr5z1W7x4zCsQke4aXY6P9lDH8fnujUraFXcI4SY1XFDGnL0EZivKuW5iWYlnyBaRORrlqXSNIiLXjJ1+zTFv3SpFNGicdMtYfbc6MNfP3JoTXh8cetW+JjZJ5
 xsCSOo/f
 xaN3SSnpiUBVKnMo/oxITaBTmHS7gnHDNjCOFEmYuq4QjmxIeWtymS3cFKyL0Ehs8PFxJdH5tMKVTjboeWluX6O0nHg2VFaNNRPDH5sZeB6cLOTzwjEVbwnZQgibK/7EmSHrqm1dvyZF0qu6jRXH8vx5Je3to1LwZf8ZvbUP0nJic8gQQKqJVwC1F8jLidpZI8URDq6vY8T37rViukou26NO0hrEWS2nZ3OcNZCPeih+9Eliq7RG8kIms+Aw+cgzj+KyrzR4fD4pHA1ixDo/5HMUOBeOUeLbrKXLmZGy4hKbgWd6MGeWMfOTyoy5jyv/Q2Bjgs/Ly7ASTgAufDzsJpp+REUKhXcaB41iI+jhrbjPRIcCz2R6jCW4XXS0XYWu9ukjPOUpT4j1f+QDsi/PqYb4ezxd4c1IsUohNzdODfZzPNPMqIw/VZ756ULTntKL34zv3Tz5Rg5u3hP4rsN9Dimt2UyYDAUpqpc1T2oiKT0OjLbTcT1qKi/ztporb5VYi53Qo1Km+ijD0idkn1bK4P+YHv/7eeuHsLJvviZbUNaJv5rAlpf9YcSEvCawEhv5JFakDGeP3YypJyl8CsTtBPsfW33oVtCA642SH
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/29/26 21:22, Suren Baghdasaryan wrote:
> VM_FAULT_RETRY is returned from the page fault path for two different
> reasons.  Usually it means that the fault handler had to drop its lock,
> typically to wait for something, and the fault has to be handled again.
> With per-VMA locks it is also returned when the fault can not be handled
> under the per-VMA lock at all and has to be handled under mmap_lock. The
> architecture fault handlers can not tell these two cases apart, so every
> VM_FAULT_RETRY from a fault handled under the per-VMA lock results in a
> retry under mmap_lock.

I think having a separate return value makes sense.

just wondering, whether something like

VM_FAULT_NEED_MM_LOCK

would be clearer while we are at it.

-- 
Cheers,

David

