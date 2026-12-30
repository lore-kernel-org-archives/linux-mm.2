Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D89F9606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 30 Dec 2026 20:00:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i88SvyHM
Received: by kanga.kvack.org (Postfix)
	id E0CB76B05C2; Wed, 30 Dec 2026 15:00:47 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DE41B6B05C5; Wed, 30 Dec 2026 15:00:47 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D01746B05C6; Wed, 30 Dec 2026 15:00:47 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id A23A96B05C2
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 15:00:47 -0500 (EST)
Received: from smtpin11.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 19A5D1A015C
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:00:47 +0000 (UTC)
X-FDA: 85601717334.11.619F240
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf10.hostedemail.com (Postfix) with ESMTP id 417D5C0006
	for <linux-mm@kvack.org>; Wed, 30 Dec 2026 20:00:45 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i88SvyHM;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798660845;
	b=MFhzDsnnozUr9mdorGpouB0s1NrDwqMx9mC+Il1yXIkyz2nImIAQvkhK+Zt67YD9fB08lK
	TR46cJpC5uvPKOHQnm4Hrq1XorAhsPqX2Qs2KTZK1h4WJIZhhzKWH7GAe9mlAS2uoW7dS7
	inQKgyUyFJ2jxsXt69eomayOPR+t0Xw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798660845;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=UlJXktq9SDy4bSD5qQ6sOFYWxowXwLImlhgkpKsviao=;
	b=tzV0+L1e8Ae0epxyXHs4AyXLpXrJjesYoJ3q6Ye0H/Updij8LmTLZavjipeca1s9+0nfOU
	qYGdCgwFMeSwXTW85IgVag9cAwPQxrGAsTW0n+FFM4GVV+KpJkHlU3pDm8WRJ7jGhvA0Qk
	qgNraJ3vByXmuUjzHCxQ07uGPDWewfo=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=i88SvyHM;
	spf=pass (imf10.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8D62D402AA;
	Wed, 30 Dec 2026 20:00:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85EAD1F000DA;
	Wed, 30 Dec 2026 20:00:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798660844;
	bh=UlJXktq9SDy4bSD5qQ6sOFYWxowXwLImlhgkpKsviao=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=i88SvyHMrhqpTOZroxTnWyZUqEQGFUlm4Z0Zm4mmQidC4sa2kv5XPBj0ZyFOw96JJ
	 3Jytd3vN+iaG9OZkVbqF0eCnhade7zruGj2XZOR3qBr1/YtnzWc7FXPyBIqZ/Dlva8
	 m7Bvr7PZ06LBtBJZdFR3Pbtggv6zpaHdh0UR8sWUOJB/IAG8tKnd4EOUkoxKBGLrkh
	 62/90ypwAqvup4nA0ISUe4vGNkTWxnULwSc/iQjZuMLS9dQvQwjMsl9QfHnBW0cMgp
	 sC3CT126ivbkKZP3vSkDfiOp87rMr7pMy8TU3F8pzA/d9DpXV0vlx7j770xu6RrNA3
	 quUDoJc76C6sg==
Message-ID: <571b5350-2371-4514-a3c6-a280bf330964@kernel.org>
Date: Wed, 30 Dec 2026 21:00:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] mm: page_reporting: report pending pages when
 isolation fails
To: Xavier Xia <xavier.qyxia@gmail.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Vlastimil Babka <vbabka@kernel.org>, Johannes Weiner <hannes@cmpxchg.org>
Cc: linux-mm@kvack.org, Alexander Duyck <alexander.h.duyck@linux.intel.com>,
 Mel Gorman <mgorman@techsingularity.net>,
 "Michael S . Tsirkin" <mst@redhat.com>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>
