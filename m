Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D5CEB606A31D
	for <linux-mm@archiver.kernel.org>; Thu, 17 Dec 2026 10:20:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XtPxzqkq
Received: by kanga.kvack.org (Postfix)
	id 0269B6B05BE; Thu, 17 Dec 2026 05:20:02 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id EC4886B05C0; Thu, 17 Dec 2026 05:20:01 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id DB2826B05C1; Thu, 17 Dec 2026 05:20:01 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id A3DC36B05BE
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 05:20:01 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 96343C0293
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:20:00 +0000 (UTC)
X-FDA: 85553079360.16.5BA735F
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf09.hostedemail.com (Postfix) with ESMTP id E401014000A
	for <linux-mm@kvack.org>; Thu, 17 Dec 2026 10:19:58 +0000 (UTC)
Authentication-Results: imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XtPxzqkq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797502799;
	b=H5OxD++z1OVPCFvOTGF4UyO6FgCwdXfyTkD4JcA5j1GLnF0MKNkwNBo4ycVsYvgd1sUxMA
	h2U6dDPmGBfsM76KaYSVSZ34xw2MmWESB6FrQg47LdxBDpditYvfKYcMgKHsoIeBgxEDwJ
	4cJiQo5S8XotYL/8sGk5EdH/x0b4b9E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797502799;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=9LoKOnpooVILC9/R4Lsi/3TpAsHUc/TbrsxQRAt5HZA=;
	b=YWoQRzM/JffOibebKkd7UfBK+I2KFvXcZ5orYso9cH8Mk7EIQ9aorWxZkHljStBqtURWCg
	fcsHNahPAxr7M76nO30DZq0cpUv0ihdj1oXFeIu9upzyfRSuyUjeWTizwPy6gqSK2plQOY
	/RIiDA5tbH/JRqMEp3DkHYtdj1Qpdjg=
ARC-Authentication-Results: i=1;
	imf09.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=XtPxzqkq;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf09.hostedemail.com: domain of sashiko-bot@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=sashiko-bot@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8724C6136F;
	Thu, 17 Dec 2026 10:19:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DA4B1F01568;
	Thu, 17 Dec 2026 10:19:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797502798;
	bh=9LoKOnpooVILC9/R4Lsi/3TpAsHUc/TbrsxQRAt5HZA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XtPxzqkqb9ELj0VhwvBgBtO1IlGur51xzI1aw/PqH425U7Sty6ixOungb6kbkteD5
	 o+2wvp+xE3QzVUy7TPj+WjyWDGiG+Ef/e9w2bskObn8itWQzwVU8d72OABaWlM6aN/
	 gcX4nmwwlvnjPnldxyPohMKgTADUMFHL6lMa79nIpU3b3TQ5onRXAUR7xTyJRgakll
	 L+s5z3t1m9pcX3T0faHQOi1qnsqaFbjo8gVb3vrpEKLaHFPn4gRISce0twVpwk1r6b
	 nLhaOfe+CIAxhRcJYE9g47zPFed0To+edudJKoMOP/o1NqnKJ3qcPdjdSfS6J5T4Sw
	 +tWCxZAtnIssg==
Message-ID: <sashiko-outbox-274993@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 21/40] nitro_enclaves: Document the slot pool
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexander Graf" <graf@amazon.com>, "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>, "Arnd
 Bergmann" <arnd@arndb.de>
Cc: "The AWS Nitro Enclaves Team" <aws-nitro-enclaves-devel@amazon.com>, "Jonathan
 Corbet" <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy
 Dunlap" <rdunlap@infradead.org>, "Marek Szyprowski" <m.szyprowski@samsung.com>, "Robin
 Murphy" <robin.murphy@arm.com>, "Paolo Bonzini" <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, "Stefan Hajnoczi" <stefanha@redhat.com>, "Andrew
 Morton" <akpm@linux-foundation.org>, "David Hildenbrand" <david@kernel.org>, "Mike
 Rapoport" <rppt@kernel.org>, diapop@amazon.com, mancio@amazon.com, mknaust@amazon.com, nh-open-source@amazon.com, kvm@vger.kernel.org, virtualization@lists.linux.dev, linux-mm@kvack.org, "Michael
 S. Tsirkin" <mst@redhat.com>, "Eugenio Perez" <eperezma@redhat.com>
