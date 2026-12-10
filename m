Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0C6C4606A32E
	for <linux-mm@archiver.kernel.org>; Thu, 10 Dec 2026 11:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oZrER0oi
Received: by kanga.kvack.org (Postfix)
	id 2EC816B07B0; Thu, 10 Dec 2026 06:54:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 29D776B07B1; Thu, 10 Dec 2026 06:54:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 18CB76B07B2; Thu, 10 Dec 2026 06:54:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id F0ABB6B07B0
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 06:54:03 -0500 (EST)
Received: from smtpin22.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 94A171A0688
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:54:03 +0000 (UTC)
X-FDA: 85527914766.22.9D20A9D
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf17.hostedemail.com (Postfix) with ESMTP id ED4254000A
	for <linux-mm@kvack.org>; Thu, 10 Dec 2026 11:54:01 +0000 (UTC)
Authentication-Results: imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oZrER0oi;
	spf=pass (imf17.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796903642;
	b=o0iG/qTHvOI9ClzMBN4PyufY+JXyVtAEGW4YIS6DTUs27mDyH30rq98SPYo/aeSJvXOHrv
	EowV4nggN+M7pevaSsr1GxkuV5hHzXeRlhNDwzultyhyGff9k7V2CEiEGiXSIUI95JKu3M
	9IT2DPvlNOEbIZZjnT/1rE3XiJn+72g=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796903642;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ASa4hXwah2U3ve23NKu+clxJGNTha7WA/+QCGuxq+tw=;
	b=VJ9RGfLWhlLXbWRy09RMTjftHbXFFH58WLG0yfAoOg9t59lKr8aWMGM3EbmUu6Mn/xMMg8
	VzA4eQilHCX5GLhtiy0olO6bTuVXW1i8uH/Kyj4c/gyRYTPdoXCaod4WN82wuR97IfOwgi
	ghl19Yie2EPJjjsjqOrIEHzn+dWuQBM=
ARC-Authentication-Results: i=1;
	imf17.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=oZrER0oi;
	spf=pass (imf17.hostedemail.com: domain of rppt@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=rppt@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B036141677;
	Thu, 10 Dec 2026 11:54:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B71E51F00936;
	Thu, 10 Dec 2026 11:53:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796903640;
	bh=ASa4hXwah2U3ve23NKu+clxJGNTha7WA/+QCGuxq+tw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oZrER0oiut+fm0E50TOBULBbXiAb7K1D6InfPsZQdVTqDVoBKJdRf9avKiIx0Zwon
	 ZXr6BvpAQpSRRTlY0aKuw2SKgkxB/haF9/M51uvuie8gpdiwV1mGbVwBrB5EKKidSU
	 jQFkVTypATNYFayW697hfAHCKmkVkL1kO+Q+KPbSAfQQ5glf2g59b7Fo5mhSXkzWCm
	 ZcZdNfkiH409jb5FXth7qLoJssX3UbfOvE3ZdIKe8kXH0/7GufySj5/1CKnCBkMhzB
	 w8izrQmAujNDwqTlNwRx1ZJ+fTBxpwkQ3KSMQYWO2GpzDqgBleOWOCP9QDpq/dzz6L
	 H8Z8RsCrZEeXA==
Date: Thu, 10 Dec 2026 13:53:52 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Avi Kivity <avi@scylladb.com>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org,
	Alexander Graf <graf@amazon.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Zi Yan <ziy@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Pasha Tatashin <tatashin@kernel.org>,
	David Hildenbrand <david@kernel.org>,
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
Message-ID: <axqS0Bl-G4h1fyn9@kernel.org>
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com>
 <axqQpqETfz0db_qO@kernel.org>
 <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAF950WJk0_qx8NOVmMzcGeP9K8Rtnhw03JOg=fJqaa-G4_1Nyw@mail.gmail.com>
X-Rspam-User:
X-Rspamd-Server: rspam06
X-Rspamd-Queue-Id: ED4254000A
X-Stat-Signature: rppxekp656jdchnjqadsd6y8wk4jwb71
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796903641-764924
X-HE-Meta: U2FsdGVkX1+u5KyHTniFiVk8Sf31OTrhsJMHSnc2BpeJmkU0n8up3i6VjbD/KBlPMnKB1cStkIakykDRsr+ttdT+el+jUkTnohSbWJxhgYK52fX77usX7dkrhW8klJb8E4PSGuoudK7cauxlMg0zRdOeriHSd/7b70knoILMSM6EFWHSul+n00Tn6e/xt8ZRLT70hbcWUzmQTb3M1qTmam3Hd1YQRYzNP91GkTn6lGcMIAw/M1FFCbsnINqWwz1eACNc0RAX5prm46BO/8a8R3q2dzIMTiPD/2C/A4W8Kw/UB3MCXx+Xy2aEcMCkOay8J5J+mTQA2kEHSJuIKXMi8Z2I9Bj0RjYgUdhemdA+JPDyWt3ZQ9zz1cRAbP3y3HDQbm4uJNmXLyPuliGL2RSqo7oH0aXQAc/AZSJxi7E16yB+OQY6L58tIC+Fan4MCqQfS71jm4af0THLYyEVv8ooXRrNyhteUuZQcFBf5ollx9+LGl6nXdn/X6gZAWrNPop57BVEzxCkn0Dd3MmRRuJC0AgCXSOxJHGNbFfPbIV/WMveyTgK0fVXUJI9OteoULVjivNum7qzAdhg4vz/iN2ZzjQfwZttDkSrztLEhMD5DMBmDptjOyQ+Ow36IQGQ6hFFPx539i90zG7A7mvhYxwZXN7zS7WfaGdBOTBsMF3mJfpJ5UqVpmbEuc67urVzJXvp+shTvnRkHOpWvnnoi4EczEvnxvmG4nsaOyCriFqX4zudoNSxv3inZwZt4bbMuoYcj4AOgV1jokd9Yha5+WoN2o47CLMtChKrW8JW6cTjKpz5cN24H3T1O5vgluRFqvKCUdKnw5NGmVq4iiUwBOsIXDBeqq1vT9lIOWrePNQ6C6PMHCzI6f8TogrmwsSRfquGMNnJ9B0ezELuLxyLf2n9dzpnBsNYk+TnawQagq4BmqzyCj4oJgWf8vfyY+lUpn970O91IhKYfA6KIvc6zvS
 EMAsegQM
 jWf02fItQWlrFBZ8d2bwl9YBBYcgpCcXf/hbqYCKkLl1UreKxastlpWYDce9N2zrdYVF8fOw8aKsYdOXkgLahFSLZ6YM4tc7vfnlYmVVrj5YfDfykUO14aMPJmpJJ2L6zU0KC8PgSXBHZvb9Y60fPGOfloeeWPQTJW2E6AEG3mxKlXqzD4yxvzkj41nOB4c3wJsiQQdEbOroLUPFPgwLOmCR8vQpeIshLSDEMZVIFW4siTOuWuZjf31R5Wf/VgKti2jUC4dE0JENodk4l+C+lAWxrp86TTO4RBrbCb3oIct4y28YE56WhOurBZ57HYIjch9D521uMBb4JQbic3FND8HkCFPmJEnCBp60w5QN96Pqyp+odj/VoJF8Ok3VK5B8jEhZXpSDwntlRAdZthQ261gn73G7IsBFwmxtgwUmNmMcIc368BIqhLOPN82qcQGBAqlkZ0N1ax5Ff/9F+lIhKJZk/qEnutGAGE/mS9OxzBTFRYi6vHSbQzuzKPocf+EhTEheHFQk9v4aM9easf5//9Sav5Q==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 01:49:51PM +0200, Avi Kivity wrote:
> On Thu, Dec 10, 2026 at 1:44 PM Mike Rapoport <rppt@kernel.org> wrote:
> >
> > Hi Avi,
> >
> > On Thu, Dec 10, 2026 at 12:33:56PM +0200, Avi Kivity wrote:
> > > KHO requires a bunch of memory to be migrateable. This conflicts with
> > > applications that preallocate and mlock the majority of system memory;
> > > they may start, but any reserve they leave for the kernel will be
> > > shared with this reserved movable memory, and OOM will not be far away.
> > >
> > > Since distributions are moving to default KHO to enabled, add a way
> > > to back off without resorting to a lengthy system restart.
> >
> > They really shouldn't.
> > Which distros do that?
> 
> Ubuntu 26.04.

It feels more like a launchpad bug to file.

-- 
Sincerely yours,
Mike.

