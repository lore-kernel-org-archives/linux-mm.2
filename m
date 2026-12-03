Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E901D606A685
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 15:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nh4HTWKX
Received: by kanga.kvack.org (Postfix)
	id F00666B05B3; Thu,  3 Dec 2026 10:29:01 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB11D6B05C2; Thu,  3 Dec 2026 10:29:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC7726B05C6; Thu,  3 Dec 2026 10:29:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id BDD706B05B3
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:29:01 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A457B12062D
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:29:00 +0000 (UTC)
X-FDA: 85503054840.01.5FDD4E8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id C7A07A001C
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 15:28:58 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nh4HTWKX;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796311738;
	b=5RjZhPzKgEuW5ZGoblzhA92UsZcRyIMPKMIqRAcDmuIaQVKYIEbQi2WFneoamksntE5Nkz
	stDTyOqkx3bsa8/itBkebCyYIXvmy0tztmY7Knt4lHRCh7Mspp2T9L8ySUAEYT5ROs9/EL
	D+vM1JDPg6MwJs1k9wApmiB7jIqqoho=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796311738;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kAuiN4YPkGqTEnuJXywfYutPFxsCI+ahb39083N3dkc=;
	b=kZ0E1966ZCRF3zR41WPqALJKmWDouQYSJoX0sQWB42Rvija7Rw23w+NSRN5YHnSWxy8c5o
	d2qmF66DuDFxpMwQA7tTFuaLiJCkC20ueq/eG3NNVyVNEAs8Ta2YP+hT/0HHN4o9FaaaSw
	SLkGJ4jP8Ag9qT6bxBjG26MF/QOK3Oc=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=Nh4HTWKX;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 65FC261FC3;
	Thu,  3 Dec 2026 15:28:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B5391F000C1;
	Thu,  3 Dec 2026 15:28:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796311738;
	bh=kAuiN4YPkGqTEnuJXywfYutPFxsCI+ahb39083N3dkc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=Nh4HTWKXLm2Ydseu3ffLAa8imfGJ+rh37fXC3fwMwDayw670lKvQXZgGKymWHEb9B
	 IHYPS0y1V1pgeErBYdMxHwWVi9T4CsUhil6N0uN+O49Fp72wBp3Q0L3MkaFaqhx4rU
	 gNTWDRwCmKFjXnims7/Dwr0bEhT4EILVPmCU4V2TGkIM6NeHZhTYxSaRhRiK9izN4f
	 gKGm1C5daKa/8ukO4fhEE0kiYxGBm5NIYhxfbL0mTUlwMO7vGCek1G7ojZNPrEU+OZ
	 83LkBNjw97OEtnCtV/u6SUs58MVj0PSYgbnwCwyLBHJE05h+f/dZBZYWH/wdVFS2z0
	 Ft3ARf620KRBg==
Message-ID: <b58c2bdb-ed67-4eed-ade4-6f71e3b0c6bd@kernel.org>
Date: Thu, 3 Dec 2026 16:28:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/3] selftests/mm: skip the mkdirty ptrace write tests
 without FOLL_FORCE
To: Nikolai Dokutovich <ndokutovich@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>
Cc: Shuah Khan <shuah@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Xu Xin <xu.xin@linux.dev>,
 linux-mm@kvack.org, linux-kselftest@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261201191644.44219-1-ndokutovich@gmail.com>
 <20261201191644.44219-3-ndokutovich@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261201191644.44219-3-ndokutovich@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: ywhuq3b7ggpi7ix9c9x97yo1h8ekzm6r
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: C7A07A001C
X-Rspam-User:
X-HE-Tag: 1796311738-618931
X-HE-Meta: U2FsdGVkX19hAXlCr0N72fJ556nmlVlO8JYW6/uw8a903zG186I0l1xUgzDaDr9kUk9bWNUtfT9/aKpfpGf9+6xrWGjjwvzyPUUBkHzUxV1mKEAAywXY80A90WkbJe3PvyPWbo+6kQgPRM5WN1ZIoqPUVkDCpufYihQ7MPccgz1jcQ31SU6QjFfPYFi7hkbVupALn/OV8aWS8BSYtShEKZQrojsVkLtFBp4OxPVuNKv+kFNOrt1r/i022GKDW7e4/Zq/jU9MpUHBW/LlLRgH9+vOcVCFQTad3u7fePNrl0bFfc/3uGXAFn5VYFuTZga9m/2LR2eHemYoRQUzgVIWwbTQLrzS4KZNFvw7Sfi/Jry5yc2g0VOaez0SCsjwKwGQpjISH4OcP53+5goEbicARiXatApc8q9daFOQfo6e1+X9e6Gr3uSbhGbtmXTqv7B3dwybr0uA7YiLYR4wu+7KNqmz9UfpQhcScmdHI44blLd2VHNEpYd6af7vG3rBZdl7EusexpAIYrIRWkUI7y6gY2VPVTyQYic9gg8puh6eiRnUK7tVGI4xkxT1xzlafGcQABgd5HLX3wEb9MbKpV6gpWkKedKklorkSiYtIqBDV78GVksktcUMMZ/3LZBc+wnVF4UYhzqVd7uHtq1yFPgZHBVCauq9GdrH0I/kSZkak6dgQCHYLMRmF3d/wGmC8QNjdRNiFkW5uPelyDOQSGHP0kh3Bgc8bvUN3pdZOwg0CcbW/TjfjWPrMoYlXcdapZnS/hgsTY0C8SP4YBdbTRv8M2YyDuN0r16rcVCmwH5V8S8aY/ebOS49IPqr/79FY774N3ZzV7t+hCPwWxm/E32TiuM1Rm0RMGf4mjPCnX7Gb+Kn4TluUXg6dbcH2itWHjoX+rgRwz42EbLA2VSAba/4N/SbnQUTZMYFDiAc0wsIDaFMWs1qtTDek5BwC1ov9QNK0h/v9zgr4CX1m9Xvm4u
 L7cs+jhu
 drOHKg09QsByQaGCj4HNkczLfmwxpIydhcl3ApjOLSwcJvQQ8opCsoPv3qe7zOCQdl+Xe+n/mUBJ1jrkFkmz+kFRmBH9lkJUu2V2UChevnY1n57rVxDqm9Kmf7n8eSI7R9XWysfBvPx2ESXxVpGsZMU2xMXThxu5VEQGpfHADDIMeleT0mWX3AliICxlYw70qGAm1chCBZu0Ddi814tZzza4xJummwNcHgiCe+4l21YJmbnMjsVr4YBB9Ik+Ivw+GWgPtxv8VibgmJOENU2aaQuhEoQ6i1wdy/GlmII1UKT88ahNEoaXTK8x/J32+ksw7PQVNm+hLStIDuaBBkkuwL6lkPAg5GEO2dIY5KpVd+Wsf3GQdaOaIXMTp8T8v2y8gE4X4ymG8OgF1TKJ7qV6hHc9sPy2dbf5Q3yRjdCpfOSCFpgLK/Df33jiocffWMr0+E9Q6yO0KWHqPs7SQ2hTYDaE6Q7w31D9JOnCXGPrLYgvBmC76cY89pVrM5bdLz673tJzQ9kqMgsJTfF7ZGIHX98hdT+J9emQXq1QGxsUPSn8Q6AnJhPZRdZMQ0Z5gI6JXVx0U
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/1/26 20:16, Nikolai Dokutovich wrote:
> Both ptrace write tests fail when the kernel does not allow forced writes:
> 
>     not ok 1 write() failed
> 
> Check the permission at their entry and skip instead.  The other subtests
> do not depend on it and keep running.
> 
> Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

