Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 45171606A31A
	for <linux-mm@archiver.kernel.org>; Tue, 22 Dec 2026 04:44:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=MkkKu7JB
Received: by kanga.kvack.org (Postfix)
	id DEA036B05B0; Mon, 21 Dec 2026 23:44:33 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id DC17A6B05B1; Mon, 21 Dec 2026 23:44:33 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id CFE5A6B05B2; Mon, 21 Dec 2026 23:44:33 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 6C09D6B05B0
	for <linux-mm@kvack.org>; Mon, 21 Dec 2026 23:44:33 -0500 (EST)
Received: from smtpin19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id DDB491A1739
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:44:32 +0000 (UTC)
X-FDA: 85570377984.19.1F7A330
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by imf11.hostedemail.com (Postfix) with ESMTP id 09AE040002
	for <linux-mm@kvack.org>; Tue, 22 Dec 2026 04:44:29 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=MkkKu7JB;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf11.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797914671;
	b=26Ou1IDSBzQ+7JTsQ5bT6MHPwzcE2hHpe5UkxppBuBdIk0bwfeZpHpP8cuhjXSrD9rlxVE
	42nbphUltfD2+zg6HoSsOdyOL8mW3IiCKN+H0XP4DC+tcKppB/ocMyqdWnLQjNhvVTPumx
	FmuD6968oU7Ny7vt2MkpX/iPdF3jP1M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797914671;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=mUfF4nrOQk6BAiLf/ityeM8J3skFsAjdgClGv5NUwZg=;
	b=dtY2Bb3GFJpk8ZUa4Q+IDyQI6ahPyMuTmea/0cMIiHuB9/DzFr9yInUnGSvjbqWPzV972b
	XbTO/2esQlH5lQqeXeDCszta2CJ/vBuD3nnBB4k0SqKDhCIgcKPyZCVMI6qk+yY2d4QLRF
	qynRwnQtt2V1CHj7ezdwZBDtzjVyfxw=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=arm.com header.s=foss header.b=MkkKu7JB;
	dmarc=pass (policy=none) header.from=arm.com;
	spf=pass (imf11.hostedemail.com: domain of linu.cherian@arm.com designates 217.140.110.172 as permitted sender) smtp.mailfrom=linu.cherian@arm.com
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 03AAE1576;
	Mon, 21 Dec 2026 20:44:26 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 7EB043F628;
	Mon, 21 Dec 2026 20:44:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797914668; bh=FFjcIs5/YkgEBh+H7QgLrAMSgOMq/F13Sl9m6YdVrDI=;
	h=From:To:Cc:Subject:Date:From;
	b=MkkKu7JBf9Y8cKZmzVQlMlZGdpVKdaleIEdrCRUHM/8V9ZHX39bxQtjnDOZ5wjLCH
	 teZvo/hOhlpYW8xcyTt4MQ5sJ1B+t19hIQnIlkNtXplFBHfQ5FUcyDyV8AdBp+8O5D
	 aDNWRkPkYdikVqauf5vcfxkepVudvHxpCe5kjPIk=
