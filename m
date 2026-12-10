Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7AC07606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 12:03:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W1nrTe6f
Received: by kanga.kvack.org (Postfix)
	id 8CEAC6B07DE; Thu, 10 Dec 2026 07:03:31 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 857A66B07DF; Thu, 10 Dec 2026 07:03:31 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 745F36B07E0; Thu, 10 Dec 2026 07:03:31 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 541ED6B07DE
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 07:03:31 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D6AD3406AB
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:03:30 +0000 (UTC)
X-FDA: 85527938580.12.8E6A767
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf29.hostedemail.com (Postfix) with ESMTP id 0B8CF120020
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 12:03:28 +0000 (UTC)
Authentication-Results: imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W1nrTe6f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796904209;
	b=Y26+Bss5SO/CvK15fGcSN1yaHMuKIjdmzikMzVsuEtfUB0SL+C3exZ8QfholJ1YQwk/r0g
	hoB3/V0AITu6LmfbJLdgkrDBwfAb6B/9yiVX2WsKvgZf1PKHtezQ0iWX1XygwxVnzJolkY
	/Hm00Iy3kPjfQ8VkU8tTk14xwRXajaQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796904209;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=r8WTQ+iVEsl17Oge3hTBrUIRkU7Kl9ajj2vf+DoDEHc=;
	b=dUUh2qFXBwNBwsVL5Ef++QYGdVcqj7eRq1r58t6safgOVMx0/Wmd4NF35l7eee6vWhyNxw
	yq3DEKGWuSgMuTFWCC0Lwv9iTUveSwknb/Pc39bA+c9rnq5J6HNpe8/WhynTG1Kizs6jcM
	XMri0PcO63O72ai3ESKwSQ8XoXN9V5Q=
ARC-Authentication-Results: i=1;
	imf29.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=W1nrTe6f;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf29.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7DA146184B;
	Thu, 10 Dec 2026 12:03:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 089241F0092B;
	Thu, 10 Dec 2026 12:03:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796904208;
	bh=r8WTQ+iVEsl17Oge3hTBrUIRkU7Kl9ajj2vf+DoDEHc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=W1nrTe6fOeLEPgKPEq05lPHFBaFCjikKAhRJR/4RcGa8EpoFYRlkE0A9phZBodKxC
	 Zx6VFgDC2HrgrRXM34bAkqKKbOfIJ67UVoi9ww7ktnkZl47gfGsmgwibQaEiogtXc9
	 +6tR4KHpqSDmUG+UUCySwqD0616gI4zknnW0aZcHl1RskOB7N8DSdPSBqjYUq4BFac
	 mWV8ftiVgw1hcciEcTW1HxuqpxW+0YGspAIIVINaU9bP+P/vAlzKEAryBXsKAYnLrR
	 nA5bojYXDyIk/AHPD/SFcg5lj2wbd/Vy6ToM8FoiUsPG3AqNFAi0g1QVoYz3XbFyuK
	 tGhtYmJopn8Ug==
Message-ID: <254b6f96-f90c-40f9-80dc-76eb0557e739@kernel.org>
Date: Thu, 10 Dec 2026 13:03:22 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/mempolicy: use the untagged address for the home node
 VMA walk
To: "Gregory Price (Meta)" <gourry@gourry.net>,
 Hungyu Lin <dennylin0707@gmail.com>
Cc: akpm@linux-foundation.org, ziy@nvidia.com, ying.huang@linux.alibaba.com,
 rakie.kim@sk.com, joshua.hahnjy@gmail.com, Liam.Howlett@oracle.com,
 willy@infradead.org, linux-mm@kvack.org
References: <20261209221723.84723-1-dennylin0707@gmail.com>
 <179686045560.3270528.6045977613635388495.b4-reply@b4>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <179686045560.3270528.6045977613635388495.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam11
