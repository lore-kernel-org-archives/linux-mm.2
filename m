Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E5BEC606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:55:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Qy6I/6Wb
Received: by kanga.kvack.org (Postfix)
	id 665B16B060E; Wed,  2 Dec 2026 04:55:21 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 63D066B065C; Wed,  2 Dec 2026 04:55:21 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 579736B065D; Wed,  2 Dec 2026 04:55:21 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 37B1B6B060E
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:55:21 -0500 (EST)
Received: from smtpin08.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id B9773A0244
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:20 +0000 (UTC)
X-FDA: 85498585200.08.E04E884
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf27.hostedemail.com (Postfix) with ESMTP id 093BE40006
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:55:18 +0000 (UTC)
Authentication-Results: imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Qy6I/6Wb";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205319;
	b=6AyEYPuwEkalvp5t5bfRosH/U3aD4HZwNKMyxOJXOjqySOsALn9t4e6CbLXvwKjSiBXkGU
	4WVcIT4J63v88ySo46XUNHJiWovrb3X2R09QgXBel1x5yRh+WNnQVbEwEkF0u9gcxu12w8
	WynIbdsXkZ3SvdLIFkhKhEh3h1K86JM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205319;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=GihC3SF3CBhQN5zWuujmhjcJNqiatb48rh5wyuyp3zw=;
	b=Bxa/EtAolttUs/LMvejhLCw2E/r4SDEyOMxqcwO7vi8FVihdkCdB6hwIIM+7Oas9cd+jbR
	UfeVU4nJQjvGAV4bRHpeR53YJXlcsxfIsmjM4G4ZNRyV7k24B2PY6pSg2gaGIcsjsJ1yvb
	LEYxqIjTRMMTc2OJHpbOF3IqMPqjfDQ=
ARC-Authentication-Results: i=1;
	imf27.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b="Qy6I/6Wb";
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf27.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5111942B5E;
	Wed,  2 Dec 2026 09:55:18 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2185F1F0092B;
	Wed,  2 Dec 2026 09:55:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205318;
	bh=GihC3SF3CBhQN5zWuujmhjcJNqiatb48rh5wyuyp3zw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qy6I/6Wb5Xp5I1eQlKaMv77qoQkRyj7+UsnXpbMpy6sthJyZb0JnF8S/duIH3xIRb
	 EReqOhGIeBiXZ3jQ6HrKMPu+xLXPvcUPp34tJ8wXcxX9pQ1EDA0BUNsz6Whb7N54h+
	 x5srZE8N2Loz96mOV3/iM1ox3ku67JuM9u/er+qDpcLVVCuZNRWJ4fTOhbuugEp8+g
	 9U5Zdqfnl2hrUFTjKSVzS8YzOd7rFTAYPk9x83JM6RCQZic9zGH3i0K82f4Ssf+jeY
	 g614bUAPjnfxBQAu4cMAOOyQj3+o3mW/uXbbH5OUj7MyleM+w+3Pv4kfLPUkuA1Ks+
	 Ui1vbNvEd5MyA==
From: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>
To: linux-coco@lists.linux.dev
Cc: "Aneesh Kumar K.V (Arm)" <aneesh.kumar@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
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
	Borislav Petkov <bp@alien8.de>,
	Haiyang Zhang <haiyangz@microsoft.com>,
	Wei Liu <wei.liu@kernel.org>,
	Dexuan Cui <decui@microsoft.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	x86@kernel.org,
	dri-devel@lists.freedesktop.org,
	iommu@lists.linux.dev,
	linaro-mm-sig@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org,
	linux-mm@kvack.org,
	kvmarm@lists.linux.dev,
	patches@lists.linux.dev
