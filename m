Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A15B2606A335
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 09:35:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ahUyftHg
Received: by kanga.kvack.org (Postfix)
	id 84C506B05D9; Wed,  9 Dec 2026 04:35:30 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 7FC8C6B05DF; Wed,  9 Dec 2026 04:35:30 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 6ECC36B05E0; Wed,  9 Dec 2026 04:35:30 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 4A6976B05D9
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 04:35:30 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id D3ED11A036F
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:35:29 +0000 (UTC)
X-FDA: 85523936778.08.B53F61B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf06.hostedemail.com (Postfix) with ESMTP id F0DB6180006
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 09:35:27 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ahUyftHg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796808928;
	b=ZMexlYzfrUy1xgIDfwjAoXolq/SfYoLDrCWj8J5pOKLo9Q5BikxaDLGP1LFAUC1ywJq2wq
	frkbZ3fWi7+8kiy/NYRHWRQ6GMviyLr+VpgiLQYGL2PfXhDzX5K4G04VQ+BzBVmeTpIsm2
	NCtl5H7SjeiVQMyocQn3n9p8WWxzebg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796808928;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KOwys65TDe0DRqPp7QX/GrT354TlpWMyIgPQhvRl0ss=;
	b=NEexkacqAXYCP0KgI9eHmkXn/qs9kmZr4R0VvNomhkmSCPd0Uf2ONuPgnytEDnwlw38F8P
	WLG8Kx8IpyRPi3yfK4G87wf+F4lW8XEq9QeOKbvmM9Up0FTVKmQFpBd41+gLNywHFapfs0
	jagozvFzlTeMMW1TOrmBJpH5EamcvWM=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ahUyftHg;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4438440A22;
	Wed,  9 Dec 2026 09:35:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55AB11F00A07;
	Wed,  9 Dec 2026 09:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796808927;
	bh=KOwys65TDe0DRqPp7QX/GrT354TlpWMyIgPQhvRl0ss=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ahUyftHgTnq7wswx/pE15V1rxeO+/kSq1ZnXtTQB28M/Lo0cVe4PltiOC/l9qKEQH
	 6JOEmn64cQeqNUTYlwU8Nbw4laaPtyttmzYbPRyVRi6NLhRU7Cd+MnfFUvbkFyGEQ6
	 AcTYa4vB7+4dTFnQwAObZyrK9y79gKRMKF5et2m5ktNT6e166yBOJPChxruGa5kQnQ
	 P9V3uvkQa1NhXgUCMNWQwXnfGvIbtiDKzHX/K0n8/miISKT36YW5tuhXjdlTLPc3P2
	 fp9FqRVLbjL6jvijW4yLlcsljL1rhypyMNLGq8V2qrtI5ixcHtPTGFVzGUoLNIKSP2
	 kWF12NBItqPTQ==
Message-ID: <bfb56ca8-84eb-48f6-81c2-f7c8a7a40d1f@kernel.org>
Date: Wed, 9 Dec 2026 10:35:21 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/4] mm: shmem: avoid NULL pointer arithmetic for
 casefold flag
To: Baolin Wang <baolin.wang@linux.alibaba.com>, akpm@linux-foundation.org,
 hughd@google.com
