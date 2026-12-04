Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 203A1606A337
	for <linux-mm@archiver.kernel.org>; Fri,  4 Dec 2026 15:29:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZreWCF8
Received: by kanga.kvack.org (Postfix)
	id 386776B05BC; Fri,  4 Dec 2026 10:29:34 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 35EC86B05C3; Fri,  4 Dec 2026 10:29:34 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 275B16B05C4; Fri,  4 Dec 2026 10:29:34 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id E702B6B05BC
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 10:29:33 -0500 (EST)
Received: from smtpin20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 71B5E402F5
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:29:33 +0000 (UTC)
X-FDA: 85506685026.20.38F0119
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf08.hostedemail.com (Postfix) with ESMTP id 58E41160011
	for <linux-mm@kvack.org>; Fri,  4 Dec 2026 15:29:31 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kZreWCF8;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf08.hostedemail.com: domain of devnull+ayubjon.amazon.de@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ayubjon.amazon.de@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1796398171;
	b=anEKn1ULwj9NlZjpBEkrNHqDZZ+IdIBNL0HTjglo/54wwU1CP05n1TaAkrjDkTX4ubRvf0
	cq0zajBPhEPOjaGKODjiZg3aPcE7VmzR/FdEINSGYQJDtxXDkUrMkZA81GzF1r7kGej1BQ
	V+7FYRtKgKqA5O0lzF51QQr38AFywgk=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796398171;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=qimlImGU/BTWZEGcamKFlXB5b2+nJ/vkxn6kvHLiIG8=;
	b=NjOoBM47PEsN+TTN68QdOL/KPU7wX9zQ/rVbbRt6mwMfIXxrUZVAP9R8hBSvgv9KYOKuw8
	ULMVRaX6AWcRGE03CF/2AC23VcxZuF6vqgOp6JAVZi3sXIuAafZ5YgL12uxbsI7lYpnJ2n
	82iegjW47DZ2K4SQAPTneXMdCW9nnys=
