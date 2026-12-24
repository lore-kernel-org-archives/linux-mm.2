Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 31FA8606A31A
	for <linux-mm@archiver.kernel.org>; Thu, 24 Dec 2026 05:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=DV+xsnDG
Received: by kanga.kvack.org (Postfix)
	id 34CB16B00EF; Thu, 24 Dec 2026 00:16:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2FDB66B05B0; Thu, 24 Dec 2026 00:16:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 214A76B05B2; Thu, 24 Dec 2026 00:16:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id AF4786B00EF
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 00:16:37 -0500 (EST)
Received: from smtpin18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 1AA9A1C44C5
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 05:16:37 +0000 (UTC)
X-FDA: 85577716434.18.EB7649E
Received: from out-184.mta1.migadu.com (out-184.mta1.migadu.com [95.215.58.184])
	by imf12.hostedemail.com (Postfix) with ESMTP id E55E24000F
	for <linux-mm@kvack.org>; Thu, 24 Dec 2026 05:16:34 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DV+xsnDG;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.184 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798089395;
	b=jZSEfAHjaaIowTJnfGVBiC/n+cqe4q8eU4naElouJXThKPQVHPLDr7U0zJ+xmewnpaIfLN
	L91LqY0VUZhZTAYMd4xBKEHKjFeLEjSr48SaOd3hQrBCwj93PDOmS4a/SgBuRj7a5dZkW5
	UXpF3S4LZI+dvfPEsDsfzC84cAznXBA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798089395;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=O5FvnjpR0K4lb6SNrokjSyxZJfOqhHXyywncURygI5Q=;
	b=ugHRrb8MXSrXdLp1WPzfaLVQ87IZub0uboNPtSE3P1f8dOeSbgwivSBla3aOl3ZuCbysoy
	ujAs9uK7uLeWKBTT/IGBmuNRfjSK5bTPzIDFKZeibMOqAOa8GTg2YolcZZ81+9kxnncDsz
	EwNqdmX+VebZBtw+mb1z2DvUSOgXLhc=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=linux.dev header.s=key1 header.b=DV+xsnDG;
	dmarc=pass (policy=none) header.from=linux.dev;
	spf=pass (imf12.hostedemail.com: domain of jp.kobryn@linux.dev designates 95.215.58.184 as permitted sender) smtp.mailfrom=jp.kobryn@linux.dev
X-Envelope-To: linux-mm@kvack.org
DKIM-Signature: a=rsa-sha256; bh=71b8X6hE+f7cUpyUs/kbWEgeUMbrT3vTqqagzeqDtfs=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798089391; v=1; x=1798694191;
 b=DV+xsnDG8CggYe+Du0fG14wb/jJpLmfaw4W4TxCICBkeRivs6Yi6y/GU22HhFXCA8R9dnxHN
 JuCCrkYjbAvWgMnswjwApvh2OzbVZGxLxs00vcpthQp0KmcCcXjnhQLa925vULsmW29w+cr3W79
 1DlxzIN7iHxMsED0YoPlLeG0=
X-Envelope-To: linux-mm@kvack.org
Received: by smtp.migadu.com with ESMTPS id cd4dac563a2aba2e;
	Thu, 24 Dec 2026 05:16:30 +0000
X-Mizu-Trace-ID: cd4dac563a2aba2e
X-Migadu-Flow: FLOW_OUT
Message-ID: <a4f7b85e-8170-4c43-9a97-ac0d360f5f92@linux.dev>
Date: Wed, 23 Dec 2026 21:16:24 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, jannh@google.com, eddyz87@gmail.com, memxor@gmail.com,
 mhiramat@kernel.org, jolsa@kernel.org, akpm@linux-foundation.org,
 liam@infradead.org, surenb@google.com, david@kernel.org, vbabka@kernel.org,
 hughd@google.com, kees@kernel.org, mingo@redhat.com, tglx@kernel.org,
 x86@kernel.org, gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
 <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev> <ayVQdeotgdsx7ZI9@gremlin>
 <1e514b3b-1661-4913-9cb9-d8d32ff5b534@linux.dev> <ayV0ZGOfSrMpPRdE@gremlin>
 <ayV13vZnYfP-M4NO@gremlin> <8a28bfcb-8404-459b-8ccb-c145b13b754c@linux.dev>
 <ayvpoqhS0PES-hDM@gremlin>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <ayvpoqhS0PES-hDM@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Stat-Signature: 33xenjbm99h1hw5qhwtmhuah1yszjnff
