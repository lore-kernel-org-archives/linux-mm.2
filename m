Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B5E07606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 16:54:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5RoZXIi
Received: by kanga.kvack.org (Postfix)
	id A37846B062E; Wed,  2 Dec 2026 11:54:18 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id A0FAE6B065D; Wed,  2 Dec 2026 11:54:18 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8D7CA6B065F; Wed,  2 Dec 2026 11:54:18 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 580BE6B062E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 11:54:18 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D39911C375A
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:54:17 +0000 (UTC)
X-FDA: 85499640954.07.DDAF1AD
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 04290C000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 16:54:15 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O5RoZXIi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796230456;
	b=ju8wmjI2fp9PnLG3TUNIexRMcXGMpix4xf6aGC4uv55SLhssrG9Aa3/0At04aG5+I/uqVG
	vQKfQtQHvIpnZ7NXCCoXXjx2RAR2UPkUnP9ZxZ29N+dYfUICY7Ywj3X5alK74PXTBrDF7m
	buf44yjLj4F7fooMUetDVMsWmON+T/o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796230456;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=8DZsj6vKfUgm3RLlj3AJZnYLvsCWOaHSMm3qOPa8U4E=;
	b=JUn5mS5aLy+s7/aAtQXqZmpmu8ei/0nYVlYBijr1kcShKlJhkwEQwYNSWXmafTQ1UMivzL
	VqbV1Ul3XdUny3+UKw+R8zRJ2YY71tCeY+2hrvmVHHlaRul5aCyTCX3Q7MizDv0zxlayl7
	UC1gurDw8tTcfB4vkzH7knOlSEjQ6CY=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=O5RoZXIi;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 447AD408C2;
	Wed,  2 Dec 2026 16:54:15 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0F1C1F00893;
	Wed,  2 Dec 2026 16:54:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796230455;
	bh=8DZsj6vKfUgm3RLlj3AJZnYLvsCWOaHSMm3qOPa8U4E=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=O5RoZXIiTjfG/LAvABugkDlv0JGaKLaLSHEUoc33coOmwu0k2reBJdrYLBaEK/oIz
	 supTnkMWo+ALYKAYa7c9CtXaac9dzBqGO6sRf5fWSK0ujyYetVVbi0qLRC4t0CgeIq
	 SFAPvdqKfjAYydlkM73ytqLFs5mLUiOeIlx0J0R/AMMGyjI48O/if1WZLy0RKIDxlS
	 ivE0TcaVRRbqIziwR0rKC7uphI1lNLvS+xO2rZapPLJ3R+9qUf8h8C8pOeNYJXYRRf
	 HGMyljwNNWMm17ubVUlagQ8ULcsUI+hk764w/LBWVifB/3aDc2zv0W2uNaWbwmOQzI
	 OWDL4y7k3jPdg==
Message-ID: <10fdd97b-663a-4791-8658-02389eeba862@kernel.org>
Date: Wed, 2 Dec 2026 17:54:10 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/fake-numa: fix leak of the distance table copy on
 errors
To: Mike Rapoport <rppt@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org,
 linux-mm@kvack.org, Sashiko <sashiko-bot@kernel.org>
