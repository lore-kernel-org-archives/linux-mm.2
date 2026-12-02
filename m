Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CDC09606A31A
	for <linux-mm@archiver.kernel.org>; Wed,  2 Dec 2026 09:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzvDVB53
Received: by kanga.kvack.org (Postfix)
	id EF4F76B0671; Wed,  2 Dec 2026 04:57:09 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id ECC756B0672; Wed,  2 Dec 2026 04:57:09 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id E08F16B0673; Wed,  2 Dec 2026 04:57:09 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 844B56B0671
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 04:57:09 -0500 (EST)
Received: from smtpin13.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id 29B861A0222
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:57:09 +0000 (UTC)
X-FDA: 85498589778.13.7D9C8D8
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf08.hostedemail.com (Postfix) with ESMTP id 85640160008
	for <linux-mm@kvack.org>; Wed,  2 Dec 2026 09:57:07 +0000 (UTC)
Authentication-Results: imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lzvDVB53;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1796205427;
	b=0OZjCbeJcQJWRkFjzSmpPllcWwlNzohBNEsh8ys3f1h0WGt8XhIVRgMnHCwlYiT6KYY1FT
	jXXyybarmSjudSqkUy7b+crTUhI4hiYNtjRjOfz+owze0k/X0X+odNo5dS8/5TmhtIVO5k
	ZVhaikcfOzNjvrpQWH0QWVrqsH+ktUA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1796205427;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=FOH0nSaRDAdxity6r24+wPQsbL7ss9aM3Rz3RhcpKp0=;
	b=HHQwGQ7tFy6uUQIT4QqxX0I+JsvcnBktCJjTObac0Q9zxzyTOVdL1SqUk9nHT8wV66/0rB
	r2irLUacA4v1u3Y8FVVgnROMYIsCx4FAN3Zt5GTlgwwlwj25pUPbCz8QtCTiBuIBXEJ4In
	ceoCLgoiJyYE5DA6BYZ1NrkKk3qF+MU=
ARC-Authentication-Results: i=1;
	imf08.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=lzvDVB53;
	dmarc=pass (policy=quarantine) header.from=kernel.org;
	spf=pass (imf08.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BC16D40F4E;
	Wed,  2 Dec 2026 09:57:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9021C1F00897;
	Wed,  2 Dec 2026 09:56:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796205426;
	bh=FOH0nSaRDAdxity6r24+wPQsbL7ss9aM3Rz3RhcpKp0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lzvDVB53A6CkVNKdr1kCX2Ty4aJIjWybJGN6esXdxUAjhww01T2ax4BDrerhyLqh/
	 oqwkfQvj/2Bs4Ex73Hg3eWve+cLimNXORkXLNenh9s98JPpy5WtgSabMz07oRvXOSk
	 reZxWr3h6uEv9hy0KtlGA5ihFZPXu3UdY75usvxGUdiQWywvEaicvHBohmAhNUJjow
	 v57iGFuz4x4YW//v9n5rgrwFENDlKDJ5E1EODCqjIIdFwgKmw1v9R+DO1DbI8OVB2/
	 VpYbwHYBgHzNcMH2Edp7xyeN9iVlC85LXlyzkFRNclv+6TGWrMi5Rzy3UfnohQjq1m
	 Fy8SqvpvWap3g==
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
Subject: [PATCH v11 09/23] drivers: hv: Remove redundant clearing after decryption
Date: Wed,  2 Dec 2026 15:24:32 +0530
Message-ID: <20261202095446.2029567-10-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
References: <20261202095446.2029567-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Stat-Signature: ecatqn5je3sftondss6f3gdosf33mcgm
X-Rspam-User:
X-Rspamd-Server: rspam01
X-Rspamd-Queue-Id: 85640160008
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1796205427-27965
X-HE-Meta: U2FsdGVkX188eyexUJnWOvXtlG59v9unRYhgocW7VfXCbfEl0n9PgomGbJRE2l3U/V2B0uinelIDoxrb/Lk07e6R41dYWADXm4nXNeq/tBJHogzDEhKpv16U/XiV+SsnjlrV7TSrIU0va4AKSPP7pk1+4Nxel5wcgFuLPC+dC55LXcIwBEybNOZgRkJSGpoLXkV+3veEylaEr5S9dBAn4NaY1kCx5GDHhHr3vBtIYV9tP/VGQdGRCWQGmyVsrjw7fZnVTogcv11oqxCh9OHZFnLFSUQRRdw4W++owiri5cmwYEDC5pe1scX3w+EpDOziZrtBvo7Jb5dTThWMtvnW+BqZPSTsan6jovKqrcRR3fhQTg1ZoLyCsWZbHbAyzXg2l1qL+FaD9g4hwEGVz8rDL/cn1X9PJ97r9IfQb6JUyljWbo8X4KxPrB/8ZfQy1lPpyayQweIF7bRL295r1t7tdUEhW+Aizl3DxS9I7mryfcsB87RylGEjJPURTByLFJ+KH5gOVrFUYA8bmkO1DSx5/LQIp15uHKy9e9sl4gh0XzOt3Sm3krglje3TONL6sXA/M1Bagax74eLs9PPQN7Af0YbNwqtqoSnASN5Tezl74fGNIDde10ERBo11hJRU/mxxgSFFDEUYCreYJulbE+JRSCh68Z6+suPqezWKeklD/7iOobOl819Q1lVaL59m9fyv5gFgLue/jJgz8LG9F7L3XBjB7KC4Cn7R25xAMEyiTci9tTbMh+GppzwOrF3thhjuP050bSPObzYcZ/FKF6meAjJimsc+JDzqqFT2pIc9vboXKpLpLYedIdZ9mjbHMjqJAw8cIw0I9EXlvB27B0Eb8H+99a0vibyOE/ThKkex2FNWtM91DPR7/bP4N3BH0TJ4HXbAKx/0G2KSS5lH/pOTVgpGX7BunwJGGxXwzKiC2tNi2fuiw0IUTKpZaM96QYMQgwWN9XbBT5gsajW+bQS
 Va+yJfGA
 vk1wZs1Snigi25gKGG9CD5rALmFDFkStX3+/UL78rRzci3yzca+0/FsQQDxnNG8uXPGWaJX95Rzrk6k9C1/ounpWFThODCgn/LZZhLAcHL+M0MiKjFMpkap8eax2Ifarv8C4Mqqr/rUGfUmc+UH3W/h0PxHrehm1PYIBTokU/sQsCkRdwj0TyhE8h079X4Ag/EDwQlDW2GLHpTUvwyFBz0YQeObwgULaOJbVarKce69SZ+tMUszeV/Bi2lKI12JD3BataXC85qOM/VUzBcMmvNZCfLPVa8180RKWN/qjwsNoawBkB4tY1XAF+bW1I4egy0GkS+AjVHDdyXGD1ZKnRFyZ3GJr9vjPx4kv2RhI+Ez5+WxoxUGae4boNJiXvcS6xpS0PS/m4KeTk5Oti1WkNFCi1+ZXeRbTQP9aipB9Ha7EQohdLZhQMuEo7nhUbAFK5kgQt4cFLUCZCLB4KAWQzHsHHLsarPJ5CmMef9hYcYnWKxzs=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Successful set_memory_decrypted() calls now return zeroed memory. Remove
redundant post-transition clears from the Hyper-V allocation paths. Keep
explicit clearing when a path does not call the transition helper.

Cc: Haiyang Zhang <haiyangz@microsoft.com>
Cc: Wei Liu <wei.liu@kernel.org>
Cc: Dexuan Cui <decui@microsoft.com>
Cc: x86@kernel.org
Signed-off-by: Aneesh Kumar K.V (Arm) <aneesh.kumar@kernel.org>
---
 arch/x86/hyperv/hv_init.c |  1 -
 drivers/hv/connection.c   |  7 -------
 drivers/hv/hv.c           | 10 ++++++----
 drivers/hv/hv_common.c    |  2 --
 4 files changed, 6 insertions(+), 14 deletions(-)

diff --git a/arch/x86/hyperv/hv_init.c b/arch/x86/hyperv/hv_init.c
index b90e6f487533..8b3e34a9d8de 100644
--- a/arch/x86/hyperv/hv_init.c
+++ b/arch/x86/hyperv/hv_init.c
@@ -157,7 +157,6 @@ static int hv_cpu_init(unsigned int cpu)
 			 */
 			if (*hvp && !ms_hyperv.paravisor_present && hv_isolation_type_snp()) {
 				WARN_ON_ONCE(set_memory_decrypted((unsigned long)(*hvp), 1));
-				memset(*hvp, 0, PAGE_SIZE);
 			}
 		}
 