From: Linu Cherian <linu.cherian@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 0/2] mm, arm64: Clarify flush_tlb_page() and fix its level hint
Date: Tue, 22 Dec 2026 10:14:02 +0530
Message-ID: <20261222044404.275475-1-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Stat-Signature: rp16o19tpjqfp6x8rot19ddpp5zi9oh4
X-Rspamd-Queue-Id: 09AE040002
X-HE-Tag: 1797914669-774711
X-HE-Meta: U2FsdGVkX1/7DYUC2kw7zuTnqnxpofz/WxVs1s6A0cY3G89p8wf0hQUKb8HdAZzkxUepfskrCxPOH/oGSPCJgw3xV6k88kKsKarumE8whSZICxJQc498FjFi7bCwQZwUj+KEqvkcZBN7gI8UUUy6VEHhB1Olaq5cL26S8ofC0sk0GnbbbAN8PVkU9TO/iebsiw0D4WRIrmOXet/pVDehTFf9x9ON3eqCLIaaS3tRZ5exMJuM6nvDSbb1uZPcf95bGxFaDFdhHOrDbXXIdGaZxczx4dO0hQwsNz5OeXrmvgU0uFmOcBY2ZHeSt+nEyw86PSV6Wn66KGXD5oWnn6aSJaR/qrfcfn7xRJFZpgsHzOn0MMpYcUEmik/onmVDRXhQ0QuRN0exIRJFtQ4DLGrTeF4xZKYRCXduszGY9dERSUD6R/Oe2vJ3eioHC53mk38y/WyZ7Xc2XMQPB1n5YZjZE3DLGxWPpHiiNFXoJI2/+qrAGAx08TLLfFXyWZbiY0lNrb4z8/QgmKHv2yg9qc0NHO5nHDZUOSAdqZVQMKy3U4gTUPfF7Ew80rcU442ms2Qc7s5oQaMZtXxqhp6O/q5vqhrL6X1x7wwEbeGzhVcRrtS0c5ZxI4OYWVczJ5sg3tAlwgiQYbiE+pWe4RI1lcSRv4+x0JWy7ENPsNN7BBt5pvghis3yxauiTARfVlOA4arbtNNkPgN6nZjeP59WSHV2P7vxvLU6hZ3F+FsmOAY8GGCpA68bzYcaowk84h1OkuDqutVsUsd2g0h+zxnYIRXeNGFpLkSsJoIpssADKU2ThXuWsGd/w1x6Vvt0+aRIYy3Um5t8f3XpHLyWLi/C338/QjVhkqJX6uu095LpvWzqMtpSdIJbrEwK3Z04mQ9r3zMsUSCWNPkAewQduCIVshAsAla4Tktysr8WFMMkjizDmorCybkt9wqHNVBTeXf6+tRkli93W+qU4NRjFZ2cN3J
 eThDXIr9
 Y3LZYsJaze3lF9lJYxVmB66YF3pw6+9K3PnTAe2mPMM2PhDTpACQ9eojO3/PidgjGPUIqI5FmSLriXkz6QU/mfeqLyZPS3ERiz/+a20vLg1O5o7o1v/yLninlMvvhmpj2CYmZa1MnlITKKwrR+gMKkYAgc1dxTjcqMYOc4lwar22Kud5YduY2ugbMfE6oPvYw4jh0DdahRr1V/rNFhhO/9/uNzPjdbH+Hmxv3mpImd+h3c6dEGtAL6UTBTMSjjq0YnEKsLleXAihH6FrzJ90y0DE1IExM7lH3fxcqNdB2GgZr1/7w2QFHHBdT8BG6jJcUyWyKUgma5EHxfjp0OFLzLl3gn5wwKn/HNXJ3aBLramChRNDlOqyHfPy7an6iv1xHYYolFfbVorN9AGhDtllUk54cBGfc5ll9GiNjzg20RXPqzuP7miCvHH0OjDWjfaWjW27pJJxhaDSxDjgaOjwM/vzR1NpkB9oh2tu4Zucwa1Mo7uTot9fK1MyMPO+8OGGbpG30l0a2moFdXHH06lZcRxozHxIKEBkNdCbk
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,
This series follows up on the discussion of my earlier fix [1],
"mm/memory: Use a level-agnostic TLB flush for arm64 CoW faults".
That discussion highlighted the need to clarify the flush_tlb_page()
API contract.

The cached translation covering an address passed to flush_tlb_page()
may be a block translation. The API therefore does not guarantee a
level 3 page-table entry.

This series clarifies the API documentation and removes the level 3
TTL hint from the arm64 implementation.

[1] https://lore.kernel.org/r/20261215065636.3559103-2-linu.cherian@arm.com/

LLM assistance was used for message drafting and sanity testing.

Linu Cherian (2):
  mm: Clarify size/leaf level assumptions for flush_tlb_page
  arm64: Remove level 3 TTL hint from flush_tlb_page

 Documentation/core-api/cachetlb.rst | 9 ++++++---
 arch/arm64/include/asm/tlbflush.h   | 4 ++--
 2 files changed, 8 insertions(+), 5 deletions(-)

Thanks,
Linu Cherian.

-- 
2.43.0


