Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A8324606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 16:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkgC0Qwp
Received: by kanga.kvack.org (Postfix)
	id 9E9696B05B1; Wed, 30 Dec 2026 11:26:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 99A3D6B05B2; Wed, 30 Dec 2026 11:26:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8B1EB6B05B3; Wed, 30 Dec 2026 11:26:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 480A26B05B1
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 11:26:53 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 8A1DE1C4673
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:26:52 +0000 (UTC)
X-FDA: 85601178264.20.A85D93D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf05.hostedemail.com (Postfix) with ESMTP id BFCB4100009
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 16:26:50 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WkgC0Qwp;
	spf=pass (imf05.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798648010;
	b=7E8LBnFGEeLY5nxh/IDzclfIpN9zEmFsoxk20JxZqBPUvt72XhnrF6kBP6mExV7n8pGKYd
	rQqXmPDIcyNMkqaNzKa1Pm2mtPYdEvI7NkYfwlzimPz6uN9CfUxBwgPXbDsfzCf69qxFyW
	ic9lzBiYGoqPt5nKdoz2ZknbN+iDy3g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798648010;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kdguzDwBjSqP8JUDjBlV+TWtk0NUL1QysLPZ12KtsqQ=;
	b=BMF5+5Cu6byjdG3MBSRuCCUKRwhjKGPgpo8YKqaylq8hrYdBUWlh/B41W4mnp6oMKNDidN
	S0+3HFWQQ1IaRBCPS6mfOL3F/zwi/n4qPqnb94BgFkQlWSIjObhxWFniydsmjyIXNCLCom
	kEiE4zPTKHbfbmv8q630WN19Kk+HrGc=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=WkgC0Qwp;
	spf=pass (imf05.hostedemail.com: domain of tatashin@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=tatashin@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 456DA60EEB;
	Wed, 30 Dec 2026 16:26:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C0091F000D9;
	Wed, 30 Dec 2026 16:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798648010;
	bh=kdguzDwBjSqP8JUDjBlV+TWtk0NUL1QysLPZ12KtsqQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=WkgC0QwpwyLFzve/96VarAyS664ktnwKLFcdi8+/ZWo0NTjAHKbTgfazlUU8LvoEJ
	 6GbTXUXL4MZ3DE12vsMd8M3uOIZG9BVypQ9ZCteqnYHu7Lf2i0PtZ2To6VWumTq7oG
	 fnQfaMzMowug1+wGhbsGF55OOSYNsMPIrIz8OBzARnoDNSyHih3d4Rf0m9hDsxHn5w
	 z9HNowaROZRWCHk5A2i2Di58/Ypq1NbbR8EODYI6RHwLf1iFwKfmCsH4bvkO2CGmsH
	 tpF9bVxpVMT6qw995EgXueeOvmolVgNNnLtazIkDPAYCf92uxmJJsoNpI/rwDHC1x5
	 969IGihL6+LLg==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 7/7] x86/boot: reject out-of-range memory regions
 before KASLR alignment
From: Pasha Tatashin <tatashin@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 arnd@arndb.de, bp@alien8.de, dave.hansen@linux.intel.com, david@kernel.org, 
 mingo@redhat.com, pratyush@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <179861776034.2345675.6504557189644033265.b4-review@b4>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-8-tatashin@kernel.org>
 <179861776034.2345675.6504557189644033265.b4-review@b4>
Date: Wed, 30 Dec 2026 11:26:47 -0500
Message-Id: <179864800720.942462.7723539023475175128.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1046; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=HBnUB8QMHkK2KK2/VryNpWKbldUGTS+mTM3hcFVVV1o=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNTDH3Bn1+WJUusharuxuCDvwZBhXBjLkVBycR
 m9ghSe5RQOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazUwxwAKCRC7dyhM23N6
 3tHDEAC/oZLUhRFTCzT8tY52q+eLindN1m4OHdKBP90LVp7bZ3L4K+dZPliMxIKhJVubo+DU27U
 oQNp4gg2eOlBFRsp8H4zU11L44rm0f6G1jttn1ItvEW/J6SMsEI/UWGVr8pC3ZawOoAArnL0dS0
 ufqd38T0ZGrd25YzUQrgdluAjUkgRN7zGoocy6lftOAeAnBv8puleAVyxBvPxn1KrA9SbdeL85I
 R3reT5pP6hx7SSyhATKBJKg471YY2m6mfeHCNB2EoRgeQE1g6EGxX14zd4jGk/hclC91fO6RHz2
 8UN883oVtqQ1oY7a70db17GPU2cMJZTTXqc9PrB2MNs8Cgk4FD9/T+BbYNbWC6dH6dEP4dBVJ6G
 dLEXsp2xsING4vjKglRxGqt4NexhMIvIzaPwK2TABxjwIflCYKnrX8sHi/pQMDolw2piDbI3egT
 RwNVHx4LzrhSzBEZr3AdEGPRcU1JsdeAwxTmmpdilSCASH1yDkUMYqO/il10h3JNVpNfLIpL4Mp
 baBGG2/5rGFAdq3MSUAbjH/Uq+RMhcGHr6XlO7fiGp7nWzveVWkCXWLkfNA8UBQ8pLjJuFnJwUk
 0MRM1AwkBMO+vCB8wjQJ3eb7y5c9CY8kx/ddWGP/rU0jHLtzMONYofHztOcQoxvMVdD6RDgekAA
 dMDT4dy4puzKR7A==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569
X-Stat-Signature: i49uxntdmtmp9wydor7y9afksyi6aews
X-Rspam-User:
X-Rspamd-Queue-Id: BFCB4100009
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798648010-396260
X-HE-Meta: U2FsdGVkX19ddChMlmn4JUbGnx7oQStEQ1cgiFKP0qYBAxZmnak6GdnpU/GQRebVyIY81go+fZ3+yZ6D/sc4Q3rVKmD7y+4i53YKhdy/uVT2bKUPcqRCBmZoFK46+bYSUEs5e/cvYQ+p5oiUSD4Fl62lpw4vD/r3KjVFMD8ZozTL6HV3A0OgSMd5g551x14/UTn+04xUKJnxks3v6SKP3gjRsWmcKGflK4sO78A3HAj5J0P9jnhj+T1nRjCLOJcThsNhMmbRTTuNOPHwS1fp/lexoMl+4BJt2zazPQi48X8to7AAKsh6J4/FGt3tRrY7B7zPRnvqScoZMG2fC5EDb8wrdg5pZm9YkXKQYLaSwQiGWeKgJ+cK1/fhZMEzBN/3bRWirGPTOlxD7iVctsyyuIsGJ86OE3piNXARQs8U6O3yX51ci354Hfgt5Sd7/CUrmnNnm0aOPL9g4EvJEqPuHD8STZLqoX2clcaPdmB431FCBGi7MAqpfPcolhWEgpIx/dmo+fA3/xIfWY1Go7Lj7Vb0JJRo5t4s3jaHLx5oKT0MnWdBpDYxQvSb7NRB7KV+x8/D4HlLgt8Ldhsmd4IJf9va+DFoS1CpVbiUjCJexRKkezaB0mDEokUh+BQGLBMX+JGTda7U6vz1tqx6QKZjnK1KicEiDJHzETUjd9CtIEUFRo+QPCeIF6Yp3pcFyH/nZcSuviLCsHbmc7Cbd+Uyma1O77HVvcZwXLJNRqFC9ksV3ZtQvn/JL+r/Uv8y/LUDXZ42UBSUwQX8pvFvjPkVz4Y/xqr2CfcLXkNuWb1EvttM91dgwDEtK3ZSmVVJWtUXBNsTD3PwY6LBVc8WqTKKoEzQjsiI2Iev2NL95giuWPHIc2+5oDMug/R/fECbq5+NdxcWDAXTJFVFr/gJkQD82pBrdDMOrccna44/DGk7QIuOr8ZYpxbffsOCwyHKQWT5Y0Z/tXiKQ/YTYmHgNEF
 PDDBu1OE
 muK5PAMaAMvNArFzYpynjsdsL5Ft0miqYf3GpnF7EzBrzgqY0Arr/fltEaAFsmA6+vMoS0854nS/+Hpu3bZLG3GcILegAkvptaXhKj5gENzk8uOZWP8yMoFvLpu+ORIFEUfG2Ph0Gf/lbwdiZnop8fsdaGN94iA9NQKC7OBZLQhr/REtXeX87lGuxMjIuM4842sMlVTKDB8IUWEJZsueXeRdwgIZrFLMBZtzVEA4SKEM4JP1ftueklS4EFlCI1MbmHhp5DxeRhxrylM1IMyv8aNgdIvpKiOqfgTw4YZcH7+KqpPs8lJU3JGyhz/H2SlE1T0TF4uOp7cO1lqGSnF50WfPaXFmxSOZZZBXbcsGI1dpHfbarXXIDknq6MarNNU6m4e6tozJetxia0Nk1bVZHQ1vP4B+UfSXLdm3IC+NuASkoFcUAV0cjrCpjJ+uzQf5WDPKP5S5pFB8F/ydWQnsePtcnow==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 2026-12-30 10:02:40+02:00, Mike Rapoport wrote:
> Hi Pasha,
> 
> > The x86 decompressor clips the end of each memory region to mem_limit
> > but aligns the start before checking whether the region is empty. If
> > the start is close to U64_MAX, ALIGN() can wrap it to zero. Physical
> > KASLR can then select a slot outside the supplied region and overwrite
> > memory that was never available for kernel placement.
> > 
> > Reject an empty range before rounding up the start. Check on every
> > iteration because skipping an overlap can also advance the start past
> > the clipped end. Keep the check after alignment as rounding up can
> > still move an otherwise valid start past the end.
> > 
> > Fixes: bf457be1548e ("x86/kaslr: Drop some redundant checks from __process_mem_region()")
> > Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> > ---
> >  arch/x86/boot/compressed/kaslr.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> 
> This is x86 material.

I will split it into a seaprate series.

-- 
Pasha


