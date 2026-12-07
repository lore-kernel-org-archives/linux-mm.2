Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E0C87606A68C
	for <linux-mm@archiver.kernel.org>; Mon,  7 Dec 2026 15:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fW7iqDP6
Received: by kanga.kvack.org (Postfix)
	id 1CD4F6B05CF; Mon,  7 Dec 2026 10:11:07 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 17DAD6B05D3; Mon,  7 Dec 2026 10:11:07 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 06D196B05D5; Mon,  7 Dec 2026 10:11:07 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id 766826B05CF
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 10:11:06 -0500 (EST)
Received: from smtpin12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id D79CD140908
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:11:05 +0000 (UTC)
X-FDA: 85517524890.12.37DCB45
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf11.hostedemail.com (Postfix) with ESMTP id 242364000C
	for <linux-mm@kvack.org>; Mon,  7 Dec 2026 15:11:03 +0000 (UTC)
Authentication-Results: imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fW7iqDP6;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796656264;
	b=MRaE0HJ9OIM22Yg1S9t2+QnPeIY7sczS3O87w+5RO3ksNBESenshRPskExEZs4JEalLkTe
	j7KOTN+368A7fkBgeAWV1CuSe7U9a3isozvh79jBvrB3UgwvWXeYLMMaLofKfy8HLIfXCq
	xsq/By5c3QdGYd5Vn4k+vPgFLJMQNY8=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796656264;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:references:dkim-signature;
	bh=ICSn1p7TrX+QTtejrlMktJmgg0Ew1QKvNNhjp3DFh8M=;
	b=E0YzQDM9nAQQreJc2QrkJH+88wblDmvOVlo4VET0hRyLatUAmJkV2Al4pgWoF9gtCPuWoM
	AI1Kbe11C4IlV9iyI3UKr54+Kme0CpLIpXEQaf9X1mluMOclWSoo3AUlKhGAwSZpTG/m9Q
	J97T2cb87ufPEHtbrDc8PqVNgMX/6vA=
ARC-Authentication-Results: i=1;
	imf11.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=fW7iqDP6;
	spf=pass (imf11.hostedemail.com: domain of sj@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=sj@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 44C8C40B21;
	Mon,  7 Dec 2026 15:11:03 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA2A31F0093B;
	Mon,  7 Dec 2026 15:11:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656263;
	bh=ICSn1p7TrX+QTtejrlMktJmgg0Ew1QKvNNhjp3DFh8M=;
	h=From:To:Cc:Subject:Date;
	b=fW7iqDP6HuB5CXG5lOccOsg/hMt3hrEoOIqMLQgZO0s5PoLVJfyecz76aOOW8IWR2
	 2m55IlJ2GVTCvhfLv69qIBVbWsGJLF4Lwn4FfeKzc/SpLiEcMpjJisGE/AER7qdJLy
	 Cjrbk79VCSZjotx7p3atnKCrB63wHB5Bu1V3NcuDIjuxpgH2t9OjN5Lr3rfyYeTfp1
	 rFAYq8vvBiWnurK/SggRaJKPyj++3I8aWHZIEUoTDaCZHmLsfZh2Db2vuDMXJK7WPx
	 giVwB/+YzRyAaT1EhhmGCyjlwgPWNdzPcdUXJhkmmAPcqD4PoRXnra2179d5IiH+jx
	 NU5JShY80EViQ==
From: SJ Park <sj@kernel.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: SJ Park <sj@kernel.org>,
	Aveline Noir <jm5905938@gmail.com>,
	Honggyu Kim <honggyu.kim@sk.com>,
	Hyeongtak Ji <hyeongtak.ji@sk.com>,
	Quanmin Yan <yanquanmin1@huawei.com>,
	damon@lists.linux.dev,
	linux-mm@kvack.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/4] mm/damon/paddr: prevent address wrap in action walks
