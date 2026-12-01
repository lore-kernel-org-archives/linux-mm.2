Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7FD91606A320
	for <linux-mm@archiver.kernel.org>; Tue,  1 Dec 2026 10:56:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ROjVffm3
Received: by kanga.kvack.org (Postfix)
	id 9B6236B05BA; Tue,  1 Dec 2026 05:56:45 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 98C836B05BB; Tue,  1 Dec 2026 05:56:45 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 8A3366B05BC; Tue,  1 Dec 2026 05:56:45 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 5A9FF6B05BA
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 05:56:45 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id F3202A8BB7
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:56:44 +0000 (UTC)
X-FDA: 85495111128.12.3FBB852
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 1A821180006
	for <linux-mm@kvack.org>; Tue,  1 Dec 2026 10:56:42 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ROjVffm3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796122603;
	b=UZH6wNtfIjHUdjzBHrLLuzbYcWoKMmKPE7ZM74F4A2kfwnj57aDjUnAu/JSX9dHGDzVywJ
	UWPbsUJzgMvlZh32Vuxvx5ouRgJmYLcmKfpRRQV/jV20PUXt2vF3zXW4UvwnuLwCjQh2DQ
	z4wCvTFximiMz1BOmnybLzfLH/1X/Lo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796122603;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=uqfqKpqGvs8/vYkD9Xwz1+N+jon4URkWR6HmU+u2oco=;
	b=Pu3OuP8JDLoBI0/FknSEThuRSit3B3yfj0G8PlfVMM9yPVKVu7SgBew1FWObcmJfXt22Be
	1ne8TLJYqF6zrcVqVJntodeTV0zim2KmugPqlO4NF+K0lWzJqTainAH4ELBX4puEp2LSSx
	zgaDUogz75MaV80mHuF37dl4bZRE/9s=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ROjVffm3;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of david@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=david@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 37EA241195;
	Tue,  1 Dec 2026 10:56:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5FD51F00899;
	Tue,  1 Dec 2026 10:56:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796122602;
	bh=uqfqKpqGvs8/vYkD9Xwz1+N+jon4URkWR6HmU+u2oco=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ROjVffm3hXD/EjcxcfWOL+hbNgsH1nrDgc/F/pIxdlHW905Y1ovvlRsop6yr5TDa4
	 b3Svc5ltIQ+QsqrWavDftC0PDC99uetbwcu9OuosvJEyQ5C2Iau5TVF5WJ2wsO1487
	 2qT5QLtoN/xFTwj/x8fWsHl7armvEC6Evlo0yqhIQNHTYaGbGod5W31kwm8RnjgATP
	 Pl3IUvs3bf4lbrH1oJGufcreE5+yMgDm7xrwFsBQnp1nLh0d1AAx1otFkx8UTXGmDN
	 COfZ/UFJqEha+dem+/RE/oiqoCmCink9G+8tthd/FGOT0rK1qhhC02zRoMyCHpA2fT
	 ZaoowwarWtyhw==
Message-ID: <ee44e782-5d63-4d62-b0cc-c6c6c365bfa7@kernel.org>
Date: Tue, 1 Dec 2026 11:56:30 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 1/3] mm/rmap: factor out migration PTE construction
To: Shivank Garg <shivankg@amd.com>, Andrew Morton
 <akpm@linux-foundation.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Rik van Riel <riel@surriel.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Harry Yoo <harry@kernel.org>,
 Jann Horn <jannh@google.com>, Lance Yang <lance.yang@linux.dev>,
 Mike Rapoport <rppt@kernel.org>, Suren Baghdasaryan <surenb@google.com>,
 Michal Hocko <mhocko@suse.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Joshua Hahn <joshua.hahnjy@gmail.com>, Rakie Kim <rakie.kim@sk.com>,
 Byungchul Park <byungchul@sk.com>, Gregory Price <gourry@gourry.net>,
 Ying Huang <ying.huang@linux.alibaba.com>,
 Alistair Popple <apopple@nvidia.com>, Joanne Koong <joannelkoong@gmail.com>
Cc: Karim Manaouil <kmanaouil.dev@gmail.com>,
 Frank van der Linden <fvdl@google.com>, Kinsey Ho <kinseyho@google.com>,
 Wei Xu <weixugc@google.com>, Bharata B Rao <bharata@amd.com>,
 David Rientjes <rientjes@google.com>, Dev Jain <dev.jain@arm.com>,
 Usama Arif <usama.arif@linux.dev>, Miaohe Lin <linmiaohe@huawei.com>,
 linux-mm@kvack.org, linux-kernel@vger.kernel.org
