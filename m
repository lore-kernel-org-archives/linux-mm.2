Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 17AC3606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 13:34:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VuaUdsh7
Received: by kanga.kvack.org (Postfix)
	id E482D6B062B; Wed,  2 Dec 2026 08:34:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DD3176B062C; Wed,  2 Dec 2026 08:34:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C98A06B062E; Wed,  2 Dec 2026 08:34:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 578976B062B
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 08:34:38 -0500 (EST)
Received: from smtpin23.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 9EEFCC0345
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:34:37 +0000 (UTC)
X-FDA: 85499137794.23.1D34874
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id E0E7B16000E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 13:34:35 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VuaUdsh7;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796218476;
	b=6FMOHOgOvmipTWVpXXbmdEgrKrvEW5lCJ+ymh4qTp9kYNpznNGfuneWnK4pPSewKpFSzX0
	lBztw2IlFlbO/HQLwThTsygBTLwamA3n25Lqdt17i/NGMunQhA1TKLwQ1CLQoGGF5INTYr
	+EVe2QWDsjRJVmr//2y4s+A08+y1lJ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796218476;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=LeIx6ZQQ4Pb9u2gaQ+yrK3Ymlz6Y5gfUXQeOTOmlbjc=;
	b=o5yCx200wLJki40gV+FWAkIb0a/7/67x4KnAG29vwpzByqL7wwRu0hhSjI3uEye9m2KUgH
	PMWsQPJnnZeMKa4U1kFfZ7J92Eb1/JsRyQXMs2xfcU2s9LsAufFwepQMJ8H/K6qpMy6aSR
	kDLCrkI5/83UQpGkszLrZE1w3udmMMM=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=VuaUdsh7;
	spf=pass (imf08.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6A4CB609EA;
	Wed,  2 Dec 2026 13:34:35 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EA711F00896;
	Wed,  2 Dec 2026 13:34:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796218475;
	bh=LeIx6ZQQ4Pb9u2gaQ+yrK3Ymlz6Y5gfUXQeOTOmlbjc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=VuaUdsh7ZSw4S6jLowYA5Ru1QSnsgERzV7XAVGv6dlhhLz/QMNgl7yXVEFw8QGsCH
	 UtW5ZfUx1N0fY+9JaIGG4WodzlO3wSpMawxuyXF4tfpcMYC6zTbXR5b36g5I7e7Tq6
	 R8+MxHg12ckQq97TNvZ0Q2R304lJQUNPf+dDwaC+a/Kcsu3NyB0eDkBOXz6ZI7pZ1u
	 4oNNkHCiIIhtQd1A/JJeME6nAl+hFpk7eZB+6zB4SkQT74L1BGyFTi0HgCFNvETgd6
	 C6u4gn9Yp0p9QgEeRh1/LfNFlkWb2jQzqvapNf7atkwoer/1oJRy6OmeOUdt5tzRPH
	 alSI3Hm6o91OA==
Message-ID: <6fccf0ce-e686-44e1-955d-965c53d32b4c@kernel.org>
Date: Wed, 2 Dec 2026 14:34:26 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/huge_memory: check VMA end bounds in insert_pmd() and
 insert_pud()
To: Elkin Cruz <elkin@google.com>
Cc: Zi Yan <ziy@nvidia.com>, Andrew Morton <akpm@linux-foundation.org>,
 Baolin Wang <baolin.wang@linux.alibaba.com>,
 "Liam R. Howlett" <liam@infradead.org>, Nico Pache <nico.pache@linux.dev>,
 Ryan Roberts <ryan.roberts@arm.com>, Dev Jain <dev.jain@arm.com>,
 Barry Song <baohua@kernel.org>, Lance Yang <lance.yang@linux.dev>,
 Usama Arif <usama.arif@linux.dev>, Kiryl Shutsemau <kas@kernel.org>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, llvm@lists.linux.dev,
 irogers@google.com, stable@vger.kernel.org
References: <20261125221911.1425213-1-elkin@google.com>
 <6afabd96-1888-43d2-9ccb-73ca6702a004@kernel.org>
 <CAC_6YktVNFdtDLsNHgPEy-8_2YfZ42mUsuXJ6OKkm=T7zFnxHg@mail.gmail.com>
 <53788190-634b-4766-99ea-92f1b54c0964@kernel.org>
 <CAC_6Yku6CwKcKVzCskXKVtbzLf1nA8-f+OFZEobyBAriugfa9g@mail.gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <CAC_6Yku6CwKcKVzCskXKVtbzLf1nA8-f+OFZEobyBAriugfa9g@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Server: rspam11
X-Rspamd-Queue-Id: E0E7B16000E
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: gi6d85dcorj3gn4wenxfkyupppibfsca
X-HE-Tag: 1796218475-95868
X-HE-Meta: U2FsdGVkX198MD8gpaYhtrZwaRTw7WhvCTezTySkjEBKcEQxEEFjs7GRkgHRGfi8RNLmCQJhSzKWjDZmryBC1XVZbR/vy3Q/CvpU3dYw+89vZGDhbjk9bf+6NI0/EDPkzkO0OZ0YS9sMA8hSW9EYWwsdPWBuZ9k7Pw25hwkVA9AriXMjRMAqtKr18KMFWLQnm2uxgipfW6IeZa2rWMgdPSJUiGs6LU6ynO/l2BxGpiZ4LwYAz8WNxb7/KonEfwPhjfOUp4HHjO6Y61sm4CfjCj1oLs/0D7+vH7n99oj5l6vlJNB/jChabDL/N+5iJJn2yl8UmUafrEGwYXH8cjQ0WGfoM7x2wiwLFz2dwzw8ObWi+Yr8mT0iAMJgU/Yh5cXfc8UGn0c9Zdo+Vk/yAnct2rU/P/nyjZesgzBXYMlkdawZAJvpEZV1GbrDFLs2qgprmk1VtMXjCuk1zKrQPSlUQzGG+awurzLUUtnPbVq5LiMxb8oNNbsVrQIeilSrtxtNvaSH1hUf7RdOoqKdAyVx4dNByTt2nmH2y/3w90AKKSbjg5tDrYUse+rKPfKZ4JxjHR2z5Owgp2NckU69d+s8hTWQ/ykiJaZwfjaCGv539VNl+/vnF5hfqaeeyKFu6VqLpvf2GqHpKG9ROS2EcKCXD+P2IaeYX2xsyTBnKZtPh3FsWjrF8NvwUl97MC9hXDcRhWQ6wzXrvmWcNUOb6PxLEMxkhXl3+38NIbWsMy5SBVcXcs06kDE0YlSpB/z+JE4JZy3rdWEthw9oQ0UWl7Fh9Y3W885sK9lkMZ2cdUkSSwF244hF8v+ozKK9gxHTjzjjHddkvc171UcPKgHd9XFkssbbown9ngvRWeXBRER8tf+GIAs2KtpMFHvIE6HTS4vgIadureyWPsr3FGkxjTsedFa2Qdq/F4AO5IGMy4pq8IVJr5C9mocvjgWyzVY7x1GOdn2Or6hl9njtitj2xDy
 AbBsil9B
 EO2GAreS1sysBuT7zIQoZgGYwFtxwXviQI2gGMNTVuPW94ZXyXSv+D5bnG3rTspZ/Ys0jCBpNPGUbYd+5BpKwYK3jZTDwHiSw9owWVJS1E0rFFjWHxmG9ZFfFc1vLYDfbqyOD6zUOBpUr0psGtZGHnnF8+S7nNI8nCtzbIwDlmlVCluHKOVtFd6vog8s1c34ItPq/kfkouFkVU7Fqcbm8Upm7hh5GF5rASETiWdYhsaRlryTtin2rmIRE4yyPZGCrfCZ4sXM60G5Q3dyrTxljdqq5ksGgfoMuysbXdPkUBvp1VuXE5xqS9A1j+0o1pcJRCR8rvqrVGVcyz5IQbIlp6iVqieWgIRY8pZyutTtUE/pYaWNLl/6/KEl/Bvm+IdZUIOk3PXbLbaNXAVwjevwTu/OYSkuQ8C9ugxnfN9m2RMpYwYRsoGqFFOzMzs///M+wf7S8pa+pWLjoTcNE53qAUsfvtQVJ+RK/moMwB/REjdpnPkGl/YOPVaPl1Cx5APl+iCEPmwJCnrGyYZJI9taWjQdnCMZSPP18ZyChKjR9RU0fd70DGHq7Py6UXy2Gjmmt/TuDZ/Kibo2WNpA=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/26 02:52, Elkin Cruz wrote:
> On Thu, Nov 26, 2026 at 3:23 AM David Hildenbrand (Arm)
> <david@kernel.org> wrote:
>> For the code here, couldn't we do something like
>>
>>         if (addr < vma->vm_start ||
>>             addr + HPAGE_PMD_SIZE >= vma->vm_end )
>>
>> ... not sure if we'd have to care about overflows.
> 
> Sorry for the belated reply.
> 
> I have checked with help of an AI agent and they argue that
> vma->vm_end is exclusive
> (addr + HPAGE_PMD_SIZE == vma->vm_end). Thus ">= would reject the
> last PMD/PUD of every aligned VMA with VM_FAULT_SIGBUS", so it has
> to be >.
> 
> I can send a new v2 if you want with:
> 
>         if (addr < vma->vm_start ||
>             addr + HPAGE_PMD_SIZE > vma->vm_end )

Yeah that's what I meant.

-- 
Cheers,

David