X-Rspamd-Queue-Id: E55E24000F
X-HE-Tag: 1798089394-868049
X-HE-Meta: U2FsdGVkX1/y47nNBCpBLJPH7hzFGjn2IFJwC1gVdjuaiXt4p6oI+n2TG4NrlBUW3NQc60AMia9srLdNhDmohKv20HrPFnf4y7BwkA+rbtEK42yXUNllKp8BWS6/DQ947c3DrSeW+krQ02QWe1eJ8nmRpg0QlV7ofLfG/NthfM5xsWqAqrWi21aQi+MDT5qxYwGderbRjRN9v8jDWe7Mf/YklRN9K43BB3crG11+OAxC1RwdhBM2hyvKiasC8Fiv1N0qCSnvlxfCRZ10oitnQw9W2mM8Q65gnOBmrqWj1eykkiDFtDA29trl9RNuXhdQxNXkxhAE/qYkpwxUdv1NDirICVf4l+v4TXUDvS9zcLu0Mmf1BRR+k+RoswZPJOJyXs86RbBpdXySnSqoDwTvmpQtJtydL1DHWnRAKS5Wi1I8dBRW7uBx2KGLExXs04XEAqErFrb5H7PZ3fgVm7uebO1qZyQvT8H3qAgSZRqI8ktPBWbcPvThoibIdjpVncSTxtgLT9rpIoXzOB3Of5RJ90oG63zNStJ24F1RvfqNPUCOs6P2s6EcqqSiTf/oJQnLLrOHKsvVGMZm/amEHTOqBygnBphh2OGoqnPyQ4VtzZdsT9rPgt+GpwuCpb9JZWahvIO08ukR+F79wKuJNkBJ3hkbCqJhW+xmD1w+R6m+zV9gTfESxxhF8JayCq5Jhe8/yLuBXPaxxQx7F19dnjH3EK25BXLW/ykZ0Y4K4k9jXfe7Vu8aPLKY38xEsGEkeVA3MJCmPJ0hA6PVuYDNmCDy1fCKIjN9Qh9S/rLk7HCWDhtikim2qEtoRCn6K1M0aENBHEZZs/mMNac2h7Wi8A1APLCpcbIQxz3o/T8GWPEDS+Gws8LWP4dyHhCIy1frEuyArpTHuE+j672oRsu+qDAZNJZF0XC/C/vqIBwVmNAv/GijdiSUj/lANbenG3x4Dd0iVw9056dVWQeQ5T9Nv5O
 zQdcVH6i
 6N7FBd05B0KyHNYlM5r54EVShM6/e7IYFz3VFSqc4wCijNW3Ro3CRbMgs4jOBrpmT/Yk90/epyJIH0Bt6bjKO3g9dFRf3wfprbQcbb0fPRPLx8+M+7G9mYHMu68FQ1Tbnu2hQ8LOe4NZn+g7N7tnzgCMCmqwBhLfssJKNzhQATAb5ULVpxKxEAEY9364L86S3pqYi5ifNNbcL7uMgBTrjDvfzm/DmWTJmP8saim7hC4vcYSepQeEk+Rpy1rSmsjoEJvTZWwf7EZA667CdzrJHmnAESZJHH6hs6Sh0mQ4CxB+IjVf5/+9XXJ3Kl9voSsJzipTGurYRl+ijBDG7UXQnBQS36fMBJgxWcok33SMj/vyY/x+5lHYtSwbB6b+CDLuLH6kIhapFSIUgoUjKNx+yOHjEuoxWPIYO18nGnkmlD/06rMolgdI4W7DBkY15TY15uiryaiaOBFMgiK7ym/FY/KbTEMMg6+ifTtasTi8+zs5SmgAc6yB5UqQnhk8jeDmxUZaxQ9XwcWm2GwB66TviUU3DMe+a489iL/0TU2zTNAlG5U8=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/23/26 7:33 AM, Lorenzo Stoakes (ARM) wrote:
> On Fri, Dec 18, 2026 at 10:51:21AM -0800, JP Kobryn (CrowdStrike) wrote:
>> On 12/18/26 10:05 AM, Lorenzo Stoakes (ARM) wrote:
>>> On Fri, Dec 18, 2026 at 06:01:09PM +0000, Lorenzo Stoakes (ARM) wrote:
>>>> Hmm but we're talking about quite a big redesign in v3? It's last working day of
>>>> -rc7 and you're talking about a respin right?
>>>>
>>>> You're also putting a bunch of work in the fork path too potentially here in
>>>> dup_mmap().
>>>>
>>>> I don't want any of that merged until VMA maintainers have had a chance to
>>>> review it, and Linus said to send early and not later.
>>>>
>>>> So can this wait until 7.6?
>>>>
>>
>> v3 might not be the final revision anyway so I think that would be ok.
>>
>>>> I am also on holiday from, well now at least in theory :)
>>
>> Enjoy. I'm going to explore the SRCU approach in parallel and I'll just respond
>> to this thread letting you and others know how it goes. I'll wait though for
>> your input before a v3.
>>
>>>
>>> I have no issue with you sending patches 1 + 2 separately for 7.5 obviously.
>>>
>>
>> Let me go ahead and split those off.
> 
> Thanks for all and happy holidays :)

Happy holidays! Just a note that I have made progress using SRCU to keep
uprobes alive instead of allocating fixups. Initial perf numbers look good.
Looking forward to discussing in the new year.

