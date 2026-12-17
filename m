Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53A7A606A320
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 05:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g133kvno
Received: by kanga.kvack.org (Postfix)
	id B708E6B05BB; Thu, 17 Dec 2026 00:47:55 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id AD2DE6B05BC; Thu, 17 Dec 2026 00:47:55 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id A10326B05BD; Thu, 17 Dec 2026 00:47:55 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 71C4A6B05BB
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 00:47:55 -0500 (EST)
Received: from smtpin30.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id 05856A75A1
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:47:55 +0000 (UTC)
X-FDA: 85552393710.30.42F61C8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf10.hostedemail.com (Postfix) with ESMTP id 5428AC0017
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:47:53 +0000 (UTC)
Authentication-Results: imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g133kvno;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797486473;
	b=O3nLIuxjFqTMJ80DEo1hWnFNwQNAwl6ZUBpqxL0dTk3ER34aU661ysHOGFPr6oBtprjSYN
	bsq7R5QPjnisjZ6wg2EJQvT6Mp8FA/v6uwF5MxXtY1G50jPRHB+NPGAyGHemRkPiUuQao4
	kNEEDapINBABp7FnWYhvNZOPz4ksoYo=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797486473;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=nocDb/ob7NhjBZS0gAKUt/+c/TClHbxCDw887Qh34hM=;
	b=t2sLDcq3QiAymUVo1hNoB7dnFS5aDbK6J2oBN5f1aH0H0ODZK+W2kF/oDw1IWzcITpCXsb
	oE2eFhfO43ACCzecWXqQZz0BOkifFzKwKqEI1POk8qNSFUQ1biltFGiliiNuBA7f7ir501
	frCfrfFFOknIoAeDZbaEo+dzSX+murk=
ARC-Authentication-Results: i=1;
	imf10.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=g133kvno;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf10.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DEDEA61FAD;
	Thu, 17 Dec 2026 05:47:52 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17EAD1F0156C;
	Thu, 17 Dec 2026 05:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797486472;
	bh=nocDb/ob7NhjBZS0gAKUt/+c/TClHbxCDw887Qh34hM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=g133kvnohXkPffQZRkvU1jehLryOTrQYEbJspyPWdH4pGRA5o+alQtuYrYUlQPK0F
	 D9jMJMFTJgHT/KVKUlPIFUFHsRXWxu3T3yqPH2nyKg+uvskcmK7ApL5/VtPs5RMycL
	 1A7EkjgVoP736EnuOop4+cO5NRI7YtNyKT6f+PLbdtyPb0D89BqQhnpwt+YObHrAJ0
	 cRKbP8nWNiegLv0q4mB+KUMddOXT5ZKoL3IjJpo7KF9uMdBE+8ZJkn4U+cLe2aFbz+
	 WO2QG/OmD7m89FGSK9VNC9bcnwyfhHdsWORw77kZavi1ktvL2aQlEcZ88zzp8bLZeM
	 Bh2drpm32djaQ==