In-Reply-To: <e633666e915d6f55a86e2be6ceef96a1f8464d99.1797067767.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
 <e633666e915d6f55a86e2be6ceef96a1f8464d99.1797067767.git.graf@amazon.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:19:56 +0000
X-Rspamd-Queue-Id: E401014000A
X-Stat-Signature: fg96gibds7nctxj4j3mssizyu4d6mxp8
X-Rspam-User:
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797502798-932113
X-HE-Meta: U2FsdGVkX1/vKkC/IDiH8KGWfH04cUI6q6E1p8Rw2eFT/sz3NNHHJvS1FOeczLPYpKvdFv13TYRahpKO1lwYnUeTNuCexYTEgYu18UTol1DDGxfwPE5aRs+2BVdg8OsRFlprPTSdtoi9aA3K6rD933XjYC75RE2SKy+jSWLWLhVkkvZEAl2nboTpcaesf3lZ8yg35s05xyAgEYzj49uMoDwYWHTflIwD1PelpnGzl+CGMoLEULm7vi+o8aUQnpqjn9VF5zeJQKvW1TQN4F7pgpu1p/3Q/QddxX+hmbvJ4iIm58+tq1RQqgg2GHz91qi9HxHpbry4Wsrpn99qrORYWHVP0aVnEM+9c4TUEtZeAY08hY2LY88rfZ5wv/4mkzv6bYWwj4evLbcckvh4fQj6kL52rx1m19fr8QlfQMXqJnohk0riWTK3BZXOCl2BQ0UW972AdoqRVseEbIu6MZ/lXkVXtlOXbadsnpbuioBOjjoQCXgVgkICRK+ZHHmRQKO3vE15m3nGO2hd3/r2fdqqZMtS4a5ILlig7U2Jw5+n2wvjvUAbGOS5AT9dNb5epem+EkI9C6+rwjaYAhifIkXSqqVI+ghR7EL93Hr+aMFc+kGPLig3a+RZF6MU9VTwJXl/uFdYfkUZVZ4o827dy+aPzD9mLYsU0ljD/0itSMvRqIfBqpUsPaSkxldnnHDmI0n9PbiU76TdPR4miFtjON/pKBNsXxTeBmJgrI99gd/dbWxAKTDfd2uJWIK4q7BH8PkT9UKPJQi4jhKSF4wDYAWpM5x2fRVtRqjhfuv2jOTtbrwbppR9vcRkDLNh56aoDAwvb1LgAUtyzy7W3fioLSfbYhKY4l3aQG5Xhp6WZ8HpP4BA4NSi0TFrIhLLUD+mcMz3PxNR9E/w1RJ4fMCgymGbvUThi0V4UrGIC2ftckM6udVoDMhhSXNTUW2XDUlBELsbcX7RSVe/1KaSVnHFu5n
 VbqaitMl
 1QolT0TfNh2HvY8eBdOWROGGHqYKnjqV8XZVQb/wP0B6M64MuhZyKIpnWWFJezYr6KTR5vAv8BRiEoMmGCsYNTR9VvM7kiYXPkjd9Fo8Mj7JMY4WBMK9/Ixh8/P6LW67kPdFYd5SzuPIP0LjALPsMg3o4AuLV8sTqqb6mQE8PdseMCvFgvcJA4YUg3iaz+s/xruAoW3I3sNoPVmdpwu3CLD8ZSpglcEMl/7+t0xOI3ddny4Kgqwn9J+F1PBdc5gN7sctDTgmHROqXPca7vwoA8EB0kS4QVA/z0SQuL1OMmAO6bglZNFVXrww84fPFhL24rzub/6whvLjKUzY58BNCbDcKFjeB3dhdT+5ovR15cu7qJ04LheKELxRi8nRG2iHD+au4hhQiRQabUJc2/t2T+mDWMJKPrCNlbluwbmLx7vcgWXX67ggFQMY8VA2BlnMh0VKcRvbugdwRcTcxZn3XrtxTWy4XZJgSMYsBgmYFzBFGeKb1vDnQgvO7IFrMICGcB7YD//n+MLQi6CQO4oaXS32Jlo2QUrsGDc9u6bKTMP3lPUkdkoxGcXR8ZkzYAP3cNIniTKP7SBML4gAgq/l5y/yE1IjzzEtlagOJxKdJorsKuxfwYcb2Ay4e4kZ48YjlO+chs/O5pofAimxq6ELi7bbjeDtD4SGv2p86OLGnZd6QBz3GJusBBoNkn2OiLAFn8bWo9jIU7skn7U9aZfTHY0g9w65YuuEv/pURtc7/wVdQeisg4WRcZsbP2RO7lubP2g0IE2dEDbLAPb4nxiCLG6Ac6ZpObYHfwdo8yzreZPDwcPAPgYIvxC5bo53WZP7lBzoV
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] docs: nitro_enclaves: slot pool doc omits growth and memory-pool
  sizing
