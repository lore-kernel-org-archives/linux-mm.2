Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E8AFE606A68B
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 06:38:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=ukYqBDLg
Received: by kanga.kvack.org (Postfix)
	id EFCF96B05B3; Tue, 29 Dec 2026 01:38:42 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E87396B05BA; Tue, 29 Dec 2026 01:38:42 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D4EFE6B05BB; Tue, 29 Dec 2026 01:38:42 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0012.hostedemail.com [216.40.44.12])
	by kanga.kvack.org (Postfix) with ESMTP id 530066B05B3
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:38:42 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay03.hostedemail.com (Postfix) with ESMTP id 93EA5A0896
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:38:41 +0000 (UTC)
X-FDA: 85596067242.14.1494D0E
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	by imf22.hostedemail.com (Postfix) with ESMTP id 6803BC0004
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:38:39 +0000 (UTC)
Authentication-Results: imf22.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b=ukYqBDLg;
	dmarc=pass (policy=reject) header.from=oracle.com;
	spf=pass (imf22.hostedemail.com: domain of partha.satapathy@oracle.com designates 205.220.177.32 as permitted sender) smtp.mailfrom=partha.satapathy@oracle.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798526319;
	b=AunZHzCK/w526wBWAvmDg6x6VxfPa7ooCG/aesnRrY2AEpx4SRv+pI0ubo2iDhVWmfehCX
	Hnh7tzJPqKjKENWnPySkyCnOwvcDzUkuYuJtPg+uGD7NemvSHQ6eIF6Kp3bl3YaTo6k5VC
	NLnLHM84d/iBG5rBiEmlW+Y2xRxeB/M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798526319;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=HXMYsxyY7DoTD1DL/bh8a4cyAlpD8cLOCCAi4uf68W0=;
	b=hbpepowXIlLVeN9eIrNXAJQrCQaNd2wld/HWrD6GoA+6WuAJlUtTQ2hDk6rpXqQFQS6Qji
	VTfTlc06Xps806a0XzJanzXV0fhU0/yceAb7/8b6BJz/QvGYvdHBuFNysaHX7br/fWpMIq
	CZ1C2Zaw9LdcuBF8YnqqaSoUwrVSqqE=
ARC-Authentication-Results: i=1;
	imf22.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b=ukYqBDLg;
	dmarc=pass (policy=reject) header.from=oracle.com;
	spf=pass (imf22.hostedemail.com: domain of partha.satapathy@oracle.com designates 205.220.177.32 as permitted sender) smtp.mailfrom=partha.satapathy@oracle.com
Received: from pps.filterd (m0246632.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSNo2hv279259;
	Tue, 29 Dec 2026 06:36:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=HXMYs
	xyY7DoTD1DL/bh8a4cyAlpD8cLOCCAi4uf68W0=; b=ukYqBDLggurs3HT3W1lWY
	HBGgZMmjTOr8zwJNQgzExOkmJRbioyY9gMnnxhY2TMBR6EacLUMNZuS6IwATZ7Q1
	AK8UNndlpk2zLzzC905pal88h71+4dXMVRpyWpSy/QoXdcr6nFE+4eMSuDuR0Fm0
	hKpk18w1vJkPwzSFnAtR9G5QJ9d7t5F+c6ximR1Wj9AxEgCuTTJFJEyHsWStiryT
	wZdVmhyx5EniYu7C+X34GPQb3CYNTL2Y7mId0jARiYp5cW2yziEoKzhBiLGCUB8n
	YFlfucxSWs5uDN8F//rjyhaXVVN9sy+pwAFBvGxDA3v1Qhq0JTF2aSY2EGqYQREk
	Q==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt56rjaxd-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 29 Dec 2026 06:36:07 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3nJKg4114553;
	Tue, 29 Dec 2026 06:36:06 GMT
Received: from pssatapa-ol8-test.osdevelopmeniad.oraclevcn.com (pssatapa-ol8-test.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.175])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id 4jv382csus-2;
	Tue, 29 Dec 2026 06:36:06 +0000 (GMT)
