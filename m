Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 859FB606A320
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 17:11:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B8vhG7SY
Received: by kanga.kvack.org (Postfix)
	id 5F9F26B05B4; Wed, 16 Dec 2026 12:11:04 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 5ABC16B05B5; Wed, 16 Dec 2026 12:11:04 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 49A316B05B8; Wed, 16 Dec 2026 12:11:04 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	by kanga.kvack.org (Postfix) with ESMTP id D60146B05B4
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 12:11:03 -0500 (EST)
Received: from smtpin04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 579D4120271
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:11:03 +0000 (UTC)
X-FDA: 85550486406.04.18BE238
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf13.hostedemail.com (Postfix) with ESMTP id C4AAE20011
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 17:11:01 +0000 (UTC)
Authentication-Results: imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B8vhG7SY;
	spf=pass (imf13.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797441061;
	b=TlI+4t2YBExFNh/Iw3H2mgNTuGvW38diyafAU9dsDGslULsrYSRl6AYDl6VGKBKd1OwCT5
	0zMBszVSrvrSpRj6kNFVyoeaEEk0LHQya2ymA6TpoOLtV0OTEITcE+NUy3mGdyLc31MBFy
	L2reBWQtTcpHqcIgt0xVXj/jm+8NaAs=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797441061;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=KjMUK32sH8FLfSzVcmjH57glqO616usCVzEXVNVsDUc=;
	b=XUKPKSRUdyU5B0oTeIwPZpbspBe4BUUeiifh2dX9jLbQk8Ys/b+oRTL/ty3l8xyZml7IDY
	UbQdDgCgJHqe9xEku1ohuUk3AYbIrUQFhG6m6Wpm2HZ9Ixsf/RILhaZun/hdrNMG03xRDD
	XcCiBpylOkxLpr2HKsAHToqM/5i2n20=
ARC-Authentication-Results: i=1;
	imf13.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=B8vhG7SY;
	spf=pass (imf13.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 40C1962E96;
	Wed, 16 Dec 2026 17:11:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 733F01F01562;
	Wed, 16 Dec 2026 17:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797441061;
	bh=KjMUK32sH8FLfSzVcmjH57glqO616usCVzEXVNVsDUc=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=B8vhG7SYgjZtM2kkhVuZ6r7glZWy3NhRkQqLfpNzEZKfPXOhCvUQyWUqu4ZvWgm6q
	 4dO5PhW1k1xs6AEGYhy4HESRjCT/xPim6dYsr7IlTfMJSzapBbtFcsy3Zk9IkjtYkL
	 yYBCiQAc2PpLLgvn6+SlAzjq2BQCzOUZrs65Zj3k9B7jPApK/MUm0b3OYnkSyX/l3Z
	 sfJI+Yonl5OsmBzpmQmFcKOfye7c5bDmuYboaBy+ERaOGjJGE+y4VAuEAyi1Xom/17
	 U90MXY2ISu4gDI4Hn0IT5WnQYSEygSiV0qiHw00frci+eLAcNZ+pqKYVpPlnHoRAQx
	 pkmtEV+P1XCBg==
X-Mailer: emacs 31.1 (via feedmail 11-beta-1 I)
From: Aneesh Kumar K.V <aneesh.kumar@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>,
	Borislav Petkov <bp@alien8.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jason Gunthorpe <jgg@nvidia.com>
Cc: linux-coco@lists.linux.dev,
	Andrew Morton <akpm@linux-foundation.org>,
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
Subject: Re: [PATCH v12 09/37] x86/mm: Clear memory after successful
 decryption transitions
In-Reply-To: <c099624c-0337-49fe-8cff-efecb3d03f58@intel.com>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-10-aneesh.kumar@kernel.org>
 <20261216071955.GBayI7m4XXa4-E-SsL@fat_crate.local>
 <yq5aecbhk4hk.fsf@kernel.org>
 <c099624c-0337-49fe-8cff-efecb3d03f58@intel.com>
Date: Wed, 16 Dec 2026 22:40:43 +0530
Message-ID: <yq5a7bh9jgmk.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: C4AAE20011
X-Rspam-User:
X-Stat-Signature: 4hj3jzq8y9oj8m1atxwtfxdppdo8p7jz
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-HE-Tag: 1797441061-435071
X-HE-Meta: U2FsdGVkX1+C/eFZX0aY6sn48Lh2ZvRoNgcHhbwrTC/KK5+IIfPAMP3I8XT0UU1dE/D/23RnSfWSnBOlUO8Iuy5ymOrSX2IHwI9bCODdQ3plB0XuzAW3P6U9p2s/sAFo/6DF+BbJNRHDPD7mQ3GWm9aRkfhuU24q+h+eW534Sr1IfnWHJQ/lRc7+FSX2kXnI1+4B8v5HU80pIPSU78W8bte03rCD7jQQ9M1K11JzRnW0fqdnz7Futw9O4YM0GcF+e5q83Q8znrQvyEB5Zxm/snqUiyRyevRS56q77gUN6vGwndkBtpNKW1t3uMh512JKbJ+XQpVJEIAtU4XxWGgO7otSoD+0kPDMwoq/KI3+trVmUPLhFw/wt2IRotdMyieqqEHtOWDoMfZZYr6Wdl88vVhtv8pLX1dKD2zylmq8hGScv/XMOrccYKhAyIPsICysJo8e6vuRIOVmDRZ/R1Y9q3Ekfu4ZEIQvb5VZ3r/Ise5/Kl5uPUI2mfJ0AYWWB6p1aKN8OBiTo8TOXrlNlI7w6TddXbH6/OTnbHvvky8TC27BBB0Jd0rWuqWQphXUMKKafPPGp1gqBDr/OpsTZMTpXetLVSWEDPpBI5mqhCGnDyyH2+7Udef9jZZj3bW8iDgl85Z9ntN1zYm2aDtdl54bzb8dy+fIr1FmgzpPVY4hnTDVUN3T0t/1cqsw1LWjVWAarFu39mWa3twQ+LoGxHH74cz20OL1HBQgjfrKTuiWnczlQ+X+JtUMEGCbtUKrcVIxoBBTDj3PAYpBr4xia6UGGhVy4VzO0s8h1byJItX7asfy2nUZlOcsh7Srw/IIfYUpql4b/CZXgxPIoePQwm4PToTEBQaYpDRONJiz7atZFzZ89oyFobyjuBJJmK9nAcde1DyOJwDcyrPmBD0mgqI97tyEUjA04WlO5H557Dh5ahntWMw8IQ+fSSWPVhs5zuxdyKa1UhSOFmPuaEJjCkV
 j/Q5koWy
 x4hVRKfM6keM6OIxnFYqu+XmOCq3kt1hyAwtQlGIPX85Sq6kn4WjkFqOpmNh902i3UOBOSMTxgkFn4GsRZibos57ymR92w8BbXiW5oxWhZmaomFb7E2ebh+CpsD6jxDPnHE0RIe3qjSxJmIokLnCfH6VKwDQ0RFnWrA491olp+ksMBSndIJ/UwncBfUeedn1qyMAFD4RJQ8ABWOSVkVLyBDEqzsTh/Sb4YglKvaKDmQPDzLOOmLxViX7F65heAKs5vZPgGLKupdT/FLxGm8E9jokQecYBQTqpJeAnMDMMPfRBn1frRf6O/sNOWoPf1cqF9mLKk7/MZVmB1/gTwW4aMul50ZdWrWnX5jRjPVR8phvUhkO+y4f9CwWq6Diayygm0nXxpfm/dVjE/4X4q+78pDyLtikAhzXw3S+yrbpNotBY4lZfBJPkKWWyXqbeYdNVeip3W7ayZJqWuoGrjcXYZX0sLg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Dave Hansen <dave.hansen@intel.com> writes:

> On 12/16/26 00:35, Aneesh Kumar K.V wrote:
>> Catalin/Jason, any opinion on adding arch_cc_make_shared() with this
>> zeroing guarantee and using that for CoCo private-to-shared conversion?
>
> Aneesh, something is wrong here. I think it's because this series is too
> big and trying to do too many things at once. It's at v12 and on its way
> to v120.
>
> This zeroing stuff should be its own series.
>
> When you do that, it would be nice to have a single, coherent list of
> all the implementations you're trying to cover plus their required and
> desired zeroing rules.
>
> I do agree with Boris that the current implementation seems to conflate
> the memory allocation *user* need for memory zeroing with the platform need.
>
> Also, I suspect this is trying to prematurely optimize things that don't
> particularly need optimization. In the TDX world, for instance,
> converting a page is a really heavy-duty operation. It's
> slooooooooooooow. If the page was cleared twice, nobody would notice or
> care.
>
> A _simple_ implementation might be to do the pKVM-required behavior
> (clear before convert) universally. It wouldn't be optimized for things
> like TDX, but TDX also wouldn't even notice.


The API I am adding, alloc_cc_shared(), need to guarantees that the
returned memory is shared and zeroed.

That means we need a memset() after set_memory_decrypted(), because
memory zeroed before conversion may not remain zeroed afterwards. For
pKVM and s390, we also need to clear it before conversion to avoid
exposing private data to the host.

So one implementation could simply be:

    alloc_pages(gfp | __GFP_ZERO, order);
    set_memory_decrypted(...);
    memset(...);

with the usual error handling. Is that what you are suggesting?

Another option would be to add a __weak arch_cc_make_shared() that calls
set_memory_decrypted() and then memset(), as below. We could override it
on s390 and arm64.

int __weak arch_cc_make_shared(unsigned long addr, size_t size)
{
	int ret;

	ret = set_memory_decrypted(addr, size >> PAGE_SHIFT);
	if (ret)
		return ret;

	memset((void *)addr, 0, size);
	return 0;
}


-aneesh

