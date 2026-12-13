Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D2299606A329
	for <linux-mm@archiver.kernel.org>; Sun, 13 Dec 2026 11:37:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hzpy/CBv
Received: by kanga.kvack.org (Postfix)
	id ED6F66B05B1; Sun, 13 Dec 2026 06:36:59 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EB0626B05B6; Sun, 13 Dec 2026 06:36:59 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DC4A76B05BC; Sun, 13 Dec 2026 06:36:59 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B2B336B05B1
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 06:36:59 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id B5F3C1C487E
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:36:57 +0000 (UTC)
X-FDA: 85538758074.09.2F3F5E5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf28.hostedemail.com (Postfix) with ESMTP id 0C6C1C0002
	for <linux-mm@kvack.org>; Sun, 13 Dec 2026 11:36:55 +0000 (UTC)
Authentication-Results: imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Hzpy/CBv";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797161816;
	b=gyQlNlLg7N0ldtZDjCwUJaPP58dRUaLHxdYBfAScYpQJYznBRanzKjPF6T+zvhrAGK8Jh5
	NsyCry87HS4QuTZ/5eKCPyvmqic9fgO5wTIrKHZi6Zi1LSgCeqOIl9nShAyXbVANes4AIp
	nXX0Uqt9ZinVYld3ulrJXeiDFIwQ3mA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797161816;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=+4JYLvKUakMhAH6DbbRJt1SajQf15whAs+uHho3cpI8=;
	b=wqpys6KbpJSrvbCyRONhE66hdM8SSWDP4SJpOK91HDLVUavxuym/VXq+Kh9KDQDWZtZOs+
	2vH5Ez03mahsD42Ko8xYx717USg9V+Pl5Wq0X3kiFcdlLxOWWoaG7qEXf81FOjwDOXUWQC
	vAcS/pliQRUWcqI1msNA8Wh+Xshveoc=
ARC-Authentication-Results: i=1;
	imf28.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Hzpy/CBv";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf28.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 38B734246F;
	Sun, 13 Dec 2026 11:36:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B5131F00936;
	Sun, 13 Dec 2026 11:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797161815;
	bh=+4JYLvKUakMhAH6DbbRJt1SajQf15whAs+uHho3cpI8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=Hzpy/CBvo7j31HZrHn926L9/XcaFfT0JHURRV7EFVYuXbNjDUEi7195hB5ouIc25F
	 mSc5l7MBZSK2sTAfvPVtgktoEnAVVm0YjTBdckEPoLo7O0auEzeLThcoBO7Ln1PlBQ
	 ZQRh2pQ9NLm37McvBs9wNUBAYetFbZ9pzdT5UrJIw6QbVS39bxAk6KqF4XRfJuSO4T
	 Z1HFYU5Ng4E3KESihxf1OWq+tMgvM6mpIIrHND94wBmfKyCb1WUfT4fyITnPDMoud0
	 493EuTgYIQmNyLLcOJROy4zAEpAojGArBubx7ryvaBnbcq0JpiEHSXmtWYMlVcbHcd
	 aaTc3ltlDb+Vg==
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
In-Reply-To: <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
 <yq5a1p7qud3z.fsf@kernel.org>
 <20261209160359.GAaxl774VMtTFOAMH-@fat_crate.local>
 <yq5acxr5ra33.fsf@kernel.org>
 <20261213064059.GDax49-y9e7DeVAymZ@fat_crate.local>
