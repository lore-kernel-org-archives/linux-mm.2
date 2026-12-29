Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 49BAA606A330
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 06:36:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=nGHBV6Ug
Received: by kanga.kvack.org (Postfix)
	id E83C76B05B5; Tue, 29 Dec 2026 01:36:41 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id E5BCC6B05B6; Tue, 29 Dec 2026 01:36:41 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id D755F6B05B7; Tue, 29 Dec 2026 01:36:41 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	by kanga.kvack.org (Postfix) with ESMTP id AE3086B05B5
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:36:41 -0500 (EST)
Received: from smtpin16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 11A2C8089A
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:36:41 +0000 (UTC)
X-FDA: 85596062202.16.84E6F24
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	by imf02.hostedemail.com (Postfix) with ESMTP id B394D80016
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:36:38 +0000 (UTC)
Authentication-Results: imf02.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b=nGHBV6Ug;
	dmarc=pass (policy=reject) header.from=oracle.com;
	spf=pass (imf02.hostedemail.com: domain of partha.satapathy@oracle.com designates 205.220.165.32 as permitted sender) smtp.mailfrom=partha.satapathy@oracle.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798526199;
	b=KEJ/khZlwU04UpedwHFtZcZa+s2t7cmxUp5siN8UPWG3IVEwPF8Tu0DkqiJJJWR0fObItX
	yuo5tUKQpjadVGyvm8wgaT+X166SQcm3TjRz7S2TQ8ps4xS/ei/1c92E8NB9iX4CruHG0k
	0hm87rSkBKWVErLT9y00AwrOZqADAts=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798526199;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=ofazIyUI+h6YZNiY5aNTToXSa8FEcOkY8E/rn6YUb/E=;
	b=fbrZtfLnzpJdPtH4n7g1u+U/3b+Nd/sB5/JktnNjevY5qb4JOzQGSWnd/2Lyp0KnJHKkJn
	5XkHDYJ07TzQld9oAFfz0MKGGKSKwhpWohI0kdgN/V4PsE8I0CjKxCwEwdUQtTEDKhK9KA
	LfbV+3Yw3IND+LW3TqV6K+owyIc48QA=
ARC-Authentication-Results: i=1;
	imf02.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b=nGHBV6Ug;
	dmarc=pass (policy=reject) header.from=oracle.com;
	spf=pass (imf02.hostedemail.com: domain of partha.satapathy@oracle.com designates 205.220.165.32 as permitted sender) smtp.mailfrom=partha.satapathy@oracle.com
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT0xmDa3005458;
	Tue, 29 Dec 2026 06:36:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=ofazI
	yUI+h6YZNiY5aNTToXSa8FEcOkY8E/rn6YUb/E=; b=nGHBV6UgmUB8iLYCUT42R
	sNH+nN7/pnE07a+osI3O47xrq3Hfc25Ex+KjFvfeOyLziNTKNwfCAzdvlRup1aqx
	xkPy1GetZTgUhggjjFce1oL9I488XbixnE8RUCJmOcn76A8ExaOkqqS5/pHl6UNk
	o2yRDBsnBkVxYgQHyqs99TNAleZxdAUTEUUUPm0+P/ejAj0O1ldVMBdyz4i8cPRy
	dAsyARZjUNiHpbPssPuMcIci2p2C8OhLtLkSTApzkmcXCqKdDIBPks0gy7fyLxAB
	Kfufd+BoldUM9EaC7r2hMHYxs5uhgrVTxygMeUkyHHKxGHBktsIb+USmTPu+IFX5
	g==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt45y2b6m-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 29 Dec 2026 06:36:09 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3nJnR4114627;
	Tue, 29 Dec 2026 06:36:08 GMT
