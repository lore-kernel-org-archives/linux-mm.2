Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4653E606A31F
	for <linux-mm@archiver.kernel.org>; Wed, 16 Dec 2026 05:38:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D36Mi+zg
Received: by kanga.kvack.org (Postfix)
	id 514566B05B3; Wed, 16 Dec 2026 00:38:48 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 4C4716B05B4; Wed, 16 Dec 2026 00:38:48 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 3B38E6B05B5; Wed, 16 Dec 2026 00:38:48 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	by kanga.kvack.org (Postfix) with ESMTP id 193A36B05B3
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 00:38:48 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay04.hostedemail.com (Postfix) with ESMTP id A8ED91A08CC
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:38:47 +0000 (UTC)
X-FDA: 85548741894.14.DB542D5
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
	by imf31.hostedemail.com (Postfix) with ESMTP id 11F7E2000F
	for <linux-mm@kvack.org>; Wed, 16 Dec 2026 05:38:45 +0000 (UTC)
Authentication-Results: imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D36Mi+zg;
	spf=pass (imf31.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1797399526;
	b=fsA/3LCeBDALl3ty9a5tlXAlhXi6+scp79Y/P5L2+IdsNu1HPAMRf6oQ7e7W1SUrigxDsy
	VXIx1fKRoowa5lwNJ5gzMyMLsk3/RFwNLKYNZuriHlqJMFf73Ff455t+z4sVU60bvWdpAx
	SASWBV2vFo5YrDrpx9B530jdZ/8fBTw=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1797399526;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=oXpnvslUJSx0oaLS7vi2ra7axentm2ee3l9Vpff4FmU=;
	b=nr3AYdXhsIgSXh5p0appQt6BZ+k2CPO5gzBX2ckzTKdPUIB/sUci54DT40ZmEzcB71qZFF
	YE7UMmb1+BVEWZzYvefawJRC8HZfhggHVeuhcccLWDZyEbLGbdhTI44n3dvvXpR9T5bPwM
	/yBmsu+4hbLn16ClYOeCniQw+ainDrM=
ARC-Authentication-Results: i=1;
	imf31.hostedemail.com;
	dkim=pass header.d=kernel.org header.s=k20260515 header.b=D36Mi+zg;
	spf=pass (imf31.hostedemail.com: domain of aneesh.kumar@kernel.org designates 172.234.252.31 as permitted sender) smtp.mailfrom=aneesh.kumar@kernel.org;
	dmarc=pass (policy=quarantine) header.from=kernel.org
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5F7E142D91;
	Wed, 16 Dec 2026 05:38:45 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9E611F01568;
	Wed, 16 Dec 2026 05:38:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797399525;
	bh=oXpnvslUJSx0oaLS7vi2ra7axentm2ee3l9Vpff4FmU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D36Mi+zgT9AL4FUpVgMwbJXQN2I0bSrZvvZiy98V9aYX/xAifDS6ikzwfoeSnSjzH
	 AMYIcXx73Vopq1Qt1N0oKSbDpfTVi9ie/G4RdiSCFx1YsHwheh/MCWuoe9NVq2J0UV
	 +/SU5DgKY3OFVSfAP6sUUa+2iCtGkUfSwSmdZsbjesSKY7S/zf3Ng0e5qxA9y47nVu
	 tnNTd+3ju+WDBUXfajnQnUxjHSJEROUgWyTb6/l7WdqTwV/6hRCMGf6szTBrhWl911
	 jTtpqaU7x1fKAeCediZ4ICRZbKedeAzWK6YNK6QeW/FwPqcSe1V3M5YEVdhe1M0h94
	 rnro8RbkUpuDg==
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
Subject: [PATCH v12 01/37] MAINTAINERS: Add CoCo memory sharing and encryption entry
Date: Wed, 16 Dec 2026 11:07:31 +0530
Message-ID: <20261216053807.127524-2-aneesh.kumar@kernel.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216053807.127524-1-aneesh.kumar@kernel.org>
References: <20261216053807.127524-1-aneesh.kumar@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-User:
X-Rspamd-Queue-Id: 11F7E2000F
X-Rspamd-Server: rspam03
X-Stat-Signature: 31cn8c9jt734bom8w6kts5w88oomd11s
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1797399525-770795
X-HE-Meta: U2FsdGVkX1/kW7UpK155JRSLpeon1vF+FQtB2jfrFfU0qSM4oA/UXghQ5Mtf9O3A21JXsX1Hp3DLNIfYutXf0QiT5HeZm0XW1AE4nrhzDYVx1SwQ3/PzCeCRiwmLCaWad8Dl6/IWzfbkDEyL7CUp2mZ4WEsy+ydBbtyry/kIBz6apeOZeh5iWr/e5a7Gix0UYXb5JuBCMj0GBnZVnUD5q6aLwKA1MONM9iru0558TdZqkUIbVlrgvZQqNHm74L5aItu+krJ88PB6zxupWcOZDgMTcbAEwYbB4Ca7JydVJiIEp/5dwx6/4iEXrpiHXy/WC2GBF9ikRUSDDWBotUj9e8Q7AQaZE9pZchme624MyoUnuNsyQQjv47uye/ZUpGGgNbPo1CjBSrygB3mwH9GIYFFnOrWOJwyBfN8pPXp8bG3/aYRdSRjBjP+FbewR8W6aULO484Y82KXV1D2e0KU5OTDg22ekm403H0pY7Oj8TVM/u9nu0EmFlr0xJ+g97o0Gu7eW0fbHIDNE71BBvw+VQPhom/d8kMsSKLhZbBOt6o0Au1YMz5RVaHXeIBAp8uKigwAAIqFtPd7FB71WbZB4RWWVjvGsYtwxCTPLolOutubaM5THEN/Yt8n2uPx43uKibsCWf0wv8U2fMlQqJ5SHWj1dsz5ikb20CmrOeb21/wcyKkjDCR+L3xlb9a3AYMgRcmDJWlSmnEMqC17/VrFXefJzplKwLHunHwp3uuJqQWKxdZhGB5kWqlr0P405B2XTKXmbWP8rqV6vIvk1kIcpB5c/LhW57FAcW3jssHJhdgLG3hZZlvzpt2nwAXCeuyrJIQVoW0mecIfTFObkR5lL+naQXTURp+Qp8t9qn4nYyj84oDsXjQrjo2pURikdxDbnGHQrEo8OcJgdQHoigMJO2v+D5PWDfhpadUUbLr4Bwo4PSHT8NDvvBSWqqWqbOXYBXb6AQJQOH5JqKKRjNrX
 HQrlZIPw
 DpNcwCWNdJy49sNlb3BYfWyatqyY4rvNh6Xpk5kwzg9HX/0sRiXJLULZZUZsvPG949BZ+eJcbDK0IZhloGPyyTr9okTto9YHVspTO73jPR/zQaTfOcKdrKcWxfyiFP5kBdTeUZxP44PhXxEiu5RqR4zX9Jyfv0FBIBwd4IfyhsqYpvRBKRn4CKeC4L4PPz6a9+DrXCO6iQBP/dpPslmYfO2F1uALcTNYeMCm1WGZ4yOZB9WCK/uiIWXBmd+6ul8ueOPwzmkFHFK2TSNpuLYRp2JOQ47sLGyKDTwNeyVzh7TGLAIQ96GTx0bV17VvDVL7Xq0LSDQy67bqlXG8d05A1j6o8M/53uooP87338IfaWAtl8Su15tT6WRrc/RsUy8me62XtXAl/+H9rvifUE24ZxblsFEpEqfhkBympxdMu4VLChKVClX2UWvUSGy0W4FPJxgSdvV/1yL3x5eGMB2tqNusyP/m6xZomDuuv3+CqX3eputbzHIxOG9j8KQtFxMN1ZmeIhKuq9FiAa7cA3qLA8EBnMf0sq5WojT20aHjMrxsrZhnu0g8Ls7fxYv1UAVqpqO9meJBXrcCaDyLDV27ampgsp2P/LHPUIlfn9VoXb6ZTW70jT3c1dbgwN9aQ1IOAuOE11Wx+oOi8prcZuscSfu9xXFwaHplW8yxokTGvx8Vc9UIHG3/wA+GoPnbJ27r/tW/p0MJH5CH9fvVaQlLOcpMWEBH719jUvy6RH+PiJZ5j8YERbA0nIRWKEHVyehI4nBpcIQX6GELsxP+rXM2wODcihNCEL8AX6UbVXTXGIiFRTant8lpPRRseV7VOXn9h0xd2Ne5fOUo+8sM=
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
index 02ac35ecda70..92d1b3adfb18 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6753,6 +6753,17 @@ S:	Orphan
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


