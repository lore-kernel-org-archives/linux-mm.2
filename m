Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B6DAF606A326
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 16:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HIFXVOCZ
Received: by kanga.kvack.org (Postfix)
	id C68396B05B2; Wed, 16 Dec 2026 11:22:40 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C3F806B05B3; Wed, 16 Dec 2026 11:22:40 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B55D96B05BC; Wed, 16 Dec 2026 11:22:40 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 8C8F36B05B2
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 11:22:40 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 16244120A50
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:22:40 +0000 (UTC)
X-FDA: 85550364480.04.3A0F934
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf24.hostedemail.com (Postfix) with ESMTP id 3B0DD180010
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 16:22:38 +0000 (UTC)
Authentication-Results: imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HIFXVOCZ;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797438158;
	b=uT2LtXE4ej+p7xl2pPdIFj8bPHQaXteJV4Gdh4SNbKNxco1RsgSkxc8SQQmEPDAKsvT4qr
	wLNYC1QSK0OecSB1fqzEnh/FMnZ7hegGmcF9EatpPZZ2l3PJyO7FOdetbizgRUGslJohWx
	SgvyMS2w66XcZkHVZb88uMGjxVUo24s=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797438158;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jjTPPhYYwXp7XZk+1aAswTBkGzUxeHAMpoJVInQHvP0=;
	b=d9nZTcylD7lB0YtL3EPLYZd80gZh3xk2oPQvdcbHYnAWZ0r2vAWfpF3ckIWlykumTFcoOW
	5tXvotVU4X5vJ5zKMq6VaD2tYLQNUl91lelwgsYT4vOJXQ3KMOS2huanKExNsNPnSpNQoQ
	yXUqUzpbFG8BXvAuP0XkTlPNcI+2ikk=
ARC-Authentication-Results: i=1;
	imf24.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=HIFXVOCZ;
	spf=pass (imf24.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5C2F4404B5;
	Wed, 16 Dec 2026 16:22:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31E731F00936;
	Wed, 16 Dec 2026 16:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438157;
	bh=jjTPPhYYwXp7XZk+1aAswTBkGzUxeHAMpoJVInQHvP0=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=HIFXVOCZ9R7bhGVggpuPgKFnnijg7p+xB1Ryg6SlYnH/OTzoLC1VV+WCw4psvXcro
	 sdF/9WIyuhSAGk4Hgd+FEMiCyHRN3S3ohwdHAIequ/DXqrJxhX88iocCX9bZqscDrG
	 QJESFNPPKWUX/SEp4l/iwGCLNYB45y9zFHJmjXwfsmAYNB9xriy+2q/+RS3hDdmo9Z
	 s95toC2m+DvoUE+uVe6Rh2Y1NL73sd/GZuhatpzCe/qXjYBAUmK3xTSLYQ7BfPzDdu
	 yYTTCKDcU/eCbdpCQGeP8eL/vkqWCF/PitKAJEu/28DqA3jbEbo3hlF5cdDUuzUoQp
	 hf5Tssq3YXZuA==
Message-ID: <0faaeae9-8d48-4953-9807-5c38a51f909f@kernel.org>
Date: Wed, 16 Dec 2026 17:22:25 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 0/4] mm: yet further AI fixes
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Suren Baghdasaryan
 <surenb@google.com>, Shakeel Butt <shakeel.butt@linux.dev>,
 Pedro Falcato <pfalcato@suse.de>, Jann Horn <jannh@google.com>,
 "Matthew Wilcox (Oracle)" <willy@infradead.org>,
 Hugh Dickins <hughd@google.com>, =?UTF-8?B?SsOpcsO0bWUgR2xpc3Nl?=
 <jglisse@redhat.com>, Felix Kuehling <Felix.Kuehling@amd.com>,
 Alex Sierra <alex.sierra@amd.com>, Alistair Popple <apopple@nvidia.com>,
 SJ Park <sj@kernel.org>, Chris Mason <mason@kernel.org>,
 Josef Bacik <josef@toxicpanda.com>, linux-mm@kvack.org,
 linux-doc@vger.kernel.org, stable@vger.kernel.org
References: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
 <20261215114020.d1859b9c19f54898e40f0e14@linux-foundation.org>
 <ayJwZ_lXFziZ-a6L@gremlin> <91598e01-5d09-4a5b-b279-2146d49c4a50@kernel.org>
 <ayKqwb6grRyYb9O2@gremlin>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <ayKqwb6grRyYb9O2@gremlin>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: 3B0DD180010
