Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 47F8C606A332
	for <linux-mm@archiver.kernel.org>; Mon, 21 Dec 2026 10:22:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m0MLkeya
Received: by kanga.kvack.org (Postfix)
	id 32AD36B05B0; Mon, 21 Dec 2026 05:22:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 2B53C6B05B2; Mon, 21 Dec 2026 05:22:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 17C836B05B3; Mon, 21 Dec 2026 05:22:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id CD50A6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 05:22:37 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 1EC424144C
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:22:37 +0000 (UTC)
X-FDA: 85567601154.12.2BC7B64
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf04.hostedemail.com (Postfix) with ESMTP id 9200C40008
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 10:22:33 +0000 (UTC)
Authentication-Results: imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m0MLkeya;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+peder.bergan.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+peder.bergan.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
ARC-Seal: i=2; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=pass;
	t=1797848553;
	b=Ynh9rsq1eGaz5W+0kXkTrOjUsXUFiqOK/FQx+Jx7xNDMiCj1ZAgpzAsh0/YapT2n0RCbrD
	1Y48+tc/FFdfpxjPM5ZlB8I4zGgnht6odVT5CXPSRDc1k16E7Apce86lqGRUPtFXbEYbSZ
	J1RMkLKJrAcxdTBuMGtzHlZ0C+wUI9o=
ARC-Message-Signature: i=2; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797848553;
	h=from:from:sender:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=3Fwkwx5IEZRkOK/5XoziBWlVgLppI7UbYxDcL3Y4LcM=;
	b=X/7BHXcqN/lLBUy1D2VqX3wGOoq+/X8v/6y9QRQmRwMPloHKq0tRgo8cJjfFdO22yVVRao
	S7CQEpufW6o3SxAzI6vbqxgRFeJEg/8FmhKEOt+j/dMRvV7qrL/N7LFfXkd0JPdHN2DviL
	1wkv6Zl4vl99uUes3gMh76xWQq63NDs=
ARC-Authentication-Results: i=2;
	imf04.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=m0MLkeya;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf04.hostedemail.com: domain of devnull+peder.bergan.gmail.com@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=devnull+peder.bergan.gmail.com@kernel.org;
	arc=pass ("kernel.org:s=arc20260519:i=1")
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BC8D540BA8;
	Mon, 21 Dec 2026 10:22:32 +0000 (UTC)
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797848552;
	b=sAa0IEdK/VfSs5SqtiS4EfcYvNFiq/biSi1PZc2RoilRv8/BDJlmF/oo+Ia9fS6wQokv
	 AHBSSZqAl3n23+/VVz5y12L6eoNjifbmSUvkUPRA6sv7bxYJ6O5HVjmEw2gQklMnlgEcZ
	 jlAdmrrSAWaUUJuRs0BK1UJxz5FiNnYq994SfFxXgXylPVpxEU3dtkD7OfNspP6P+PdnO
	 j4RDAyz3PxXXT8PbVaj8RhngpasVk1jNC+MSSJXyg2+5cGA3Tl+0qpE1nw8UXxaB0DmwC
	 VowxHrobfup7IRFuRrc/9c2qH4J6MpgLYchzUFTrP0yZeILr7z+zIJ3T4foSDwDUdxg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797848552;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3Fwkwx5IEZRkOK/5XoziBWlVgLppI7UbYxDcL3Y4LcM=;
	b=uSGmwfjkW7kkLEBEaL6N21OEaDrRdTU5nh8isITE14+jfFQUFpspA1XU3lmY0aVG1+0Y
	 Pd22GGYzOO7jyFaRLMxqYR3HwQdkhjS+QzXuy3dZb2bEh/7J1cTj9n6wVYIvMbuPBJX4Z
	 oLl8jeYsxsfJorjGEnSS1Z0QH91aDWSFihh9FnhbeDgihgNp4qXF5bc2RRGtwENRjBarB
	 Xu6SvseD/he466rqLDeVxFc6H8zC5jaWU5g0rcYpI5wq8KCEws1HkGuvXKyNHKrShRlGe
	 UJsTBWjBTew/ejAj1fITwnWkMRG6hMZMTN4PXnqkBPpPxkpmNPKNgLVlEJx4MVoivfA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 33D531F000DA;
	Mon, 21 Dec 2026 10:22:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797848552;
	bh=3Fwkwx5IEZRkOK/5XoziBWlVgLppI7UbYxDcL3Y4LcM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=m0MLkeyaiPA93at4ftbtrb/jS7SjvYLduWAWrL04OFADyNtxY+8w9kUM9Jx9/pjri
	 LXzvGLzZu0rMD4QybAL/RVSt8omUZWy7ouZrxF7anyPtb+C7R8iQVMMqvXVtAzSMpf
	 NwbCJxudaRKdX845kFVizz3rXrJiVHvsLQo/zEvW7zzM8/tJAL5BAbcLPqJQ2jtkqa
	 WAEMBcPS2DnH552SGfKWJyv9fCoZeOPranClMpHaeqM8qVxzbsnLinQ5UDrvGRt9y3
	 HF9/xcWR9FN/5p2qS/qUXEjKcZKMFMg6EViG5xaZHySHhD2OkEEeenZKWZlCDOU3Ce
	 5nYyYZu/uDMDg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B8B8656165;
	Mon, 21 Dec 2026 10:22:31 +0000 (UTC)