From: Partha Satapathy <partha.satapathy@oracle.com>
To: Partha Sarathi Satapathy <partha.satapathy@oracle.com>,
        "Rafael J . Wysocki" <rafael@kernel.org>,
        David Hildenbrand <david@kernel.org>, Shuah Khan <shuah@kernel.org>
Cc: Len Brown <lenb@kernel.org>, Oscar Salvador <osalvador@suse.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Lorenzo Stoakes <ljs@kernel.org>,
        "Liam R . Howlett" <liam@infradead.org>,
        Vlastimil Babka <vbabka@suse.cz>, Mike Rapoport <rppt@kernel.org>,
        Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
        linux-acpi@vger.kernel.org, linux-mm@kvack.org,
        linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH 1/4] drivers/base: memory: Guard state changes during removal
Date: Tue, 29 Dec 2026 06:36:02 +0000
Message-ID: <20261229063605.3697802-2-partha.satapathy@oracle.com>
X-Mailer: git-send-email 2.43.7
In-Reply-To: <20261229063605.3697802-1-partha.satapathy@oracle.com>
References: <20261229063605.3697802-1-partha.satapathy@oracle.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 mlxscore=0
 bulkscore=0 phishscore=0 mlxlogscore=999 lowpriorityscore=0 suspectscore=0
 malwarescore=0 adultscore=0 spamscore=0 classifier=spam adjust=0 reason=mlx
 scancount=1 engine=8.22.0-2612040000 definitions=main-2612290025
X-Proofpoint-ORIG-GUID: BFu8_fOWZjuwadsHSEL5xXuKJunP-rBB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfXz48FDfw+yryf
 4yvjLVvHaNLS9e93J1PCQw5FCs37NHZW+4LvPL0ZHLO0xK7tJgExvzEwHFCrj0NpTnqK0pgbTqg
 ELRM9t/NMcfsehNRUX5b3A68pDSnttDPkNwKyEA031kXzOit9vUL/eWz0WMTz9L7hWIGdqqtyW+
 nX88lrwdwhvg1a9Cor7BeVphUWUqXGKnerGMVb2q9/6TE65Hyv7bnvC6GvCSTWA5ydxuDCcR+4Y
 qUhNUKMMswD99cH/gZ/UmbHXbQLaRHbwZF6FyN3d9qTwhXJCWWovkiA+O55ooFqg6hZHnRRwTzV
 PqnQfZV+0wQXu32TLNecgmR/cP39qRpiMnx56VTDCUyb6i2X64xHWl9MClsUA/E0URkAiJc2gCu
 JzPyTOdQ3RYfeuH1lxu7RP4WJ9lVEp8QuQcfSjOEGUwrCvwzNwiZ9sO0B2f00LkWcQHJDt/yKRg
 uUM3D4UCFzdFyLW544LJqS4Q600g8lvBl+wtUGeM=
X-Authority-Analysis: v=2.4 cv=D7DSufRj c=1 sm=1 tr=0 ts=6b3354d7 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=3I1J8UUJPc9JN9BFgKH3:22 a=yPCof4ZbAAAA:8 a=b2idSU_D8k5VutqvwfQA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12035
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX1yULLeybQPFt
 PHcgBEsVvZf1FLQ6u0b5SkbCCmWxQy7dOcgAT88+x8nvtQMEVEZDK9h+NqRu7GDiWs3EV64kwTL
 Eu9nJ1I+kH+6ZZqMWJD4QvZeia40OIG/VeE+8LkA9G8Th0mbM8R+
