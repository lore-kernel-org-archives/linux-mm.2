Received: from kanga.kvack.org (kanga.kvack.org [205.233.56.17])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id DC25A606A31F
	for <linux-mm@archiver.kernel.org>; Tue, 29 Dec 2026 06:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=f/xTBVvy
Received: by kanga.kvack.org (Postfix)
	id DEC096B05B0; Tue, 29 Dec 2026 01:38:38 -0500 (EST)
Received: by kanga.kvack.org (Postfix, from userid 40)
	id D75646B05B3; Tue, 29 Dec 2026 01:38:38 -0500 (EST)
X-Delivered-To: int-list-linux-mm@kvack.org
Received: by kanga.kvack.org (Postfix, from userid 63042)
	id C3DF16B05BA; Tue, 29 Dec 2026 01:38:38 -0500 (EST)
X-Delivered-To: linux-mm@kvack.org
Received: from relay.hostedemail.com (smtprelay0010.hostedemail.com [216.40.44.10])
	by kanga.kvack.org (Postfix) with ESMTP id 54A476B05B0
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 01:38:38 -0500 (EST)
Received: from smtpin14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id C0B64C090D
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:38:37 +0000 (UTC)
X-FDA: 85596067074.14.0A352F6
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	by imf26.hostedemail.com (Postfix) with ESMTP id 93067140002
	for <linux-mm@kvack.org>; Tue, 29 Dec 2026 06:38:35 +0000 (UTC)
Authentication-Results: imf26.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b="f/xTBVvy";
	spf=pass (imf26.hostedemail.com: domain of partha.satapathy@oracle.com designates 205.220.165.32 as permitted sender) smtp.mailfrom=partha.satapathy@oracle.com;
	dmarc=pass (policy=reject) header.from=oracle.com
ARC-Seal: i=1; a=rsa-sha256; d=hostedemail.com; s=arc-20220608; cv=none;
	t=1798526315;
	b=aKyOJ3pvRZ7Gm6kGDkhrmCg6O31m3GDoipiV16L94TYXSprcI+3rIzENLH/saHPTmQ3Ni3
	frDrQWZg1CqJ5cZTyVhXHUgv2pQQ3SsF6gW2b1wTz99jIJ4wcCV/EwZAoAJls3a24dLAQD
	NNqHtRMZFnTm/ntV0dvVTIF1V4HI57I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=hostedemail.com;
	s=arc-20220608; t=1798526315;
	h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references:dkim-signature;
	bh=w3k5kvNzxrkCI0jhvUqetmdgGE8iTVdJnXVSfvNqjyU=;
	b=qsIUv4rgJYTbdCmPfnEJu/3lQPv4FzeKCVAr2yis7HPlzNjL6MaypguFnjDFzyzFl3YuGQ
	hkaHsAZb/STSZGHt7HxbzzaExqa9pVCUPqEgb4YwuiuBj3P9OmOQqkI2BuxXpCVB+Lp2u5
	mgRNMjYfz3ZomILuvXcAH+UsMzdgKwI=
ARC-Authentication-Results: i=1;
	imf26.hostedemail.com;
	dkim=pass header.d=oracle.com header.s=corp-2026-11-19 header.b="f/xTBVvy";
	spf=pass (imf26.hostedemail.com: domain of partha.satapathy@oracle.com designates 205.220.165.32 as permitted sender) smtp.mailfrom=partha.satapathy@oracle.com;
	dmarc=pass (policy=reject) header.from=oracle.com