X-Rspam-User:
X-Stat-Signature: 31bdb9qknfud48iatr7yxn1n4ekw3bh1
X-Spam-Status: No, score=-13.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Queue-Id: 0B8CF120020
X-HE-Tag: 1796904208-301268
X-HE-Meta: U2FsdGVkX1/9oo383SGSv4kbHQeNnW7w23jj0yj07B941bXFpBZRdlZoJw/phebMzHC65SitpPZqQKLCmz63zyh59hBjHvfykeDWD0sD5QNDM7QJPFO3zcdRqX3yH0Q7Vhnjmq5YwUTFjleRmq6GahaSnjgF0qKvpo6FWcWIZAvJamyJC5kBaSW62Jt1Gq1o/VAEgWiwGZZfOy0PrYNaNu/7mdwtL1jaBNssUioijLlxSDr4LA10k1FDeORTuISRHv1nVL/7tllFRt+ZwWCljocdKAUDKL6u4bnZHraz4Re9fab2iC1y+EemTVSJSqb1zaYBt/tSetbjLFwkYOPosZQT+/2ja8ZCAKIK+pX8Y9OnZIjyypjjlMf4u1B2ZzmQa9dG6f+NgUSwIOJqKKjPl4oFPctZ0kAHHBX1iDwUbmFHfsMQsZpQAmwHFszzjiBIdIXrgWp0PnDMo0cXHKKnM9KMuKoSAjtuPquLSdJ2p+10zjrvx976AE8WcmzVtgYB2Zq1gan8akoq1TxZU51wHfsYXGM7uIES59DgQv357978MT/hMDafZ3cNNW0YWlypr1zlBEfQ707u9HLRNoCv3FKTZaRcFUj/83lRhwlsQm4ZumD7qPTaJNubUtn0xqXsgHWpMGsGbsQ91RIRydwJ+b+mzlSU0FjmZShx82Z/gudYxnL/eSiJsIDua6LgJdUZmBGLmgQukCrLe/4VDzEA73g2/ZtTF1N3/SHUelDtcMQPYmQrghP81ngauh4OdJL+4S1IhXvoPVvY5mdlH3YDNkq3nz4USqsiRrxPCGS420Eyqmth5WL8yjYxhWYY4OFNCp/lHH31HuA5L+G2XJoVIXe/Jodo4RT6pfNRNe/dV0sOsrMDw9ZCk1nfaN9xm0f7iN9XnhUee46BIhaf5KMlQC9qrJMJNiCvohazFoeCnUiW6T+VqAI/RQmts55wtvXJRhWawgI0J/vkAk6smH6
 8OOIz6ff
 JpM1acmfljQxTQGoTpExpwC6I1TVzxVl33AdtSBjkenAQDi/zni0haw+793Q5sDLUgJtefObTbocVvW1wWVvYP+7G47rt4RRE88jb4YdfTXACjDvU9wMVl8cuJByyE2n1Umg0wg+5PCPWL7d57xs4G0n/Vr3K/OXRwDGM8uxZZVNIRhE1QAyJr8ceOVIGLEtFFWThNJK4c0KI/uETAdxMapH/bv8CYI4ZbG1ctPD96At5u3ML7arC/VShC9vT24wkFbwRXKVZvAmyycxi38HF9uDRga5iklrsgSdjotbn09A8EIAlOOy/xSWMJTC8dH+b2JdRIRmomwoFKkaco+q1VdZsp7zhPdyNcYM4J0m2WfDftkHYsSR8sWNEReiFXyiMLGApV0Vm7ncuer1U2BpFgqWVWX8Vu7b4V/XF8Ncw8MeCFREWq6bYezDPabpbNnf71lw7fKiI/GrKSVtUxIea3P4+iBzjhwSe3tM2Vn+LB/VGRfpqD408iQStxgQBO0KGYCk8C9JgmvoYjL3Xh1LwO8z8jzXsNB48htSu3puKJ5GWh+rvsA/Nsf4zJB1GJ6IpAJOLq0kdRK/RH2IIg0jt0iC9cy9l7En1oOVfp0dXud1IrwI7iZBZ/zJOVrfcflTQOP0KP9RnmINHFA0gZyj7/q8vagUN76PN0Rh0TZqzQUlIJslD6OUILaPBM4TQknQnRuv+
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 00:54, Gregory Price (Meta) wrote:
> On 2026-12-09 22:17 +0000, Hungyu Lin wrote:
>> set_mempolicy_home_node() sets up its VMA iterator with VMA_ITERATOR()
>> before start is passed through untagged_addr(). A valid tagged address
>> therefore starts the walk above every VMA, no VMA in the range is found,
>> and the call fails with -ENOENT, while mbind() accepts the same pointer
>> for the same range.
>>
>> The tagged address ABI permits these pointers, and the alignment check
>> and the end of the range already use the untagged address. Initialize
>> the iterator with the untagged address under the mmap write lock, as
>> do_mbind() does.
>>
>> Fixes: 66850be55e8e ("mm/mempolicy: use vma iterator & maple state instead of vma linked list")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> 
> not sure how stable worthy this is, but eh
> 
> Acked-by: Gregory Price (Meta) <gourry@gourry.net>

Let's keep stable, seems easy to fix+backport.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

