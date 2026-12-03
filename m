Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9308F606A334
	for <linux-mm@archiver.kernel.org>; Thu,  3 Dec 2026 10:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6LtDsOF
Received: by kanga.kvack.org (Postfix)
	id B6B296B00EF; Thu,  3 Dec 2026 05:10:00 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B1BBB6B05B1; Thu,  3 Dec 2026 05:10:00 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A31766B05B4; Thu,  3 Dec 2026 05:10:00 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 3C2EC6B00EF
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 05:10:00 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id C833F1C3E8F
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:09:59 +0000 (UTC)
X-FDA: 85502250918.16.20AE31E
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf20.hostedemail.com (Postfix) with ESMTP id 3DAEF1C0003
	for <linux-mm@kvack.org>; Thu,  3 Dec 2026 10:09:58 +0000 (UTC)
Authentication-Results: imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M6LtDsOF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796292598;
	b=kfyrONSqvlJaeTy6NFZFqjKu56YzwyFYfYxZSRTFMZk0vDsskXdpv7LunYKmhiO6S/MAnh
	zDUoUZnpoC1BnigybgRosbmbITRq8d75JSaPs7tGo9F/QZaLlIX+LvNZjLFTxqGhr4Pq0+
	GyqQdwZyqbJ5MmXEn+meQcehjdl36IA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796292598;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=EHwh6GxQQPeSXbB0UqMLFghQGfjfmYUnXQeT19VKtl4=;
	b=r+Zsmk1zZcMbyliVy5FkAaOc6wiAqGgzaC9zGheLZ/670kmZoLdWgIjcbLUJZ0tgO5WgaC
	Pqm5HhKJ9m4O/hR7eoQ4S9g/ukRpnKoXKdYZsReV/6IYLhkzIfMXpL5Zb20PvtsnlucX3k
	ldprIowqYcNrmaKjaEX4qrMzbXr8sjk=
ARC-Authentication-Results: i=1;
	imf20.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=M6LtDsOF;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf20.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B031E6129F;
	Thu,  3 Dec 2026 10:09:57 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77D531F00893;
	Thu,  3 Dec 2026 10:09:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796292597;
	bh=EHwh6GxQQPeSXbB0UqMLFghQGfjfmYUnXQeT19VKtl4=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=M6LtDsOFu4bVoOONHtzqo7XBkYRqoHToH0MmMtQ0Db9Ml4D+pJbzkoMmPYg4Jmu/S
	 tsZEKGXzxLU9pNdJ9r4x1ShJ4nClvGGAuvdDqqRtd+J2q6ZTG78NWFfX6DoA9fRgwh
	 96X5BGekjV2dhC3LBmuzChWi4tjUPgZbaAPoQwpbID1YPr6vAk+uPbvgE2IhAJnaM4
	 a8dDJasybarK+IPNSLWIPCNYSx8ezOwevBaZl4+x/r0mT7WbDfrHZcQFr4pm452xWA
	 jkCdhTAKffYP9rbVUGlhH+dOOrC1kBYWQajfDY920DuovR9bwFt1xsn+5D2sTzcRbb
	 QOOKJAUI2sQ+A==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>, linux-coco@lists.linux.dev
Cc: Andrew Morton <akpm@linux-foundation.org>,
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
	Borislav Petkov <bp@alien8.de>,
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
Subject: Re: [PATCH v11 00/23] coco: guest: Add a shared-granule allocator
 for host-shared memory
