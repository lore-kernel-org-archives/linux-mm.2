Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EFE1C606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 07:08:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ozrZFqUe
Received: by kanga.kvack.org (Postfix)
	id C4B986B05C3; Thu, 17 Dec 2026 02:07:53 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id C22E96B05C4; Thu, 17 Dec 2026 02:07:53 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id B39486B05C5; Thu, 17 Dec 2026 02:07:53 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 4C4E16B05C3
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 02:07:53 -0500 (EST)
Received: from smtpin09.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id AA56B80202
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:07:52 +0000 (UTC)
X-FDA: 85552595184.09.0604C6F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf06.hostedemail.com (Postfix) with ESMTP id 186BE18000E
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 07:07:50 +0000 (UTC)
Authentication-Results: imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ozrZFqUe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797491271;
	b=vzVFFNciOFYcNUYqOuILDx1CNIGEmWq47S0Ukj276DzSba2p55Jiq/F4bTvCO6C/vMA7pq
	jvqrMQiOLuAJHO6gyHxFVwnteAgA1/E8zzGaeZ5gAvgg7C6Jti79WbpVI0zgGpy6KPRa0A
	0V+TRSNWoqCEaHHw18atQfIEZRH0k2k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797491271;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=jayGdWNMd318ZtixiD8Q/Q7ZsUZqPth9VDWegWvaHjw=;
	b=xTg6uSrzdU5ZWUnia2oeNot1ZEnrTi+QQldHO0QcJCQWa2L4h7u3JUTg31COCx4Zy23Hxl
	h5zP3578WebPWk/bxzav8e3Wb8ljd7Xal1hiTQ6A3h5j5dOztGWxTZb8m4nWVYP0E/f1+q
	6DCT54nqBQ+jUBuSa23Imu3CihdHeok=
ARC-Authentication-Results: i=1;
	imf06.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ozrZFqUe;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf06.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 9F8B461135;
	Thu, 17 Dec 2026 07:07:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 380241F01564;
	Thu, 17 Dec 2026 07:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797491270;
	bh=jayGdWNMd318ZtixiD8Q/Q7ZsUZqPth9VDWegWvaHjw=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=ozrZFqUeDrjusoKiXXf70MI/K7I5ro2SxyqteEgOexV2UGkmyOvSkW8yHpaYnx3JS
	 ccMiQ7BSc98y1m3LT0HtvYrvz1/rIYTV/yBR8NgT5gEZxfYTUFph8pkn1c9f4gkR4E
	 Ch6X2yx1Usx0RjJp8cwKeljc27xXHNkmombWj/zEC36FvZTZshPCCxQMMV2qQiAM0w
	 Dlh5WZB11cll23YKTsHXfN0WOecMR6W6PFgji4t9rmSOR0EZzrQpGm1HU0km3co3Qs
	 q4UQ0aTC4sdQVvCLDZiSvOVbw04EwFjVO2ntSgVkAJ5OcdoL+HilibQbEY7LcBejSy
	 MDA7HAOllSu1Q==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Alexey Kardashevskiy <aik@amd.com>, linux-coco@lists.linux.dev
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
Subject: Re: [PATCH v11 16/23] dma-pool: Align shared atomic pools to the
 CoCo sharing granule
In-Reply-To: <95fc9bb4-bafc-4ef8-934e-5239eb5c0912@amd.com>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-17-aneesh.kumar@kernel.org>
 <244c7754-f82a-4e9e-97b2-b00bfac28afe@amd.com>
 <yq5ao6alkazv.fsf@kernel.org> <yq5ald5pk82x.fsf@kernel.org>
 <95fc9bb4-bafc-4ef8-934e-5239eb5c0912@amd.com>
