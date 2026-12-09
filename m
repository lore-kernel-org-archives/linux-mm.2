Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 19431606A68C
	for <linux-mm@archiver.kernel.org>; Wed,  9 Dec 2026 07:28:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kR+YI+UM
Received: by kanga.kvack.org (Postfix)
	id AFBC46B05B3; Wed,  9 Dec 2026 02:28:54 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AAC886B05B5; Wed,  9 Dec 2026 02:28:54 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 99B996B05B6; Wed,  9 Dec 2026 02:28:54 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 73AD96B05B3
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 02:28:54 -0500 (EST)
Received: from smtpin24.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id F2EB3140323
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:28:53 +0000 (UTC)
X-FDA: 85523617746.24.05222DE
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf16.hostedemail.com (Postfix) with ESMTP id 5729E180003
	for <linux-mm@kvack.org>; Wed,  9 Dec 2026 07:28:52 +0000 (UTC)
Authentication-Results: imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kR+YI+UM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796801332;
	b=5R4CIwBEyqsNAq8dM0m5KT+DjK2onduPzhnbz8naQObsyad6Xyo6nXsC92xahsIOjv0MaZ
	E3kiuv0izPPUGcLmRG72HercN0OlVmNcVfnQfQ4XhQeBmDhG6dyZme5f9jpwIojOpv5Bc/
	LQqS4XnA3BTnOshKtcKbP3tFzEMgyAc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796801332;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=sU9yXQVdf0SI0tXX0NCoe5vmUK3MPO621I1VUsyeLCA=;
	b=QNgHVG91mIxE3lK3N5RHr5SZ3pbSF9YbQrwlPhr5smNaOPMvH1519xdxlklLBugYGWEH9s
	UMrC8PMQJtA8qJdizBBo0XNa/OHuy9SwvpwtWlClvEV/pWpCKyq0rxCMfCZCeQUm7CFzKl
	8PRHdrcHMUtCaw5zv2gmbXNfdak+aSs=
ARC-Authentication-Results: i=1;
	imf16.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kR+YI+UM;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf16.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 7425942A31;
	Wed,  9 Dec 2026 07:28:51 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9059F1F0092B;
	Wed,  9 Dec 2026 07:28:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796801331;
	bh=sU9yXQVdf0SI0tXX0NCoe5vmUK3MPO621I1VUsyeLCA=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=kR+YI+UMY0f7Fv+14MXrLvGSEX0Wi6vYyRd8yrkD3nyNzYDcgiE+1RfUxnse/oLbK
	 ZJFWNhrxSZ2SPRURIHrjocF7mi64OcBPD8qZvbFJ1sjIze/9aTSDocXljzcmxERqXJ
	 ushEbPp7XXqhHV6CqBNL7YOVCM0WuHUR7pYLb9XmpVlywGDKS4OxBDrUrBwNVZzRBg
	 aSDcPM1eZ9glZMiflSWmBIdlUL0EegTjjySvykJqzTKJUsXgjyJ5GCH0u0Ug8D1+aw
	 zqA/Mhjn7Yt6R3kfgk+uq11oOF9xZzVf1QUowNOuSKdOFtqgW5JlDztNn8jdB37C8w
	 N4sKLJE+s08UQ==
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
In-Reply-To: <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
 <20261202095446.2029567-8-aneesh.kumar@kernel.org>
 <20261209064954.GHaxj6ErRX06c_GdtI@fat_crate.local>