From: Peder Bergan via B4 Relay <devnull+peder.bergan.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 11:22:28 +0100
Subject: [PATCH] mm/madvise: skip the shmem swapin walk when nothing is
 swapped
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-submit-shmem-willneed-zero-v1-1-fcbdd62406dd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAOP9KGsC/yWMwQ6CMBBEf4Xs2Y3SAyT+ivFAy1TW0EK6gEbCv
 9tq5vQmM28nRRIoXaudEjZRmWKG+lSRG7r4AEufmczFNLUxNetqgyysQ0Dgl4xjBHr+IE3ce2t
 y2qb1oCyYE7y8f/Lb/c/5/YRbirEsbKdgm7rohlIVPG9eOQSekTwdxxdAosmroQAAAA==
X-Change-ID: 20261221-submit-shmem-willneed-zero-dfb2b2b767fe
To: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: Vlastimil Babka <vbabka@kernel.org>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 David Hildenbrand <david@kernel.org>, Jann Horn <jannh@google.com>, 
 linux-mm@kvack.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797848551; l=2457;
 i=peder.bergan@gmail.com; s=kernel-contributions;
 h=from:subject:message-id;
 bh=exjJu2s4UjgyeUzbV+n+p69FdW4ZcIuCN5dCiqFH+/k=;
 b=1gS86eg1PImeZSiRB//ebSGJ+52MWMIGNxCNvzArEzGwlouGq1fClkUJGWK+m5hB3ITJJHhbp
 oTziQRydSSIAF3sfgS1EIV3vA/Vh1/bVq3WiCbExQlY6g1nlXHm+gg5
X-Developer-Key: i=peder.bergan@gmail.com; a=ed25519;
 pk=39790pn1YZCulHBoUG1uiQI1Hm01EvhBEa2zVrS/yN0=
X-Endpoint-Received: by B4 Relay for
 peder.bergan@gmail.com/kernel-contributions with auth_id=1395
X-Original-From: Peder Bergan <peder.bergan@gmail.com>
Reply-To: peder.bergan@gmail.com
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspam04
X-Rspam-User:
X-Rspamd-Queue-Id: 9200C40008
X-Stat-Signature: 64uogsca3ipi7wrg5u9ainxa1pesimho
X-Spam-Status: No, score=-20.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797848553-267378
X-HE-Meta: U2FsdGVkX1+cpFygfIEtwbF8dr2ICzxGcQkSUeDysxJ7WQ3YMOIxXV8L6kHzzQq5XbNFJMQif5RXUsVhh7vnV87n5vcyatd0bklGEYoA6QHMYYnVKekNpS3Y8gurm/cX1OQ3jd6ymzlTutnbY8ACevariCivCBCyebGZp7ufOUgRZvmaFTuD5QxoKpDo73aQ/4rYJy3JVIUZYQB0mP5qKFO+qHIi/Btoh4pjMTYJRdN8ueNBee62VYjPBRC87zKtjE/Rv1arSc8tw+2SIATLSzMhZXPExkmDNa0VCUXrB7fSEi5TMTNjTIdei/aLq+y/nXWQBllG8Hy8Y4O0o10Mm32watk/7YwZ20e2q1xMq3vxT0VsHspSc4rv3wxmI+b8v11A2XrdrRFFdjXxYsrmRPw3RY1BgXnF2NKDFM0uIAeAZpxb7L8JXVCVvDXRb54+ii9HB2z83T3khGxrYITZ2CeFQedVNCFU0avkhRPI1/5gu7ZVNRvp9QStfRq/Uxy/Rg2e141+hZB9+MUZVS8VUm/6H60280CXdVlnjzGUN5ZJC8DY15IfJ8/zIFYlVvY41JaewCUkP5oz1goFvqkaYHwHPF1BiRbGb+aXyYbAhpFKp/vQGIhAN+qRFh+MEDqNfjYN5xrnvkok3Lz/+aUALkovtbnebPP6beC/7hZ9bZZMpp3uCYCqFMZTj+VBhH+SSEIpHO4jeGTBC8gdxl/B6gSQW1luF7qAw+xktBFG3qjubeVT+PrlvXMB+RuZSPnWNzXLM76shjeuBp3mgaAEE4blB5ZIJ0wfoTRScpv7ZqyRN9CB+I+HtGgHpqwqPVH4LaS0yL18H2JbUFTsyDtTDlmY8iSrPohQOWVOb2rSCyK9iWychBRrWIUeS5BMWuDrEmpd6WpX8yNnRpvAzPivOP+Mti0QkOCcB6fl62igP5AsB7tcG1EJXVy1HwXAq9XdeGG+v4Q/CGLI/ccvM+j
 sjFQHm4G
 otm7U7WqWt8ytW9NLs5JQwRJLqjyx8ujVpxlh5pxptbnCi+FTNpx8wN1G5E1OqnZ+8nkg68mouB1P7pJM7J14ilLVn5P2ZUlCRiOBbs44uoMXgeKgFK1oli74+0ffqJhaiNa6VTGuLqef4nPLnohP1Y2TneKQx19uI2KUp4HXHyzDL1YgjoEuivle7HcmfyLZpIc0MLSQSuAo4fxZlziyROCcqnYWrY8Vb5Wet59G0fihao08wpaVm3+4mMUnpwjw+JtM7LoKWIwSPD8yIXZKP56OqfpPTIwJ3janR/lHnFuN8tY0EzMNIbmOE5w+l0UQSHQprI6GUFDSBlt48P1yM1sHQmgu3UbzBW5B7fQ2cdPX0ac/WgGvyL7BpURXZA9DZnAQMBd38CUlLGT70pTVIwYo053xCEvALU8ce2qXjhHCAt4/VpGsoVaGi0n4ys/2q0TqLDEgUgawfYs/XXdT62wMHQrWKDSXVWuWjAfjJuANpdKGcHQ36FtV2OmmRidgusQRc2gKvJyujYhhy3/WMVF833oim4MionfiH56d9P8ngK4Q/UkntS8lamDl4Bw4tIAeHn38iR/s8fFm4X4xDUYOsRTk4Td/9bVwTlXnFgaBsa4ZPVEjVP/Vy0wS19hrS+wYdLmu7/ANvEqwNNdC41GVuIGXBZ+gY1EQpRcUN7R7G7lBSK9xj5ln2CrDfUxZ0bqhff6MfJTItMCK+ynhlX+H6nN3qk5ZvJPO1sdbNLJFz0U5BBvCaRMtzgoxW+outSWTcjRoWRtgxaqfQR6TZV0KKDdWX41G493a+oFBQOBKCQg3rhtQCEj2moMvpcUnPqW9wdq4f+rVjidBt4Yjwqey4gx1tFBKrw84yeZpXrvPs5XJh2MAi7D527laezYe4tIpjwUHrDPDdohQAO4RaPZtXGd8te3svuL0ZKGQPp0Bko0zLlqcV5LuGjIzx6o2XRlL
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Peder Bergan <peder.bergan@gmail.com>