Received: from pps.filterd (m0333521.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT12pUp2131272;
	Tue, 29 Dec 2026 06:36:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=corp-2026-11-19; bh=w3k5k
	vNzxrkCI0jhvUqetmdgGE8iTVdJnXVSfvNqjyU=; b=f/xTBVvyVGpZXR+NkwalO
	ahvJhX6JkdJh+1LaUbUHAGoBOtQI1I1yohghGIVGTd1ZUDWH0UuU1NLpPq5Zv54b
	klvwiPMgp2RaSLUkCmqRQAQh3KNl3EDTTqIjcXbKtrDn/tjudnLWHumu4xtMpN7E
	SzEKOgWEuS519E4jTcL1wTlMvgAABwAhZJkw5TmA7A1qfypRRWMydiQeKX8aeuKz
	+unbSOJ6i51GtZY54X6XgUKauyvz5K+KouOwSwLA7Ui+WQ32evlUGQR0/iATeDau
	NkA1dUeEbjPYeM9500Ky+l7SqbQiDqvlj2EZHLJpIQmQPA+nu4aOv51UDlH6UBgB
	g==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jt4g9abp6-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Tue, 29 Dec 2026 06:36:09 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3nJnS4114627;
	Tue, 29 Dec 2026 06:36:08 GMT
Received: from pssatapa-ol8-test.osdevelopmeniad.oraclevcn.com (pssatapa-ol8-test.allregionaliads.osdevelopmeniad.oraclevcn.com [100.100.253.175])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTP id 4jv382csus-5;
	Tue, 29 Dec 2026 06:36:08 +0000 (GMT)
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
Subject: [PATCH 4/4] selftests: memory-hotplug: Add ACPI dock undock test
Date: Tue, 29 Dec 2026 06:36:05 +0000
Message-ID: <20261229063605.3697802-5-partha.satapathy@oracle.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX/9IaGq3+C6P1
 wd4vehuG9YByIx3QM8T+QS0/wE62YXtFisOW0qx3K9oPJpbZJcf0ULqcIoFlQBFWymNi8q/TSyt
 wPju4SbbO96CJTHvkfCJu1r51kXpC3DTsVHPkIiku20pMcDSh200
X-Proofpoint-GUID: BMUF_KJpBBWKnN8wC1jRRuBuIC9DSfOU
X-Proofpoint-ORIG-GUID: BMUF_KJpBBWKnN8wC1jRRuBuIC9DSfOU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyNiBTYWx0ZWRfX14XeCZ9tDFC4
 6+9DCy5Wsy8QkIQdsCC1QKoOLLrFExLba0fTp9cisbpr07SL8JvF0fH5RuY+rkWryQU0CCxSvWu
 eX4YEU5nN9zqT0LfYTjCPV3kGGlOzrDs7H7igDxL4LtqscLlJmEDLB5AmrSDvB5bXG7EY7mz77z
 MTbvg39V2yFhn3QKstxpFLvvp8SbZ96DNLTIAL+JQzqt2g5xEBBNxNuDRDgeWRhjEbLM+ax7rAV
 emol2CCLHjXkMek/ufu2YoQc304Ku9kjh5jKGk5xw647r/vycSg5X0A+mwgS8Kav38Dejq77eux
 tYhbeQDzNqvSjYtGPvHW+hz/u25b6TiNXK6BbDAm0VTGcd11QYClb65erGGMiJStsgoPs1k/AZk
 /uLoE0+oyAV+EVzGYwrXo/VbyPfFHlYyxTsEMMqSSbMLDbYz+dOgRKUjGOMvmq1NjoSM4Tx2vHT
 kiMa2Vjel6VZBSv8wYdDy1SXJApfEr+/B5WWmU+4=
X-Authority-Analysis: v=2.4 cv=Dd2COftW c=1 sm=1 tr=0 ts=6b3354d9 b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x0eKOSpe3m1H3M0S9YoZ:22 a=yPCof4ZbAAAA:8 a=Qnk-YahOlKp2U22I_vkA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12035
X-Rspamd-Server: rspam05
X-Rspamd-Queue-Id: 93067140002
X-Rspam-User:
X-Stat-Signature: azazbxaehb89178k3k5d47m6pi9n1ffd
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-HE-Tag: 1798526315-361935
X-HE-Meta: U2FsdGVkX19Fo5b4GP34ze0HaQToM93VhU2ce5v8lCKPQBDdRjPdSDeL/nJn63/BkJ327+sv5Qb0XLBLvVkZDAZyi4Mqm5dNcmsGBoFVjf/4kXQavX85fhTrysmGHj51brr21h4KZKnFHtl0piPfi/5+WuvV3bEk0UXCB8Np54qPQf1+EByBNR+2yFmwLwy2Ur/YvXOjrpE37vXak32rgu1w1oBo+I0V10iw8IvcEJY7SEkfcoiVwX1dEw0D0GOpy1p72FqwX1bmq1CDX22HJQKdvkU8D96jinxuP+O1INkbck9qsKXOlDUfyzEBfeMKKg3ygso/GQalo9t72OaYq6OVKHgjj5bBtXCZVNQoFByWTR3GJgqXmYhs2+4z2M8xORuXKydy4LKJFjKI9ZulwC1NrbaDGr/wZurn1pa380O9Yt3CNcnWUXA8CjQQeVCpiyXbbMilf8tqGiaXZTl7hI4t17WXbbSmxId+bsPQGDiTaJEbfCghnVm59CuHAA2knkltgaAIcnDJWnmjej7NiLfKnQS7SIm6IjCbSWviUA7EMurmJAH1DibhzhUooHwprElNCge6IcgYJ4VorvB7lCr1RCXf17jGzqIz/vuw5rOdLHK97Vsk/zdgMs2ysZewyeHfRah2Z/jJjkYdCMah8L8rM7eCUr6hq0KAmcNQ/jGkLHuo4Egiz3uZY4NWQzO92DseOGrhnoSi5V2S/ycsfLVOS4jzhRZlVnCyz6aqIDF5MWCzZEY1BsNlpvFDWkne+oicmYIlXjMKA9+ejKhWli0wChlYHsI9dofQTQTj/ecwciSNpU/MJ4b2mJlC7OSLD2cj4HSB6BKA/S4RrgfUZphZ7bArZ8BqTZ6ABz0Vml6Ju3JAU1qKvbA9JlCkuVju5+5CoEuDv7/B4bAMecshjygF72i0Q+8sizxIT1lF99Ob6ZDrKqxMVIb9PJ3sy5CBL/m3Za2U7YjVugUOhC3
 9m8ZdaCj
 2IM5ndomd160IDjW3JwHTMhT51MvRCgS8GxC6dnOmd96NC0mX5BqSWIYdhRL+1vm8VkhUi9KPY6WMJNxjPozwW+5NL7xUE2nT30UPXlCkfZPf2RW7uqfQk8DRIGoRwYfjCFrE0nzrwtuc3U0URsoATSk0vBtJVAA4K9SVUaLPyMP4aIUnorafIUkgvI0AlrTG4SIrtZk+gmOYCdYTwpBOsb36IPgv2J3+co9DW+iwG/g4SPVKsDReFQLOQIpK9tLAsD8bRhbQL4fxOZ+UohYaQIL4cvVJzkC2rXqvYxhZaW7C/ee+//nOkeuCNG+KSLfV74GtekmnA+ipYTcwyZeTcWs2mevnwc9eShNf7O1SHuu09bZuG+5Yqr7skdJN2bq59lp5RfRaUByc2B2SMb91k/Tuln2ieBh9SfHyfhpuxArqsB4=
Sender: owner-linux-mm@kvack.org
Precedence: bulk
X-Loop: owner-majordomo@kvack.org
List-ID: <linux-mm.kvack.org>
List-Subscribe: <mailto:majordomo@kvack.org>
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Partha Sarathi Satapathy <partha.satapathy@oracle.com>

Add an opt-in test for the ACPI dock-memory fixture.  It verifies that
undock rejects an online dependent memory block and restores any state it
changed.

Skip a block observed in a transient memory-hotplug state, because that
state cannot be restored through the state sysfs attribute.

Signed-off-by: Partha Sarathi Satapathy <partha.satapathy@oracle.com>
---
 .../testing/selftests/memory-hotplug/Makefile |  16 +-
 .../acpi-dock-memory-hotplug.md               | 107 +++++++++
 .../acpi-dock-memory-hotplug.sh               | 203 ++++++++++++++++++
 3 files changed, 325 insertions(+), 1 deletion(-)
 create mode 100644 tools/testing/selftests/memory-hotplug/acpi-dock-memory-hotplug.md
 create mode 100755 tools/testing/selftests/memory-hotplug/acpi-dock-memory-hotplug.sh

diff --git a/tools/testing/selftests/memory-hotplug/Makefile b/tools/testing/selftests/memory-hotplug/Makefile
index e0a625e34f40..f567863d3f70 100644
--- a/tools/testing/selftests/memory-hotplug/Makefile
+++ b/tools/testing/selftests/memory-hotplug/Makefile
@@ -3,7 +3,21 @@ all:
 
 include ../lib.mk
 
-TEST_PROGS := mem-on-off-test.sh
+TEST_PROGS := mem-on-off-test.sh acpi-dock-memory-hotplug.sh
+TEST_FILES := acpi-dock-memory-hotplug.md
+TEST_INCLUDES := ../kselftest/ktap_helpers.sh
+
+# The top-level selftest Makefile supplies these paths.  Provide equivalent
+# defaults for a standalone "make install" in this directory.
+ifneq ($(INSTALL_PATH),)
+ifeq ($(strip $(SRC_PATH)),)
+SRC_PATH := $(realpath ..)
+endif
+ifeq ($(strip $(OBJ_PATH)),)
+OBJ_PATH := $(abspath $(INSTALL_PATH))
+endif
+export SRC_PATH OBJ_PATH
+endif
 
 run_full_test:
 	@/bin/bash ./mem-on-off-test.sh -r 10 && echo "memory-hotplug selftests: [PASS]" || echo "memory-hotplug selftests: [FAIL]"
diff --git a/tools/testing/selftests/memory-hotplug/acpi-dock-memory-hotplug.md b/tools/testing/selftests/memory-hotplug/acpi-dock-memory-hotplug.md
new file mode 100644
index 000000000000..432efcc45ed3
--- /dev/null
+++ b/tools/testing/selftests/memory-hotplug/acpi-dock-memory-hotplug.md
@@ -0,0 +1,107 @@
+# ACPI dock memory-hotplug fixture
+
+`acpi-dock-memory-hotplug.sh` verifies that dock eject is rejected while a
+dock-dependent ACPI memory device has an online memory block.  It requires a
+disposable QEMU guest and does not run on physical hardware.
+
+## Build the supplemental ACPI table
+
+Save the following as `dock.dsl` and compile it with `iasl -tc dock.dsl`.
+The resulting `dock.aml` defines dock `DCK0` and makes QEMU's `MP00` memory
+device a dependent of that dock via `_EJD`.
+
+```
+DefinitionBlock ("", "SSDT", 2, "TEST", "MEMDOCK", 0x00000001)
+{
+    External (_SB_.MHPC.MP00, DeviceObj)
+
+    Scope (\_SB)
+    {
+        Device (DCK0)
+        {
+            Name (_HID, EisaId ("PNP0C15"))
+            Name (_UID, Zero)
+            Name (PRES, One)
+
+            Method (_STA, 0, Serialized)
+            {
+                If (PRES) { Return (0x0F) }
+                Return (Zero)
+            }
+
+            Method (_DCK, 1, Serialized)
+            {
+                PRES = Arg0
+                Return (One)
+            }
+
+            Method (_EJ0, 1, Serialized)
+            {
+                PRES = Zero
+            }
+        }
+    }
+
+    Scope (\_SB.MHPC.MP00)
+    {
+        Name (_EJD, "\\_SB.DCK0")
+    }
+}
+```
+
+Inject the compiled table through the libvirt QEMU command line:
+
+```
+<qemu:commandline>
+  <qemu:arg value='-acpitable'/>
+  <qemu:arg value='file=/var/lib/libvirt/images/dock.aml'/>
+</qemu:commandline>
+```
+
+## Provide backing memory
+
+Start the guest with 4 GiB base memory and sufficient maxMemory for a 128 GiB
+DIMM:
+
+```
+<maxMemory slots='1' unit='KiB'>138412032</maxMemory>
+<memory unit='KiB'>4194304</memory>
+<currentMemory unit='KiB'>4194304</currentMemory>
+```
+
+Attach this DIMM while the guest is running:
+
+```
+<memory model='dimm'>
+  <target>
+    <size unit='KiB'>134217728</size>
+    <node>0</node>
+  </target>
+  <alias name='dimm0'/>
+  <address type='dimm' slot='0' base='0x180000000'/>
+</memory>
+```
+
+```
+virsh attach-device <guest> dimm.xml --live
+```
+
+Boot with `memhp_default_state=offline`.  The DIMM appears as
+`/sys/bus/acpi/devices/PNP0C80:00` and provides `physical_node*` links to
+`/sys/devices/system/memory/memoryN` blocks.  The dock is exposed at
+`/sys/devices/platform/dock.0/undock`.
+
+## Run the test
+
+```
+KSELFTEST_DOCK_MEMHOTPLUG=1 \
+KSELFTEST_DOCK_PATH=/sys/devices/platform/dock.0 \
+KSELFTEST_ACPI_MEMORY_PATH=/sys/bus/acpi/devices/PNP0C80:00 \
+./acpi-dock-memory-hotplug.sh
+```
+
+The test onlines one initially offline bound memory block with
+`online_movable`, waits for the dock cooldown to complete, requests undock,
+and expects `-EBUSY`.  It restores the memory block's original state before
+reporting the result.  For an initially offline block, it skips unless the
+block's `removable` attribute reports that memory hotremove is supported.
diff --git a/tools/testing/selftests/memory-hotplug/acpi-dock-memory-hotplug.sh b/tools/testing/selftests/memory-hotplug/acpi-dock-memory-hotplug.sh
new file mode 100755
index 000000000000..c8cf027bcf0a
--- /dev/null
+++ b/tools/testing/selftests/memory-hotplug/acpi-dock-memory-hotplug.sh
@@ -0,0 +1,203 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+
+# Verify that an ACPI dock does not trim a dependent memory device that has
+# an online memory block.  The required disposable QEMU/AML fixture is
+# documented in acpi-dock-memory-hotplug.md.
+
+DIR="$(dirname "$(readlink -f "$0")")"
+
+# shellcheck source=../kselftest/ktap_helpers.sh
+for helper in "$DIR/../kselftest/ktap_helpers.sh" \
+	      "$DIR/kselftest/ktap_helpers.sh"; do
+	[ -r "$helper" ] || continue
+	. "$helper"
+	break
+done
+
+if ! command -v ktap_print_header >/dev/null; then
+	echo "Bail out! cannot find ktap_helpers.sh" >&2
+	exit 1
+fi
+
+# The expected errno diagnostic below is emitted by the shell, so keep it
+# stable across test environments.
+export LC_ALL=C
+
+skip_all()
+{
+	ktap_skip_all "$*"
+	exit "$KSFT_SKIP"
+}
+
+memory_block=
+physical_node=
+original_state=
+state_changed=0
+
+cleanup()
+{
+	local current_state
+	local ret=0
+
+	if [ "$state_changed" -eq 1 ]; then
+		if [ ! -e "$memory_block/state" ]; then
+			ktap_print_msg "cleanup: $memory_block disappeared"
+			ret=1
+		elif ! current_state=$(cat "$memory_block/state"); then
+			ktap_print_msg "cleanup: cannot read $memory_block state"
+			ret=1
+		elif [ "$current_state" != "$original_state" ] &&
+		   ! printf '%s\n' "$original_state" > "$memory_block/state"; then
+			ktap_print_msg "cleanup: cannot restore $memory_block to $original_state"
+			ret=1
+		fi
+	fi
+
+	return "$ret"
+}
+
+setup_error()
+{
+	if ! cleanup; then
+		trap - EXIT HUP INT TERM
+		ktap_exit_fail_msg "setup: $*; cleanup failed"
+	fi
+	trap - EXIT HUP INT TERM
+	ktap_exit_fail_msg "setup: $*"
+}
+
+setup_skip()
+{
+	if ! cleanup; then
+		trap - EXIT HUP INT TERM
+		ktap_exit_fail_msg "setup: cleanup failed"
+	fi
+	trap - EXIT HUP INT TERM
+	ktap_test_skip "setup: $*"
+	ktap_print_totals
+	exit "$KSFT_SKIP"
+}
+
+finish()
+{
+	local status=$1
+	local description=$2
+
+	if ! cleanup; then
+		status=1
+		description="cleanup: cannot restore original memory state"
+	fi
+	trap - EXIT HUP INT TERM
+
+	if [ "$status" -eq 0 ]; then
+		ktap_test_pass "$description"
+	else
+		ktap_test_fail "$description"
+	fi
+	ktap_finished
+}
+
+ktap_print_header
+
+if [ "$(id -u)" -ne 0 ]; then
+	skip_all "must be run as root"
+fi
+
+if [ "${KSELFTEST_DOCK_MEMHOTPLUG:-0}" != 1 ]; then
+	skip_all "set KSELFTEST_DOCK_MEMHOTPLUG=1 for the QEMU ACPI dock fixture"
+fi
+
+dock=${KSELFTEST_DOCK_PATH:-}
+memory_device=${KSELFTEST_ACPI_MEMORY_PATH:-}
+
+[ -n "$dock" ] || skip_all "KSELFTEST_DOCK_PATH is not set"
+[ -n "$memory_device" ] || skip_all "KSELFTEST_ACPI_MEMORY_PATH is not set"
+[ -w "$dock/undock" ] || skip_all "$dock does not provide a writable undock attribute"
+[ -r "$dock/docked" ] || skip_all "$dock does not provide a docked attribute"
+[ -d "$memory_device" ] || skip_all "$memory_device does not exist"
+
+for node in "$memory_device"/physical_node*; do
+	[ -L "$node" ] || continue
+	candidate=$(readlink -f -- "$node") || continue
+	[ -r "$candidate/state" ] && [ -w "$candidate/state" ] || continue
+	memory_block=$candidate
+	physical_node=$node
+	break
+done
+
+[ -n "$memory_block" ] || skip_all "no writable memory blocks bound to $memory_device"
+
+ktap_set_plan 1
+
+trap 'cleanup; trap - EXIT; exit 1' HUP INT TERM
+trap cleanup EXIT
+
+if ! original_state=$(cat "$memory_block/state"); then
+	setup_skip "fixture disappeared"
+fi
+
+case "$original_state" in
+online|offline)
+	;;
+*)
+	setup_skip "$memory_block is transitioning ($original_state)"
+	;;
+esac
+
+# dock_in_progress() rejects ejects for one second after docking.  Do not let
+# that unrelated -EBUSY satisfy this test.
+if ! docked=$(cat "$dock/docked"); then
+	setup_skip "dock disappeared"
+fi
+if [ "$docked" != 1 ]; then
+	setup_skip "dock is not active"
+fi
+sleep 2
+if ! docked=$(cat "$dock/docked"); then
+	setup_skip "dock disappeared during cooldown wait"
+fi
+if [ "$docked" != 1 ]; then
+	setup_skip "dock changed state during cooldown wait"
+fi
+
+if [ "$original_state" != online ]; then
+	if ! removable=$(cat "$memory_block/removable"); then
+		setup_skip "cannot determine whether $memory_block is removable"
+	fi
+	if [ "$removable" != 1 ]; then
+		setup_skip "memory hotremove is unsupported"
+	fi
+
+	# Keep test allocations out of this block so that cleanup can offline it.
+	state_changed=1
+	if ! printf 'online_movable\n' > "$memory_block/state"; then
+		setup_error "cannot online $memory_block as movable"
+	fi
+fi
+
+if [ "$(cat "$memory_block/state")" != online ]; then
+	setup_error "$memory_block is not online"
+fi
+
+if diagnostic=$({ printf '1\n' > "$dock/undock"; } 2>&1); then
+	finish 1 "undock succeeded while $memory_block was online"
+fi
+
+# The fixed path rejects an online dependent device with -EBUSY.  Together
+# with the completed cooldown wait above, this excludes dock_in_progress().
+case "$diagnostic" in
+*"Device or resource busy")
+	;;
+*)
+	finish 1 "undock failed unexpectedly: ${diagnostic:-no diagnostic}"
+	;;
+esac
+
+[ -e "$memory_block/state" ] || finish 1 "$memory_block disappeared after failed undock"
+[ "$(cat "$memory_block/state")" = online ] ||
+	finish 1 "$memory_block changed state after failed undock"
+[ -L "$physical_node" ] ||
+	finish 1 "$memory_block was detached from $memory_device"
+
+finish 0 "undock rejects an online dependent memory block"
-- 
2.43.7


