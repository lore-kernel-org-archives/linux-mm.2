Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C255F606A323
	for <linux-mm@archiver.kernel.org>; Sat, 28 Nov 2026 16:55:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZV9834Xk
Received: by kanga.kvack.org (Postfix)
	id 4EAB36B05B2; Sat, 28 Nov 2026 11:55:13 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 49BCD6B05B3; Sat, 28 Nov 2026 11:55:13 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 38B246B05B4; Sat, 28 Nov 2026 11:55:13 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 16EFF6B05B2
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 11:55:13 -0500 (EST)
Received: from smtpin07.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8F04840698
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 16:55:12 +0000 (UTC)
X-FDA: 85485128064.07.D7CA979
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf05.hostedemail.com (Postfix) with ESMTP id AAE3F100002
	for <linux-mm@kvack.org>; Sat, 28 Nov 2026 16:55:10 +0000 (UTC)
Authentication-Results: imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZV9834Xk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of maz@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=maz@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1795884910;
	b=aG32ph67mj9EhE0jMKK354dsR5JpcMji/BJLGRtNabtDSEAQD8GU+wSHFPIIJorkcq9nGj
	7sSnk7+cMN6bgm2ss+l6StDPxFQxqX4GqQzIzGaUyGJ0QdVSEgF1NTlkk9D4PWnUVBUSsX
	H9RGEHz8QemUsrF9NXqLxMt6u80On1I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1795884910;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=h2ENexUCBhkNsWkRgHkzLOUWRacRGmp4QAZHr0elrJQ=;
	b=YQrqv3B1aBXje0aVF/YPK5uhNV1pPAyyHlY4uAM/j6PQ+mATYeD8Oa42+R+qGgbdZgYnEx
	M/VD/YiUMTXCXCCJ9GhvWCzvWCXMLlaNQUFEh66HoF2AcOwpHyBpaxkrl/m2bkukPV5Xpw
	HKQ/KkVjP/S7mz/bbwjONSJ9FFc8F54=
ARC-Authentication-Results: i=1;
	imf05.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=ZV9834Xk;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf05.hostedemail.com: domain of maz@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=maz@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id DDC4D409E6;
	Sat, 28 Nov 2026 16:55:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BD941F000C1;
	Sat, 28 Nov 2026 16:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795884909;
	bh=h2ENexUCBhkNsWkRgHkzLOUWRacRGmp4QAZHr0elrJQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=ZV9834Xkw3/C0gF0g1sIEKsQ9HgcX02qZytb3Vzs3rV/eDXTXAMBR7Vo3tHNODpU8
	 dF7lLOz4Qi2rcVCkhQmVElHgKXcmGYHQo3At7VhDbuKTtilBpItg7A3ZAoMRZ1UWlj
	 z1qxcC+0Fg4o+3SAnDE1kovMwsjXDK/Cn1e9myCeFAlYUg56dfPZSfKZdwY4O4Qwtg
	 OLyeuG42Xw8Cr10nTKMVlKqcWypNhR1aOS4TCrNDyeQua2QDNEPvqust5Y9C681aOF
	 HANCbJ8Jd2ui4EMhH6ki7RMOKniA4tdOjrSqibLOcpMI4GbbDvtzUTmTN9l6YxrHD9
	 QR5+mV0dLFOsw==
Received: from sofa.misterjones.org ([185.219.108.64] helo=goblin-girl.misterjones.org)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xXLha-00000004S0c-2SwB;
	Sat, 28 Nov 2026 16:55:06 +0000
Date: Sat, 28 Nov 2026 16:55:05 +0000
Message-ID: <86o6b8yjyu.wl-maz@kernel.org>
From: Marc Zyngier <maz@kernel.org>
To: Jason Gunthorpe <jgg@ziepe.ca>
Cc: Catalin Marinas <catalin.marinas@arm.com>,
	"Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
	linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
	Baoquan He <baoquan.he@linux.dev>,
	Mike Rapoport <rppt@kernel.org>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Christian K?nig <christian.koenig@amd.com>,
	Joerg Roedel <joro@8bytes.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Robin Murphy <robin.murphy@arm.com>,
	Steven Price <steven.price@arm.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Will Deacon <will@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Brian Starkey <Brian.Starkey@arm.com>,
	John Stultz <jstultz@google.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Radu Rendec <radu@rendec.net>,
	"T.J. Mercier" <tjmercier@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H . Peter Anvin" <hpa@zytor.com>,
	Kiryl Shutsemau <kas@kernel.org>,
	Rick Edgecombe <rick.p.edgecombe@intel.com>,
	"K . Y . Srinivasan" <kys@microsoft.com>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Long Li <longli@microsoft.com>,
	Paolo Bonzini <pbonzini@redhat.com>,
	Vitaly Kuznetsov <vkuznets@redhat.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: Re: [PATCH v10 04/13] irqchip/gic-v3-its: Allocate shared tables using CoCo shared memory allocator