MADV_WILLNEED walks the shmem page cache looking for swap entries
even when all populated folios are resident. Check the inode's
swap count first, as shmem_swap_usage() does.

Shmem increments the count before publishing swap entries. The
lockless check can miss a concurrent swapout, just as the walk can
miss one after passing its index. This is best-effort prefetch.
Keep the private CoW walk and the LRU drain in madvise_willneed().

I timed repeated MADV_WILLNEED calls on resident ranges of a shared
256 MiB memfd populated at 4 KiB intervals. The table shows median
ns per call over 24 pairs of boots on a Ryzen 7 9800X3D with one
pinned KVM vCPU. I alternated the boot order between pairs.

    Range     before     after
   64 KiB        109        77
    1 MiB        520        76
   16 MiB       7107        80
  256 MiB     112633       129

With pages swapped out elsewhere in the same object, advising a
resident 16 MiB range still took about 7.1 us in both kernels.

Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
---
For the resident ranges I took the median of seven batches per boot.

I also timed advice plus first touch of 16 MiB swapped to zram.
The median slowdown was 2% across pairs with one cycle per boot
and a zram stats read between the two timed intervals.

With 11 measured cycles per boot and no intervening stats read,
total time rose 1.1% in separate builds and fell 0.5% when I toggled
the check at boot in the same image. Both 95% bootstrap intervals
for total time included zero change. First touch alone took 0.7%
longer in the separate builds.

I also checked private CoW swapin, concurrent pageout, swapoff and
readback with shmem huge pages.
---
 mm/madvise.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/mm/madvise.c b/mm/madvise.c
index ebb4ce7daf6cb1..adbd756993a168 100644
--- a/mm/madvise.c
+++ b/mm/madvise.c
@@ -249,6 +249,10 @@ static void shmem_swapin_range(struct vm_area_struct *vma,
 	struct folio *folio;
 	struct swap_io_ctx ctx = {};
 
+	/* No swap entries to prefetch in this shmem object. */
+	if (!READ_ONCE(SHMEM_I(mapping->host)->swapped))
+		return;
+
 	rcu_read_lock();
 	xas_for_each(&xas, folio, end_index) {
 		unsigned long addr;

---
base-commit: a7074f67f842e58e67310f62c9c6cf7f575798ec
change-id: 20261221-submit-shmem-willneed-zero-dfb2b2b767fe

Best regards,
--  
Peder Bergan <peder.bergan@gmail.com>