Date: Thu, 17 Dec 2026 12:37:33 +0530
Message-ID: <yq5a1p7gjsga.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Stat-Signature: 3gyzbe3z7urb3j1y5tcpr6ku8p6djzpr
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspam-User:
X-Rspamd-Server: rspam10
X-Rspamd-Queue-Id: 186BE18000E
X-HE-Tag: 1797491270-579172
X-HE-Meta: U2FsdGVkX1+yLwuY9hFHvcJIBvk8N2HWGMn1bjgmKSchlP9Yn3O2hAMyj3jVivPQVaLAK/Iikl3nd1blqy+a55aPAh4ZbhIHe1puIvY2BcMBwMNdaNIHnGnnx09HUCjC2/imQMhQMmvOezFrpZp4yNnB0e7N/l7kUA0nLjppA7EdsSik6w6HyX3nsBPO+0n3jtZFK78Y/PCmztev+XjCeRmnYCWEBIOrRJrko73P2sfQfkjUtciXnV4kufoumYpUKkfgAGgHJmvlu5fyCewV6RVd023d0PyIgB11FmbShBGvKcgl/L88EL5wZf2jBfq2rLUnGAeejiSHEh9jp31xzeZ85ChrVzNaC0/rnyybZGVNF6/WelP+t8EJv4whG6Cgd9hVPqRKqdMOF1KeA6NX1Rh2e9HY+qWo8qtXAtA0WxZxnM75VdCkpG+i7vIQS5i7fia5wKNAvnOmaaCBhcdP3ctgg4IfOziM/schfP65ST5Jh0jHbG8ocsqfG1pBJ9gHe9JSDhRQqn30icAb2zehWqmEssXy7eN0L4boXQLD+8F8IS4wfC4qpSHrUDlUA78VrhUMsSFiDQ65scXw1PLYBpqooF9nmvFrsiLkskAqi50NATkJQ31Sxe78XPzQ4KjGakq0fdqkuC/zaQZcerAbGA+AdEO7zqF6hCoAgb/GscAU4y3evSyDswY3klBe8g3vlpx2blwAuIahSBCu+Jzy/zC3Fk/WDcnrESJ2rjkwn1l25ZO21PwsHmVLFB1gDOH7mjIpQTF0DVUO6Yslq+Tww71NSP0c+nZ8OhkPp31+4Goy7WkAMScPEEzlqoAEuI4S7fL5rgtpnLaAC/0EBQTBnu2lE2e0wCy1Pta+hQYk3aI6+Dyvimnd/uJnvbbtyT+8S3xGeXjsk6aVgqGImp6GscFyAhhaQM0jXkB6HcfaBCUYA+SFCD1lSLQ7W5Ly08yRDrlK1PeYeBZd9e/Nxhz
 I6SBCDSn
 uXWk4UHR6jG+P1f19oNlCwcUCH3XCghg3kK5tOan5vjvCvjcawLk9xqaTHLkhGMnxrPvISC9YlCoAHT2GxTL+xHbEaS6CcWUW3EFD22E0P3NcvClJn8JTywSLEusynFUtE67y+ZSxJVlF17duKzLERp79sRENM/6BhonCuf01dc8dLyPGGxh67RAGsDcFMkieTpTWcTUsrr8Rm65lMrsCwx3AF+D1Vw1Ut4G/vcFCVrAoRvDp9tNfrdtWCK5JGID7PYh9PfYkqMMFQtyeWc93d2gXv6EhdDEAjvZ3LzazU0e4zNi2Nb3I7QK54qBFQ2SZfYd4y3M0wd54vCQfHnNlTtQB/THNterENR6dDLAf3j+l0IjtPyas2LsAoNO+xbFZT0jGmbbAgD3bWe1+KL0yi0VlXmEj7v3ob/oAbAn2zWg3qSGRK9TyKf4gigvosHjPTpgyEsNhG/J9b6UXsgo8yzz11wOr3wPEH1RtSNyCinxgmYE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Alexey Kardashevskiy <aik@amd.com> writes:

> On 16/12/26 18:17, Aneesh Kumar K.V wrote:
>> Aneesh Kumar K.V <aneesh.kumar@kernel.org> writes:
>> 
>>> Alexey Kardashevskiy <aik@amd.com> writes:
>>>
>>>> On 2/12/26 20:54, Aneesh Kumar K.V (Arm) wrote:

 [ ... 141 lines skipped ... ] 

>
> Back to my patch, I thought since we say "SWIOTLB is always shared",
> enforcing it right away would be easier to follow.
>

We currently use shared SWIOTLB memory in CoCo guests, but we track that
explicitly through io_tlb_mem::cc_shared. I think DMA addressing should
follow that field rather than assume that every SWIOTLB allocation is
shared.


-aneesh