X-Proofpoint-GUID: BFu8_fOWZjuwadsHSEL5xXuKJunP-rBB
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: fk6wyayf33q5q7zgid7o4pz9p6ddc58f
X-Rspamd-Queue-Id: 6803BC0004
X-HE-Tag: 1798526319-653203
X-HE-Meta: U2FsdGVkX1/Zu5xBMToIGYrTlU7+65Qgno9hK7xYK4tj6YvNx4RWvTJIBLpsMdPLB1L8PlBmOJ8AHxIAm7IanFXhMtiA1DsUdNque3BAFp0aQGguT/4snh70R0MVM0v0JfH3gAzvTok6LR/NKsuUcAdMfPy2+zHFqi6L/Zywcu/n8q8piZGvPoB/iOuc8dnpsOjL3t+1JC5Lc/k8/P1c9tq4BXlP2u8L/XAgtDxCbtgj8t07VCqGV8HQ4vORfnJfIlCJ4xaJQEhYOaRLvLQFykVNAMo4Lc4wG63dTxINbzr1mu5smZOZO9pvhDXPRS6kHPgh/p9TaTJKbI2/N2e05H+uDC4qn5R8EbCdPTQbW2JIUu83krr81tg1vv5IWUaQ152LnrAzday8+FswqeWnxbGYQaENGdrrcej72l9YPxOT4rqeNaFMNGL8Ol2NT56IGKphul8WBBDhoeVPCR9tVhmACHA6MBj8SCzoyZw+wAlyMf/tthyF2XeY24nQ2Ph1z/eTlIHhJBg8kU1DQHBJYj0bfD5fgNo7ss1rZQzMuYmBjuBQ/J3nMLfqr+Ulo+r74XmcOsnSNO/NemDhneGQPJERxcER0CTkUMTwiwRBNjeym5L2TXMsLnc8rs3BtaHBLKLPb5SwKb5fFVQnzBMehdq5HRfsK1xP2LMoteghMP+vB5ROWdAZV20aq1JUok8v3bt56/ARlldNsJeCUbO3l9g1ts0N5uu4IdIg6b9W221ytpDvsDvFF6S7fSIb7btX2AdCSCHPxxeyIv5+HvD8/51RzqrLP7X1hm0FuqA3KRPEtgq1huHjxvDYBMrmQXx273ST3mEzQE3e5tJtbDQKTWy/Qkz4wZ9S0M5s8zIJzvDdFlvU17U2ncSGM4EfDguJnn1UEOYDLuPWl/m4FTRl8IHdflCR2mWiBgwLwlkk4Y/WrumiO4ibfKdlW3ih0LNodxGINuTF6X553kUgGP3
 oNEbWbMS
 o7NXvtGImUAwEqowodIj3eOHgb1EnbT3HnFuLMk4Eq3M7nZXFd+c8sGR4uKvHO8AuMuDazqWqVz26yT76e40AmDTfNEayBB1ighprwsYn2YgxEOavhOt38UAzztX++xSJiYc9g4Q6gBf60MnC6BCcZgxGiAarsBT+Dfa33FL+lb2n/xffHRo8Ij0oZd+JgpBjYiyL2J9nj826DT8V/Q4H3GLBBTNEi5DV4NPH5QJVrtZJSEi2HcwKq1laVr6hjscwIE+1UZVXBNonzZV4AlIqIOq7vXg/U0+X09Ez3ClQmSgiGEspmMpHr/ESzN2pj9EKPGS5Xz0wSG1iwk+rTZK97usNyFRJ+6rlbvKc1OQcTPfOd0N1LgY+uPMLv2jau0lN63ZOJVMeZZSEPrgiEI5gCyskGXar9SblIWK5imvSwM8rBEc=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Partha Sarathi Satapathy <partha.satapathy@oracle.com>

A memory device can be removed by a driver after its blocks have been
offlined.  Allow that driver to reserve an offline block under its
device lock.  A concurrent state change then either completes before the
reservation or fails with -EBUSY afterwards.

Add helpers to identify memory block devices, convert their device
objects, and acquire and release a removal reservation.

Signed-off-by: Partha Sarathi Satapathy <partha.satapathy@oracle.com>
---
 drivers/base/memory.c  | 70 ++++++++++++++++++++++++++++++++++++++++--
 include/linux/memory.h |  9 ++++++
 2 files changed, 77 insertions(+), 2 deletions(-)

diff --git a/drivers/base/memory.c b/drivers/base/memory.c
index 751f248ca4a8..27c71e20959a 100644
--- a/drivers/base/memory.c
+++ b/drivers/base/memory.c
@@ -47,8 +47,6 @@ int mhp_online_type_from_str(const char *str)
 	return -EINVAL;
 }
 
-#define to_memory_block(dev) container_of(dev, struct memory_block, dev)
-
 int sections_per_block;
 EXPORT_SYMBOL(sections_per_block);
 