ARC-Authentication-Results: i=2;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=kZreWCF8;
	arc=pass ("kernel.org:s=arc20260519:i=1");
	spf=pass (imf08.hostedemail.com: domain of devnull+ayubjon.amazon.de@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=devnull+ayubjon.amazon.de@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id E65D56293A;
	Fri,  4 Dec 2026 15:29:30 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796398170;
	b=i+5LXAqsIoVuBd6yHX6TBwguCX30m/RxtbCrYpbiqL+R2WWuH9d0bpgPLnQBE4XG4jc/
	 cNQcPGjshbVoXQBH+z3rLLDg/29YbjC3EBcGPu+NKrKgFU7KKMSlGry7RWyp1vck9SQlp
	 wuWojeniyL6ilDLRHsdNIBEkSiA4yZ9fA2p02pjgc+DcaaMODN1AAF0SUEjsPOh/8WFOg
	 8GdhEcXGn7uRisByXTkr/gFpSPSDjGqz4FWBh/QWpQxv90sbA1jVCOhvWKkmyGjt8fsm4
	 3Y5SuWhoMa/sEXi64TBQp6H6AeRt5QWkv++GhKqulvVhe035xZIxe7jiVS1mODwAKTQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796398170;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qimlImGU/BTWZEGcamKFlXB5b2+nJ/vkxn6kvHLiIG8=;
	b=BIK5mG2/02PUtHRG9C6VLtc2zBZWVnUnHFJJoeq/eCxtdPTu80KiCd2uUb39R0GPZjd+
	 Rduglin5QeU4moJCGkR6wR4qaxpSR6DErNydM72UO0fePEzlqoAN78XQgzkWdz5E/WY6P
	 1fvC5dt6HxcpM7+KW31cezI6oESr92EP6mB0TxsYhQ25lt2bwIahIckIoMjW81fetYQUz
	 dKS3cnsaiFQdqEVR93pXIzzY+mvRlcZrTTLVN0W2RAbKvyHQP6Gq9lOMQMlgTPPeqW2qd
	 SEAmlqWvA42GYJ/RHKNARBVLiP50AxJxCCiKX7caMgLsQTe1leh6AD2aNpa+D8/V3BA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC1991F00933;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398170;
	bh=qimlImGU/BTWZEGcamKFlXB5b2+nJ/vkxn6kvHLiIG8=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kZreWCF8FmAmjdZsRAZCxVr2xf14MWcbZlXtHN8Am4AJtCKkLDqZByFr0hikhbH0A
	 Vj/o6AFB1VCJ7D+laHFyxr8Ia/tyN+h0JhWs74YY/PK9/5SdQrPomgxSxevTCplbok
	 EeN+XR6vmwQu2w9t41KhQDt0FfkeQV2TvZgw9QDy39rI1yg4OH1pm/G5Yrd/RheNDZ
	 ejO6GxvMtadZaAZGuhdnZMIxX28AAhDIK3ZBjX3UL8ROSQ9oGW34H+hMWvn5eP2aYs
	 jh+H3r0b9wJZ9xwcSudg+6GaA4DZok2FKOh7Vmspmv55UJsp1FNaTFEAuFEH6gVNwn
	 znvSmUhRX/IMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2FC164DB9A;
	Fri,  4 Dec 2026 15:29:29 +0000 (UTC)
From: Ayubjon Qosimov via B4 Relay <devnull+ayubjon.amazon.de@kernel.org>
Subject: [PATCH 0/5] Mirror reserved memblock regions in linear time
Date: Fri, 04 Dec 2026 15:29:28 +0000
Message-Id: <20261204-b4-iomem-ev5-v1-0-ccf26a176cf6@amazon.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFjcEmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwMT3SQT3cz83NRc3dQyU12jVBMTC+NEkxQjSwMloJaCotS0zAqwcdG
 xEH5xaVJWanIJyAyl2loArggzW3AAAAA=
X-Change-ID: 20261204-b4-iomem-ev5-2e4483a4d290
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Mike Rapoport <rppt@kernel.org>, linux-mm@kvack.org, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Mark Rutland <mark.rutland@arm.com>, linux-arm-kernel@lists.infradead.org, 
 Paul Walmsley <pjw@kernel.org>, linux-riscv@lists.infradead.org, 
 Huacai Chen <chenhuacai@kernel.org>, loongarch@lists.linux.dev, 
 nh-open-source@amazon.com, linux-kernel@vger.kernel.org, 
 Ayubjon Qosimov <ayubjon@amazon.de>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796398168; l=3875;
 i=ayubjon@amazon.de; s=20261204; h=from:subject:message-id;
 bh=svH8/wD22SrHCW0AVXzMogzpwaxGKIdvvIKPGnmX2pM=;
 b=5XNt4lqnoQ9sKf2u8cx5S/GcTj1utWmr6GrzWoTZxnqXebXjOtNNdUNjx2HmdTtkemxehUNZI
 /Ktskth/dbtDrnu3HTxTjZpCdpZKDPewOiOiQry4PUFo9X1TKv7836+
X-Developer-Key: i=ayubjon@amazon.de; a=ed25519;
 pk=KnzbUPrer2U+2wk5baVXtcZeIH2YKoyiwWDGMJt0X8Q=
X-Endpoint-Received: by B4 Relay for ayubjon@amazon.de/20261204 with
 auth_id=1744
X-Original-From: Ayubjon Qosimov <ayubjon@amazon.de>
Reply-To: ayubjon@amazon.de
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 58E41160011
X-Rspam-User:
X-Stat-Signature: n8ty61by1o95y1xz1z9hrnsw9ogbmyse
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796398171-509305
X-HE-Meta: U2FsdGVkX19k9YBxl3DfMhOcTdVoDWFhX+0HQ7s6G4ohMedHv97lbcbYPfvnnVH6zVd1fDxWLeGke0aTYR59Nzr5rwUoPZhFkf2oi6VCCL7ToDrSOO/Y00U227yvJPzvJMQpog1I68xL0KaHt1pWrhGpZXGs/w4bp41n+JeWsAUy5qXlOWVCVIpge1N5O6I96YqLW21m+nGJhq5RSsrkPaLDvL5wqoL9/ai6+3RmzGz7s7SJmaHYdKo2LKxSMsjStOx7bDLtLdACtgQQolp0kTxV7FKuA1vPkEZMBQtbIrdasVP4BvuvFD1v67WAV/c4T7nni4NHD/ISAFx2ZWPepjvqkzGwEmUsb180qc6eLVrl46MGWHTPswjZOPJNWEJqpjo6z4vVDPcEPXFNaFmdoYa2wvq7o13WUYAtMP0sDS/nDwx3MZUbOiqRyXLmy5biINclzjW9+EMfVwUmVcZ0RIy+eO37i2TYnDFg22qiYypK7dTwdniLt/W59z/uAkn8+DFEG1wDSiEhHDwCst0w5xB1YAW1sfVDO942HvsC1qTYnebkYZR4R7tngVS96ZW7pVlC5FrsTMNg1ICp1SStrIw7bnDFE7XNBqn4So5JxhFnLUQf8zTEJxtZ6+2tW9wYKTatlOKAR7eSb55m20pjqg9i7ki7nTIs/19VrTAbJDjXAnKmq962Ep2NTGtQn4L6XfPkaL94Typ3jrViVVfSUVdT4GBPGCP/HpwzEIAJjcsAcyE2dX7gK+ZQ8Cmx6V9hTRSznpqKYnz3T4MFY3F5ut1VqyjVlfq0OCj+859jN2iLooQTkiX5qvcfc8S/+hyZ0F9tX3fylcziLYZefLsUF4Kg4NIAsE9ahbda/OSj9md8a0WsXEzDlyIDcZydHC0531CPvsFb0VNC19FJIaOIqtSSTQ5eo6kJtDH4U2GuPTsDC5L03ob/qVIOMEP2qSjZT6RlZrg6jjFnHnTyCsk
 3RjKsaIL
 LTHiMr7dOkq1T17IQssikee0kicLfQeI+Bw10gWaRKnDVcyBYtWDhSSAhih6ch/W5M//8j5EhYppVwsIaGlTmIj5aHHZdEHgNiBJkDynOYt/uxc7VcN0duQzlmQMnaF2YXcYPLQJOce7t8R+M8SRd8kA6tIYkHEacLrQG6y/PUp25+tdER0chEJVcCXq7EN2UfCTNtyKhEnmuIbkTLxY7oyrobiO4D44ZMDyEDVr/MJb6YfQsdnTL7Dw3VQ9zX5DrIhAmJGxWBLdBSyeA3i95iuGNB/KbeQursqOilRcq+Q1f8duvpR05WnuDmV1kfd7a5KYkC2bvOU2iXd4XmNgbmbi3xHKH0YDS0mJpfD+SoKxfotSTvQLlJ8v79QxCt34kejbZT86Y/a0vXydxReg8REMDed3MT1YZ8DHj/e6S8p/BpyZogf7R4AWRQni7g6l+nndWynCtdRPSt3Q+HIFEtPeLGZTciOgCA1aI2wstMm18EDY5CZkPPYIQmZarAc2oEHh4NgT/xKwv/9pXPuOrE6tKuJF48DZi/YqHkC877KeIGQXKx5Nh7VAQjjTPoW6hh6nuBwsyKHGmG4xfokKu4aQG6nDzhyT0gE/Cfo1wVrd4EmtU4sp2Utpv64Bzd42sM1AqAeQtfQZUpy044vGZGF5oANA/NaEcCJOS10N9jZ5ye/k=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

arm64, riscv and LoongArch each mirror memblock.reserved into
/proc/iomem at arch_initcall time with reserve_region_with_split(), once
per reserved range. Every insertion walks the parent's child list from
its head, so n ranges cost O(n^2). x86 is not affected: it reports the
e820 map in /proc/iomem, not memblock.reserved.

This matters once there are many reserved ranges, as in the kernel
booted by a kexec with Kexec HandOver (KHO). KHO reserves every
preserved folio separately, and memory preserved through the Live Update
Orchestrator, such as memfd/shmem folios or vmalloc pages, is scattered,
so the ranges do not merge. A host that preserves guest memory through
LUO ends up with about 3200 reserved ranges after each kexec, and this
initcall then takes 12 ms, which adds directly to the time the guests
are paused during a live update.

Patch 1 adds reserve_memblock_reserved_resources(), one helper for the
three architectures. It holds resource_lock once for the whole array of
memory resources and walks memblock.reserved for each of them with a
hint, so each insertion resumes at the child inserted or hit last: n
ranges cost O(n) insertions instead of O(n^2). The children it skips all
end below the new range, so the tree is identical. Patch 2 adds KUnit
cases that build the same tree with and without the hint, and compare
the helper with the old loop on a memblock table of their own. Patches
3-5 switch the architectures over. /proc/iomem is unchanged; dropping or
merging the KHO ranges there would be a visible change and can be
discussed separately.

The series is based on mm-new as of 2026-12-01. Patches 3-5 depend on
patch 1, so I'd suggest it goes through Andrew's tree (mm-nonmm), with
acks from the arch maintainers.

Measured in a 96-vCPU KVM guest on a Graviton4 host, standing in for a
large host, in the kernel booted by a KHO kexec. To get disjoint
reserved ranges, lib/test_kho.c was changed locally to preserve order-0
pages at fixed addresses with a free page between each (the stock test
preserves large folios that merge into a few ranges); that change is not
part of the series. The time is the gap between the initcall_debug
"calling" and "returned" lines for reserve_memblock_reserved_regions(),
min-max over the boots:

    ranges   before           after           boots
    3223     11.9-12.3 ms     0.17-0.18 ms    5

/proc/iomem with and without the series is unchanged except for ranges
that also move between two boots of the same kernel.

Testing: the KUnit cases pass under UML and under arm64 QEMU with 4K,
16K and 64K pages. arm64 and x86_64 defconfig kernels build with no W=1
warnings in the touched files. riscv and LoongArch defconfig kernels
boot in QEMU with an unchanged /proc/iomem apart from the kernel image
size; those boots have few reserved ranges, so they only show that
nothing regressed.

Signed-off-by: Ayubjon Qosimov <ayubjon@amazon.de>
---
Ayubjon Qosimov (5):
      resource: add reserve_memblock_reserved_resources()
      resource, kunit: add test cases for reserve_memblock_reserved_resources()
      arm64: Use reserve_memblock_reserved_resources()
      riscv: use reserve_memblock_reserved_resources()
      LoongArch: Use reserve_memblock_reserved_resources()

 arch/arm64/kernel/setup.c     |  24 +---
 arch/loongarch/kernel/setup.c |  24 +---
 arch/riscv/kernel/setup.c     |  24 +---
 include/linux/ioport.h        |   2 +
 kernel/resource.c             |  96 +++++++++++++++-
 kernel/resource_internal.h    |  18 +++
 kernel/resource_kunit.c       | 254 ++++++++++++++++++++++++++++++++++++++++++
 7 files changed, 370 insertions(+), 72 deletions(-)
---
base-commit: 1a7610248a3802e38124ce66b07eef12277be9a0
change-id: 20261204-b4-iomem-ev5-2e4483a4d290

Best regards,
--  
Ayubjon Qosimov <ayubjon@amazon.de>