Subject: [PATCH v11 01/23] MAINTAINERS: Add CoCo memory sharing and encryption entry
Date: Wed,  2 Dec 2026 15:24:24 +0530
Message-ID: <20261202095446.2029567-2-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: fa94oeko1ydbhm8n68jk8xdymcg7m9jm
X-Rspamd-Queue-Id: 093BE40006
X-Rspamd-Server: rspam02
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspam-User:
X-HE-Tag: 1796205318-489731
X-HE-Meta: U2FsdGVkX1/2DmhXnLs4stundkNebYCRnk4u9ek3i29Fw8FMJHc0lGxObMVVPqMps5Nd8yY3iUr7zJSXHDLEShuS3+gdnu1AM8jYm3L/BsJso01lMB/g6SEL6TLmpD9awNJruQSNCHUPWh870YXnBAGWRq1QCDnPlo/vbopw6IMg8lN4hpmLCTUsUi6DbwMgjlIdFcyf14Mn9QU2h2TZa70yJgY24XjpcK5rZ8BQ6TWH+vbUeOWKyG+FX+CLvLupY09yczhQpg1J+gEdTIOQtxNeDl920BtY+ZbsphpDtpX/MfegYjW4/Bwcz602BOLB97BAXnnAjhAkarHu2+THW9dWeyYpcnu6TmEmI8o9AsOplt2Jf5Z+iM9KC57kXx53M8KONuxcF7IuPzrwxl8J+u0MRQHg0ZHjCCLyeNg+BeZGD8YgxbUhyLZVo6rK+ZYFFVEli3Uqbv3AuVuivKJ8hmwqwejdIxl4G7CLnh45NvgkkMWXbjEpnrc1yujZYrBhcWrKz2U9o+TnH63i9SUqYS3Euz2bLhduTMEU3tm47nyNWlT1HwWXNXguRx7xTmejBebRKFuYCklGOKKTk7Hqw+6+erLm/HE4KMgaP/QLQaSv2C4Rw7IAb8y21qQanDWM2wReKfF80NbN7REwrGpOwvt4nGDIbx2wFFyQeaPSVkLvAhkbH5W10OoWWQDC3eLMcwf6nSYyeYn8Vd9GViNPil6L4qJ2xBaOXFqDwV6x8iBnn1bRN5VHsS8bZTv3PPT07eMlV7HVaN63ZAWBTIRhSz+lNg67K/Pwn4o3EetpuQ2xN0mx9Z1MebIc24wx0wKXSp/fRi25Zyat30QN4G7bHrsGERdw0QFTs0wbKLti1yi0aGmqP6h8HgGy5sDd+FBV6NzoxWnA0E5awJkoBVIkxRpqIim6AzSs5S9cQLFAFn1DQET43ozA1ZKBR3kUYA/lMU1vr53s0MhMqJEg+7d
 OAbcxI2M
 NCjIRkp9+rxWdGBsxjzBujDHcq/+EmN40M8desXqZEm876uW5oq204Xp9oOOuHaXzOaFgYLBdqi8XwC8KQQnLja/8t0kv+Qdq16M1OSAbv2oI4uWRB2Aia3rO6KnqAAByfnEd09oBEcwZCKEVibsyMfs/K/oR9JZkHWtKEa55e+i231vsGpefuo4lp7p+IF151giYEorpKxFHVHGsBMoCkcFE/CIPuM27n8oBrBG6U3Xn18kLdOXfPTjQBTFLQcV+qE+amfV07tSbi4jNF0k0hfkKXm+2dDdSggdYGMoCIvFnsuErU1IuvZnDgBSswmQyfcahmtXAScmdjVrWi6fmUipf5BLGlfOwSqHX1wVwb4GvhY/b81qAAR3KOYc3Y/c29P3gnPyH/IfpOWJqlFOzfQwBMPnqajpX7jLYQy2/4cbuzsANoDfY41gvIM4ebkgWUrYJIAbCJlbQZ9zoZajVmbk01yROThfvnz1LHfRr5Kwrijl70M075DRJiGVbS6IgjqjBmUdK8k51AoutaOJX9zGGquMlHn8MlbzeYXh+1pYANYytvIc+5otjyISh45mCxprb+jsCr57lA5JO0egmCtQAmuHf/uyXs2Y6JAecF8pGVwYwjU1MuJFKInxIgkEJFfVDMI9yA/BTKvPZiaSwii2oHhhpwG/l9bO0edDr6eubaQk=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

include/linux/cc_platform.h and include/linux/mem_encrypt.h do not have
a specific MAINTAINERS entry. Add a CoCo memory sharing and encryption
entry and list both linux-coco and linux-mm for these common interfaces.

The following patch introduces the CoCo shared-memory allocator and adds
its files to this entry, keeping the related interfaces together. For
now, use the same maintainers and reviewer as the TSM entry.

Leave include/linux/set_memory.h out because most of that header covers
page permissions and cacheability.

Link: https://lore.kernel.org/r/awQgDYK2Bq0QGpNU@arm.com
Suggested-by: Catalin Marinas <catalin.marinas@arm.com>
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 3ed1991cac46..4cadc468d28d 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6754,6 +6754,17 @@ S:	Orphan
 W:	http://accessrunner.sourceforge.net/
 F:	drivers/usb/atm/cxacru.c
 
+CONFIDENTIAL COMPUTING MEMORY SHARING AND ENCRYPTION
+M:	Alexey Kardashevskiy <aik@amd.com>
+M:	Aneesh Kumar K.V <aneesh.kumar@kernel.org>
+M:	Jason Gunthorpe <jgg@nvidia.com>
+R:	Lukas Wunner <lukas@wunner.de>
+L:	linux-coco@lists.linux.dev
+L:	linux-mm@kvack.org
+S:	Maintained
+F:	include/linux/cc_platform.h
+F:	include/linux/mem_encrypt.h
+
 CONFIDENTIAL COMPUTING THREAT MODEL FOR X86 VIRTUALIZATION (SNP/TDX)
 M:	Elena Reshetova <elena.reshetova@intel.com>
 M:	Carlos Bilbao <carlos.bilbao@kernel.org>
-- 
2.43.0


