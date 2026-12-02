Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 58B12606A323
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 12:43:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k2WtoCXt
Received: by kanga.kvack.org (Postfix)
	id 51F736B05FC; Wed,  2 Dec 2026 07:43:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4D04D6B05FD; Wed,  2 Dec 2026 07:43:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3BE9D6B0631; Wed,  2 Dec 2026 07:43:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 17B116B05FC
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 07:43:24 -0500 (EST)
Received: from smtpin28.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id A6C7F402C4
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:43:23 +0000 (UTC)
X-FDA: 85499008686.28.40069FF
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf24.hostedemail.com (Postfix) with ESMTP id E9CC1180007
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 12:43:21 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k2WtoCXt;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796215402;
	b=8lgqvzz+auv4SGkfUe1WoRfXv4bkm19BsemARrM4FkzBBDhvR81+dsA4GYULEJy00nmoZW
	+JioFHC6RzOk3RVfRIB95LjBynjAKen7byJDYONWlXWl1nRYhAZBDTX1pOHf57sR6I2m5e
	bNtLlrcT57tc6rKetUSiu9qGybu9bhE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796215402;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zCK4opixPDLFpDk69RoplyC+FE9a0ztBhj2OWP5v/Uw=;
	b=h+hhqSJ50H8A6FNxw4iM0mRJLcwf2zc3BvVp6MEbiZKhFeYpXPZjR0bSBMBn6ALP08yEoI
	zAd3MetflozAPSfF3Idhs9iFK79I6sdKYrKH+JkWzCGNtWSRVuMUrCn54tqf3e8+y6L4EP
	sJbpEfSRfExPujSqSdJ1Q/5OWvfoLEo=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=k2WtoCXt;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2CFFF625AB;
	Wed,  2 Dec 2026 12:43:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF5761F000C1;
	Wed,  2 Dec 2026 12:43:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796215400;
	bh=zCK4opixPDLFpDk69RoplyC+FE9a0ztBhj2OWP5v/Uw=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=k2WtoCXtHbCMtd742xHMVS0bk5vRw/DZQZqEQzuxGOEgQU9bn7BSf3MWyraXNYWPg
	 BDA55qHrkRZ/U5aok2LnFZUDB/tmFgU++Qcivou4q41R3coygiR7yQubC4E7hGuOc2
	 AT3wERcPNG3g0jRzQiMDGyTToa+wLfrq13e44l1u60IMcXhp5b0I1+LjcNiBTJOhBE
	 hsuo1/s0iH3//FaQdheP9N0mX05lDKWoekEZ3r7LIwFtZI3zFp1K5XoZQuEt2pNw3j
	 8oSN1T8Gb/HkQxz3zm1F8P0Z4zTwOceUhyH6uEFAhZ9TcMhSjnhN7JmgqRPPQxymo5
	 Sm4SFiIJuPROg==
