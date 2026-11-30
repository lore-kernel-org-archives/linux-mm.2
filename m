Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9D60A606A320
	for <linux-mm@archiver.kernel.org>; Mon, 30 Nov 2026 15:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f7wnPZb8
Received: by kanga.kvack.org (Postfix)
	id C5DAD6B05B3; Mon, 30 Nov 2026 10:43:39 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id BE8086B05B6; Mon, 30 Nov 2026 10:43:39 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id AD6DE6B05B7; Mon, 30 Nov 2026 10:43:39 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 892576B05B3
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 10:43:39 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 6700340989
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:43:38 +0000 (UTC)
X-FDA: 85492205316.12.579C76D
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf17.hostedemail.com (Postfix) with ESMTP id 9244C40008
	for <linux-mm@kvack.org>; Mon, 30 Nov 2026 15:43:36 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f7wnPZb8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796053416;
	b=JjD0VoEjyupFkhdHrrABNUpN4tRpUqY38vLQ5REz2XGpB9BKZA8RfJTZzXTlED3FFYXv23
	gwVwMngrJ6aD+hWvZFbRnug2FLNs/fO9wmqVO1Sh7rxXlbLhaZ/xEdmALVSG7p2N+bBtCs
	tQEoLAqxG80i7BUpZlckanVBUSOZgdA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796053416;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sbuWVxbgqVFIKfETMSC6F/YkA6tSsQ6tkmQmez4EUkY=;
	b=zSuSTq98cun1kIkjJ4RFEa65h63Yn4Ht/fZ2FAgP8gQNRbhJ1JjdK0GCWfWpXgQVh6Vj8N
	gYcPAyZQaNEylBtqMOpEYPkOHjYR8tGS/mae5L0FK7PiWSRUy68jR4sXw/iSWIrUrNBkZj
	Mr1PDnlgoFZvffOa3bOro2Ju4Iikiec=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=f7wnPZb8;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf17.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 1BD0460E85;
	Mon, 30 Nov 2026 15:43:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E1BB1F00926;
	Mon, 30 Nov 2026 15:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796053415;
	bh=sbuWVxbgqVFIKfETMSC6F/YkA6tSsQ6tkmQmez4EUkY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=f7wnPZb85MY5QOteW70qqa45+mNK+hkgCOmaBkLa004NOuyYUFr5J8PW/KKg2Eh/9
	 2k2XHW4OIhJx8D4Vgb2l1B/laI6yA6S0u3YMk0Qm06NEOTBtaF0NY77T8PPgazkKEg
	 +hImZqQIejJA+w5PCQtc878fNLkDpmPPgu4fNPVzssDgqWhKPDgTWZMtjaktlBKtJQ
	 5xcgSJ1iUJULx7PwDg7HU2XXUt9poB/jLbsNnH2vVk4b0vLDUftZUjuGH6lGViOEVE
	 I3GdEO3OESSQ6PcbLqxRaoX9bLw/PtH1E4qFrt5u2UXta49IBKx4DDE3CmyPSCK7Cz
	 3N2erCgFY2mEg==
Message-ID: <082acaf2-fbb3-4fd3-bb9a-4df6db745701@kernel.org>
Date: Mon, 30 Nov 2026 16:43:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 6.12.y 0/6] Backport of "mm: limit pagecache folio
 refcount"
To: Pedro Falcato <pfalcato@suse.de>, stable@vger.kernel.org
Cc: linux-mm@kvack.org
References: <20261130132456.391567-1-pfalcato@suse.de>
 <aw170CVKtyqrh2Rz@pedro-suse.tail5790ac.ts.net>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <aw170CVKtyqrh2Rz@pedro-suse.tail5790ac.ts.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Queue-Id: 9244C40008
