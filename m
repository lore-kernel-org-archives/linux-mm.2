Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 886C0606A321
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 07:48:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=uUlh0XJ4
Received: by kanga.kvack.org (Postfix)
	id A96216B05B1; Mon,  7 Dec 2026 02:48:57 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A46456B05B2; Mon,  7 Dec 2026 02:48:57 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 934E96B05B3; Mon,  7 Dec 2026 02:48:57 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 359C26B05B1
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 02:48:57 -0500 (EST)
Received: from smtpin01.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 20C97A08F9
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:48:55 +0000 (UTC)
X-FDA: 85516410630.01.1D25159
Received: from mta1.migadu.com (out-233.mta1.migadu.com [95.215.58.233])
	by imf01.hostedemail.com (Postfix) with ESMTP id E94A440008
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 07:48:52 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uUlh0XJ4;
	spf=pass (imf01.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.233 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796629733;
	b=jmWVGFVk4bH8uFfVb4CuHhYiLEv4NFG+euCNuSMFzBNnj15H5CrZyO1Gs3W4q5AoIQpO8Z
	ZV5F1Pnz5jORWr7fJoe+lydzju3SG0fp7P0gucpd8YG7AkV6hdm0QkaYwSn1FUnF/dFZG9
	F+gFUFrTtc5L42od3SRjXlT2xMmIoaw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796629733;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=zC6iigz897lOXiy8FaiDdICySElc6ng20pV3ASlocIY=;
	b=j4PspSqRAWmXB6DklT9w5frQXTSXinnJ0yG3Zdz3i7Zg51OMZpPzd/1I+a8ioktaZaKziS
	kmvK9TeVqCAecXpvgTxGOCTGgCYLGWNj8zuImpZVIZ/QMuXtDnl8MwABiMcH0k6SHbNi0o
	hmLoGXkPlu6tJMSQ2ELxDFyvS3mNtsM=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=uUlh0XJ4;
	spf=pass (imf01.hostedemail.com: domain of qi.zheng@linux.dev designates 95.215.58.233 as permitted sender) smtp.mailfrom=qi.zheng@linux.dev;
	dmarc=pass (policy=none) header.from=linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=fdwSmMgdjmsxKIlL48RD9uDzCtahhTkCz0QF0RxjdfA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796629731; v=1; x=1797234531;
 b=uUlh0XJ4nXXP6ohzhY4MoWwlaEBUV2ozVbPrli+1MezWFwiIRtFXfkN1Ia5adWZkTxJVeaJn
 EP7cNXgw1I4iINcAlC/NkVDV/PJxUozAYroM7rTq+EAOHRPYVhEby5A1qTPbEEt/5OyI3DIHQzl
 QrRTtK8AL4tkKO3Hw4lszeVA=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id ac4b16841fe7d446;
	Mon, 07 Dec 2026 07:48:51 +0000
X-Mizu-Trace-ID: ac4b16841fe7d446
X-Migadu-Flow: FLOW_OUT
Message-ID: <93011aee-a582-475c-90ff-4f2c1154f708@linux.dev>
Date: Mon, 7 Dec 2026 15:48:43 +0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 4/7] mm/sparse-vmemmap: support PMD mappings spanning
 sections
To: Muchun Song <songmuchun@bytedance.com>,
 Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Muchun Song <muchun.song@linux.dev>, David Hildenbrand
 <david@kernel.org>, Michael Ellerman <mpe@ellerman.id.au>,
 Ritesh Harjani <ritesh.list@gmail.com>,
 "Aneesh Kumar K . V" <aneesh.kumar@linux.ibm.com>,
 Pavithra Prakash <pavrampu@linux.ibm.com>, Lance Yang
 <lance.yang@linux.dev>, linux-mm@kvack.org, linuxppc-dev@lists.ozlabs.org,
 Chris Down <chris@chrisdown.name>
References: <20261205032627.4745-1-songmuchun@bytedance.com>
 <20261205032627.4745-5-songmuchun@bytedance.com>