Received: from pssatapa-ol8-test.osdevelopmeniad.oraclevcn.com (pssatapa-ol8-test.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.175])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id 4jv382csus-4;
	Tue, 29 Dec 2026 06:36:07 +0000 (GMT)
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
Subject: [PATCH 3/4] ACPI: dock: Reserve memory before undocking
Date: Tue, 29 Dec 2026 06:36:04 +0000
Message-ID: <20261229063605.3697802-4-partha.satapathy@oracle.com>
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
X-Authority-Analysis: v=2.4 cv=O7asLx9W c=1 sm=1 tr=0 ts=6b3354d9 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=RD47p0oAkeU5bO7t-o6f:22 a=yPCof4ZbAAAA:8 a=zAitfqRGh-EE0hsLOMMA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12035
X-Proofpoint-ORIG-GUID: ODJQL1stcmfGs3d6PsvcTw0NLFCBMBJ5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX963U1dvue/cs
 6YbZjuaYIA1jHQxhL8EKr74TtD44sbh+TsStAs95Mg1vj+7UdtqWATwxG4jiXOnb1+Z8ZvFYfq8
 6hiTpuFjJr2C8CYGRC4vDK/urzhbcFsI5rtspfrrscogP82JiAw8fSYieDf6ucLUhYmxGQlvl3h
 7LRf9uaIK5yyF9LGIclNBBw4AXbuD9rDHSZTXpsDcM4MJcs3vwgSVNEy+mbi6uhTvNOaYGZajU9
 kOlYXC6JCzkk/4vnKX0LNp8TXUthFRq/zCeqtWWndC9kCp5Qvwdx+Av014VV7OrlBRfbbd/iSkN
 XuMOUs1c4MKmHycpi9ieR3Q9VhyAGwTmpiyGX2r1ndKPyMKGyG82+529/wUiCjKtS0k8SbwL21C
 ngiE2Syq78p+RJahYrkVwx1U3wsjsEh8wWMYeEbeNabomF5OFePYd1tPgUgSXcx7ppy5IuV1c+f
 qZQcxqrIwl13l0jMOhCeKktl9bFDmvEJ79tI7yA8=
X-Proofpoint-GUID: ODJQL1stcmfGs3d6PsvcTw0NLFCBMBJ5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX8og5A2023iL/
 IWhiJyq6ifGeiHIlMihSq2OIs00pvakCI/eIoe0EcFRMGdxlmXP07QyGjEUusYr/N0oi20IUBsF
 qu+BQvODMJm9VBnHC3RPmwFgALWy3QVMwURWslAf13urmAWeItbm
X-Rspamd-Server: rspam02
X-Rspam-User:
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Stat-Signature: gacwqyad7xjhoxmuanzpc8adqpnwg6qp
X-Rspamd-Queue-Id: B394D80016
X-HE-Tag: 1798526198-228615
X-HE-Meta: U2FsdGVkX1+F9WcKOdHIh8H1pfhzvsoFH+7IMsV91SaH5/nD76YOfOcFS+AroU4tfXlW4XCiXSUqzxvuAB1QkUId0rfVlCBrwxLPj5ZFLcAdcdwoms0qUMCQk4QcnrJ6xugwACmtaKiTaPS/2eBkUauCO7wgjcCC25j7X2vTTN0K9eroXeJaJDjRu6D2+iFaCG9J0gAPiNO1aeeTolIslRU4b6jVuayQ/ku93AFWyDumYLViQTEPtY5QajRx9JVLzY3gK23ybJVeH33+Z6PEzJO8hQvMbejbHQEJY1vx0DGrbRe+ud/flVbHK+u1uMXkAZMTGnCxVujY1A3LdhWoxU6yb3FJsEU01W7GHxOa0qdzQUSY3CL1Oawt02xG+g096tG1Kp/F7cj44AP6gz32+yb0wo/DWQJKJSc/4pikL0YhRlrl//e7Egu+Zb7adTRWpTJnsYLULB/nW2GAwI+QsS2AJBLbpjtsMtNIlhPSHp21siuLZkYffs+Xp6ZNnsjRGuok7LfI4JxUWbqQ+06boIasbO0Fm6FqNWhK8+6rZGrC+dyS+t0PkJNj6IRKFa8xTWmrb1oZQBUNlPU2rQ5JNHKkA417yB+gwVsbt8KaadyxXjRhaRX4FXquFhXBkgWS8TrDtdKZmDuED9/4uzrsSZVhIc37Uuo7swhb1wri+DPdx4C1rZTUnoWDzUUlKaPp9/XNkPtrG/4e75JHf7KsMyd2CopCsTIgs6LSJOmV4GRRrbigFo9GPE3XkfiZvlAjxlIK4eZgDg27WMbWroNn5Nv2UxKyaNTZg2C80tvkwLuoKiEfMjb0olcJemDsY3bZfT4livGreSOTfdXTXZuckYcfQ+WdEutc7cmAX7EEjP2aARJCWe943UpD7rUodROUt400CTZT9v23xnBb7mbVJTtWVg7KYvWKX27BmcFFhrrdHs11kjnphcyfkjryDNuOyLUiBnr4Wn6jflx4HcK
 utS/ZYf0
 JsI+Q79pf0X3LxagSDARQ2P0ivYXGZwGv7ounAGG8EeN0NJZioCJbq/XNpyessxvbBBEwz01SpGWfkdFRKkMEu9vs+YeayBW+6LQ7qcJdW77LRwZ0rYp2FGnVy6qyhCxxSotEEV2jcrdrb4J/Ti+YJ9tqw5LQhjHAmAEwci4DCBPODf1EFW+P8yJYauOGENe8YiMuk+pRgjnmQQg9X+zF0hivdmFujTGEBb056AE4KK1yHs6cphqXYj8RLy0n1knAJI4uP6F8Jbe8Sgh1JntV4fdkGUsEtxNrYGAF646ZS1jBX1FEUtvclHCrrtPqJHTrs59L1ghzY0X0e4/3+sM87k6DwxfThCWD+eThyqixbOJXT6kCu0okQV3IGCJz5PXWtoNpw6hZeI4MgyUcjzrxO/sygrBrjPScnc36R/pkRhPWzug=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Partha Sarathi Satapathy <partha.satapathy@oracle.com>