Message-ID: <0e2371df-698f-4086-8f02-ffaaa339899e@kernel.org>
Date: Wed, 2 Dec 2026 13:43:13 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mmu_notifier: convert !CONFIG_MMU_NOTIFIER range_init
 stubs to inline
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>, linux-mm@kvack.org
Cc: "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, stable@vger.kernel.org
References: <20261202121602.3159289-1-alexander.sverdlin@siemens.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261202121602.3159289-1-alexander.sverdlin@siemens.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam08
X-Rspamd-Queue-Id: E9CC1180007
X-Rspam-User:
X-Stat-Signature: yk7jrqohi7skgbdm4jhzm1zn49jm85dn
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-HE-Tag: 1796215401-742764
X-HE-Meta: U2FsdGVkX18HrVROztf5x9VFhLdR9UFzRBpsvwhns0oCeXfSDtVwQPH+mrTnDLiFbZUdbzrFlGsNTNbN0ytW6vXpkFZX2uptg4W3t8hjuSyrXZN53EZ1agQ1aJpJvaFt3xYTSEalT1ddEHkhmIhhaHPEVdVgP1jd/TbmKezPEenZodGPI3X1AacNlV6qvzmf4gVSfWIpPSx0WRZ16KirrUREFVMKi8G90vQogDqeymKa1DfdfVjm5z95yAzPtefVcWSo6KJ/dpdfOYYUdjmKoOoaNKSmzEOI94jC1r1j9F3a0RrXoPjAbCUVzj6nA+MgVIxg8f0jdkZMsItNgWDoLPo8ZIFxF8oy+/xCyMJwjpTH1t4dsyQSQUAUngImuKQmB0HbOoqfG6exVYhJ6UzGPAazKl0SzYVrR8dStj8u05G0AjVAhJFwrDCu20mGh/NMbhdZePWlZjt3WLpglKLVlnGcX4ezlG8F+VYqtDCOJP74ILKQDZboPv9qOKbIQX8u12ycc1SUUvRTBXRJJAUC9iqb1Z06bx858Nb45QZmk+/i/IMyDPJ80kME+j/OwwewYAZdTp9FMx8pGdkjhr2TMeKmsyCEpE2fcXvRt2V4HDK1xT7XRO1ThtRKx9NUY1ippdgrJov4B4B768IYHzhYskJZguarAiMEZYMBvaIlXvqZNVkcPD0iX8yftp9PCk3ZfbMzAt0Kti6/TpuuixxBTf/QInGnXybVWhScq97nwQLuxs7RyaYQxiOnkDjO4ISrEyyrGIF8QM5peEXYqIV3p44XzHJK1E/h2x/dbSJ7ckb2HvlKE9XtHp2QYkobZHcC+ncAdD/P1zhT7d5qQztLOqiN5ZxFrAh21Z+/nzQVmI2LWw140ZltZ8JbIo1Wv5a3bO+kD/77J8BUfL429eAviQNvKSA3jImSz+zC5sh1/XehsW9Iq9IVOBQvQ/IhiHV2KX+zL89hlQzUT7f4Xy0
 DRXMODxK
 /1r0pT4Gyjgnv6yXpp7LABLStlxWeDdygujtkvvCj8ZaTAld2VoQtEYQQYMZl8C4WH9cdtk6KHj7WrMM1vXYfwHEA1u3F33832QdDc2edaXdJlQSMfW7GaN2X+b7ok2srxvXOeIQV/4QYcPRdFtWKWpa+N4mI+jWaifU/qg7Q9In/yCXib6gWJn4IKaoL4SuhgUxueUJ+HDdeipv0nqzbwUuaaG8B592C2w4qmlBxcO6lq1XmTrjqZn2l0+QYrHnXNi7B3yb90YZwos0teEbvGFI8jnVXFH1E1Qsdm1DYeKyBjQ5soWmP74kKJwOycUCPX6k8EM8Ja4+gqhvtkCUkLGRq6ATfpd297/3hCZj9IeApM/DrTZWVZiQZdm7Kb8dlbMiErLg0+F8PKXMgXkSsAd53l1EbW1iRIhhHAXZhs0qvPoTz30R9zDdPGwj7tBFPLHdfufPBH76+CCvi3TgpawmNZROJUMerZj0yU9u5l0JISse+Pu1bByiOCZqRJ4UlMEAo9V2q2QjftZxAb+VmAht9picojoYKbm2jn/VNodCfFMdj0KSRuDaSb+SZxSK7PCPgdjC0QEdtHHFQtKEUmI500ubbWqrAbm1dFgjP11qzrXg=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 13:15, A. Sverdlin wrote:
> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> 
> Without CONFIG_MMU_NOTIFIER, mmu_notifier_range_init() and
> mmu_notifier_range_init_owner() are macros which discard all arguments
> except range, start and end. A local variable which is only passed to
> them is therefore reported as unused, but only in !CONFIG_MMU_NOTIFIER
> builds.
> 
> Callers must not care whether these are macros. Turn them into static
> inline functions with the same prototypes as in the CONFIG_MMU_NOTIFIER=y
> case, so that all arguments are consumed and type-checked. No change in
> generated code.
> 
> Cc: stable@vger.kernel.org # 6.1.x

Stable without Fixes? Is this a 6.1.x-only fix?

We usually indicate that in the [PATCH] tag and describe it properly in the
patch description.

-- 
Cheers,

David