diff --git a/drivers/hv/connection.c b/drivers/hv/connection.c
index 818667ef9c74..856b30462a7d 100644
--- a/drivers/hv/connection.c
+++ b/drivers/hv/connection.c
@@ -279,13 +279,6 @@ int vmbus_connect(void)
 		goto cleanup;
 	}
 
-	/*
-	 * Set_memory_decrypted() will change the memory contents if
-	 * decryption occurs, so zero monitor pages here.
-	 */
-	memset(vmbus_connection.monitor_pages[0], 0x00, HV_HYP_PAGE_SIZE);
-	memset(vmbus_connection.monitor_pages[1], 0x00, HV_HYP_PAGE_SIZE);
-
 	msginfo = kzalloc(sizeof(*msginfo) +
 			  sizeof(struct vmbus_channel_initiate_contact),
 			  GFP_KERNEL);
diff --git a/drivers/hv/hv.c b/drivers/hv/hv.c
index fe50090dcc01..9f23c687b57b 100644
--- a/drivers/hv/hv.c
+++ b/drivers/hv/hv.c
@@ -123,12 +123,14 @@ static int hv_alloc_page(void **page, bool decrypt, const char *note)
 	if (!*page)
 		return -ENOMEM;
 
-	if (decrypt)
+	if (decrypt) {
 		ret = set_memory_decrypted((unsigned long)*page, 1);
-	if (ret)
-		goto failed;
+		if (ret)
+			goto failed;
+	} else {
+		memset(*page, 0, PAGE_SIZE);
+	}
 
-	memset(*page, 0, PAGE_SIZE);
 	return 0;
 
 failed:
diff --git a/drivers/hv/hv_common.c b/drivers/hv/hv_common.c
index df2577896271..404d2436346e 100644
--- a/drivers/hv/hv_common.c
+++ b/drivers/hv/hv_common.c
@@ -534,8 +534,6 @@ int hv_common_cpu_init(unsigned int cpu)
 				/* It may be unsafe to free 'mem' */
 				return ret;
 			}
-
-			memset(mem, 0x00, pgcount * HV_HYP_PAGE_SIZE);
 		}
 
 		/*
-- 
2.43.0


