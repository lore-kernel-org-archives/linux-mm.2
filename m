Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E35EF606A330
	for <linux-mm@archiver.kernel.org>; Mon, 14 Dec 2026 06:19:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PpF/CSo1
Received: by kanga.kvack.org (Postfix)
	id BE4F76B05B3; Mon, 14 Dec 2026 01:19:23 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id B967B6B05B4; Mon, 14 Dec 2026 01:19:23 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A5D0A6B05B5; Mon, 14 Dec 2026 01:19:23 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id 81E746B05B3
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 01:19:23 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id DBAC3120170
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:19:22 +0000 (UTC)
X-FDA: 85541586564.08.97B7954
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf30.hostedemail.com (Postfix) with ESMTP id 4E08480002
	for <linux-mm@kvack.org>; Mon, 14 Dec 2026 06:19:21 +0000 (UTC)
Authentication-Results: imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="PpF/CSo1";
	spf=pass (imf30.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797229161;
	b=MUWdjI0E2n5QjhwyAedLw4bf2g8Pgthsv5XuuNo+OxBEFBPodGdMVx8gsuwdcHugi9GqVJ
	3HZQ6sy0tNvmqjeQuuzzj50BX8cAN/Twcn+SDNlVSMODynzrLQnHR/XaBPEnQsDmasWXtk
	Wxy4KyBLAr1r6oGBJ1fXhCpLdVfh5xE=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797229161;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=SjfAfSbii90j18EW+KknD+qoIrhPvrWq4PjiWjjLfRU=;
	b=ZaMomCv6dE+jErLXI9TRQuN/PiKlKvzu6Ip2SB0hvZx6hmdUx6mIxs2n7s74mzoVmqiD9T
	+zf/c7fEFA7QWWeG8snKT1CAMlQKnTwQVBQERL6GekA2JnkkufawMv4ADbv+LavmgnJSPt
	xutHLxZ0EwDoNOpLnZjdBbGCXTpCjEQ=
ARC-Authentication-Results: i=1;
	imf30.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="PpF/CSo1";
	spf=pass (imf30.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2E399437C2;
	Mon, 14 Dec 2026 06:19:20 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A93331F01564;
	Mon, 14 Dec 2026 06:19:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797229160;
	bh=SjfAfSbii90j18EW+KknD+qoIrhPvrWq4PjiWjjLfRU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=PpF/CSo1yHeplSWDjkPJdMgqUnUv8lhx1qN9xKAPP5el5VehAHnOswXaTnlXkuWGe
	 V+qb0IVoQjB/uMVcYnp+eEU39KtOQz45rRD2rKPzi/oIGn30QgkjXuwYEXv/81zKJp
	 3bTARvAhu4Eftu1j1SkbaIjmd2IkGHCuUgi52aybGjkFVcObe5O0KOVBOFOR18dz2Z
	 vsMef95HVH4MEbRQzKdRclH4Gz26k27HKV8ByG/cs9XQ8RDPz/5652ht6PRlvpwyhJ
	 uTfoB79JtnkzcudphzYKHMtHhTMSgFghVuamqFUPb+Pfx+siRnrr0C+AcZPswtvgpL
	 05BUcOBAk707g==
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
Date: Mon, 14 Dec 2026 11:49:03 +0530
Message-ID: <yq5ao6ao2xm0.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 4E08480002
X-Rspam-User:
X-Stat-Signature: zw5a7qj4m9js4cjmy9ggk5qmwd9xxt1x
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797229161-605946
X-HE-Meta: U2FsdGVkX1/zTY1QrtD5JtqEbnFBXWDmHKGnEDB+hj6XKqEtComntDPqx2zTD8kN+Mlf70cZ3J4bANdGtAJqU4aweXWA0OzbS53hkSlaa8mKCvooNS2xraktfPXAia9ZhNvD25EL1HD01SYJ0HJBr9LpXjLk3m7jH+SqPcUJCM20ecc967XiqwQsnipdWLOtJ+o4q/08Fpj37YnBA//pkpkQz9OoDRaYWU3if8OP8QXlJ+vGgUPwDq2Z+xAzl9PrbzY2Yk/am7LXhHeWdUA2ZcKTb1R1C/WZKCTOsc+yL+xZdAooahPpt7bHaY9Ge2c1uUxYSMfDQW8ZlpF7+GPX5WvS5eAKHIDxgKpAHlypFinWfOD4zF59zeQD1uPUIBHyA1wijOtkXGMtiLb1yUvnF3hAZujLL0k8pukY3sBeJJuSewqp9BBOieDbSzH/DQDdSvWoMjwz7y9vEvndBF8zGRDVAoH4qfJ5/PGRjzTlOWeCRYcK7KxhcQ08LUpD7d+/vkGPcvtbbwL3ngZjU7b6nMApDqiWUvGjnsw7ndz+wu3JQ0cRICy2yLz2gue/lzGNzevXr2uijqioFOApF6cBGd7Wg6zZtsJLD5Zxue0esndRKUziErlN1Zn2ICPXPxe5e+FzgpknWqxs+R8N9AfXlDNCNbSlVdDDle73SGN8WjCZRfmm4oqI5iB2WQTdjm3nOsChjQGtM1eSBIR8966LrCSe36+crtJeJr3WmiZ95xIgB9jpNn26Q5sukbtmn7f43LtOnTdjQ6nRE0XS+mut0omJjkhhhxoWRbjra+eYl+cjj3XRjR5WHTauPk8VYjZjMqrPSxlI7DJgrQSjWLx25sZbCkNhhJrrvylPmZv+BSlN4/yCRr6B+UrFFufuD/K/PBLy5PdQQam9MxDWtvFrFbMLRcnFYFS25OQqqqVC+SR7Z0A610phL8cxZ2FaSNc/p3jk/jO2w9s1FIvZyRd
 5S7zOOCd
 gQhTrdKkfjNqCyWsLIbqfvvS+M8+mllmTKJ6DrlXgTRq9XVw0JcPkfsxioI+3k1ZEwbQWxIaGzs8C30Pr8+yb8imaoThtvVcS9KqN44ZIIUh+BNvTqzyO8UUSuKLximy1PDl/mjSV2zTrc2zrP/Fpasg3pYegNCORNvMh+8eyHNKrxLXQhI1LG0hLFOfr4feLyqi/h5cl1T9u4B9dogc6Pa9i9lPU22eWXUEKu2Rice4ENXVPVwgnqWpzzpgMCiS2VYJcoCMr9/sxODPAhPGPbBxWKAws9ryVdx3nL2/sul+415IsevdqldvfaBe2hMfU4M3JSQEe+2bkLlVkEN1EMb6/gxJvcPYiJEVbQU0zxUbaH/IFVozdVXtnHbvrM2dcbsg0vFmhtC1qxHVmYrrABe0h684TNQ9v+/VOGFpgC8aWOc5X4k18eUSCgw==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Borislav Petkov <bp@alien8.de> writes:

> On Mon, Dec 14, 2026 at 09:28:17AM +0530, Aneesh Kumar K.V wrote:

 [ ... 25 lines skipped ... ] 

>
> But I'll take a look at the whole set applied to get a better idea of what
> you're trying to do.
>

I have v12 ready to post. It splits the changes more finely and includes
some of the x86-specific changes I discussed in my previous email. Would
you prefer to review that version, or should I wait for your feedback on
this series before posting it?

-aneesh