In-Reply-To: <20261126163137.GQ246011@ziepe.ca>
References: <20261116091137.94252-1-aneesh.kumar@kernel.org>
	<20261116091137.94252-5-aneesh.kumar@kernel.org>
	<awQd81MwZqi55gf8@arm.com>
	<yq5aa4mybbmv.fsf@kernel.org>
	<20261124134621.GI9566@ziepe.ca>
	<awhVoDXluqpncgcd@arm.com>
	<20261126163137.GQ246011@ziepe.ca>
User-Agent: Wanderlust/2.15.9 (Almost Unreal) SEMI-EPG/1.14.7 (Harue)
 FLIM-LB/1.14.9 (=?UTF-8?B?R29qxY0=?=) APEL-LB/10.8 EasyPG/1.0.0 Emacs/30.1
 (aarch64-unknown-linux-gnu) MULE/6.0 (HANACHIRUSATO)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0 (generated by SEMI-EPG 1.14.7 - "Harue")
Content-Type: text/plain; charset=US-ASCII
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: jgg@ziepe.ca, catalin.marinas@arm.com, aneesh.kumar@kernel.org, linux-coco@lists.linux.dev, akpm@linux-foundation.org, baoquan.he@linux.dev, rppt@kernel.org, pasha.tatashin@soleen.com, pratyush@kernel.org, christian.koenig@amd.com, joro@8bytes.org, m.szyprowski@samsung.com, robin.murphy@arm.com, steven.price@arm.com, sumit.semwal@linaro.org, suzuki.poulose@arm.com, tglx@kernel.org, will@kernel.org, linux@armlinux.org.uk, benjamin.gaignard@collabora.com, Brian.Starkey@arm.com, jstultz@google.com, mark.rutland@arm.com, radu@rendec.net, tjmercier@google.com, maddy@linux.ibm.com, mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, ritesh.list@gmail.com, sshegde@linux.ibm.com, agordeev@linux.ibm.com, gerald.schaefer@linux.ibm.com, hca@linux.ibm.com, gor@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, mingo@redhat.com, bp@alien8.de, dave.hansen@linux.intel.com, x86@kernel.org, hpa@zytor.com, kas@kernel.org, rick.p.edgecombe@intel.com, kys@mi
 crosoft.
 com, haiyangz@microsoft.com, wei.liu@kernel.org, decui@microsoft.com, longli@microsoft.com, pbonzini@redhat.com, vkuznets@redhat.com, luto@kernel.org, peterz@infradead.org, dri-devel@lists.freedesktop.org, iommu@lists.linux.dev, linaro-mm-sig@lists.linaro.org, linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, linux-mm@kvack.org, kvmarm@lists.linux.dev, patches@lists.linux.dev
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false
X-Rspamd-Queue-Id: AAE3F100002
X-Stat-Signature: 6zwe5smtkbd7ax3zj1h3t8wfogo6rwus
X-Rspam-User:
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam04
X-HE-Tag: 1795884910-144204
X-HE-Meta: U2FsdGVkX19Y8kqe9j6ccussK8aMeH3WGhNacYAtu9rHiUPZjjhvE2tgb/qXv/J2jMV2zQxqdpRIF6rO1mNy5TC3yaNdsGYr2s0AG66Do4UuR+WvN76TIGBovlajY1Vv5O2kXZ8mSrWsKzVw4neTw6MZSb6VxqyJadBclMhqfV2Wh7qkhYpqB4V+clTumzeysWsR1X2xdXk6f8lyI9tTaPkIkwnWC6fbE95zD/XfbfohIW0UtGY0Z0N92/Y4shkdF86Kwap9WNxFIjzk546w5N3VCYibDNZGBlk6Mfqcp4VH6sN9LntX/qW/VJyzsAO1rFEOUbjOENzdygZErGkgTl+M/it+NWTb1tOsSOaPamn65asOYTwI14oUKZMl8NJbAMQxTJrjZP3Aajh8QEcvVpKPcrOEkumMJFKmJK64lE/+fbTMN9N6La6jkis5PrKBOqfoezWPhqLBTjQ6vICKeuYaE7kfSNAj+XAVlqtHUCkcPyfcycwefVMNcePJYCfvTJ64qaAH8IczZMkT1fYkrEva1sa7J8Cgkob6pJI20MGD7LNhlTAzY2WzFreEXcxu9faztAlq0BpeZV9eNfBBQcszoIIaP4/cc9qegkIhYc9g7p0FtwcdwUVVdDAcaZp+DIGPKcBPPlNsqDk4KPoBRCo08GlUEjX70pgKK97fGP2GzRyWFK0GWI2B7/AEK5i01JeYlF2zcjGiYkGT1OQs9UQKmDcveEABeEquCbJjRtxFhmx7VwP9G74lPOhdmY+iKBNkMR7ptK+RSk3kYLiBSlwKGd8d+VlN6Osw8axHpo1IuIqVJQ64Ur5fcawHK1ymcuWN+iqPROxjtvSwvVQEQvmMuCnk+iPpg9W+yoBzscJFeUtHl28sS5UXcXb6khCNxiMIObRkYjf5kiljH4XZ/c+oARKhHFh5HsZWSrwY8GJ04JRWFuF2XPFJTM89fiRYPsz1lRLeHRorTEZ3t+P
 GQv45/ZG
 XNRxkNa2R/5pF1gBzkIsS7vj1OQeQl/pEvl5k0i9l049hdoDHczLyH/ctdvxzZafGhwXRydUCS++Ex/IR4PPk0/h7HWPDhOE3DdPiGQrQ+WEc/YP5+zJNo5XFwfMEjK6ftR3YQRCZw2OSmt6USWL0CAjIysZdP3TLDPsHrgw/h8uRtRIJNnOe+bK9bCbHcpLZuUDVV+4sUSmueji7ylO6ymX9bwEar0MiMHx9DlZovFiHcqhpAqI5iEIreSRkb4hxYeXt60XyW9FIi/1V3bgNjtjeonJzME5gGagqmIl+VyBS+mucBShEXHJKgIk53DSH0KuI4go3BXkB4amIDLdTqkMkOiWKPmGq7MPMOaVOVYsQNDjX5gVcMEUJVLJ/k2j814PEc6nk90Uu25ZoOe1/JZlWLTAKAiAl9/IEwPjKFidl5Uk7DQiFzJKb6L9qus6JS9cmllG7WEmAqapqB9/PBOA5DH2a/byahc9w6HPYGayvdFHJ94K5eesUlVzR1TpPfK4W+72E7r2K/5X/bOfsHNVRKvoVZlmPft+k4G1ZUOnrRAhQqbTSc7J1tgT2adUeM08Hzjisws89Lb4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 26 Nov 2026 16:31:37 +0000,
