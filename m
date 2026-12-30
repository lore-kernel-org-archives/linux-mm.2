Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0BEAF606A686
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 08:44:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=dEDwwOWK
Received: by kanga.kvack.org (Postfix)
	id B36BE6B05B5; Wed, 30 Dec 2026 03:44:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AE00A6B05B6; Wed, 30 Dec 2026 03:44:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 9F6776B05B7; Wed, 30 Dec 2026 03:44:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 790D36B05B5
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 03:44:24 -0500 (EST)
Received: from smtpin10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DC1C5120A5A
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:44:23 +0000 (UTC)
X-FDA: 85600012806.10.69DFC0B
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf18.hostedemail.com (Postfix) with ESMTP id 284481C0005
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 08:44:22 +0000 (UTC)
Authentication-Results: imf18.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=dEDwwOWK;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798620262;
	b=4QjrCIZaqnqJaSKGNWvYC+LoBorvE7mZiyty0C5/XGiNzwJormYrk7Qgce6gbJx78RAjOk
	xAWSWWm28JY4VJ0N/3wnj8g8XnA5hl1YsAU4uguRVKU6aH9NHKsvBNF2DPBbDL8kWHvnZS
	96HjS1D/5ZjDBA24zukwoTAcDjmivY0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798620262;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=dZMhc1Nc7qFSKda33GiSiGHTBcidZqX+Ez6oGqvbRaE=;
	b=o2MotQ2h1ud1+slDeSeKAqkglEfd4+C9jZMAxIeobCVBFKRrALE+rZLchLijtBjFdF02bs
	dOMBVwB64MqxOXAP7+MVXCtYZlvki936oGqNPnD8yUMIrMiS5Vtqkry/6yrAGBU6HD8Br7
	aWuPO3D9rSCvy4lOZ4kT1ts/YRSjQ1o=