References: <20261202164612.1573222-1-rppt@kernel.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 xsFNBFXLn5EBEAC+zYvAFJxCBY9Tr1xZgcESmxVNI/0ffzE/ZQOiHJl6mGkmA1R7/uUpiCjJ
 dBrn+lhhOYjjNefFQou6478faXE6o2AhmebqT4KiQoUQFV4R7y1KMEKoSyy8hQaK1umALTdL
 QZLQMzNE74ap+GDK0wnacPQFpcG1AE9RMq3aeErY5tujekBS32jfC/7AnH7I0v1v1TbbK3Gp
 XNeiN4QroO+5qaSr0ID2sz5jtBLRb15RMre27E1ImpaIv2Jw8NJgW0k/D1RyKCwaTsgRdwuK
 Kx/Y91XuSBdz0uOyU/S8kM1+ag0wvsGlpBVxRR/xw/E8M7TEwuCZQArqqTCmkG6HGcXFT0V9
 PXFNNgV5jXMQRwU0O/ztJIQqsE5LsUomE//bLwzj9IVsaQpKDqW6TAPjcdBDPLHvriq7kGjt
 WhVhdl0qEYB8lkBEU7V2Yb+SYhmhpDrti9Fq1EsmhiHSkxJcGREoMK/63r9WLZYI3+4W2rAc
 UucZa4OT27U5ZISjNg3Ev0rxU5UH2/pT4wJCfxwocmqaRr6UYmrtZmND89X0KigoFD/XSeVv
 jwBRNjPAubK9/k5NoRrYqztM9W6sJqrH8+UWZ1Idd/DdmogJh0gNC0+N42Za9yBRURfIdKSb
 B3JfpUqcWwE7vUaYrHG1nw54pLUoPG6sAA7Mehl3nd4pZUALHwARAQABzS5EYXZpZCBIaWxk
 ZW5icmFuZCAoQ3VycmVudCkgPGRhdmlkQGtlcm5lbC5vcmc+wsGQBBMBCAA6AhsDBQkmWAik
 AgsJBBUKCQgCFgICHgUCF4AWIQQb2cqtc1xMOkYN/MpN3hD3AP+DWgUCaYJt/AIZAQAKCRBN
 3hD3AP+DWriiD/9BLGEKG+N8L2AXhikJg6YmXom9ytRwPqDgpHpVg2xdhopoWdMRXjzOrIKD
 g4LSnFaKneQD0hZhoArEeamG5tyo32xoRsPwkbpIzL0OKSZ8G6mVbFGpjmyDLQCAxteXCLXz
 ZI0VbsuJKelYnKcXWOIndOrNRvE5eoOfTt2XfBnAapxMYY2IsV+qaUXlO63GgfIOg8RBaj7x
 3NxkI3rV0SHhI4GU9K6jCvGghxeS1QX6L/XI9mfAYaIwGy5B68kF26piAVYv/QZDEVIpo3t7
 /fjSpxKT8plJH6rhhR0epy8dWRHk3qT5tk2P85twasdloWtkMZ7FsCJRKWscm1BLpsDn6EQ4
 jeMHECiY9kGKKi8dQpv3FRyo2QApZ49NNDbwcR0ZndK0XFo15iH708H5Qja/8TuXCwnPWAcJ
 DQoNIDFyaxe26Rx3ZwUkRALa3iPcVjE0//TrQ4KnFf+lMBSrS33xDDBfevW9+Dk6IISmDH1R
 HFq2jpkN+FX/PE8eVhV68B2DsAPZ5rUwyCKUXPTJ/irrCCmAAb5Jpv11S7hUSpqtM/6oVESC
 3z/7CzrVtRODzLtNgV4r5EI+wAv/3PgJLlMwgJM90Fb3CB2IgbxhjvmB1WNdvXACVydx55V7
 LPPKodSTF29rlnQAf9HLgCphuuSrrPn5VQDaYZl4N/7zc2wcWM7BTQRVy5+RARAA59fefSDR
 9nMGCb9LbMX+TFAoIQo/wgP5XPyzLYakO+94GrgfZjfhdaxPXMsl2+o8jhp/hlIzG56taNdt
 VZtPp3ih1AgbR8rHgXw1xwOpuAd5lE1qNd54ndHuADO9a9A0vPimIes78Hi1/yy+ZEEvRkHk
 /kDa6F3AtTc1m4rbbOk2fiKzzsE9YXweFjQvl9p+AMw6qd/iC4lUk9g0+FQXNdRs+o4o6Qvy
 iOQJfGQ4UcBuOy1IrkJrd8qq5jet1fcM2j4QvsW8CLDWZS1L7kZ5gT5EycMKxUWb8LuRjxzZ
 3QY1aQH2kkzn6acigU3HLtgFyV1gBNV44ehjgvJpRY2cC8VhanTx0dZ9mj1YKIky5N+C0f21
 zvntBqcxV0+3p8MrxRRcgEtDZNav+xAoT3G0W4SahAaUTWXpsZoOecwtxi74CyneQNPTDjNg
 azHmvpdBVEfj7k3p4dmJp5i0U66Onmf6mMFpArvBRSMOKU9DlAzMi4IvhiNWjKVaIE2Se9BY
 FdKVAJaZq85P2y20ZBd08ILnKcj7XKZkLU5FkoA0udEBvQ0f9QLNyyy3DZMCQWcwRuj1m73D
 sq8DEFBdZ5eEkj1dCyx+t/ga6x2rHyc8Sl86oK1tvAkwBNsfKou3v+jP/l14a7DGBvrmlYjO
 59o3t6inu6H7pt7OL6u6BQj7DoMAEQEAAcLBfAQYAQgAJgIbDBYhBBvZyq1zXEw6Rg38yk3e
 EPcA/4NaBQJonNqrBQkmWAihAAoJEE3eEPcA/4NaKtMQALAJ8PzprBEXbXcEXwDKQu+P/vts
 IfUb1UNMfMV76BicGa5NCZnJNQASDP/+bFg6O3gx5NbhHHPeaWz/VxlOmYHokHodOvtL0WCC
 8A5PEP8tOk6029Z+J+xUcMrJClNVFpzVvOpb1lCbhjwAV465Hy+NUSbbUiRxdzNQtLtgZzOV
 Zw7jxUCs4UUZLQTCuBpFgb15bBxYZ/BL9MbzxPxvfUQIPbnzQMcqtpUs21CMK2PdfCh5c4gS
 sDci6D5/ZIBw94UQWmGpM/O1ilGXde2ZzzGYl64glmccD8e87OnEgKnH3FbnJnT4iJchtSvx
 yJNi1+t0+qDti4m88+/9IuPqCKb6Stl+s2dnLtJNrjXBGJtsQG/sRpqsJz5x1/2nPJSRMsx9
 5YfqbdrJSOFXDzZ8/r82HgQEtUvlSXNaXCa95ez0UkOG7+bDm2b3s0XahBQeLVCH0mw3RAQg
 r7xDAYKIrAwfHHmMTnBQDPJwVqxJjVNr7yBic4yfzVWGCGNE4DnOW0vcIeoyhy9vnIa3w1uZ
 3iyY2Nsd7JxfKu1PRhCGwXzRw5TlfEsoRI7V9A8isUCoqE2Dzh3FvYHVeX4Us+bRL/oqareJ
 CIFqgYMyvHj7Q06kTKmauOe4Nf0l0qEkIuIzfoLJ3qr5UyXc2hLtWyT9Ir+lYlX9efqh7mOY
 qIws/H2t