Cc: chrisl@kernel.org, kasong@tencent.com, nphamcs@gmail.com,
 baoquan.he@linux.dev, baohua@kernel.org, youngjun.park@lge.com,
 azpijr@gmail.com, linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <cover.1796799525.git.baolin.wang@linux.alibaba.com>
 <929afe91617ca686e3d20e58c6cb4b0c6afa7c98.1796799525.git.baolin.wang@linux.alibaba.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <929afe91617ca686e3d20e58c6cb4b0c6afa7c98.1796799525.git.baolin.wang@linux.alibaba.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 9ych51qauwqzacqro7p8j88a514j1ojn
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: F0DB6180006
X-HE-Tag: 1796808927-10957
X-HE-Meta: U2FsdGVkX186CeschgM4JIn48DTE5fKmNXmVMo0XSj9F3UGOgCCb7Xv/OXhirl7XeeHf55TodU2sliUxK7luy6wtDO1+fslBuuftDkana6vYwrVRS6RwA3sM08Ffdc4Mc3gjrwzsb4GmezUmk0MMa07VitFhZVw2RsriQr0VAY+uoRZCSnAJPYn+xVD8Saj/EPLIFqu1hSbKqVM+stn5bjbcrkyGQ2CsUv0soys8ZL1GfSdt1IiDQq+36k9L1FhfejGJK0KxE6Re8+O5drc2vqACpNzPE2ebVP+P1P2GKwo5WO+q0rwS517klSQ2EgkEE+gVa7fLiALBoqrZW9NjW13APKR37c6oiy7sgNjRdbC02JwAjbYdDYlpS8LUXX+V/Fq66UQaRrLpMZYQaaFFtWGaV0Pha/2GSCba2CjGCxjWmTVBlQfd7T4PmNdonthjF+Ke0S5h24J/9ujnTzAG6n/ijPCJZTL01FGbPdluDUKvgmpwIm86dLjTiGV1J95nyOgxxn+LnyooIBMx//u3Q5rIG14B1zT3EdwV//iDhR/z8K3CH5oWyJ5Mb2uBbv0Ze753FAQrOg7dYRi7QCcwar+2oPzmXWiiWoHGfcbS4GBc5mvha1d2oNmKUuqkjk6qaSlOJKGuT4t6fKQS8SFznJISqh1y7E6VPiE/jgsvS3TviOIyluJ7VPjsOqFP+FSFa6vRFFV1Y5GIFRLdt6rkjuj2nBGTdimJ+4X+uQNfaOvi/DnL+MbCLmC5VGndkHlf6ugUpgdVvK++1PzHoygyFw212NmtkhGuSPC8Kb7ELtX4TlxGAfazhIP055TLOE9GgAQTlGkjtZg0Cjhc3x7QbbbVIcb0MkvVhDIWErVI+UTzCmPM+u8LSyYLXegKQoxA+w7uUsMw5Rdho7GSugl2cs1cB2VIRHV8AlKJPEINAF252Gbn9Utku3dhhRAzd1t0s7kW0DdK98gk0A9GM6P
 T9i57zjT
 aW64OD0iSjzxYcyXLnn5NxfCOrv4TFU9KjF36qckiuVpKg6BOGgOh5RnnONMDfwp1uM1HjJchf1mCRFAXObK4cwYUgtdQBM5bxoLqfREuXIOaC0aUzL+kRdW/maiMS1P+hjxq7FCqRCwWBKHju8k6k0VQPDvsHBNXe4iRFng8jSHBSl1hF+MEOCn1v+7A8s7hySe1VhfCGgsmH9ImqjOKBi6cdRF1TX/6fKhS9H1+/pNE0f4GbkS8aVz3eu/QCju3T57BStlL/opYSCRxAHL2nqfEbDrLXH6ubwG6SIjlyqMoqNsCC1304gohGqttXZoHBdTk25kujXWdc8HQqtUGickta7h712ErP5DMkut/Z7ElUBU2VA59aQ23S1xB46DvBc2bkxaBA2PsEOf0icoFid70hHPh7fD39qh6izgJhbNb7lRsXy3Be78SAT2wHOQxfjDEy421xDaalN4OgC93grPS47uSqE5unSxsU0amiLPEswNC6cm3sN/yLGWZqtKYaVU4O4XxtPAC4/0mWKB7/3V6Et4GZcN4OziCV2KD3u8jLQmq0Fh/axypFhtKwmlK7XcwNZyrzye8rkfvqdtw4mStGg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/9/26 08:10, Baolin Wang wrote:
> A bare casefold mount option leaves param->string NULL. Computing
> param->string + 5 is undefined even though latest_version skips parsing
> and the resulting pointer is never dereferenced.
> 
> Compute version_str only for explicit versions, after validating the
> utf8- prefix. This also avoids forming an out-of-bounds pointer for short
> invalid strings. Keep the default version and error handling unchanged.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-ed476476-bdd1-4542-9007-787ae8acfd65
> Fixes: 58e55efd6c72 ("tmpfs: Add casefold lookup support")
> Signed-off-by: Baolin Wang <baolin.wang@linux.alibaba.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