Date: Sun, 13 Dec 2026 17:06:38 +0530
Message-ID: <yq5azeu9e7jt.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Queue-Id: 0C6C1C0002
X-Stat-Signature: yku89hkbho9a5ad7efxm1szb1o7gopk8
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797161815-2255
X-HE-Meta: U2FsdGVkX19AiE0a97Vp4YEotrwu6nOqTPe0SlEWIjr5g0bpLgi5cKxP084IT4YM3oP4DMkKwGpBv3VsyeG8gSyz1ImrX7FMTAnChSz2Eu5hHIfizl+RpUFEaoGbV4mB9+EMSidv2ktJccpCrA9qyCddpg5k34MKZI0sgtxclzO7d5S2rhLZQvgmwf46gEPmyzAXDtlyqFGxorgFWWm/rnunqVACgSIYOH4Mi2e+mnmk+FNnGk4pr3tyGwdNdNbR4XHfzDJfI++tG4f1XQjUYaN4AegXEmUkEZndIz74ZHFGQPKqirvYm9hoTuMwBa/3oodRwksUUJYq3leiIFETaOyTAjb68uaDcPYpX6o378V1QU3CUrFN36EMYFHEFwS44m+9WTlXYAGljhfH9N5VqX38BiFZZ5MWq0LnsAGLbu838ayNjuilbxtqFQFX5ulKsGRP7GZBh3SdUXfIROB1fH3m5Ys3kmShdBLbFLNgEoLsIdEg5pAbU6XHUHgKFvZpI9NvUJdJqUyM8JeDHYDNQDVS6n7MJEsLRYpQ4WIF2ZQb9Ny8hIs0sOL1C9cMw8N/cF9IJUX7RvQbnSxJszbHrxUbNJQity4e/vJ98JtYmKG4Pti0KZKRrTP1Vxw3Txiv5PMIifniqdtpaVDL5tHkOVjLiuerrxjoilWTeWtUqQPU4uzwJNsglPyIb8d3SHZPR8RaiuudoEuUlyLzRQrYfzx8AweooWO9bi0/xJUGwnbn+TmeCBb2OB3zrd5ru/PiINk9oLITtPlXIr7AElMZTtLVXzzcxGFyGuoWBNRD/zqhdb2X1SH0JmsUNofP6zSvQ5fBMr3QzrxopBhK6xh0sUdn2ubscSZ/fnlrSOeQL3ZQCiEJ32ul0Gq5S4mEnScCQFoejBemdeqouvevZe6V432L/bvmXVyzfX5rD/XcQGHoJRK9Gw05y8J/TEoeP6/nRTL6teWCu2LNgVYnebS
 Ec2LFiS7
 R1nxy7wpVkrMZ9ALxB8ESd4S1WiYfJLE9M2uLr2w/NSyOJAINPTI2FV4a1/j1ljBqvRJdGRrioINMh29KfMy84oKYu51gP9N+wjNrdL0NBy1mcGmSB+KXFiZcD4wH3zcAxgaUlHYJ/i3diOKH6zjSRWC4+emAQw3ka/97U3Q7YXOF6KyupiOUp0GNQkRt7eW7nSRAo/zu1k7Q9TQ7otucW3HS9AgwrCbuMXwgQybSAs8G3EvbAQxM/0Ir72EKleY4y2idRZQ/25c+tyPlvCEg3NpImZsDsdkcTK5wfNC2TF99mQXoysOY/acPHMEqHcNXqXS3SXayGN999t6eOsuN3xrezl+Yq0GXT4xxUxa17yig8smbec/v3k6uddmk74k2El8JWcJspY4tNeE3B36BxubTAOo/IDLcINOK7JvP+pDPjkh94BISGpAoTg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Borislav Petkov <bp@alien8.de> writes:

> On Sun, Dec 13, 2026 at 11:33:28AM +0530, Aneesh Kumar K.V wrote:
>> The followup discussion suggsted always zeroing in the backend as the
>> simpler approach, with a separate API for content-preserving sharing if
>> needed.
>
> What about those who do not have to or do not need to or want to pay the perf
> cost of zeroing memory?
>

The VGA mapping use case on x86 is handled by adding
set_memory_decrypted_nonzero(). All other callers expect zero-filled
memory, which can result in the memory being cleared multiple times.

>
> We don't shove mandatory and unnecessary perf overhead down the throat of
> callers no matter how much you talk procedurals here.
>
> Yes, it should be a very simple explanation why you absolutely must clear
> decrypted memory unconditionally. However, all I have received are some
> handwavy pointers to some threads...
>
> So NAK.
>

The overall goal of this series is to move allocation callers away from
the set_memory_*() interfaces to alloc_cc_shared(), with clearly defined
expectations for alignment, contents and failure handling.

The existing set_memory_decrypted() API interface is unclear about memory
contents after a successful call. On some architectures, private contents
must be scrubbed before sharing to avoid exposing them to the host. On
others, the transition can change the contents, so clearing before the
call does not guarantee zero-filled shared memory afterwards.

Consequently, callers needing zero-filled shared memory have ended up
doing:

    alloc_pages(... | __GFP_ZERO, ...);
    set_memory_decrypted(...);
    memset(..., 0, ...);

The architecture's set_memory_decrypted() may also have to scrub memory
during the transition. That can mean clearing at allocation time, during
the transition, and again afterwards.

Defining the resulting shared memory as zero-filled lets each backend
clear at the appropriate point and lets callers remove redundant clears.

No caller has been identified where the completed series adds an uneeded
extra memset.

Failure handling is similarly inconsistent across existing call sites.
With this series memory is leaked on a failed transition

-aneesh