Date: Mon,  7 Dec 2026 07:10:44 -0800
Message-ID: <20261207151050.88453-1-sj@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: wyxshkfz77x4j7mequsn6mbsbgpxydgs
X-Rspam-User:
X-Rspamd-Queue-Id: 242364000C
X-Rspamd-Server: rspam09
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-HE-Tag: 1796656263-601550
X-HE-Meta: U2FsdGVkX1+b6GiAg01JkPFRqQikNmJR2HqkFSkADno4xCs6gV+4zWI4so50tKfkYEFAycG/2henVqxA6TE/Tt9PmtLOnOUm9gsEVlVSlFdnoh/XLwsqT8YVetJQgH63qc7kZWDIAgQHz2oSSJk13lGLfNkJKpc3+1Wvo8hjwE+w6rsmLkGBHQmx/55Cy4NUIm/L7lv2rx+XK5wrMqTIVbNsKQu26tJ6EE4F3MHsSlTh9YCBw36LKpwKM+EeWnQfb68dz+scwgNfbXXXG7MmliVNwrlrpzuAwiktCholF3eLHU+iy+JJ7CIHbhrKBm2wRs4L+X+G5EaD+wmyjxSaFI74z5sb9cP4Jq83yNFPxUB7L2jBljJBtd81/daZWfZbiK9aOr2Qe1UEDIhbC2wwb5FxypZlwYPYuVtnlLHsb8xMYGi6sNsOKjOF7ps6kyZsvXr0bB5gNoN8oPUN3vsmIBsurWk65XCfJy+4o7F9IBnx5lEZm10UOJHq/1Gxhh5NVGsBuOfSrxjjJQJVaNjMQpJ5s7rbiSiXwZPzk7Ok+zIRyYD+tKuE3OQECGURSbaFWrZmsdrHlPZcQXGrUO1NEMvptujkvgxcPUHOpZuYeBaSz8ydcsQDf5Jltl91/Q70eiXT/mQL3ImFLCbG9YX2pSwAImXvwi5pJTY+xHxkhfwGkBmcpanrouTA713OiebOopHlSAge3dy37BcljjnIf3dq+CCfhB0oP1SIUaZoiso9UbIc5HI8ZBe0ba2HXvUOprX2DrU+DndNJoLBxoU5BAvyIjNfhkRd39Fnejww7hyHQ4HoGnXQpey+NMn8cBSSb8SgqR6fa8dXAPvVamtOhZggZ+P7CEuxS7S5uWLCybyznBbtKBkzfBUN8fjBUjmEkYtPt0LXoA/HtRJ2P1zp1khllAIKtC9F7O14RPHvu8W+n4FgpR8A/nSXl0mSTNWsjBQTfZMbmw6jrFvGYCw
 y3c9Hmk7
 Fmzq4l87oG4Y0tteFL1tgp/NeMiqghZY3p3PtEgS0a5z3Q/Ok0fMCK4rIJUc1njm6Ilu9wRG+0EQ6EoVYAOFaruS1MoH59dp9b8UhXXqA1kzuziD9AvaRr2IHIikDSRMPUIgo9XkIxr2CKcPDiaUGwQfjnq3zqwaIWB93fWeDk+Wy3Qgc4WybAlVhE5FhmrFsY2/Qf+ZfyuqdLoNJPucksgwDIny4XVrTbOosQg6ezBddoc5x8iQqoDL3iLYRWaiq8J2ipFTAVuGdVeFBLaM2NjrXGu3+rmpiHP/6MdzDkkHpilRC5vC9ba0Rr1l0Fn9VauyTySMW/D/DoENqzYYgtE2gqRdlcQW4cd289nYtIiJrbtQYBcgqj9aA6ADfiQqB2Yd+kz1Z6RGLFsSFyTarYzJfsUQRbOTQhmqY1XQE4TGm+dYbxOm2eGDLr9SWRljSjad1c6mEQwaxuZE=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Kyuwon Cho <kyuwon.cho@skku.edu>

The four physical-address DAMOS action walks advance a page-aligned cursor
by PAGE_SIZE or folio_size().  If the physical end of a region is near
PHYS_ADDR_MAX, either addition can wrap the cursor to zero.

Depending on where the wrap makes the loop restart, and on the folio
states and sizes in the address range, the walk can repeat multiple times.
In the worst case, it can be infinite.

As a result, kdamond can affect unexpectedly much memory and consume
system resources.  Users cannot stop it because the busy kdamond does not
respond to DAMON sysfs input.  Regions ending near PHYS_ADDR_MAX are rare
in practice, but the consequence is severe.

Calculate each converted end once before its loop and saturate every
PAGE_SIZE or folio-size advance at that end.  Keep the fixes split by the
commits that introduced the walks so they can be backported independently.

Changes from v3
- v3: https://lore.kernel.org/cover.1796405525.git.kyuwon.cho@skku.edu
- Collect R-b: from SJ.
- Wordsmith cover letter changelog.
- Rebase to the latest mm-hotfixes-unstable.
Changes from v2
- v2: https://lore.kernel.org/179636379461.1106205.17118044826561378975@skku.edu/
- Restore the impact description, including the indefinite repeat, using
  wording suggested by SJ Park.
- Hoist each end calculation before its loop and fold the separately
  posted endpoint optimization into the fixes, as suggested by SJ Park.
- Correct the Fixes tags after SJ Park noted that the pageout tag was too
  new.  Aveline Noir identified the commit that introduced the pageout
  walk.
Changes from v1
- v1: https://lore.kernel.org/all/179614474316.1073623.13833808548597202010@skku.edu/
- Split the four wrap sites into one fix per introducing commit, as
  requested by SJ Park.
- Use "size < end - addr ? addr + size : end" at each advance, without a
  helper.
- Move the unrelated endpoint-conversion optimization to a separate
  patch.

Kyuwon Cho (4):
  mm/damon/paddr: prevent address wrap in pageout walks
  mm/damon/paddr: prevent address wrap in LRU action walks
  mm/damon/paddr: prevent address wrap in migration walks
  mm/damon/paddr: prevent address wrap in stat walks

 mm/damon/paddr.c | 52 +++++++++++++++++++++++++++++++++---------------
 1 file changed, 36 insertions(+), 16 deletions(-)


base-commit: 9095e74135e9934b8961f50beb4f49f6841ed338
-- 
2.47.3