In-Reply-To: <dc5bc322-0967-47d2-b279-464abd706e22@intel.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <dc5bc322-0967-47d2-b279-464abd706e22@intel.com>
Date: Thu, 03 Dec 2026 15:39:42 +0530
Message-ID: <yq5aik1a3cbd.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspam-User:
X-Rspamd-Queue-Id: 3DAEF1C0003
X-Rspamd-Server: rspam12
X-Stat-Signature: tqxof5ngppo16nzihejpnt9qdrize81m
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1796292598-46918
X-HE-Meta: U2FsdGVkX1/SKzkTKk86EUWhi6NboHa0mFArz2vykPy7Cd5G2Cua06QVmVfcNtOz7ahyN6sAUYBNjrpVxszSj0N8CPh0WwRnQ/XwfuhRyLxSjeSlBXBQdTWLU6Y7m+pcBIcnSZtDFu4Ng1JF+dLBSR4j+NhcgLw8G4Za4Y2zIx9USEw6OZygksw1h7M6l/BLAQofql/QyzmLDxxwMDjpWewqyJ4PlFLOAPMwG8RFYg2N3a5/pdj7mku5NoPnj4vV6gpThbLue0xX3TgCWcd47DQEtAx9GehJD4DqQgM+W6/DNihdTlsWLlxcZKhfZjy7lscDvBI4bN3NunWpkbssbEyIpirGOPZKbgIGIAzubob5JceOQgF6zNeCYaWGAKABBAb7ZZnyXQUa1Sq8W8zzjih8DE3DqiALQ8AJIgk/Ag1Cd5ufpHqIgfzCnSrA9Pbx2kk79F40CzsqaDcQf4BamZACBs+8HIfBWYiHTO4Osj7mm8ALiUHDdTRFPDSayxvREGiBozmqtLv68JSB/Aw6SoTy3HKz35hSJxfpjY+YYc/a5VrVOCHL9J2befL5LRcrvumyUY0uw4mLp+8LJq/+3V26c2PP5BZWG7H4qnn0FgdmFwwyCQptsIsWj77h8rp1OrlewoHpf2zBKKj7sq7AsnLzjyCSF5I1XdCZrodOdaJXixhxgpptFx2FylvaO9ixTMcvG4fxyKaQcT1SP47lmscQQQtN5Vz3j+5PsGk7R6OTH2irrn4ahO7dFt6TQ4IGIw6UpfLwaQHyZ6yPRqzpTLc3XnMFQj5llv9BUI5zwS31j7aNxwMJEJ2qmFdYCZvbsJqpO5gCd09dV2deDqeFmdgmARxK8y7oTXMm7C7l2LJQGib8mOvXv09ae7qbwTI3IB9NCDZyfJpXI7+Koy+z2/rQ2+qHT7Y37GHcDr+rIEbQGeHayjqmla/uP3rDbPVV+1cyx8bUw6WM9rlOj1I
 xkjuN2UO
 kaJIbwftUEKXSBzjxykNSHh3gT5IIGgttaIRcDCJ/IDRKTh8nnnmjTk3A0WIEEZWWxTFkOYGuqNUGyzJ/QxqkMGMAzsFZA6dkUp8vNzqzlVH/5ZxQ2DoIoGQsg4/kGJHRN/5lZdqeSplvWzcK+rSMZUvNC4oWZG4bXalwfKBV5St425tdYT6LBJYp/KoBI8EMRSMARZ3eqF4Tr5LiKJYVDYU5NmwuUXWjzOQxYodxIc+tecIwAFBongX4r+lySfKJmON9dGrWnnx5/iJL9wRfhfTIORMXpV7c02WOHqZ2BRP0h6gDlF1nXWfII6ay9qe9UUehb00hD8ZyctoT8y18SOCA17PnJmdWzdvtvE8anYwWaWSOcYRCfw6q5Aq2vtuTfKqe9oW1PEUmxxS6asPqmc/hJG+Rmr+PWQ3PQZoL7LdMrHtH1Eu+50JHt+52uI4aUzSzgNLUo9jXbpuRMiX5l29rqA==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dave,

Dave Hansen <dave.hansen@intel.com> writes:

> On 12/2/26 01:54, Aneesh Kumar K.V (Arm) wrote:
>> This series tightens the alignment requirements for buffers that are shared
>> between confidential-computing guests and the host, and adds a common
>> allocator for host-shared memory.
>
> Thanks for splitting things out. So, serious question here: Have you,
> Aneesh, the human, gone and looked through this series?
>
> Because, I suspect that you want me, Dave, the human to go through
> these.
>
> There's already quite an asymmetry between submitter bandwidth and
> reviewer bandwidth. If you're not looking at these, in detail, before
> they go out the door but you expect me to do so, I'm not sure wor that
> could possible work.

Yes, I wrote this series. I used Codex to improve the grammar in commit
messages and code comments, and as an additional check when reviewing
changes I made.

This is v11 of the series and incorporates feedback from earlier
reviews. It has evolved through those discussions and is not an entirely
new series.

Was there a particular change, comment, or commit message that prompted
your concern? 

-aneesh