References: <20261126-migrate-rmap-batch-v3-0-4112998fb472@amd.com>
 <20261126-migrate-rmap-batch-v3-1-4112998fb472@amd.com>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261126-migrate-rmap-batch-v3-1-4112998fb472@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Stat-Signature: tr15dgcnmejqhndebhaq4nf5jdgojoij
X-Rspamd-Queue-Id: 1A821180006
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796122602-318858
X-HE-Meta: U2FsdGVkX19QGuDK6c1FlMBzBMhJf/yFF+2SAu7okQu3mvDhWxp3vS4QFu3fJ4WULpQ4Knsh79z1Ji/rRVcRr8V8VLHffFS9paXGYb1x81DzswcS+SzFYlzG+ww1inHQDST1/MD7Uhs/nmkvuxYssZTg2P05n+k8JOzxyIqyBVvLbIlgS6DQqcwFlDajXWFqZ0oO6odXC7fsP/b21kSTSqSi98I9oPOoVKeueKyVP4XtDsp2eKpu2u7zK4XDk2+t+g8GuMsUUzFrXVPs9OJ28DFZal33aM2rd+emM3uk4eTWHsTw09BFHULbZ/79duWmbsST9Z2gIZVw+KyjUt2b5jPc1j8RNUUHBSML+Nlo6o6WIK7TmemH4fhRt3w+JW8hP0OQ/gd/au49OhSZC8F9bFcE7CPYNY5IrhOtXuE1ZSoerh8s8VFhPs3slns6xH72JU26cAZh/PGOh+WRIGFVdLV5A/1KhWLMZIURhJFahalrEO6sd4HIMo/NixNbqxxsOa/LzSVCNizrNba7Q4C0/AvvU3JSFXZSBaIz9aIULUrSXACOn+VfQKN057cw/Y394ft+z7rN3NpimYJB+hOrxVnn6Etbq619BsfouNaJxO7miiZhArFueUytZndTnM6K3OpCU4rn8mNCFMekYzaGUiosiJ4hi2rjaA6hTJ+0HOFSzu6MvljAQbm2qb5z23hkyghUQK+/WOt2TbTmUxxEqHkTKxB2RFIYQGSFzT7yiU+G5Skth2XvW9uPGuESHnKUm4bbyH7BaCwNI1FRTCR45ET5sgF8Ju2EabG+sl372WsBnTdFfdbbxocs/yC5LqNrFclIZWkH+T/05ArYKSm/nghmYeTxZun9AZL70tsOXghPri1zjTpBLu7+2xbdHVKVpXvyd/0vuqMQnsqmpLCI/MXSUrDC+0NIla4JffH4f0Ijq/M/89ZbuUR0z1gJyVm2sexNmGRQgk4Hqd68O++
 /snGmTnD
 3lGPNaYHt5Blqu7oa5EUxjCHnArdBCbNwyWoChutDCyCqrq8lLv88W1Gf/wT5ocrAJxPTjsJ+5A3xQu0+TtjIXptwfiHFxFwzzdwu6Z0lDa54HcTLBeNxJm9VeO1F2n8H40P/RVRbI1cGcxrqiqEoay+8D0ET6QDjJgvOqbQkwRzJfwiwrBBTpFTkqBYodMdKLIo1X1GRMXFMEt4YO3tfGQK5a061rAGhNmTxiFp6UBpKmAziWSXOuhwIenYjh9buWwahGizGQzF2HKwSNFFeZYc71Y4osAZ/Y5mMcboI9NfFPY+qhg/RlM4lHHucZRZRZnSDNgDi18/7xFtd15fZIqa5Y8nP9fxLa+IHumwyXN/YaNp//S8dMN794oO8xKLa4hI1ZVXUKNSiJcThP08T/mnQ0tC/w/Ra8f0NiQ8im2dzOpA01ZsKAGayHwopDgwEXkZfYtRF0bLoTMsRboEoVN1Q1NpP979O2D5VLsY43EBHKhIBSdY0nQLNAPP+190R+I1Tz2+w5gAhofg+Kcp6HOLfD6ejdeHafTyHRUmTVy0A7f7JaCwnRQCQhUAwbLyGPZFbRAvXu6Zhz0nrbwLLcHhPk7/I3HzDlYhK
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/26/26 10:53, Shivank Garg wrote:
> try_to_migrate_one() constructs the migration PTE that replaces a
> present PTE or non-present swap PTE.
> 
> Factor it into make_migration_pte() which can be shared when the
> hugetlb migration path is separated.
> 
> No functional change intended.
> 
> Signed-off-by: Shivank Garg <shivankg@amd.com>
> ---

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>

-- 
Cheers,

David