References: <20261230154405.3950339-1-xavier.qyxia@gmail.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261230154405.3950339-1-xavier.qyxia@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 417D5C0006
X-Stat-Signature: 5f5cwq7jr89keq4s1q1o8r6zdfkqk97t
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798660845-247063
X-HE-Meta: U2FsdGVkX19yvfn9VjXHhnKpOnnn2hwbmytoqCCytrx4VRyiWjccaAeh9D4l/D+jKRCaijW6R6VdB3c0yyNQmZ3h66TzjZQjCIZInT4T/AKdihxewUvrHr/y873zdgaIK821MVFRP3kYd/GSVqBJ+lCDVGH2jM3OUoCVLcd5bxKZlByCt/2muvn8d5RBBYVndVUQ5Mc4gJpsGjzS2k5aWIwTZKn9wLhel8xDpwEvPCb66rQa9htZgRpC/vErOXDGduFo7ganw+yckH9ctbaJpCCnEPJIfa66n5aayI3S/NqKjoHdOiJ/l3CCTHQLglAka4vGWARnuVuzOU6X7V3QV+sooWeRrcmqG5dFx8o9I0oXCjIKisXdGy3SpoFaR0mkuxXPG905goGUgMr2PPVkdsYAJz9lC80XZLBMG9mR6fMUVt3VwlirNjUAjtc/jdo7jXRogciuPxOuPjcmbZb/9HOyheVMD/ylttARFlFaE1RMX/WygBXRZ29WkjcJwxSPZ53zXpOlxnR31tIfjVr5vFl5kXngIJouYI664D3MLq+kyaoSagmHxoBWcOMNgxcnOddbMpJ+OgNIQIyqxVXEMQC4W40efKmXOuOOC2VZEMovkUdDtqT0jheqxcb5B/OduCVrv94smCbyXsfSw+mlZSPTTBE1U5XQIKjLblbVa1dnl8Gs7lke9ePrIxV7ssm7Gbhuz7fSPv/OU8sBtHT//rFHQ95mjL/ecTGO2VzxRPIY6EjAJt3gTqgnRmzvwvzMH709xui+5ZxtHSfD6Ly1ArZcbdTYxWAMPTBpHcBOZ+IuVB5VhEV3VXYeLs0giRNl1VBmqo9HGGcD7mRG32vxzAf27Yu6R3QT4yaxa7ouYv3TRACaspHrMczZi3+SskunhhDGmPzV4tkoWM7jJYPWmM9VJpHE0W4pHV2gjiIF9maEi6WzDtmm1d123m2vAdBrAIocB+uh2spF6n4VIiF
 hCDh3LwD
 HyU0fQdRPMlEdPgnzEafp1aS8RzlszrtcfL8TQQ8+eFXLXOwh/yAjVtJhIoYUB+vmHsl067iR+V8s8uoU8sukQWIBbOUN/kKmfJxNNcY4CEvoZbLQU4jgyHnRy6ZyQQ3dhzO0tHLJlru0UTiIEvfA/uOe4SCX/Vz5UzLTggriDzvr6KQhFxV6FI8FA9Iv3n2lgZvPFc/3zQgx1PdDt10RJIxkTCA/YkmhdWlbQ7TWQMIeiY4UAfn9OFENGLIEh8MG05eySRsvKVThST7pqKojZmtlh+0syeI1Q30IXSviE8cI8UmorbBLftVTA4NLs9n7GWz8LdVV6qbNrPYcXutiH4rfUTkUN6V5+1geAFANTGVTZQnXge3UqbCifpYbGabWDkhuP0Fu4IZrKeTkCmbiffCw8FfQvKCzZp/n56vTxA4s0o5CzklhY//pph8o5IImpRN8bYRC+Vwr53DNcUXYbC3Or3XY8ysWg33a1npNviTlQCLBYm1daSaSpdxEOJSyHmAP70VuwtdIta80PGBL/2TZWrhBnYtwBdRzO5MKDYAgMOgG6zrttm24hc4qHs5Dk8+o6nQxAq6aoLPy46lSVBQJ/GRfw2NH6B7ySKHvB0J3z+RES5LZfF26OB0sl72uI+6NT/5ygeDHIqWC9HzvL+G9eg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/30/26 16:44, Xavier Xia wrote:
> page_reporting_cycle() collects free blocks in a scatterlist before
> handing them to the device. Before taking a block, __isolate_free_page()
> checks the zone watermarks against NR_FREE_PAGES, and the blocks
> already taken in this pass have been subtracted from that counter.
> Once most of a zone's free memory is waiting in the scatterlist,
> taking the next large block fails that check, and the cycle stops on
> that list without asking for another pass. The remaining blocks stay
> unreported until an unrelated free happens to trigger one.
> 
> On arm64 with 64 KiB pages the largest free block is 512 MiB, and the
> first pass after boot failed on one of them in every boot I observed.
> Without the fix, a 2 GiB first-touch workload got all 8192 pages of
> that block unreported in 4 of 6 boots.
> 
> When an isolation fails and pages are already waiting, report those
> pages, which puts them back on the free lists, and resume from the
> head of the list so that the block that failed goes through the
> watermark check again. The partial batch takes the same path as a
> full one and counts against the per-list budget. If nothing is
> waiting, or free memory is still below the low watermark after
> draining the partial batch, stop on that list rather than repeating
> small partial reports under memory pressure.
> 
> This reports memory that used to stay unreported, at some cost. In
> the test above a pass made three device calls instead of two, and
> pages returned to the host have to be faulted back in when the guest
> next uses them, so the first-touch workload ran slower with the fix
> (3.9%, 95% confidence interval 0.5% to 5.2%).
> 
> Tested on arm64 KVM guests: on 4 GiB, 16 vCPUs with 64 KiB pages
> using virtio-balloon (v1) and with a test reporting driver pushing
> free pages below low_wmark_pages(zone) mid-pass (v2: stops after one
> nents=1 report, matching unmodified behavior instead of repeating
> nents=1 reports up to budget).
> 
> Fixes: 36e66c554b5c ("mm: introduce Reported pages")
> Signed-off-by: Xavier Xia <xavier.qyxia@gmail.com>

https://lore.kernel.org/r/78c81b25-b867-4825-babe-329090390415@kernel.org


-- 
Cheers,

David

