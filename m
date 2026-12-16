Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CC0DB606A329
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:55:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0WaOs67
Received: by kanga.kvack.org (Postfix)
	id BA2E86B05B4; Wed, 16 Dec 2026 11:55:49 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B52CE6B05B5; Wed, 16 Dec 2026 11:55:49 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A41A46B05B9; Wed, 16 Dec 2026 11:55:49 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 3F7EA6B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:55:49 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id AFE23120A72
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:55:48 +0000 (UTC)
X-FDA: 85550447976.18.64477CA
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf19.hostedemail.com (Postfix) with ESMTP id D94C21A000B
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:55:46 +0000 (UTC)
Authentication-Results: imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z0WaOs67;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797440147;
	b=ejFSn2oTPJHUDG8ctibajildfkMpVIjJ3h2EBH5rhgc0NDaG52C0fg4YMEHgA9hHvm5Oup
	BHDBLCvOI9TADQrh0/uzf3kqvIDPmIJxhBjLuA6H7WaG+fSwi+FDdt5fDPto+ep6pR7EDL
	AtHjQKR+GZmXnEc2NKPy0I7DoTJzzpU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797440147;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+5J7k8tSPCF+yi7Kj8t3pIFWT7Tup+G7quanoWCuCQM=;
	b=LB4L8J+e4LPrK6kgFcfjJG5ydL6hnMuUindhaoveuXu+iln5l289/BdNMatCiJeqrEvZqs
	mZH2xXCG4ECUXZtwXL08PSKbMeAVyiPVoBnMYFkvw2fPpH+W6ZdzZ/1EFDmPuXjtgUqdwo
	s5wE0DFTyM/ONC4AesyNE8o24QHRFjQ=
ARC-Authentication-Results: i=1;
	imf19.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Z0WaOs67;
	spf=pass (imf19.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0FABD4390F;
	Wed, 16 Dec 2026 16:55:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 511CD1F01565;
	Wed, 16 Dec 2026 16:55:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440145;
	bh=+5J7k8tSPCF+yi7Kj8t3pIFWT7Tup+G7quanoWCuCQM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Z0WaOs67I7peIvv5wHhStXI3/QPFGw05W786e3ICbM41gSDCAESLRMe4rQkmM/qSI
	 pX6xzN0C+yh4F6ZFSnqi05EtKKcxLLBHbOz9WsZ0m1HcvjXGoD2asUSc7U0fNaDLGB
	 oiQp//Eg+RWsPvTf2k9PKnfPIEDOrAyw0DNp7GHDXxNy7u0mEByKsYUHebErKpdwQL
	 GuCqLWGVm5gJ56fjzFW8sbiXaremtCbAbCjJdVbbfVLG9eXTiAVOF1d24s8lYSYXvf
	 oWOxhZ/DTBZXgYCwRH6g4KexrtbhCU6O2Q1WGwFet4C1FE7Dqx8+THv1InAJ8i/P8k
	 iw6eEBlzNZquw==
Message-ID: <5eea7de9-9765-415b-b0c1-27476aa85b9b@kernel.org>
Date: Wed, 16 Dec 2026 17:55:36 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] mm: yet further AI fixes
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Suren Baghdasaryan
 <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>, =?UTF-8?B?SsOpcsO0bWUgR2xpc3Nl?=
 <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Sierra <alex.sierra@amd.com>, Alistair Popple <apopple@nvidia.com>,
 SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>,
 Josef Bacik <josef@toxicpanda.com>, linux-mm@kvack.org,
 linux-doc@vger.kernel.org, stable@vger.kernel.org
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
 <ayJwZ_lXFziZ-a6L@gremlin> <91598e01-5d09-4a5b-b279-2146d49c4a50@kernel.org>
 <ayKqwb6grRyYb9O2@gremlin> <0faaeae9-8d48-4953-9807-5c38a51f909f@kernel.org>
 <ayK77pNp1yj5vukG@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ayK77pNp1yj5vukG@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: 4qdn1ptxgg5m975e7kwybj3zjtd87j7e