X-Stat-Signature: wkdcy5jj9byn6mo49a5u8b4zxrk8yhp6
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797438158-889693
X-HE-Meta: U2FsdGVkX1/OMyvmNZERUmzOG1hq59ATft5N9ELOQT4riOElJ9MNozOG4a7xRGrL/ZHdJtreZ9F1YjeJbJM7NkFnga5NcRq+c1V5HfSPZ1S76t7wigidqMlc8PSkkC01Kk5/O86kPkGY3R2Spd/FRUr0+HO9qR7JgF2b4hlYHQiqUwCY36rPyBzLT4tsa0rNy8NgUcZw97QxpZvl1onLA2cBY30my5zJR6cxCuTShH602MPD+0a2ks0dieBh0yH8m42nZqht8xgvXWpCCucNam0WHcS+o/i4iiAqFVtFB2WkPKNa9DXL5Usg6gdF+lrC0d0ZgmoPy3HC48sai/eJBrgNUFCRlGLrkeYNfhHdciPb7gHBgUBg4RpwIoCvHprJl1D9Xr3Amvo/tlOZl+k9rJSoqgIGPEu6g47Ua41SWhP83ZsuwCrRWliR51qresp90csRUz3oPcq66BHqd6vj6SPGcgRJi9gV7sXOm8ZJIxwkuoDInpdxHuKkVEfRwUgRMOD9bRJ2D9ZQabMthXfOcSRorPtXa5d1H6r4/XUgssWzlUhLL0LU90AelyKCFwxBkEgqzBL1LHqbj1irFaR+rPk3i4Bek+vaI23cajxFg/9Vpu5vPtM12RUAxLqyEXLSdcLogO3Pgzy7poMbuTk9xT4jS+gkXEyQf71JodDIRV33cv1yaVPS7nPmRQBWOvs2hoJiOxNVmGZJ26wedUMHTkHDuiqazqMVw6LUdSihllAvmqfGRGRHOtCmGT96EM5ptN3BMgpEpeWP6QJFiKM4Y13FYLrQCFDwA50AaxeeRDkXa6gPDfcTKyJqUrh0+5wYp6fe+tyKSizI8a9TJ6yZrNkBbpuqZ8SRxdjVvodUVe2JB3NBF75/iiKUBM8N4Ym7XQr/VZh/h/KWA5So5q/gD+h2nJ8rd0W73dceDaLSJEdocV3+Lyju5Dzkpc5yeJG1JUgX/aBzgxU446FVMJO
 aWNM67gM
 HprafXtHHyA+4TEgcmECV1+i+UOVyuo1LL1tDiPYh+MAGSQqmrL4DJFRFm9+7a6+1NtiuIzRniQcQdfG2L0Sbjby73RGZgLXCoFgBkFDhZ1ScwRvJwIeWWfelAnKx5m8zx8W6rEGCjHnnzIUzKTeZjXIgBJU/y4N8rQAzDWqzYlY7lOWAPFxed4JUImIV9SsrNe4DrW2DINKAnOKCIXSalTM+JBRdxsfn2Jr7aicEa9lxZJsUXg1uCvIzJSjaHLiJeYp45n9SapvICiTHY8BF8X6M10ibEbNG7FR/I7aPDBHTxIGOTTQyK2ibBkhpRunZZAqSc6zbqonJ7beo96StTL6VPkuRSl+qiTcCRs5ozd0+WSzSIylCfo4yDd9BnuclGFUElHVDqycyU9ed0MsDIdf4pXO9DsMAfSIGc9YyRJA19wCsvhkTqsf8ZMDH/bGAv8FMC12h2XJiAmbsIJ9S/EjqW4+onKt+nac9MJdd4Im1I+Y=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/16/26 16:14, Lorenzo Stoakes (ARM) wrote:
> On Wed, Dec 16, 2026 at 12:53:39PM +0100, David Hildenbrand (Arm) wrote:
>> On 12/16/26 12:22, Lorenzo Stoakes (ARM) wrote:
>>> Ack, though fixes sent this week would ideally go in the PR for 7.5, OTOH if we
>>> want some more time in -next, can send as hotfixes in 7.5-rc1!
>>
>> No need to rush, this all has time for 7.5-rc1.
> 
> Ack, no problem!

Essentially: not trying to make Linus angry by sneaking stuff with unstable
commit ids in before the PR on Sunday :)

-- 
Cheers,

David

