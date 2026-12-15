Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D29BD606A31D
	for <linux-mm@archiver.kernel.org>; Tue, 15 Dec 2026 15:47:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KKN94hbr
Received: by kanga.kvack.org (Postfix)
	id E3AB66B05B1; Tue, 15 Dec 2026 10:47:52 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E11FA6B05B2; Tue, 15 Dec 2026 10:47:52 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D01D76B05B4; Tue, 15 Dec 2026 10:47:52 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id B0E306B05B1
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 10:47:52 -0500 (EST)
Received: from smtpin25.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D0F5F1C3BFF
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:47:51 +0000 (UTC)
X-FDA: 85546647942.25.304622B
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf12.hostedemail.com (Postfix) with ESMTP id 147A440018
	for <linux-mm@kvack.org>; Tue, 15 Dec 2026 15:47:49 +0000 (UTC)
Authentication-Results: imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KKN94hbr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797349670;
	b=jZ8YVhTQ1v9o+AtD+g66kj2ZkeyJQxM2WREWuDTjGM3liF/5c5vaCT7g7uxVTOIvxhs8Ul
	JNdM0d46jtlbHoFbwk/5Jd+0OtFzGO/nApOyXFg85VDryohw9I83i3vUyB3MFnPmJAXsJZ
	9EQVg6B/1yV1DHkiBr1fuEEpmmJK2S8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797349670;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:in-reply-to:
	 references:dkim-signature; bh=BzlFynHwKmd51l6r7T2JVIu7U/VPvCCDDkyOfZXkB2M=;
	b=tcPrsnzBJNyuiTO/VII1skJQ8/oZxb6fkTlrYCkczN1MWypL4OHZkDkiJxnXMTEmXdpQki
	OPf2nrG/92drsLtdlkUHDBEuNWvpAD6Q7P6jAxVPos7VWf3O667VTPlbGS60PQqnBSbqwJ
	GlWadmGth7caBMWU6NV/59U6enFeH5U=
ARC-Authentication-Results: i=1;
	imf12.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=KKN94hbr;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf12.hostedemail.com: domain of ljs@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=ljs@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 886E260F9E;
	Tue, 15 Dec 2026 15:47:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C937F1F01564;
	Tue, 15 Dec 2026 15:47:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797349668;
	bh=BzlFynHwKmd51l6r7T2JVIu7U/VPvCCDDkyOfZXkB2M=;
	h=From:Subject:Date:To:Cc;
	b=KKN94hbr07t5VsBWL3/vaVMMjvdaWqcoaqwoxZG5jCRo6301o+TK+74/Kndq19XqB
	 Cuu9TFXndSf8QeJTuXN5ybHTkFymtAgE+gGnfrsY+HPDN2O952V0AqjDGkYnefLHQT
	 /otlCjg51Pn3bwUofjAxJLCyZKjH34w7CAMhOXkT8OjDKlgTQW2NsH/cwDKr3VIqiZ
	 EmYxsrX4R0pWrjIw1i7sbqtDb0Ojh6xxDao81OhNUoNDcXpV39KB8SQ7lPTKkbhkFa
	 wcxW/nPQpzbFW1aQ3a3dNyAFHSXgCTjPynOCwAclLgqtg+2POLBIpCXa/QRkF0nfVv
	 Ji7VKBhlxO7cw==
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Subject: [PATCH 0/4] mm: yet further AI fixes
Date: Tue, 15 Dec 2026 15:47:34 +0000
Message-Id: <20261215-some-more-ai-fixes-v1-0-e6449ef993cc@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3JQQqDMBAF0KsMf+2ACURirlJcSPuts9CUDIgg3
 l3o274LzmZ0FLnQeJhb3VEkdIL3Ou9fqn1QBLGPQ4ghqdeNutVGnU0XO+mamPOS4zCm0KMT/Br
 /gSKv6b4fJKMvWmQAAAA=
X-Change-ID: 20261215-some-more-ai-fixes-5e88f8269510
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Suren Baghdasaryan <surenb@google.com>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Pedro Falcato <pfalcato@suse.de>, 
 Jann Horn <jannh@google.com>, 
 "Matthew Wilcox (Oracle)" <willy@infradead.org>, 
 Hugh Dickins <hughd@google.com>, 
 =?utf-8?q?J=C3=A9r=C3=B4me_Glisse?= <jglisse@redhat.com>, 
 Felix Kuehling <Felix.Kuehling@amd.com>, Alex Sierra <alex.sierra@amd.com>, 
 Alistair Popple <apopple@nvidia.com>, SJ Park <sj@kernel.org>, 
 Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>
Cc: linux-mm@kvack.org, linux-doc@vger.kernel.org, 
 "Lorenzo Stoakes (ARM)" <ljs@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1552; i=ljs@kernel.org;
 h=from:subject:message-id; bh=xuDcl3ZqWHC/ELXMqgdz5K92MgsfJLB638T3uyeHfF8=;
 b=owGbwMvMwCV2fu7ZrsZH9SKMp9WSGLIVE2XunX4ZNqHPPsFmgodc99/QR7NvrmPhXPKwS3E2w
 zLHv1syO0pZGMS4GGTFFFmefxHfHyQSNq/zgr8bzBxWJpAhDFycAjCRT1mMDKveZu3dw+R4huHv
 J557Tz6sP70wi7O6p/PPycx0vxdsTZqMDNfSmns/3K9sNJ+i6L/jgm1oyNnmj0aPZ596we/9qts
 6iBcA