In-Reply-To: <20261202164612.1573222-1-rppt@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: srbsa58qdcujdje1iwx8jrgoznp9mwja
X-Rspamd-Queue-Id: 04290C000E
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796230455-413142
X-HE-Meta: U2FsdGVkX18iZxO24H+3170LPIjl8ohXxt33ScRuE4i7e2R0NYLEkHtZJTv+usQSz37WXr53X9TpESkBgWwTHdIa7HBxSwUgn/XXeJjfWSukeqC6IrSl+M6U56RtelefpktTHsCZifHS+szTzHxt24kLvDH9kUD0pIpq0sT/csa3lZbrbZPF+BJi97vo0Vihd9eDKFqbj8eisuJI+9A5XcjaXF6qNzf6fVI7KI2QIHm1ilIT4iBgRK3RzxMLjkOBRVW58QCS5bPXxsN3Wqedv3NzlLr+TVWHeBbDM0TfGUXOyTLC0vaM7RWflx8ZqwFI6k7+EoxeTy4EHmIzDwcMtg8miAYgzyKtoDDkIHQqfRQAOZIROS6WLXOKRpEt3o+Vp06XI/NlI2mq4dl+Zezx2W61gcRMqpLycPP8LXTnvdc4L2tvM+94yEpLyRxrQ3LJGTHobEPIO4HaZXCg+he+lfiYOaI07Jjpw04cInmh3zJMutulTMa0Q9crVAeCU33wclurw58jZlEVzB8oAu+rjGoHoZqsUElDcE7v/z59/agh3CMv6+RTc5xTQpUeF/WaekBaElwR/QnjRoV0J9wU20RhQWe/WloVyZ2yx2raILEOalixVcn1Pe2i1gyl3gInG3ksmnb9lkUUfrzOAVP9bB9G/r1xp9SfUdkgkSS4KpG7LW5gzsrNV8/81cW2H9U5fEqEgHC7BrVqZWiWnPYj8ikN0Aos4jSRXEzLwtQFQvS4L6m9/Ev0Y1aq/y8yAtk7WPJ4fqw/oCVvjWTJTU80E5kI7+jzl/6tfHDCG1V2IPzSNSPulpT54ZxkfLIhF3qTmXhCjuo8x1WgWFIg2o4PKX3mA8D2cuZG0bNvtGblCle7//MgNxFCTsb6kcoHdSMAyK0SuSR1NYe9m5dFRPNMTWiHjLe1UQXdxRY57fS6YkhxHAFNCRwovD0tKcyJRhRWuWfSmoyPc4T5AgeoP6/
 7FVo7GSq
 CrVnKhKlZzJ07ufSg2DO42gjW4yzlnJCMbQPaXnrUbDuc/VPV2+ASRu8dptiqK+huDF78mHTbogJVPeeLxcA7Pw0Fa/GMjfNqWq73CGHrho4cdyh4bqwj/oLywupZKqp7hC87Bg7Sr9bPNC5Ahq2lba+Sr8bx2lFqS1p+JXiz60de3iZHsjn4XRP7QKeRwIILZ1DcQ3Lfqp+3v6jQ0ERIXJSrgkhe4BUlex5XX0aa4MGNAciQ2KQexzJegILbQomlRid5axDtAMEVNCC842IYnLdTxzpUBfe1lZkmcsbmL4hAO5AXtkE+kdtfsmM/pIBiihIP+M6q1CnPxELU7tzBka+dkuV9yz+z4TdWBLjMY6HVAKGTKYvoQVMkArVn0Sko/YgxG7MFy2ZwWKIVsZMjQsCP952LhvRw8npBDdZLSO376MbgJkRLTvIDU8+MqxEoShAzAoIeSEsND1rzK9OFkxSpjV2LvdgwTeYLBtycc4WzEbZDMIW9wC3xCoz1XaMeDP6s7n3bc0fJeypQkBe9BRLNTZUawyKP/Vl9bxVlKogfwLRYIJzjS/CriThPRd+Qup6O
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 17:46, Mike Rapoport wrote:
> From: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
> 
> numa_emulation() copies the physical distance table before calling
> fix_pxm_node_maps(), but if fix_pxm_node_maps() fails, the copy is never
> freed.
> 
> This only happens with numa=fake= setups that fix_pxm_node_maps() already
> warns about, and leaks a single page on systems with up to 64 nodes.
> 
> Free the copy at no_emu. memblock_free() ignores NULL, so this is safe for
> the errors that happen before the table is copied.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/bug/linux-96a473a0-2815-4091-910e-970513fa6467
> Fixes: 63db8170bf34 ("mm/fake-numa: allow later numa node hotplug")
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