X-Stat-Signature: kkz9cg6itgdo75ybmfad8b3pe5bywnfm
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam07
X-HE-Tag: 1796053416-396635
X-HE-Meta: U2FsdGVkX1+iwmJz8bgmNQh/+uVqj6rQ9VkJG0PlcY+E2Y39/t/UnKk+/EFDTdiwPssTpC3baWUkeREN81YwzPY5Rr0Kw+EA5egu9NWQ4vAR6FMQwqna1wXb/GBtYWXZJBBDqVDxtF3CMpBEuqyY1jfRas1pwcMFCf1gVbMNheVI8I4MZ/stIxwQ6oDvFFQcLQDNw0OtTQaPWjXUAMBtPtpS5ha//8rrZhMXT680VdxzJ6x28hLsGWIxCftkl5SJrxGa/FTBA85M3oMTpfGDQoYomTFK77XLW0LNSD4y1Zr7tH0teYYvnBru7wlp0xc++YiafpiN88r0BtKmvvpQo5JSxrEXF/fhTB7j6ukMXbCBVEk+9f9/HwYFHwFe2UFJdiDCU5lKroBGyjXP8h3UgZ1XrM2MKMliQpxHkxzKATRLLCRiceE+sNFiB6w0WWiQxq0PWRZPbmQWDS1bOVE2AZAVAm6fJs+/cTInuuM18VRpiiIptzoHDMs7PT76slfteLsyueH5Z/LrJ4GrXSMumeb+ua29y9kjIUebvHVzlWBziC/rV+cn4twR8ZQ55GLWtE6op3Wke6jHSW26HIuaCgz0XfDabOKfjAVb77zFJPqgttEocWnCbARVE4p1GguSSmxzbcCSSU7HWmMvzhIzdbSZ9vz+C98anhm862PW3MnXqUlL1OuN/Tv1MUWGGiHtMHB73Xj9Yc3ppqO5QORrl6HaKhijgqPbB8OSeSmmf2T1MV1z+64x2hIfWOAKDOjjQs5EvrIjSi9pxFaI9TnMOwaPMp0yc3rp0/jjxKS2w1vyEnkhOytOVcMGNEkdIE9OESQ8FKO3hEyNthgy9ENqVpuOJoIXtJdeUW2hV453UpN+YxSduJooLM9HMHnef6W3fZeJufOTdAcdWnC58/aofqfA40wDud1YbAwjDZh5zpxN6BxAfh7LwcoIuHZkdUFRDrqMRkv8ZX0AMY3NjBl
 lSa3ZSRp
 a6p10c4uA9MLSzQY2VHqhy9i5eCJRdMpQR+b6MLfJsvlq5F3eg7/kaiuI7n6h6uzSETPBPCUtTgsOELC3AfulAIFg+t2+ClGfWJBvtapWRYrzMP6TmpMcw084zwhwTYqKX0I6uBXD+r6pK7sDzN0fpNDn5Z15uCA5Q2J/RtLFOshlZ3EIpBcwWlOs4ia7yXMQ4YaSNOWW4dPbrITIfmtQwz1TQ6R75ZgC/WPUvwYnfaPjuQC7B4i4jFFY+8TgZIZTq0H6OHJyEY16K3D2d6p4eSBxNE/f9fGCxxnlablKKkpS6Xobne12ti0LrgVqZAZ59fEc41zSMCLLCiRjA2DvDJrqizJX7zx0THNTI8+JlHRUOfdWF06kqirH/lQEhOnY5T8dJdicsK4AQf2EiFx6/NHUgHLBFBNwYD5mnn2mvYPiPZW1jFjh4i4xDXylY4Z+VP5Dnu4LZbc9tvdcNytpgn262CxRogmG+S/dSQGhKzT+f6NJMjlhIt/ALhiQmGlvZB0+5Ce/gmHIJ5urjNuqitENarowYI9PJios
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/30/26 14:38, Pedro Falcato wrote:
> +CC linux-mm
> 
> Of course I had to mess up when playing with send-email CC supression :)
> Please see https://lore.kernel.org/stable/20261130132456.391567-1-pfalcato@suse.de/
> for the full backports.

Thanks for taking care of these, highly appreciated!

-- 
Cheers,

David