X-Developer-Key: i=ljs@kernel.org; a=openpgp;
 fpr=E7F417BF5214569E89D04F46CF9DCD8A81E27F14
X-Rspamd-Queue-Id: 147A440018
X-Stat-Signature: e5nu514rw6xkwgesmt6ci71f3zo9zcff
X-Rspam-User:
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1797349669-64421
X-HE-Meta: U2FsdGVkX1/a64R5SoCxOv9XJH92SULJXmOWCjdAfAFsnJNnP3eGrk9etot3FKaPYAmbcEFyM8PmRbiSmSopSpaTV/IcSJfeyXAJhYx0Wf/M/L6Lc6n9+Pnn28SSuoW+vHjnieKXYK0ZFq6uOmc0iIVCgLciqZlsbNSTVslYpvhXyoZHqrTW5kASHXI5vPHLDW24pnEnBmAcnYPox8VPF+4rau9TqG4OXnMJYPDL4tyoT+c5on8YX4hplBIpt9lAgu0QTy8ZPYsjQiBZOMAeb6pJhqeinijl/qZh/UyYlBtjH48pfPi3hbygsO4M6AdllAX8rrzKbM0Bk1heGd1eTrVDDasLCDg0mGUiwOAZ+nQjOwsfm5BxByAKhWlaHjWoE6G08TspXNmw8LPVtTCAKe0iUPpQbPBp82zrIOQdM6aoFRNCqNDi8tWD/xWqLhcBjXQEJkYZhcp+1xXMzQfE0419Hu6SGytNTJVrSY7h4oVrbmtbx3sbIwVMlY3iRAbZMrUUUEsaZWIaAbKung8JwEWSeK+m/GcasM8Xvd142nuuwmPKoDzdqI1EwFjcAf76Krs+lgGaa5d5rAtKDMFbqwOPGOcm+pQhNs97SiC1W0MYXzMYGMGH7wZ3gcvrZ9JWPKmcvl2hkwsiSnWdZkZ5ywbYTwQrLCTx48mGoUSFtWYL29DpNBhU3r3KcRzHkkB368kmHVw5ywmw9VFgqVX3DrghEvv881Yu28KyLUaH771qDa4QAIqUhElNj3CnQiJosEM5eubqi2zc7MfVoZcsNb66knP5UJGAlOcLYmt6tC0rffuxyEXp7xuR014DM/ugnefr6GEtdnDOPd6HPggQThnmXbzhKK97brK6n87YmIsyuZaa5RgjOmTsRU5WBhc6+IDdJAxTOik6QC77BVnO0L6J30/ZcdsdzN5cp6NxDbqENrDlV5jQTgadrkqnEw1Us2QR4HFef61bS/w+ZxO
 OJ+vSC09
 qZgL0mbIxyXZNIGkwewA18Ei87Srvxqkn/NyUO+dm44FPu7WBtyTDRldx/1fUNJ4VIntuQu640goSTyDBlzR38FBRkY5RKdmztrZqRxSLwEaFPC1FztdL6qcE0AUC0pd3f9SAHq/u8zwwIONb1S//O6y6lZSKAkjVeiAQwHGJcfLRz4m8SrvmAKMN+IlEGwGsjUT/t5xRZaBhQuvflA2d0I1CB1WbOcFLs7psaeCWK8/ueGo2p0snTkhI4JwrryRbjLUBVKkq1MYnNaRbn5yUagme53LIenfnVE1ea+C0xNozd2UFuJg0uDSXomfSvxbFB7xtYPqWcGS3MfgprslwaIjEUSEnLeW0fhft7AqF8zTPWf6ESa2qAUGOU3UzMCM3VcvxHAI8Tdrc/03ap4v4vlcIC7JTLEcp8tMwNa6e18zV1DemWZeEE4RXFQzKRPtqkzrhn9ZtslG/07Pqtx07gRjMDg==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The usual deal - some more fixes found by our algorithmic overlords,
filtered and beat into shape for your viewing pleasure.

I filtered 11 patches down to 4 (!), and we're left with:

* mlock (~medium priority) - per-CPU mlock batching could race in such
  a way that folios are left mlock()'d even after being munlock()'d.

* mlock (low priority) - don't mlock ZONE_DEVICE folios, which nothing
  ever munlocks, leaving the Mlocked count too high.

* madvise (low priority) - don't hold zapped pages while waiting for
  uffd.

* madvise (low priority) - stop MADV_GUARD_INSTALL on a fatal signal.

None really need to be prioritised for 7.4, can send all for the 7.5 merge
window.

Please take a look and make sure it all makes sense. Thanks!

Signed-off-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
---
Chris Mason (2):
      mm/mlock: don't mlock ZONE_DEVICE folios
      mm/madvise: stop MADV_GUARD_INSTALL on a fatal signal

Lorenzo Stoakes (ARM) (2):
      mm/mlock: cap mlock_count at 1 for batched mlocks
      mm/madvise: don't hold zapped pages over a uffd wait

 Documentation/mm/unevictable-lru.rst |  5 ++--
 mm/internal.h                        |  3 +-
 mm/madvise.c                         |  7 +++++
 mm/mlock.c                           | 53 ++++++++++++++++++++++++++----------
 4 files changed, 50 insertions(+), 18 deletions(-)
---
base-commit: 741be8d29b7ed4f9410ff8e70589e93b816f150a
change-id: 20261215-some-more-ai-fixes-5e88f8269510

Cheers,
-- 
Lorenzo Stoakes (ARM) <ljs@kernel.org>