ARC-Authentication-Results: i=1;
	imf18.hostedemail.com;
	dkim=pass header.d=linux-foundation.org header.s=korg header.b=dEDwwOWK;
	dmarc=none;
	spf=pass (imf18.hostedemail.com: domain of akpm@linux-foundation.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=akpm@linux-foundation.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 575E8446A1;
	Wed, 30 Dec 2026 08:44:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE69F1F00936;
	Wed, 30 Dec 2026 08:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1798620261;
	bh=dZMhc1Nc7qFSKda33GiSiGHTBcidZqX+Ez6oGqvbRaE=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=dEDwwOWK0DRkvzYQd4n37o5EInTJkmuWBvAthoxms1ZzIoBleLR6ZUJYGPDlQTxC9
	 78J/LCAq9gchF/7bYONMOzgU6FVFSv44hFu/TA4f6Mr0j1TieuCXaB4DkPHVMg9/5z
	 NndSAcqC0Dszo1d+R8fYPFBTCQE9lnYn4O3mUFgo=
Date: Wed, 30 Dec 2026 00:44:20 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: zhaozhou <zhaozhou@loongson.cn>
Cc: binutils@sourceware.org, xuchenghua@loongson.cn,
 liuzhensong@loongson.cn, lkp@intel.com, hca@linux.ibm.com,
 oe-kbuild-all@lists.linux.dev, david@kernel.org, linux-mm@kvack.org,
 mm-commits@vger.kernel.org, rppt@kernel.org, mengqinggang@loongson.cn,
 xry111@aosc.io
Subject: Re: [akpm-mm:mm-unstable 174/211] WARNING: modpost: vmlinux:
 section mismatch in reference: tc_cls_act_func_proto+0x3c (section: .text)
 -> hung_task_init (section: .init.text)
Message-Id: <20261230004420.d0dcc5e9030ff3a31a723f34@linux-foundation.org>
In-Reply-To: <20261230081318.33173-1-zhaozhou@loongson.cn>
References: <20261215194853.JJ9WajCp-lkp@intel.com>
	<20261215175413.ae14a4603e9e36f62eae2265@linux-foundation.org>
	<20261230081318.33173-1-zhaozhou@loongson.cn>
X-Mailer: Sylpheed 3.8.0beta1 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 284481C0005
X-Stat-Signature: nbmjsz6u3rbye95mcusben3gamh5tjg5
X-Rspam-User:
X-Spam-Status: No, score=-6.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NICE_REPLY_A,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798620262-678613
X-HE-Meta: U2FsdGVkX18VnMNUcx97eU4h0A321es9x/7FjFPDw03pP8Id41hJUQUIdrsI3lSvojmq4QmY4V3E8pD2WcAAN0JBlv2fl/kcIdIGpJTGbMfeOJMjyQ2lynAR1Ra+PiRbqdH64Qm2KjGonZo3wX2Vn2yIbuS4faF8+Mt+w129NvCojrbRnpZh8ArTiVjm2zFcyukiiYS98CFYJGEClHAVnKkOdazNNp+JcKRHVMECa2MaGFwFjwZtPFTDbIGKC8cAsL2amXi8kaWJ63gCxTzhmLJhNq0mdRhy5ac2M18c6BABlLlPKzCCiJoihiDLmxrrpYtz3eWMRGt1kLDY6Lh9/JVtcz9yqNHnU2ZlhzF99HZ7Z5sNcXAKXqPUArGaevrSb5I7e2+tPYpl2Nh9qizXO+gpFNsrHw12evM8ZRVw3tZF3aHzX17rDGIO3uR49RPnEtqdgPjaCdpZPJbxlK2shv18v0aUqr2DmikDPH4UoXLbEwwKjx8HRSYQD1ToP0NerP0uE2jlOj20GrCv/wsfONHdJ370lyNtXJCrvbLPjVgV+2iOhwyw8g0InzoaWibZGBsXkkTbkaN5PJY9camPFnSor8WfEHy33Yg0XdDYLvHBSzxC2H5PHz4yjXw7iAzDuuOsuK301zi71q+ZfU2vISHdzgzz+62GhfkNquV5Td9NvCdvhiYsz2zeeJSdxQeLhRfTyR8qcGz0haajgBK+0yhjpzNnEmhncVJc7fQRbGGtmtDUpvEv0R9KxAMS14uNgQ7ciSXT3r6Uk+i3Dgf9soW18gr8WVTDDJLKVaVJ2nbjpAWhmz2uAupXjdAVbY4fAe2aGuTTACAHN6LxpEmsbE/ItcUlcKmrXkmxWdNI8GYS66wcwCVCG+CKBGih1pcgVQls3AFMWXp4a72Z1qtFw0CtSAfzmjHJamaNGpM8+RIDuBpOCQY8gdCRi17dCRdzJ3Bg3mStcdcCTsK4RNg
 6qGHQW5s
 X3TzcZNbC2j/rviwnQexTrveUhAQ4uelRoYrCT1ulhFUP+W4yY3xQG0ZGjN5SXhKZyeCeUovg8O5LsTnpnRUwaE7zrsj92MOyormpSItbOB/TATnwafVLuxaOx9oGn1sCJUrLsCda1MuckoakfLC2/Dzo5ea5dDvO/9977f5bFw79WRs6WANTmlFIQgpHYYmE34EsjJtfMObPZmMlm00zxoELRlcbhyV+ajg2YTStuyqB6LjE7eRoE7yk0bogNCgXw4MSBvAuF6E2TTwtiPonJASA93+pjdPxNhf6QqZUvXYLWkxqT+o3akCz0RRHPDjfy6FIixMmw50u6wuile8eub+U/e2beBGnTLMCbbARKKaxLj3sLw6D3fJS3zlvMHBOOYbgm2OaYCaNIq8qos5dbREtSkkQDWBT19ZiQdzVFF94/MpWC/CTu5m5KJVHLbWB21f9L7u2ssip0gL5MyuB+VNLxSewX8EDIzILTV+idY7vSQfx1PqFNn14uofn8RfP+moNE9w0Ce6ShjA2GK4KdyLAMHiqPx29HVJvOwgFgq5Tq/lwAyTeF5RONXGZc12Gz+rF
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 30 Dec 2026 16:13:18 +0800 zhaozhou <zhaozhou@loongson.cn> wrote:

> On Tue, 15 Dec 2026 17:54:13 -0800, Andrew Morton wrote:
> > LoongArch GAS keeps a local symbol for each referenced DWARF string.
> 
> Hi Andrew,
> 
> Thanks for the report. I posted a patch to the binutils list to reduce
> the number of local symbols that LoongArch GAS retains:
> 
>   https://sourceware.org/pipermail/binutils/2026-December/153622.html
> 
> I reworked your original patch and extended it to cover eligible
> relocations against local symbols in other non-code sections in
> addition to .debug_str.
> 
> Do you have any feedback or suggestions on this? I look forward to
> your reply.
> 

Who me, heck no ;)  I haven't worked on gas in decades and the only
thing I know about loongarch is that it seems to contain too many "o"s.

Please go ahead and do whatever you think best.