The dock undock sysfs path directly calls acpi_bus_trim().  A dependent
ACPI memory device can consequently reach __remove_memory() without the
device-hotplug serialization used by memory state changes.

Reserve all offline ACPI memory blocks in dock-dependent subtrees before
issuing removal callbacks.  This prevents memory onlining from racing
removal, while avoiding device_hotplug_lock across arbitrary driver
teardown.  Keep acpi_scan_lock held throughout to prevent a dock lifecycle
gap.  Clear the undocking state if eject processing fails.

Signed-off-by: Partha Sarathi Satapathy <partha.satapathy@oracle.com>
---
 drivers/acpi/dock.c | 49 +++++++++++++++++++++++++++++++++++++++------
 1 file changed, 43 insertions(+), 6 deletions(-)

diff --git a/drivers/acpi/dock.c b/drivers/acpi/dock.c
index 34affbda295e..c257d04e5b55 100644
--- a/drivers/acpi/dock.c
+++ b/drivers/acpi/dock.c
@@ -207,9 +207,29 @@ static int dock_present(struct dock_station *ds)
  * hot_remove_dock_devices - Remove dock station devices.
  * @ds: Dock station.
  */
-static void hot_remove_dock_devices(struct dock_station *ds)
+static int hot_remove_dock_devices(struct dock_station *ds)
 {
 	struct dock_dependent_device *dd;
+	int ret;
+
+	list_for_each_entry_reverse(dd, &ds->dependent_devices, list) {
+		if (!acpi_scan_is_offline(dd->adev, true)) {
+			dev_warn(&ds->dock_device->dev,
+				 "Dependent device %s is still online\n",
+				 dev_name(&dd->adev->dev));
+			return -EBUSY;
+		}
+	}
+
+	/*
+	 * Prevent memory blocks belonging to this dock from being onlined
+	 * while the dependent drivers are notified and removed below.
+	 */
+	list_for_each_entry_reverse(dd, &ds->dependent_devices, list) {
+		ret = acpi_memory_prepare_remove(dd->adev);
+		if (ret)
+			goto err_cancel;
+	}
 
 	/*
 	 * Walk the list in reverse order so that devices that have been added
@@ -222,6 +242,13 @@ static void hot_remove_dock_devices(struct dock_station *ds)
 
 	list_for_each_entry_reverse(dd, &ds->dependent_devices, list)
 		acpi_bus_trim(dd->adev);
+
+	return 0;
+
+err_cancel:
+	list_for_each_entry_reverse(dd, &ds->dependent_devices, list)
+		acpi_memory_cancel_remove(dd->adev);
+	return ret;
 }
 
 /**
@@ -374,8 +401,12 @@ static int dock_in_progress(struct dock_station *ds)
  */
 static int handle_eject_request(struct dock_station *ds, u32 event)
 {
-	if (dock_in_progress(ds))
-		return -EBUSY;
+	int ret;
+
+	if (dock_in_progress(ds)) {
+		ret = -EBUSY;
+		goto out;
+	}
 
 	/*
 	 * here we need to generate the undock
@@ -386,16 +417,22 @@ static int handle_eject_request(struct dock_station *ds, u32 event)
 	 */
 	dock_event(ds, event, UNDOCK_EVENT);
 
-	hot_remove_dock_devices(ds);
+	ret = hot_remove_dock_devices(ds);
+	if (ret)
+		goto out;
 	undock(ds);
 	acpi_evaluate_lck(ds->handle, 0);
 	acpi_evaluate_ej0(ds->handle);
 	if (dock_present(ds)) {
 		acpi_handle_err(ds->handle, "Unable to undock!\n");
-		return -EBUSY;
+		ret = -EBUSY;
+		goto out;
 	}
+	ret = 0;
+
+out:
 	complete_undock(ds);
-	return 0;
+	return ret;
 }
 
 /**
-- 
2.43.7