Message-ID: <sashiko-outbox-274537@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 11/37] drivers: hv: Remove redundant clearing after
 decryption
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QW5lZXNoIEt1bWFyIEsuViAoQXJtKQ==?= <aneesh.kumar@kernel.org>
Cc: "Andrew Morton" <akpm@linux-foundation.org>, "Catalin Marinas" <catalin.marinas@arm.com>,
 =?utf-8?b?Q2hyaXN0aWFuIEvDtm5pZw==?= <christian.koenig@amd.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Joerg Roedel" <joro@8bytes.org>, "Marc Zyngier" <maz@kernel.org>, "Marek
 Szyprowski" <m.szyprowski@samsung.com>, "Robin Murphy" <robin.murphy@arm.com>, "Steven
 Price" <steven.price@arm.com>, "Sumit Semwal" <sumit.semwal@linaro.org>, "Suzuki
 K Poulose" <suzuki.poulose@arm.com>, "Will Deacon" <will@kernel.org>, "T.J.
 Mercier" <tjmercier@google.com>, "Madhavan Srinivasan" <maddy@linux.ibm.com>, "Heiko
 Carstens" <hca@linux.ibm.com>, "Christian Borntraeger" <borntraeger@linux.ibm.com>, "Sven
 Schnelle" <svens@linux.ibm.com>, "Dave Hansen" <dave.hansen@linux.intel.com>, "Kiryl
 Shutsemau" <kas@kernel.org>, "Rick Edgecombe" <rick.p.edgecombe@intel.com>, "Paolo
 Bonzini" <pbonzini@redhat.com>, "Thomas Gleixner" <tglx@kernel.org>, "Ingo
 Molnar" <mingo@redhat.com>, "Borislav Petkov" <bp@alien8.de>, "Haiyang
 Zhang" <haiyangz@microsoft.com>, "Wei Liu" <wei.liu@kernel.org>, "Dexuan
 Cui" <decui@microsoft.com>, "Andy Lutomirski" <luto@kernel.org>, "Peter
 Zijlstra" <peterz@infradead.org>, "Alexander Gordeev" <agordeev@linux.ibm.com>, "Gerald
 Schaefer" <gerald.schaefer@linux.ibm.com>, "Vasily Gorbik" <gor@linux.ibm.com>, x86@kernel.org, dri-devel@lists.freedesktop.org, linux-mm@kvack.org, kvmarm@lists.linux.dev, "Oliver
 Upton" <oupton@kernel.org>, media-ci@linuxtv.org
In-Reply-To: <20261216053807.127524-12-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
 <20261216053807.127524-12-aneesh.kumar@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 05:47:50 +0000
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Stat-Signature: wnku1r548bauqgqw6xsfnpmqiasesfbu
X-Rspamd-Queue-Id: 5428AC0017
X-HE-Tag: 1797486473-141616
X-HE-Meta: U2FsdGVkX18FAoHnzHH/cr3BQU3WrEc+WeZlrmpKshHa+7GNtPXXYK6DzroAKQVd2IVGWS5L2q0M8HxTIsDwn+Ew7+yftJQwnhrEfYBkPx/KcDj0n8SagKb0WX9S3PCVpNmRMzDBrplKU2gUrV6v38qoEOqOruyfvepsqAUO3hNznhNjJnS11MyQxIivP0sBcnrTAoH8p8b8LdQpjY0yiOl36JxEA06Wa9nxtFjjgFd5zr1DHgcZ7EI2RijD6NG9vrawir1HH5Z7nuhWaCivuhOrKT36FECGO8lc27oc4plrFpyZ8esazAUHPbnpn00InW8hkyAiqPzL3VRw92zHDVpYYFsNpN9Szw7mtVvkSkDHpV4nWK8FoE2qy6r0Sgzh1P8/HGhX+4B2TbxiZ1eN0kbjov65qAlaP9F4EYYc+MMUk/qgvJD8wijKyFq1CMUFlPiDNXKlDI6tYjIEKmL82BL6dGf3q5JAj82rtkdH1UgT8mXV5DjACW9aJrTB/eZw3Omv5lZRhcwf9GSyDeQnGw2uYTniVrHSYCMiURLAEl3NLBT2/rcHIqCZGOHrG/bxUuEb3MrZs/wUFrU6O24nSMIvVw4q3E48L+7bVmcvANf5IxhUi6/LAqGKEHBFxUPSsj9g3qIiYVLD0x9DWLrbRDXbNr04PvcuPWGrmplGAYSzfbye4l0mkt5PMk+MKO9zWBGGv+b91GvcUA0B8+jt5oM4QAwjOdLplxDVV5mZOOZ/lBBVlqhfqJW1fIbU/fkqP72juI3+YMMVDMiyyZiNhC9YD9xnQZ3t48n/6HUklT+Qo0+kzFMwF3Olny7Rw0lWnfREHjxAWEQC0GecGNbHfJGA7FNwBGu36qWu9/6D25XunadeCHCokTwxDFBzTrYZfdbcHkbvP/1NbjU8oTlPE3EiXS4D5YEIpTLnMhGx0kByM16H+DF4kscfZJQ4LM07dLTzu/DxDRy+Qvcctwb
 6mKs1I6o
 NtkZTqf7e3H2c+T3x4rOGdHXuWEIRmSx1cd5IPs1RWdw2sX3QsjcW6f0McgJzKcfFhuXs+G/J9QaDnUQC2ZwWCj46VmT4leEmQSMBPClHCPytMDY4zpsiKM6274SOYT/43i9xr0lWV5a1plj8XRpgHVNit5nzlF9+eQnpgSBN957fQY5oxtgzF0HOgUjMa4HQE607WRpga9fsAz9BHNbPodFuA+yEkWOdQefWsqRzoJoTEIYIUI84CBF3okEmeVNIZnEHpyvj3LdvG/ifEpH5pQDQcpfvzqcTZjGdjmF067Ool4JcHFmjeLRxv8QNqkC+b22gVEN96ZqaypwaM5wBM9HXvRc+Bp4OYkrKM0ai7WQh6IT7QjuqMHhkJDYAMlHa4BY8CWzS4M2IndlqxNmlnDCGtTSg3iTLnU+xa0GQaDDDDRPtTMWoed3pgs82dvapmPCAeKJ4pUuxJPVNEmwzPSx07fxY09suw2G8tcmUXFBSjufS1t3UJYNXET/UeBHnWYuBPktF5X5jif7wGkH5jeCSmk6BTBVNSepPN51sc3hRSRzSqnlBD4r0yuXF10t1xiyH1eco81g4WgMj2cDdlKMXAmK8vGNjuF39SQiVbpUl8bkD6V0Y36cV3mlV5TVicUckHWX1ZV+yS828erPPn+khI23hXzKn3BrzXoMojTzCL9aSBS8G6udlsVgc5KfNBM+dWGrY9PpVDUlSkhfi+ldAs8CiNYh7kB6fcxAOHX0w6JlRDnUD4QPYFpB9iatiDtdzcmzgfsJeRbPJrLoIc6bBYsAbTOENxGPc9r0OOODBl3FJniLG2rRt2g==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drivers: hv: redundant zeroing on VMBus ring and UIO GPADL
  buffers