Date: Wed, 09 Dec 2026 12:58:32 +0530
Message-ID: <yq5a1p7qud3z.fsf@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: tssk5jom8oiu7uz3ryn8ts6w56kjswrn
X-Rspamd-Queue-Id: 5729E180003
X-HE-Tag: 1796801332-593013
X-HE-Meta: U2FsdGVkX1+y2AL/70WMNys+pJLF9layU/87NPWkXzjjBN22zrinuQBOR+R6pnzFQ2cBcN83NFqpIWGivkT3Vh+BhcfNjZ2xg5T0SF6IBCERwcXvSDCZKf5DPas5pD0EyC2UGbVamAknoJx7sxYwlTqPpfyQZg3bsR03WzdwtPWSpwCwciakWH0OCoakOSeGOCWd4SlCiC3GQNQslBVkUmWYLp/3WSIv/bc2NL9OuTVAOwziOpylLdLhOT1nUXYr2VRdzAJSwLuA2FADbCP0yE/VH5XjuzKhoMahavrBLgZiVup90jtOyXDBkopCmSpNuMTKCIWIxJ5jCElM0wb8xt5LvyCadQymo/J9DsMcW0DUOanxLYVLt4V/F9Weth0Wgrlpb5By5Hqa32zEJE07BcLM8LA2hcml+Rt91/ipxH4bpsy3rcPvx19FfP0OSJusD8Hvcr4vIS4t9IkwIib9onI8fJBSqSz1jNVoZAhEuKuG8kJZBoiWhkMpiQLV675ISqlMMyCDs0uqHfnyKBfysoY/+XmLLAtkPFp627zcsOPk9J8rX/MWEV2A1KRKGRQ6BYgVK2e/qPjqN4qfUgn4xJHj1PwQMH2xkUSNsgi/YATf7Fmr8hJMfOcitAdXEf8B47KI+ngSK2aQuA+AbylwTKb2nl+I0EqEdqUtp4aJFtL8twxCAcvJi8C7u+Wtg5eo9CQaAg7fnJk39xDdpi58vwUcnqkqDotflW+kdM3WeDBfUYv7kH/Og26jzliBmAER/tntpCpnGDOt3On5UnqILCC6tnpTQpsvvTyrtUAXhhIvbFAvbsnGk8UqCB7FgVY1a4p5YPtiJmQJ63nfX0w7s/vgvY9iQ3amm2up4/JcBYIxgHIAhZWubasju3eLR1A5RhwLrVkIbPNDr1gBpal05rWSCmSV6OEvpSYanVhp6pD09u3Pt5S6bme4kkueg4k+jJICU0tEpY0CIIZ27tB
 X5ot8Ex8
 iAp4QEyG/BxQi3mqdAvzQqqXYAkrO0grIOd+iHrWbKo0wYwEFWr0nXb1PleUfoINQQh1zhoyXEN/si/u9chF/6SjG6lsEvkUT02pajWuOXSGjVt3s2/AOaLzwQ+H9iOqDnTo/PXSsGnOop89GdW8w0l+6eu6TUrdhVFFS4hFeBTVSBrmPeoHhHaxYRPcANSJ2xfBZEenDFBuklPgPlF1J7+kSNgpU6Z0a+vJnblebvgBVoxpDnSZ950UuaVQoYIt/twamTew1rWAKf8Ymdy0/vG9ClADK3Jz9luS0/Jucalk62XtxMGDr3pKG5BlxEkMmt1b+UAiGzWBhVPBb82tu78P1Qay62fFxHGDtI/zDsKQXSM8MQfyQg9ApOJ+MzsLzvclbyd+Z1uOSc1H6ycIe5oh0V3X8mAEh0OFU0v/swuW2gGcJflk5vkuSmQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Borislav Petkov <bp@alien8.de> writes:

> On Wed, Dec 02, 2026 at 03:24:30PM +0530, Aneesh Kumar K.V (Arm) wrote:
>> Clear the final mapping after __set_memory_enc_dec() succeeds.
>> Conversion may change the contents, so zeroing must follow the
>> successful transition.
>
> Must? Why?
>

The "must" refers to the zeroed-memory requirement this series adds to
set_memory_decrypted().

Currently, callers such as the ITS table allocator allocate memory with
__GFP_ZERO, call set_memory_decrypted(), then clear it again because the
transition may change its contents.

The series introduces alloc_cc_shared() and makes zeroing part of
set_memory_decrypted(). The allocator clears __GFP_ZERO from the
allocation flags and relies on the architecture's set_memory_* helper to
return zeroed memory, avoiding the redundant memset.

The architecture determines where that clear belongs. Some architectures
must clear private contents before sharing to avoid exposing them to the
host. Where conversion can change the contents, clearing must happen
afterwards to guarantee zeroed memory.

For x86, clearing after __set_memory_enc_dec() succeeds ensures that the
final shared mapping contains zeros.

-aneesh



The series update the set_memory_encrypted interface to always return
zerod memory. The reason being we currently does zeroing at multiple
places. for example if we want to allocate a table like ITS which should
be shared with the device/host, we allocate a GFP_ZERO memory then
mark it depcrypted. Since decryption can scrub it, we do memset again.
To avoid this the series introudce alloc_cc_shared, that make sure we
clear GFP_ZERO during page allocation and do the memset later. Now based
the architecture, the private to shared conversion can require that
memset before sharing or after sharing to avoid leaking data to the
unsecure host.

-aneesh

