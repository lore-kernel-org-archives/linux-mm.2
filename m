Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D6D1D606A31F
	for <linux-mm@archiver.kernel.org>; Sun,  6 Dec 2026 15:09:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=owd6aIB4
Received: by kanga.kvack.org (Postfix)
	id CF1AA6B05B2; Sun,  6 Dec 2026 10:09:24 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id CCA046B05B3; Sun,  6 Dec 2026 10:09:24 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id BDEFA6B05B6; Sun,  6 Dec 2026 10:09:24 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 96C786B05B2
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 10:09:24 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 1CB4DA07C1
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:09:24 +0000 (UTC)
X-FDA: 85513891848.12.842BF08
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
	by imf15.hostedemail.com (Postfix) with ESMTP id 6E143A0013
	for <linux-mm@kvack.org>; Sun,  6 Dec 2026 15:09:22 +0000 (UTC)
Authentication-Results: imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=owd6aIB4;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796569762;
	b=NdFRcsEsMFae08lhly12LUG8kE1h+nE1aPyz3O/WPAbTTNxtpHSmjBnoh+INNidWHDveq5
	Ifi+fb1UKB+J1siKSoxyjosZIh0qJWnTmlwBFNlrnkBez7cS1Ao2pOlCDoAnOAgyV+vN3g
	el5OLDPbCO0YpdJ1dkcFHf1Ap1k797U=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796569762;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=kvMsdi0BmKRuyW7CGU1RKHo2qYuZEEQAtTtTl+myujg=;
	b=NYI7ZMbcmkB11UtuIT8dNQovPGa3qVJPv4/c1lpKqILwIiUXXml3nodRfbbWYC6O611JU3
	AwCcV2E7AJRaybxogWMwvMsA4jJTxf7dw5anQkxdqO6VRh0y1tGA2upBE9zfZcYC99vVTY
	KOXFE/y/vaZQWXBLuezYEETyS3veH3E=
ARC-Authentication-Results: i=1;
	imf15.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=owd6aIB4;
	spf=pass (imf15.hostedemail.com: domain of david@kernel.org designates 172.105.4.254 as permitted sender) smtp.mailfrom=david@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id DFEB360D2D;
	Sun,  6 Dec 2026 15:09:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5CC1F0092B;
	Sun,  6 Dec 2026 15:09:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796569761;
	bh=kvMsdi0BmKRuyW7CGU1RKHo2qYuZEEQAtTtTl+myujg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=owd6aIB41A+qbWr7OSF+hGhdr6mfaBeaQkoGRjVePXAKTrtidb7dQTSKV6cXzRP4R
	 I+kKq66a87cJ687bqs1c3fEPUVtrHHML/ICqErdsAi5zvi9XGgh7c6FKM5Vj+YbQaQ
	 nVk2CVHmAZJ5xYN4mZWVbQGAmE4/sEiggJiimk9ThgwKlh9RUyxvmOLFDlmAtHq5b3
	 0fd96JQ9gFvIWdMGnyk/3sluIcmQQlY+m4Dn7Ay4mn7Hy/m5+K5PBwt427qZlBoNjm
	 kAUgAneYqLaeIRIXLTiL/wX52NhiN1wfmuc8TBwuniQk2K0fWkz/V+Ii8mpTfxU/h5
	 1e1ch5gAnk9/A==
From: David Hildenbrand <david@kernel.org>
To: David Hildenbrand <david@kernel.org>, 
 Andrew Morton <akpm@linux-foundation.org>, Elkin Cruz <elkin@google.com>
Cc: Zi Yan <ziy@nvidia.com>, Matthew Brost <matthew.brost@intel.com>, 
 Joshua Hahn <joshua.hahnjy@gmail.com>, Byungchul Park <byungchul@sk.com>, 
 Gregory Price <gourry@gourry.net>, 
 Ying Huang <ying.huang@linux.alibaba.com>, 
 Alistair Popple <apopple@nvidia.com>, linux-mm@kvack.org, 
 Lorenzo Stoakes <ljs@kernel.org>, linux-kernel@vger.kernel.org, 
 llvm@lists.linux.dev, irogers@google.com, Hui Su <sh_def@163.com>, 
 rppt@kernel.org, vbabka@kernel.org, Balbir Singh <balbirs@nvidia.com>, 
 Rakie Kim <rakie.kim@sk.com>
In-Reply-To: <20261204192912.513546-1-elkin@google.com>
References: <20261204192912.513546-1-elkin@google.com>
Subject: Re: [PATCH v5] mm/migrate_device: consolidate compound folio
 handling