--

commit 89e7794305dd99801d100d4deb41feaf5d247594
Author: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>

drivers: hv: Remove redundant clearing after decryption

This commit removes redundant memset() calls after set_memory_decrypted() in
Hyper-V page allocation paths, while keeping explicit zeroing when decrypti=
on
is not performed.

> Successful set_memory_decrypted() calls now return zeroed memory. Remove
> redundant post-transition clears from the Hyper-V allocation paths. Keep
> explicit clearing when a path does not call the transition helper.

[Severity: Medium]
Should this cleanup also drop the redundant zeroing on VMBus ring buffers a=
nd
UIO GPADL buffers?

Earlier in this series, commit "x86/mm: Clear memory after successful
decryption transitions" changed set_memory_decrypted() to zero memory
unconditionally on success, including on non-confidential VMs.

In drivers/hv/channel.c:vmbus_alloc_ring(), the ring buffer is allocated wi=
th
GFP_KERNEL | __GFP_ZERO, and then __vmbus_open() -> __vmbus_establish_gpadl=
()
calls set_memory_decrypted() whenever !channel->co_ring_buffer.  This zeroes
the entire ring buffer twice on every primary and sub-channel open.

Similarly, drivers/uio/uio_hv_generic.c:hv_uio_probe() uses vzalloc() for
RECV_BUFFER_SIZE (31 MB) and SEND_BUFFER_SIZE (16 MB) before
vmbus_establish_gpadl() calls set_memory_decrypted() when
!channel->co_external_memory, doubling zeroing from 47 MB to 94 MB per prob=
e.

Passing __GFP_ZERO only when newchannel->co_ring_buffer is set, and using
vmalloc() when !channel->co_external_memory, would avoid the extra zeroing
on Hyper-V guests.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216053807.1275=
24-1-aneesh.kumar@kernel.org?part=3D11

