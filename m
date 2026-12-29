Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 89732606A693
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 06:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=sAbqCARK
Received: by kanga.kvack.org (Postfix)
	id 8DF016B05B8; Tue, 29 Dec 2026 01:36:58 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id 8B64C6B05B9; Tue, 29 Dec 2026 01:36:58 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id 7CC5E6B05BA; Tue, 29 Dec 2026 01:36:58 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	by kanga.kvack.org (Postfix) with ESMTP id 509F36B05B8
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:36:58 -0500 (EST)
Received: from smtpin27.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id AC0CC1605D1
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:36:57 +0000 (UTC)
X-FDA: 85596062874.27.DAAAF32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	by imf01.hostedemail.com (Postfix) with ESMTP id 805134000E
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:36:55 +0000 (UTC)
Authentication-Results: imf01.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b=sAbqCARK;
	dmarc=pass (policy=reject) header.from=oracle.com;
	spf=pass (imf01.hostedemail.com: domain of partha.satapathy@oracle.com designates 205.220.165.32 as permitted sender) smtp.mailfrom=partha.satapathy@oracle.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798526215;
	b=gSc8w+Cjf6NMkmVvWhaJFVPAHqMwLje7Nxt40Xa3DrVWRLFkbImPjNGNMYJv09AOoiNBdZ
	CwNXPgt4E8NmBJaHgA/2E6g9Uc2uiTE1bkpEncpZyPi4cXf6F8OhYZB0FOq/1J8xxpSfzW
	fjUO5vWYebwL2+ZVikQVGW59MTcWexQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798526215;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=aT4pQcN3ti7Ips4YWGYMCithRgTMM2dnVQfb7h9n58k=;
	b=P/2KUM4DbdNnh7xBD27/HPaA/y2x5LzMl9875AMmCd0m+RHK+DcYS6d4c65UdvI8ihHIGI
	AbIIw8xFLmPHvLiv3EOHmdtx/Wiki0vn8QXCBKDp23RahllouhZZbDzIr1acEvrW8a/3H5
	3DXmr4prtWIvTrJnlAIwAAlAn5DKycU=
ARC-Authentication-Results: i=1;
	imf01.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b=sAbqCARK;
	dmarc=pass (policy=reject) header.from=oracle.com;
	spf=pass (imf01.hostedemail.com: domain of partha.satapathy@oracle.com designates 205.220.165.32 as permitted sender) smtp.mailfrom=partha.satapathy@oracle.com
Received: from pps.filterd (m0246629.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT2DW0T1462954;
	Tue, 29 Dec 2026 06:36:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=aT4pQ
	cN3ti7Ips4YWGYMCithRgTMM2dnVQfb7h9n58k=; b=sAbqCARK2Tmr3p6rEh1WB
	9aqbaW1yvYlOZJQJpRDQGPD45EdCIVPfg9HGwnOmQmMyQoiG0qjdxzvl21g8Y5d/
	Jl8Kqa3CaFPaVdnHAeyk4vspJpoWaKltL0UPDV2QduIWTRS0BGL0YMwk+n3KKURJ
	2LMyMYUAvKAHdhv6VjyRGr2jtOvAojX6HLaO+/yY+Q0+VPmCgVvQFvYoLLMp0aA1
	QOsPEGP1MmVRzOaO9gAnW5yE81oSl+BOuLXefTo4OqfoV8VJa3hbvc90HFDDB0pg
	q85JhsRMjwekQJBn8t7ENocAq14MXhVBOMkh2ZS/50XJw9AHu2GbkysnPXvBp0pU
	g==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt5f7aa5n-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 29 Dec 2026 06:36:08 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3nJZM4114641;
	Tue, 29 Dec 2026 06:36:07 GMT
Received: from pssatapa-ol8-test.osdevelopmeniad.oraclevcn.com (pssatapa-ol8-test.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.175])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id 4jv382csus-3;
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
Subject: [PATCH 2/4] ACPI: memhotplug: Prepare blocks for dock removal
Date: Tue, 29 Dec 2026 06:36:03 +0000
Message-ID: <20261229063605.3697802-3-partha.satapathy@oracle.com>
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
X-Proofpoint-ORIG-GUID: 0uP_k3fYUQOAIQkNm6CTpazQozd5ibfS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX2KgkO/TJT2tH
 aBUiuGdRdyukzuU8SpNgnW/c/PJLAfhB9A6rkS3L9RexuuPEdTsSUk3ky1G9pZy7D2aktmYK2pC
 O+8jtMAD+PEZ96ehzUFRiwustOTS+uRbrJoW5r6SVTnNOz6BLP0CjqXD3NSxHby5eRPh7TbzvlR
 FFv5XgvctePavexB+j78RQjaakDQ32EuB7kP1EHbSAetSwbrby4KCPbqNNzMHJAtBs97+TpFCCc
 7sWse0ivEYq4FFrDRx7xqZt2DAVC7WijJbDST7/nz1KyZjB5Acc58x6EC2oQWekyJNI2f80zWNG
 dNwIHMvS7T7gDPj0LJB3sGhcWrcQ14c+nbUZW6X1M7LD/NABVxFVcgaUrzu22ftv+DLpxvJib6C
 Qm0cn5f/EGgBbsXojgUwl5fKJgO//KWm1ybSamI9H0rXwHOJdHQ+mLAoYdIIWJQM1ycJOCAvBVH
 h7M2oy31qsrUrWo4IULUXxq7oPVX75ZL4BwyO5K4=