@@ -348,6 +346,9 @@ static int memory_block_change_state(struct memory_block *mem,
 {
 	int ret = 0;
 
+	if (mem->removing)
+		return -EBUSY;
+
 	if (mem->state != from_state_req)
 		return -EINVAL;
 
@@ -360,6 +361,71 @@ static int memory_block_change_state(struct memory_block *mem,
 	return ret;
 }
 
+bool memory_block_is_device(struct device *dev)
+{
+	return dev->bus == &memory_subsys;
+}
+
+/**
+ * memory_block_prepare_remove - Prevent an offline memory block from onlining
+ * @dev: Memory block device to reserve for removal
+ *
+ * This function may sleep and acquires the memory block's device lock
+ * internally.  The caller must keep @dev alive, must not hold its device
+ * lock, and must pair a successful call with memory_block_cancel_remove()
+ * if removal is abandoned.
+ *
+ * Return zero after reserving an offline memory block for removal.  A state
+ * change racing with this operation either completes before the block is
+ * reserved or fails after it has been reserved.  The reservation does not
+ * replace the device_hotplug_lock requirement for __remove_memory().
+ *
+ * Return:
+ * * 0 on success.
+ * * -ENODEV if @dev is not a memory block device.
+ * * -EBUSY if the block is online or already reserved for removal.
+ */
+int memory_block_prepare_remove(struct device *dev)
+{
+	struct memory_block *mem;
+	int ret = 0;
+
+	if (!memory_block_is_device(dev))
+		return -ENODEV;
+
+	mem = to_memory_block(dev);
+	device_lock(dev);
+	if (mem->state != MEM_OFFLINE || mem->removing)
+		ret = -EBUSY;
+	else
+		mem->removing = true;
+	device_unlock(dev);
+
+	return ret;
+}
+
+/**
+ * memory_block_cancel_remove - Release a memory-block removal reservation
+ * @dev: Memory block device to release
+ *
+ * This function may sleep and acquires the memory block's device lock
+ * internally.  The caller must keep @dev alive, must not hold its device
+ * lock, and must have successfully reserved @dev with
+ * memory_block_prepare_remove().
+ */
+void memory_block_cancel_remove(struct device *dev)
+{
+	struct memory_block *mem;
+
+	if (!memory_block_is_device(dev))
+		return;
+
+	mem = to_memory_block(dev);
+	device_lock(dev);
+	mem->removing = false;
+	device_unlock(dev);
+}
+
 /* The device lock serializes operations on memory_subsys_[online|offline] */
 static int memory_subsys_online(struct device *dev)
 {
diff --git a/include/linux/memory.h b/include/linux/memory.h
index faeaa921e55b..f85ae27d2a5d 100644
--- a/include/linux/memory.h
+++ b/include/linux/memory.h
@@ -77,6 +77,7 @@ enum memory_block_state {
 struct memory_block {
 	unsigned long start_section_nr;
 	enum memory_block_state state;	/* serialized by the dev->lock */
+	bool removing;			/* serialized by the dev->lock */
 	int online_type;		/* for passing data to online routine */
 	int nid;			/* NID for this memory block */
 	/*
@@ -95,6 +96,11 @@ struct memory_block {
 #endif
 };
 
+static inline struct memory_block *to_memory_block(struct device *dev)
+{
+	return container_of(dev, struct memory_block, dev);
+}
+
 int arch_get_memory_phys_device(unsigned long start_pfn);
 unsigned long memory_block_size_bytes(void);
 int set_memory_block_size_order(unsigned int order);
@@ -158,6 +164,9 @@ void remove_memory_block_devices(unsigned long start, unsigned long size);
 extern void memory_dev_init(void);
 extern int memory_notify(enum memory_block_state state, void *v);
 extern struct memory_block *find_memory_block(unsigned long section_nr);
+bool memory_block_is_device(struct device *dev);
+int memory_block_prepare_remove(struct device *dev);
+void memory_block_cancel_remove(struct device *dev);
 typedef int (*walk_memory_blocks_func_t)(struct memory_block *, void *);
 extern int walk_memory_blocks(unsigned long start, unsigned long size,
 			      void *arg, walk_memory_blocks_func_t func);
-- 
2.43.7


