Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6AF46606A329
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 06:28:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TzNdyNKl
Received: by kanga.kvack.org (Postfix)
	id 73C7C6B05B1; Mon, 14 Dec 2026 01:28:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 6C68B6B05B2; Mon, 14 Dec 2026 01:28:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 58F4D6B05B4; Mon, 14 Dec 2026 01:28:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 330906B05B1
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:28:07 -0500 (EST)
Received: from smtpin02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id D2DB2A0259
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:28:05 +0000 (UTC)
X-FDA: 85541608530.02.7943678
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf14.hostedemail.com (Postfix) with ESMTP id 37A3F100012
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:28:04 +0000 (UTC)
Authentication-Results: imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TzNdyNKl;
	spf=pass (imf14.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797229684;
	b=HdRTAgk3/O9ITaohOnCjZCdla0uVRVqkce92UpaYS8IOaVTCJy69nVGHkDzkjHlMTxd9Oi
	E77ghEMQVpq4PE7l7xKxq22bygQvvSIxnc9NquA7pHa0+aTTDvLTCXPXdt70JUYYk0SMVI
	tSfQlapgUtz9UJaxEIeQCj8Py9C+ttQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797229684;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=msuuqmLzU5CSMRSOKWrT5GK+e7zQeLrmNupKgH6rDmE=;
	b=muOseK43RL+dBVT/UdJwvO7q29SQX1yV+rTGYQW/RfsGcXk7QHOIoqSQ8uP7Q4HsP3pOgB
	1KBvVviRBBKIRlrZL5gqN4c1F1oWnXToqiAGpVNFZuI1BWA2/E3MylYzgqAQVgEbGjkdqd
	OCxd+XSsStxPyEVr/K+cySTZGlyXRto=
ARC-Authentication-Results: i=1;
	imf14.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=TzNdyNKl;
	spf=pass (imf14.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E58CC611E3;
	Mon, 14 Dec 2026 06:28:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E94C1F01563;
	Mon, 14 Dec 2026 06:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797229682;
	bh=msuuqmLzU5CSMRSOKWrT5GK+e7zQeLrmNupKgH6rDmE=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=TzNdyNKluGJlgg228N8iy3BlQLBSl5WLqw0BMuSctaO8eXqDn0nAFQOFcROqdht1v
	 SL6gJHvDYJLOiIuSPEh7/6MlK2MeZO6P+sgGAEyH//FvsiASA0+cqa1P02Jcj/n0TW
	 OCkHqVwjKIoV2YeqDZW39BPX2QA49xu83Qn9Hvrfq7Tw0RmdEy1+T+UpiArGa70BxE
	 XW5/HCn3j6ra+XfPXTWdU4Y4ZkJK4Gw6XE+R7qA8owBESuivyyCIgrulnZbSciNB45
	 qJc5eIaETgunJ4LFQ13oNnT1jyzdQ/C2rX10HMspP4g4y9tDElQDYYvuLk38K+gq3J
	 oNJOYr1pPRYKg==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Borislav Petkov <bp@alien8.de>
Cc: linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Christian =?utf-8?Q?K=C3=B6nig?= <christian.koenig@amd.com>,
	Jason Gunthorpe <jgg@ziepe.ca>,
	Joerg Roedel <joro@8bytes.org>,
	Marc Zyngier <maz@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Will Deacon <will@kernel.org>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>, x86@kernel.org,
	dri-devel@lists.freedesktop.org, iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-mm@kvack.org,
	kvmarm@lists.linux.dev, patches@lists.linux.dev
Subject: Re: [PATCH v11 07/23] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <20261214061158.GAax-IripWzjPJIycu@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
 <yq5azeu9e7jt.fsf@kernel.org>
 <20261213221307.GKax8YczYovPlxZEIw@fat_crate.local>
 <yq5ase00344m.fsf@kernel.org>
 <20261214061158.GAax-IripWzjPJIycu@fat_crate.local>
Date: Mon, 14 Dec 2026 11:57:45 +0530
Message-ID: <yq5ald5s2x7i.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: trd5rqkwcfczi4cnfa9x8oy8g4tzrmwu
X-Rspam-User:
X-Rspamd-Queue-Id: 37A3F100012
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797229684-780598
X-HE-Meta: U2FsdGVkX19gfCG0HQk3hl3q1XvIoCb/kW3f4jVQeigOECwtQupiAEOhXJ85Xtv4ZG6mqL3EFrTNUME+mXSumkdtVkS8zx7+/LSyCHWV1ERqzVb80OklL06uvt/wHBe/Rr82/wQnRMjGDAgY4tKP/xXS/4xisLPKR5Z82TkaTvCbgP8C6OSqSl0rzYbOg68wr6gvwsCKNpp1cUT50nQ28b77hReRDsL5xz3yNCp6JdgB/1L0uBUsucJuVqT7nknMEptlIddy3so1+o169jOyUsf7kPCB88KBs5QVPR7jAnR1npkbHN3uw3eb6bC7gNPIZej9Z6/6na1RlFLZ95KhqGJhYQFvG6HyQGxbpu0crbyE6RxwKj5kUv7l8t3wEW6E5L29C2KzRshyEniKpRXjgaUZI11q/+bkfAs16GzKz2J3WzXXszrbS+JiWteP1N2eOzwJtUMrWq8t3n1lb1RZwGhPCuc3KHs+ICVtqL+KhZxNJ3U19bDJwBF9M5mtfjO7ns+zFXhfp9YgNmLRbRtKe+w+4WvfGk0gHPEYIOIeYHeF3OMM0nS/Y9KQp+L1QDnV/eeVKUVx6KtK+m46IdZtLSFx9LxuTRIKMrohWgd8+0tb+RREU2nqETq8+zTUX2+bnfMD0ATtDn0fiwSxwQ3wNA2ZhUtUkMGkfcVfgsJqLID4nQCHZKWHoJBedORc+Vm7s0xpewLhYtPee6QPh6Sfl23+iK6KYOV1AwnsrfhvitcuYNMbgkvpz0dHMFSCf0SFUuWPxeHwIU6IQyRwS1jQfI9Ri2arD7+su7Qb6HJtSpijjwFjDWS/qL2Fd5YPpk2LYjnkGAp4NlIXFKnFJHB/6s8X6CF6TW1gBIKyzpr3lDvM5KZGa+HGNLomlpEGdt6T+nUODgCSHDZYFAGh8rp0jDzKsyrCFzm9NsL7fH4cpXDGCcy4CcgDEDCsIn3G0CpiRQeSM9GT0ezHDCld6ve
 o8Ji/r9n
 BN+rIMLyRrsPsV4HOQ9gSRvLmCKU2dJYDuUSFWzo5XjfOD0+MiTXKBTycOGrtrLKH9JgNo4pS7bnWsV8x9vwT6DLt/6D90CTdvcUzrFFCTFiNOfL/d57bGpJV1WExYn8t4vOFd3m+gJQgphIH8tNMhKByEIjdsmZNdUKyDGofKYkMWGNQ8vz3cqh6U9Br1tquAzS3RjKLwcC9IIWiDKPHK0ckCvPdTaN2uSjDD/K01LXwjYaq3BwVYe4VPaPBqxquQJVIzK1y6u2k1n6w+KfgTzcVZmnIyQ8H2gav+9oZ823CqQlaiN1w3xurGaZALAdIPFfoFdOBHO05Hd7PH34P+8cljqHwUqLedvQLq0aEeuUlu1RD2Cg13yh95MafDKT+rUlfvj5gvwidun2zJPa/XTQhdk3ECqiaBCVCLEC9YtMJez0n4RXkVM2gIA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Borislav Petkov <bp@alien8.de> writes:

> On Mon, Dec 14, 2026 at 09:28:17AM +0530, Aneesh Kumar K.V wrote:
>> I took another look at the arch/x86 callers and identified additional
>> users that do not need zeroing. I am updating the series to preserve
>> their existing behavior by switching them to the x86-only
>> set_memory_decrypted_nozero() helper.
>
> I think your whole API design is backwards.
>
> The function is called set_memory_decrypted() and not
> set_memory_decrypted_and_clear_memory().
>
> If you want to have a function which does both, then you should call it
> something like:
>
> cc_decrypt_memory()
>
> or so, which does
>
> 	set_memory_decrypted()
> 	memset()
>
> and not redefine existing interfaces, like I've been trying to explain for
> a while now.
>

The reason I avoided that approach is that we would need to add the new
helper to all supported architectures, and there would be no users of
set_memory_decrypted() outside x86 afterward. If you feel strongly about
this, I can use arch_make_cc_shared() as the architecture helper and
update the series accordingly.

-aneesh