X-Proofpoint-GUID: 0uP_k3fYUQOAIQkNm6CTpazQozd5ibfS
X-Authority-Analysis: v=2.4 cv=MKH1C8Zl c=1 sm=1 tr=0 ts=6b3354d8 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=EIcjfB9IiI4px24ztqRk:22 a=yPCof4ZbAAAA:8 a=1fdGjD3a7E3---wOf5AA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12035
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX2C9XRaxXA/9J
 7wHQ1NFItTq40SBIQB0oCNh4Y/DNA5ayIRnifi34AEsTb5FW1ZSkbWRlK+Vk454PKyJk9OEAYhD
 6IoQeWGyrVf8zPslwURmn6O5/F3Xz5atk19QvnOSKnbt3HntjP1N
X-Rspamd-Queue-Id: 805134000E
X-Stat-Signature: etet6t8yiuykg9qttrwjdm6jjhh9zuxm
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Rspamd-Server: rspam08
X-HE-Tag: 1798526215-821981
X-HE-Meta: U2FsdGVkX18ErhwLNk7niCvAx2SXPK3M/K2wSx9R4Av0pfg93ebJpSj8h0+7BczUXAKSb12AXOxybiXEqkvgigCCyj3Bpc4A0eKAi/61Mrs++zKLjEToqqHobQdibRAGfwRh8siZBpwRL/1z1ZYN+GSsGVBc3T0GuC9+5bYUuz0ilu9iktK/d3Tjj0EHeFJYPFTEH29nPlIDOjNimdQqR6MuiLeA+yjIk9o4Y/QvIH5Kf5ZzNk4G1EdSh0RhvVaTZRYhL80Rf3ldEuIsn00ANtpWKyQQGSP2wGjc1Z5zIJL2pbW5Oj+nuNADEJDOP2f8Vhw5JZecJz5s0xUjDErDoPcSYZ0v5eZtYaOTLNOWuOMvkZ+uWubLZP/DKR24b4pgRBYVpl+umxr1u0Qy4eWiYKwghQWfIVXC6U/xmxM6A6Z7t+jiNiX2WLC147LmfuCnOj1VYSsbs6asYu6ZcbOFWAEYgrPe485D2i+GQzcaOmBNpTVjUDXoWhXiMrFStvbyKBGeTKQeRmaRNO49A+FUKRCDcRTkRDpIgCf75BiJysRfx+dZcpeqedYckuW65I31UwBafkCnC+x+ezxezbocpVeNFlGwfm1qUEIPKq0mZIwEuLf7EoTQg8+w55NskGxRUbO8NPgUwI287Yh17MHx2zkI3fUncXHntUjYl4Uaarx2ZEORifV+plTCRwjjM57lPHRWaxBcWAxlAwmcMXSzPmyIMMHdEFRqRVllhCEo2kjxO2j9tf1kgtYN7i4jrl9MRbNRgi3MJ4DdWibuXHcPyEm4jVKthMd0wjrA2w8LFgBuunQcHLYS8AAwgqE/o36m0+q48ND5I6PgY2EhxuKWbQuaP7PE37PlWIJlsvlK5CFFeFL3UWx6Tm9JSWJ8/UdsekyCLORNyXBWz0sn4X5iuV4JJVbagFHN6Ptb+BVfhi4fiQScxK1YjbN6ihv5Q0DvybzBov7l8r88XmMFZpT
 UcOE1ZT6
 5J3AEJvCyoBDr512QdngRFLSoGo4tj/1elypYcDRyrBLhSY3+t+NaxIOlfkCYDDqtfgX7s1l9PTLBYHLbUPl7R2KUd9JGr1zsCRYq/7kHGjtG2EeSYAKQ31LoTrJ1/XnAH8EfJYTjBPHxbtG9SJE+w61BijeJLt+ARgwExKYFeDu5I1DsgY0usIzVNOT2XEmpG5WywnaF4D0prKIciVUAOmbe9KpJfpcMPQFsE0iOaSfG2IwTVmH9HmXUz3ONJD+9ksVNf337tctrJHjGHl1jxozGIQ37Ch7D+oiU6CRShvf30iZ01ULhmhk7UHfxzmgj6968Y52bgb/RvtfqfWroViOWAASAJKfvBdJrcbzyJdTXeNX17zkJPNXDLeAr7QUqd6dkTNng7tZgm05gJezQc8g92lXLp1QGGawpUhwDDuwMGZw=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Partha Sarathi Satapathy <partha.satapathy@oracle.com>