X-Rspam-User:
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: D94C21A000B
X-Rspamd-Server: rspam01
X-HE-Tag: 1797440146-823466
X-HE-Meta: U2FsdGVkX1/D9CUvqP3VrIzPlbLPINBuh1dL1Ci7eauoCjMzP9bQnbo0mBqMmvaBBUKdL/gb0hv1TDUmoacWCFlhs4lZZMApNEVskGr8jjo1lbTpF/U6HhL2/pEyduD1IJfsk0+OUcVvDfLtVJDgH84azE7DhnlYFTzuiG/JooJIFhHyjXdRwA0PM6oao2zbP3ZnUGo5+Dw7vTus8WHIx9ZMRGNCBLKAUcRoJJpMDOXssfQW+Yz7rVZP42ER4XRxvg8pe+WlcCTz9GmDh8goC8++CUxPor81uIRLoUcLpbUn2tLt8F0gAWy4QyiIXxOPENY4QWXjsVuUYKBYzGMh1ugk2pnI2jlRaiEdZT0OVCw25CmWGgP8sCMmbXiKhe85pWiZflfkbk/2LNp716/qC1ztWUoFarMZAXvVCabQ4EgIJCuR3BVDSZjiC9Fc8sCKCSs8FhVumPSGzNcA6cii9ePM357Nn+I+qfjL+Yni7/7hJPc1hcfi2hN6EELWDjLAt2B8CATjRJ6bxJbaJPSGk7R5qul6+9yg5r4OO9e4yFbhr79NHinpcCS57UV9QqWrKVT6kBoHw3L+C0yinqmmEFCa7e4yqw4kycHInrhaGTAC6jtqgJAzfCGhkwJkDcLtwlTbDyQu814YHG30A5Mab/DmBw54PUF/7kLRBPIk3ecmc5RmZimzgguEWH2C6dK7n3DjSfxfxTvqi5TbuDN8oyu2o1WDFLEol/oK/gq3f5lUM4UY+n910N1wEg7FPhgpKOA9dOVw4/liygt7bnKaI6T/2J8ZLpOR6dSRR5KGrPstyNI07kJBRrtDtR5q/O4TY02VHt874T4+qM9VnQMrgAK0+gflgSRI57NxbBFyeFfh18z+ARlNvHZIlJga6DrxIuwvEamk/hlzxFTRNWMltHKvuW+03S6rsHaAn4bPo83PI4+XMZwzICIyi+e3Q9UfQxYcY9s0r1BhfufbTFq
 Nz+IM34u
 OZ7BjyPdLB3hz9zqJ9UUeH9SRMN+vlbW6q4yna/RTPxSg9NddUJ3+GLYJ4S78kxgnoe9UqXkZiN+PgLvrsQsKWEpffBWKB/Q9theAQcEzpDwzqww3moHzYuJyD+7jxjbyuzuzh0TRmzJ6O7PATNM3mQvDk2HjtfjV2w/NGyI9SDSd3sxjs49IZKDNxbGHLJsiRkmnaeODwLJx+4vKEwYpg42pl1eoCe72sPl67lMxKVMF7VYzGp2T9se/CO0QK8TrdvVEkMhiQuv3b5K8oDAxiAqSzjhuLy19zrHH5WbCXG6cSLM2BDxo3t5X/TdYIqpmS2tpYkzoQ5UaaTR0/XxKKNXO2lZYcCA74WaUO0RdyrhcEZqs5DKSdfKererkLOTlvNGuNjjRK/xlNOH5LWwsl1Ttp8JaXk6b3WLqfCjy8K0SjUeNpScofSQxXHFZoBN7p2y+q/FmlKlTbWnsJner7rIFGxnH2WQpk3L6txL12Sh9fng=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 17:28, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 16, 2026 at 05:22:25PM +0100, David Hildenbrand (Arm) wrote:
>> On 12/16/26 16:14, Lorenzo Stoakes (ARM) wrote:
>>>
>>> Ack, no problem!
>>
>> Essentially: not trying to make Linus angry by sneaking stuff with unstable
>> commit ids in before the PR on Sunday :)
> 
> The only Linus I care about has fur! :P
> 
> In fact, I seem to remember you asking human-Linus to pay his respects to
> furry-Linus yourself?

You mean we should let furry-Linus send the PR ? :D

-- 
Cheers,

David