From: Qi Zheng <qi.zheng@linux.dev>
In-Reply-To: <20261205032627.4745-5-songmuchun@bytedance.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Stat-Signature: dohpdtdedd8osd5et5mq71hbbtrddqq1
X-Rspam-User:
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Rspamd-Queue-Id: E94A440008
X-Rspamd-Server: rspam01
X-HE-Tag: 1796629732-495667
X-HE-Meta: U2FsdGVkX1+uUdPgDiDpT8WhtxunkSrq6mK4rgnmGPCVo/zgnnvgxbW5vx2Nhgz8ZXMVJxwMHVV2wHUXz3ifxjm9VT8O3kHIB5AYHhkzoLKgzGp+s0GSb+FSuAgbnf491nv37+hIKCrzuxkgYPchObcQR9ouzPTlx46amGaxgaM6LZb6peGlIzIM8E4d/x7l+zNDOGRB+hz4MPE+L2A7cw6HNKp0/yUXpe+aJrXeA54eEjPRm1CbCfSi0Do+hwApuXP8jVvyPe3CBNua5+xAbgfwLIJgaK/wHuR2QDOU1ZrG+xjtUWF4jyfdVQSwz1tgIEDBwHlpRMeWF8A3Son4FxS8wK+Ow9IigotTGm2KZePtSidLuEpHVK/chHUFbCzknMFTmmHHfmc3OrJymsa/bd/E1nepnp5vB/sRYPGPyTFrOlI0O3y6tLSdnR12ofHEzA7ZMZSIJT6LsIvUu+zghG9uF/FUCc7dpOaDdPtaIh01Y4/d+/aN3TFQ5UQA1wVRG1I/xsywFrveZEv/D4mUpXxrdcKWHG5MTwagU/DPmdFokIEo4wZPPWU4O7ILRU+Pt3KCSbSI2pDtdu1KA4f8ePho4G3HDuTmIxnnU7L+5lwm+YjHammBY5kyf7u9RAc167pZ9lyZkdnhe1eUNQn16Vy2tTpnAMEeDz8re6L2qEL+r4oCnxnbssAlKeASl+fb6Nb0kpUU7EjU5WaWlXdP1zYnQ2Xg7YGv0eAI6clAC/y9pPWqrQi353YX2lr8qfR7CH3WjJJ7ttQCPF3+AclBWYf2c2jkUDRBVaNpNmvLL1gpA8JSAFRYgm7bCLLurlUnPrqKmguj1cHcnG0Wi9mdMq3B4gy0IHkdMTOZC+cNWHrkYUF2VZK7ibZIoVvzD+uXNFnIQN9ySDqn4dj27POpNubWuMW9OCdoW080f8Zeewb+fGQlUrg5/32OMBkBHeOAzctiUmc0bSdS7CWrJ4O
 j8IQUVU2
 bdeLIZ0wTXJvtNshEKVUhhTSHUfLR5dB40XEQbMdYVa21HxTksHWKLZglReiBaqwL6gE/45tmW9IhlcwZHdUDKopet4RtUz/0ai7PZH+R65eoIXJgB+sXtKeysNkKd9DnFGLEp1BbQohhVj13RyP/EN30Q0XPEJsCFYDBrnhJN5cOLmFw5E84gJQkReCHn7h6gPFYmH1VgD3AGn4jyBcUPObCXMiFubxs4NaB1HNNzbSLwC4ZFJnOlZORN0ENXBbYUGECv4dZHmW+itK0O1Csy4foChb8y9VhmmdzvNy1th5pt8tZrmFjnWf+1+0wbwqUV5D3eIW+BaSkQEYyyFd/oaNLoAr8g9cdNVBO7OFVUOFZ5GXVFVeRx5ePHFVQ6MaAVf1NQpnvXqdXrPBiOMzswpETJqQAgypRQjEcSmMhjRHf+98L1+tbh8pvN2muvXYNM87R74ox5SrcXb9pwdi8Lkjxw4x19PXzP8XIm6wfbB7Y4EwuuFKbsIio3f1FvDdYsdAQFkHZL8XMfl4yPvzg0xWEmOKdxB5xnIwCODcCBRU1wludieKF9+rcFTrpdbKzxVal/6tEk55gqw9UPNRfW/LJvp1ET4gqZe2ZFdFPa3+w30ZSGTjrz9EuSw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/5/26 11:26 AM, Muchun Song wrote:
> Some architectures can use a PMD-sized vmemmap mapping that covers the
> vmemmap space for more than one sparsemem section.  When such a mapping
> is created for one section, a later HVO-capable section covered by the
> same PMD can find the PMD mapping already populated.
> 
> That PMD entry is ordinary vmemmap backing, not an HVO-specific mapping
> for this section.  So mark the section as not HVO-enabled.
> 
> An existing PMD mapping can be reused only if it came from ordinary
> vmemmap population for a neighboring section in the same PMD-sized
> vmemmap range.  If the naturally aligned HVO-capable compound page spans
> that whole range, the mapping must have been left behind by an earlier
> removal path, so warn and fail instead.
> 
> Signed-off-by: Muchun Song <songmuchun@bytedance.com>
> Reviewed-by: Chris Down <chris@chrisdown.name>
> Reviewed-by: Lance Yang <lance.yang@linux.dev>
> ---
> v2:
> - Collect Reviewed-by from Chris Down and Lance Yang
> ---
>   mm/sparse-vmemmap.c | 19 +++++++++++++++++--
>   1 file changed, 17 insertions(+), 2 deletions(-)

Reviewed-by: Qi Zheng <qi.zheng@linux.dev>

Thanks,
Qi