- [Low] docs: nitro_enclaves: inaccurate probe parameter and granularity
  description
- [Low] docs: nitro_enclaves: inaccurate pool fallback, access, and NUMA
  description
--

commit 526effc0fdc54c7ce7a822e15117171cfaf89d57
Author: Alexander Graf <graf@amazon.com>

nitro_enclaves: Document the slot pool

This patch adds a Slot pool section to Documentation/virt/ne_overview.rst
describing the record and memory pools, initial probe donations, and pool
teardown.

> Document both halves of the pool: which
> device asks for them, what probe donates, how they grow, where the
> memory comes from and when it goes back.

[Severity: Low]
Should the commit message drop "how they grow", or should growth be
documented here?  This patch only describes the initial probe donations and
leaves out pool growth.

Commit "nitro_enclaves: Expose slot pool state under sysfs" later adds
slot_pool/limit growth, but memory-pool sizing stays undocumented.
ne_slot_pool_mem_donate() needs a 256 MiB CMA span for each aligned 128 MiB
run, rotated round-robin across N_MEMORY nodes by ne_slot_pool_donate_nid().

> diff --git a/Documentation/virt/ne_overview.rst b/Documentation/virt/ne_o=
verview.rst
> index 3cfc50f788433..16d6b4a2771c7 100644
> --- a/Documentation/virt/ne_overview.rst
> +++ b/Documentation/virt/ne_overview.rst
> @@ -215,3 +215,34 @@ An allocation lives until the last of the things hol=
ding it is gone: its
[ ... ]
> +pool carries fewer. Such a device reports the highest number of slots it=
 will
> +grow to, the size and alignment of one donation to the record pool, the =
size of
> +the base donation that pool hangs off, and how many slots one donation t=
o the
> +memory pool is worth. A device that holds the records itself reports no =
slots
> +and takes no donation.
> +
> +The driver reads those numbers when it probes and donates the base run t=
he
> +device asked for and one run of the granularity it reported, which is the
> +record pool an enclave needs to be created at all. Both runs are asked o=
f the

[Severity: Low]
Does ne_pci_probe() actually read all four listed values?  Probe only reads
the MMIO geometry registers in ne_slot_pool_read_geometry() and
NE_SLOT_POOL_BASE_SIZE in ne_slot_pool_donate_base(); it never sends
SLOT_POOL_GET_LIMITS, and limits.slots_per_donation is never read.

Also, ne_slot_pool_read_geometry() requires both granularity size and
alignment to be 2 MiB (SZ_2M) and clears slot_pool_max otherwise, rather th=
an
accepting an arbitrary reported granularity.

> +node the probe runs on first, through the allocator an enclave allocatio=
n uses,
> +so a per-node CMA reservation there covers the pool as well as the encla=
ves. A
> +run that node cannot serve comes from any node that has memory, because =
a run
> +in the pool is read by the device alone. Probing carries on when a donat=
ion

[Severity: Low]
Can fallback really draw from any node that has memory, and is a pool run
only read by the device?  ne_slot_pool_alloc_run() -> ne_alloc_contig() ->
ne_alloc_contig_node() checks ne_numa_cma_area(nid) and returns NULL when a
node lacks a per-node CMA reservation.

The device also writes record-pool pages rather than only reading them, and
scoping node indifference to "a run in the pool" conflicts with
ne_slot_pool_donate_nid(), which spreads memory-pool donations round-robin
across N_MEMORY nodes so one node's enclave zone does not grow alone.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797062402.gi=
t.graf@amazon.com?part=3D21