Jason Gunthorpe <jgg@ziepe.ca> wrote:
> 
> On Thu, Nov 26, 2026 at 03:52:00PM +0000, Catalin Marinas wrote:
> > On Tue, Nov 24, 2026 at 09:46:21AM -0400, Jason Gunthorpe wrote:
> > > On Tue, Nov 24, 2026 at 07:00:00PM +0530, Aneesh Kumar K.V wrote:
> > > 
> > > > Taking Jason's feedback into account, we could have the allocator
> > > > request compound pages and recover the actual allocation order with
> > > > compound_order(). That would avoid passing an order to free:
> > > > 
> > > > void *alloc_cc_shared_node(int nid, gfp_t gfp, unsigned int order);
> > > > void *alloc_cc_shared(gfp_t gfp, unsigned int order);
> > > > void free_cc_shared(void *addr);
> > > 
> > > It probably shouldn't be order here, that is hard to use. Just size_t
> > > len
> > > 
> > > And round up internally
> > 
> > Minor point in favour of keeping the '_pages' naming and order is that
> > it makes it more obvious what alignment is returned for code that needs
> > it like the ITS. Otherwise we can just document it, I don't have a
> > strong opinion either way (only that it's simpler than what was proposed
> > earlier).
> 
> All our allocators return things aligned to their size, does ITS need
> higher alignment than that?

Yes. The ITT is always 256 byte aligned, irrespective of the size
(5.3.10 MAPD), and the command queue always aligned to 64kB,
irrespective of the size (5.2.8 The ITS command interface).

This mean that you can end up with a 16 byte ITT aligned to 256 bytes,
and a 4kB command queue aligned to 64kB.

We can of course avoid all of that by wasting even more memory, which
I am definitely happy to.

	M.

-- 
Without deviation from the norm, progress is not possible.