Dock removal can detach an ACPI memory device and call
__remove_memory().  Prepare each offline memory block covered by an
enabled ACPI memory resource in the dock subtree before removal callbacks
run, so that a concurrent state change cannot online it.

Use the device physical-node list only to find the bound memory blocks.
Skip non-memory companions and blocks outside the currently enabled
resource records.  Roll back partial preparation on failure.  Only use
this preparation for a subtree that dock removal will trim completely;
ordinary ACPI memory eject continues to use its existing automatic
offlining path.

Signed-off-by: Partha Sarathi Satapathy <partha.satapathy@oracle.com>
---
 drivers/acpi/acpi_memhotplug.c | 140 +++++++++++++++++++++++++++++++++
 drivers/acpi/internal.h        |   2 +
 2 files changed, 142 insertions(+)

diff --git a/drivers/acpi/acpi_memhotplug.c b/drivers/acpi/acpi_memhotplug.c
index d0c1a71007d0..aad0da76a7de 100644
--- a/drivers/acpi/acpi_memhotplug.c
+++ b/drivers/acpi/acpi_memhotplug.c
@@ -55,6 +55,7 @@ struct acpi_memory_device {
 	struct acpi_device *device;
 	struct list_head res_list;
 	int mgid;
+	bool removing;
 };
 
 static acpi_status
@@ -167,6 +168,136 @@ static void acpi_unbind_memory_blocks(struct acpi_memory_info *info)
 			   acpi_unbind_memblk);
 }
 