Message-Id: <179656975667.5594.15673210597384779745.b4-ty@b4>
Date: Sun, 06 Dec 2026 16:09:16 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0
X-Rspamd-Server: rspam12
X-Rspamd-Queue-Id: 6E143A0013
X-Rspam-User:
X-Stat-Signature: 8d71gdtycoibnxuyqc1jm7h1ypic4cix
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796569762-973405
X-HE-Meta: U2FsdGVkX1+N2VWfUegrj5+gxVYm9urUxz1D4icc71eja64wDpqqVbwgUqdW6QIjU67vmr3g15fwjMfTzMn2OhKJN7Hwd/S3jvwZ2jfvcbrOndo9HLhg1R9xy65tKveFVdfXxFBJFZy2X6aJKgcyjRsffZ6KKk0MAtg0kqVlGaJfB8FB5AfHYdRpMXp7sc2NCfXClmuTa32MNtJ9QI57JDVzsKv/IX5lj657D6LAJCtTYuC7iWiPgV9JG5jPSISKWfn3r72WWaWLMhZZf44FYJP+6ElujegfHOb2vJEQUVIAyl05q8FqoHLHiAIk9iGTEtbDuuhagMRRvxTHM5X3c1ri2il1udF59MydLPRXwIuYXzJrb5LLEx12Pwvh8ZMV3b0jpeHyYTUpjv9wSAECzcYDHtYehVsZWo/YmFiAJAOvu6qdbmGpHc43fieHHNPH6BLqSpPaSY6N2Ejcb6e6Dr4UEKp/swjP0Xo5b+hiR/4/H3Uvg8laNqr5VMH+JvVXm8A5DSqh/vTAPyqg6EIv4l6RWjeUZ2uKxJAQESvPAozhHrDpkSdk0+/FYCRXPOBv9DjdrUOSXnOC8a1/2fcK3oVntcGsnIv/n9Mf76Lhdo5sthuN8Ju6vkspYhGb4/Owj+GMY6rpgEDc1FF6v20bFATQ+tjvRWTMPyuBJSkuMs2wiU77vLNOkWGfRMzhFm+o9XuN8UHBXlA12WZd7Juj4SxTLVC8zfxfnxIEyeEVOxZIu3oqGNE0PqU91ieUpKWN6QOHf+o19lUg9cW9z9lXFrONzfwwaZof86TGAPOpp2383aBxd5hf+d7mZnyDxgS+BBq5kbFvCBsXFjYuBopDXhfEs9GmQ4Mbh3hG364GgKD09kSNFuam+Y/QAK++hX9J/1yXmIPcnh501y7T6yacWAomI+6k94ePELQOGm2tO0aaKXPea6uE3Rz25r3MJSwK/EZyqHsWcXMB9EVMzU2
 yZXrwI/f
 nHi00jB/9d6q/zt0gLwvwcr9QVlCz7OsLn1PGrXP4cTMfpHEaalHjvSc1oFdCf6TdUxDocBAPUturvVlrZtTEeNgQViCbChZLyq2np0TgEc63pnJSewm1XDvlMbJWbGJcFo/t0v1mivkuQ12lXzDKoIk0jMXmqDFzwbHZziOKLNYZngt+YZabcwgCf+wgJMfsJtcVAqTSled1CRxPsVD9YRyIPhcmOQfBL6bX73C0qymaGGBl3dwFDu7ebNOgh0FF6b3tfYm9dH4CXxlRI7EQ6RQKpuIbB8PgR8riyBo2rwbhOS3zOTE/W+8ZTKpaFgANCxvMRjeClDJORZe1Pwj3hFU1LowG77HDyJb5x9RLEBPjzGhK1tav0kjGThI3wZ2t2Tzxc+OeHZ00Ib5tVGWZQ6FXSUuQ9Em6S3ZXDR/zCcsF4xNC/viOOI4n+/y9sE7EveHO4aITbuRB1YOhi0qtJk0m4P4QdWnbc7TqNWNXdNv4je3O4eiLXvq/FcgLqZ3klpYsUQDlIZ3WdDsFk99cT3XjwLRIFfRCx8vS2KkhKMCHYGQEV5McOX53Cky14ao96cQXI0Rajf3kPIlr1AX6KNVYHQ==
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 04 Dec 2026 19:29:12 +0000, Elkin Cruz wrote:
> Commit dc41e961a269 ("mm/migrate_device: avoid out-of-bounds writes for
> compound folios") added handling for compound folios that do not fit in
> the remaining PFN array.
> 
> migrate_device_range() and migrate_device_pfns() duplicate the logic for
> locking device PFNs, encoding compound folios, and handling this boundary
> condition.
> 
> [...]

Applied, thanks!

tree: mm/core.git
branch: mempolicy-7.5.misc

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[1/1] mm/migrate_device: consolidate compound folio handling
      https://git.kernel.org/mm/core/c/9a109b22

-- 
Cheers,

David