+static bool acpi_memory_block_is_enabled(struct acpi_memory_device *mem_device,
+					 struct memory_block *mem)
+{
+	struct acpi_memory_info *info;
+	u64 start, end;
+
+	start = PFN_PHYS(section_nr_to_pfn(mem->start_section_nr));
+	end = start + memory_block_size_bytes();
+	list_for_each_entry(info, &mem_device->res_list, list)
+		if (info->enabled && start < info->start_addr + info->length &&
+		    end > info->start_addr)
+			return true;
+
+	return false;
+}
+
+static int acpi_memory_prepare_remove_blocks(struct acpi_memory_device *mem_device)
+{
+	struct acpi_device *device = mem_device->device;
+	struct acpi_device_physical_node *pn, *prepared;
+	struct memory_block *mem;
+	int ret = 0;
+
+	mutex_lock(&device->physical_node_lock);
+	list_for_each_entry(pn, &device->physical_node_list, node) {
+		if (!memory_block_is_device(pn->dev))
+			continue;
+
+		mem = to_memory_block(pn->dev);
+		if (!acpi_memory_block_is_enabled(mem_device, mem))
+			continue;
+
+		ret = memory_block_prepare_remove(pn->dev);
+		if (ret)
+			goto err_cancel;
+	}
+	mem_device->removing = true;
+	mutex_unlock(&device->physical_node_lock);
+
+	return 0;
+
+err_cancel:
+	list_for_each_entry(prepared, &device->physical_node_list, node) {
+		if (prepared == pn)
+			break;
+		if (!memory_block_is_device(prepared->dev))
+			continue;
+
+		mem = to_memory_block(prepared->dev);
+		if (!acpi_memory_block_is_enabled(mem_device, mem))
+			continue;
+
+		memory_block_cancel_remove(prepared->dev);
+	}
+	mutex_unlock(&device->physical_node_lock);
+	return ret;
+}
+
+static int acpi_memory_prepare_remove_child(struct acpi_device *device, void *not_used)
+{
+	return acpi_memory_prepare_remove(device);
+}
+
+/*
+ * Reserve ACPI memory in a subtree that will be removed in full.
+ * Must be called under acpi_scan_lock.
+ */
+int acpi_memory_prepare_remove(struct acpi_device *device)
+{
+	struct acpi_memory_device *mem_device = acpi_driver_data(device);
+	int ret;
+
+	ret = acpi_dev_for_each_child_reverse(device, acpi_memory_prepare_remove_child, NULL);
+	if (ret) {
+		acpi_memory_cancel_remove(device);
+		return ret;
+	}
+
+	if (device->handler != &memory_device_handler)
+		return 0;
+
+	if (!IS_ENABLED(CONFIG_MEMORY_HOTREMOVE))
+		return -EOPNOTSUPP;
+
+	if (!mem_device || mem_device->removing)
+		return 0;
+
+	ret = acpi_memory_prepare_remove_blocks(mem_device);
+	if (ret)
+		acpi_memory_cancel_remove(device);
+	return ret;
+}
+
+static int acpi_memory_cancel_remove_child(struct acpi_device *device, void *not_used)
+{
+	acpi_memory_cancel_remove(device);
+	return 0;
+}
+
+/* Must be called under acpi_scan_lock after acpi_memory_prepare_remove(). */
+void acpi_memory_cancel_remove(struct acpi_device *device)
+{
+	struct acpi_memory_device *mem_device = acpi_driver_data(device);
+	struct acpi_device_physical_node *pn;
+	struct memory_block *mem;
+
+	acpi_dev_for_each_child_reverse(device, acpi_memory_cancel_remove_child, NULL);
+
+	if (device->handler != &memory_device_handler)
+		return;
+
+	if (!mem_device || !mem_device->removing)
+		return;
+
+	mutex_lock(&device->physical_node_lock);
+	list_for_each_entry(pn, &device->physical_node_list, node) {
+		if (!memory_block_is_device(pn->dev))
+			continue;
+
+		mem = to_memory_block(pn->dev);
+		if (!acpi_memory_block_is_enabled(mem_device, mem))
+			continue;
+
+		memory_block_cancel_remove(pn->dev);
+	}
+	mutex_unlock(&device->physical_node_lock);
+
+	mem_device->removing = false;
+}
+
 static int acpi_memory_enable_device(struct acpi_memory_device *mem_device)
 {
 	acpi_handle handle = mem_device->device->handle;
@@ -368,4 +499,13 @@ void __init acpi_memory_hotplug_init(void)
 	acpi_scan_add_handler(&memory_device_handler);
 }
 
+int acpi_memory_prepare_remove(struct acpi_device *device)
+{
+	return 0;
+}
+
+void acpi_memory_cancel_remove(struct acpi_device *device)
+{
+}
+
 #endif /* CONFIG_ACPI_HOTPLUG_MEMORY */
diff --git a/drivers/acpi/internal.h b/drivers/acpi/internal.h
index 40f875b265a9..6eb2411b3d25 100644
--- a/drivers/acpi/internal.h
+++ b/drivers/acpi/internal.h
@@ -81,6 +81,8 @@ acpi_status acpi_hotplug_schedule(struct acpi_device *adev, u32 src);
 bool acpi_queue_hotplug_work(struct work_struct *work);
 void acpi_device_hotplug(struct acpi_device *adev, u32 src);
 bool acpi_scan_is_offline(struct acpi_device *adev, bool uevent);
+int acpi_memory_prepare_remove(struct acpi_device *adev);
+void acpi_memory_cancel_remove(struct acpi_device *adev);
 
 acpi_status acpi_sysfs_table_handler(u32 event, void *table, void *context);
 void acpi_scan_table_notify(void);
-- 
2.43.7


